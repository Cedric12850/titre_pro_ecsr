import hashlib
import json
import re
from concurrent.futures import ThreadPoolExecutor
from datetime import date, datetime

import requests
from django.conf import settings
from django.core.cache import cache
from django.utils.html import escape
from django.utils.safestring import mark_safe

CODE_ROUTE_TEXT_ID = "LEGITEXT000006074228"
CODE_ROUTE_SCT_CID = "LEGISCTA000006074228"
NOM_CODE_ROUTE = "Code de la route"

MAX_ARTICLES_SECTION = 150
ARTICLE_ID_RE = re.compile(r"^LEGIARTI\d{12}$")
SECTION_ID_RE = re.compile(r"^LEGISCTA\d{12}$")


class LegifranceError(Exception):
    pass


# ---------------------------------------------------------------
# Authentification et appels à l'API
# ---------------------------------------------------------------
def _get_token():
    token = cache.get("piste_access_token")
    if token:
        return token

    resp = requests.post(
        settings.PISTE_OAUTH_URL,
        data={
            "grant_type": "client_credentials",
            "client_id": settings.PISTE_CLIENT_ID,
            "client_secret": settings.PISTE_CLIENT_SECRET,
            "scope": "openid",
        },
        timeout=10,
    )
    if resp.status_code != 200:
        raise LegifranceError(f"Authentification PISTE refusée ({resp.status_code})")

    data = resp.json()
    # on garde le token un peu moins longtemps que sa durée de validité
    cache.set("piste_access_token", data["access_token"], max(data.get("expires_in", 3600) - 60, 60))
    return data["access_token"]


def _post(endpoint, payload):
    def appel():
        return requests.post(
            f"{settings.LEGIFRANCE_API_URL}{endpoint}",
            json=payload,
            headers={"Authorization": f"Bearer {_get_token()}"},
            timeout=20,
        )

    resp = appel()
    if resp.status_code == 401:
        # token expiré côté serveur : on le purge et on réessaie une fois
        cache.delete("piste_access_token")
        resp = appel()
    if resp.status_code != 200:
        raise LegifranceError(f"Erreur Légifrance ({resp.status_code})")
    return resp.json()


# ---------------------------------------------------------------
# Tri et fusion des articles (L puis R puis D)
# ---------------------------------------------------------------
ORDRE_TYPES = {"L": 0, "R": 1, "D": 2, "A": 3}
SUFFIXES = ["", "bis", "ter", "quater", "quinquies", "sexies", "septies", "octies", "novies", "decies"]
ROMAINS = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}

TITRE_RE = re.compile(
    r"^\s*(Livre|Titre|Chapitre|Section|Sous-section|Sous-paragraphe|Paragraphe)\s+"
    r"([^\s:]+)(?:\s+(bis|ter|quater|quinquies|sexies|septies|octies|novies|decies))?",
    re.IGNORECASE,
)


def _lettre(num):
    m = re.match(r"[A-Za-z]+", num or "")
    return m.group(0).upper() if m else ""


def _cle_article(article):
    """L avant R avant D, puis ordre numérique : L110-1 < L110-2 < L111-1."""
    num = article.get("num") or ""
    return (ORDRE_TYPES.get(_lettre(num), 9), [int(x) for x in re.findall(r"\d+", num)])


def _marquer_groupes(articles):
    """Indique où commence un nouveau groupe (L -> R) pour aller à la ligne."""
    precedent = None
    for i, a in enumerate(articles):
        a["saut"] = i > 0 and a["type"] != precedent
        precedent = a["type"]
    return articles


def _romain(s):
    total, prev = 0, 0
    for c in reversed(s):
        v = ROMAINS[c]
        if v < prev:
            total -= v
        else:
            total += v
            prev = v
    return total


def _ordinal(texte):
    """'Ier' -> 1, 'IV' -> 4, '2' -> 2, 'préliminaire' -> 0."""
    t = texte.upper()
    if t.startswith(("PRÉLIM", "PRELIM")):
        return 0
    if t.startswith("PREMIER"):
        return 1
    t = re.sub(r"(ER|RE)$", "", t)
    if t.isdigit():
        return int(t)
    if t and all(c in ROMAINS for c in t):
        return _romain(t)
    return None


def _cle_noeud(noeud):
    """Clé de rapprochement : (type, numéro, suffixe), ex. ('livre', 1, 0)."""
    titre = noeud.get("title") or ""
    m = TITRE_RE.match(titre)
    if m:
        n = _ordinal(m.group(2))
        if n is not None:
            return (m.group(1).lower(), n, SUFFIXES.index((m.group(3) or "").lower()))
    return ("autre", titre.strip().lower(), 0)


def _fusionner(listes):
    """Fusionne plusieurs listes de nœuds (législatif, réglementaire...) par numérotation."""
    groupes = {}
    for liste in listes:
        for noeud in liste:
            g = groupes.setdefault(_cle_noeud(noeud), {"noeud": noeud, "enfants": [], "articles": []})
            g["enfants"].append(noeud["children"])
            g["articles"].extend(noeud["articles"])

    resultat = []
    for idx, (cle, g) in enumerate(groupes.items()):
        tri = (0, cle[1], cle[2], 0) if cle[0] != "autre" else (1, 0, 0, idx)
        enfants = _fusionner(g["enfants"])
        articles = _marquer_groupes(sorted(g["articles"], key=_cle_article))
        resultat.append((tri, {
            "id": g["noeud"]["id"],
            "title": g["noeud"]["title"],
            "etat": g["noeud"]["etat"],
            "kind": cle[0],
            "children": enfants,
            "articles": articles,
            "nb_articles": len(articles) + sum(c["nb_articles"] for c in enfants),
        }))
    resultat.sort(key=lambda x: x[0])
    return [n for _, n in resultat]


def _normaliser(section):
    enfants = sorted(section.get("sections") or [], key=lambda s: s.get("intOrdre", 0))
    articles = sorted(section.get("articles") or [], key=lambda a: a.get("intOrdre", 0))
    return {
        "id": section.get("id"),
        "title": section.get("title"),
        "etat": section.get("etat"),
        "children": [_normaliser(s) for s in enfants],
        "articles": [
            {"id": a.get("id"), "num": a.get("num"), "etat": a.get("etat"), "type": _lettre(a.get("num"))}
            for a in articles
        ],
    }


# ---------------------------------------------------------------
# Sommaire
# ---------------------------------------------------------------
def get_sommaire_code_route():
    """Sommaire du Code de la route : Livre > Titre > Chapitre > Section,
    avec les articles L puis R de chaque niveau. Mis en cache 24 h (hors BDD)."""
    aujourdhui = date.today().isoformat()
    cache_key = f"legifrance_sommaire_code_route_v3_{aujourdhui}"

    sommaire = cache.get(cache_key)
    if sommaire is not None:
        return sommaire

    data = _post("/consult/code", {
        "abrogated": False,
        "textId": CODE_ROUTE_TEXT_ID,
        "searchedString": "code de la route",
        "date": aujourdhui,
        "fromSuggest": True,
        "sctCid": CODE_ROUTE_SCT_CID,
    })

    racine = [_normaliser(s) for s in (data.get("sections") or [])]
    parties = [s for s in racine if (s["title"] or "").strip().lower().startswith("partie")]
    autres = [s for s in racine if not (s["title"] or "").strip().lower().startswith("partie")]

    if parties:
        # on supprime le niveau « Partie législative / réglementaire » et on fusionne les livres
        children = _fusionner([p["children"] for p in parties]) + _fusionner([autres])
    else:
        children = _fusionner([racine])

    sommaire = {"title": data.get("title"), "children": children}
    cache.set(cache_key, sommaire, 60 * 60 * 24)
    return sommaire


# ---------------------------------------------------------------
# Un article
# ---------------------------------------------------------------
def _ts_vers_date(ms):
    """L'API renvoie des timestamps en millisecondes. None si absent ou « sans fin » (2999)."""
    if not ms:
        return None
    try:
        d = datetime.fromtimestamp(ms / 1000).date()
    except (OSError, OverflowError, ValueError):
        return None
    return None if d.year >= 2999 else d


def get_article(article_id):
    """Texte d'un article, mis en cache 24 h (hors base de données)."""
    if not ARTICLE_ID_RE.match(article_id or ""):
        raise LegifranceError("Identifiant d'article invalide")

    cache_key = f"legifrance_article_{article_id}_{date.today().isoformat()}"
    article = cache.get(cache_key)
    if article is not None:
        return article

    data = _post("/consult/getArticle", {"id": article_id})
    art = data.get("article") or {}

    article = {
        "id": art.get("id"),
        "num": art.get("num"),
        "etat": art.get("etat"),
        "texte_html": art.get("texteHtml") or art.get("texte") or "",
        "nota_html": art.get("notaHtml") or art.get("nota") or "",
        "date_debut": _ts_vers_date(art.get("dateDebut")),
        "date_fin": _ts_vers_date(art.get("dateFin")),
    }
    cache.set(cache_key, article, 60 * 60 * 24)
    return article


# ---------------------------------------------------------------
# Tous les articles d'une section
# ---------------------------------------------------------------
def _trouver_noeud(noeuds, node_id):
    for n in noeuds:
        if n["id"] == node_id:
            return n
        trouve = _trouver_noeud(n["children"], node_id)
        if trouve:
            return trouve
    return None


def _tous_articles(noeud):
    articles = list(noeud["articles"])
    for enfant in noeud["children"]:
        articles.extend(_tous_articles(enfant))
    return articles


def get_articles_section(section_id):
    """Tous les articles d'une section/chapitre/titre : les L, puis les R."""
    if not SECTION_ID_RE.match(section_id or ""):
        raise LegifranceError("Identifiant de section invalide")

    sommaire = get_sommaire_code_route()          # déjà en cache
    noeud = _trouver_noeud(sommaire["children"], section_id)
    if not noeud:
        raise LegifranceError("Section introuvable")

    tous = sorted(_tous_articles(noeud), key=_cle_article)
    articles = tous[:MAX_ARTICLES_SECTION]

    _get_token()   # un seul token récupéré avant de lancer les requêtes en parallèle

    def charger(a):
        try:
            d = get_article(a["id"])
            return {"num": a["num"], "type": a["type"], "texte_html": d["texte_html"],
                    "nota_html": d["nota_html"], "erreur": False}
        except LegifranceError:
            return {"num": a["num"], "type": a["type"], "texte_html": "", "nota_html": "", "erreur": True}

    with ThreadPoolExecutor(max_workers=3) as pool:
        details = list(pool.map(charger, articles))

    return {
        "title": noeud["title"],
        "total": len(tous),
        "affiches": len(articles),
        "articles": details,
    }


# ---------------------------------------------------------------
# Recherche par mots-clés
# ---------------------------------------------------------------
def _surligner(texte):
    """Échappe tout le HTML, puis ne ré-autorise que <mark> (surlignage de l'API)."""
    echappe = str(escape(texte or ""))
    echappe = echappe.replace("&lt;mark&gt;", "<mark>").replace("&lt;/mark&gt;", "</mark>")
    return mark_safe(echappe)


def _date_iso(valeur):
    """'2024-06-12T00:00:00.000+0000' -> date ; None si absente ou 2999 (sans fin)."""
    if not valeur:
        return None
    try:
        d = datetime.strptime(valeur[:10], "%Y-%m-%d").date()
    except ValueError:
        return None
    return None if d.year >= 2999 else d


def _payload_recherche(mots, exacte, page, page_size):
    return {
        "fond": "CODE_ETAT",
        "recherche": {
            "champs": [{
                "typeChamp": "ALL",
                "criteres": [{
                    "typeRecherche": "EXACTE" if exacte else "TOUS_LES_MOTS_DANS_UN_CHAMP",
                    "valeur": mots,
                    "operateur": "ET",
                }],
                "operateur": "ET",
            }],
            "filtres": [
                {"facette": "TEXT_NOM_CODE", "valeurs": [NOM_CODE_ROUTE]},
                {"facette": "ARTICLE_LEGAL_STATUS", "valeurs": ["VIGUEUR"]},
            ],
            "pageNumber": page,
            "pageSize": page_size,
            "sort": "PERTINENCE",
            "typePagination": "ARTICLE",
            "operateur": "ET",
        },
    }


def rechercher_code_route(mots, exacte=False, page=1, page_size=20):
    """Recherche dans le Code de la route (articles en vigueur). Cache 1 h."""
    mots = (mots or "").strip()[:100]
    if len(mots) < 2:
        raise LegifranceError("Saisissez au moins 2 caractères.")

    payload = _payload_recherche(mots, exacte, page, page_size)
    cle = "legifrance_recherche_" + hashlib.sha1(
        json.dumps(payload, sort_keys=True).encode()
    ).hexdigest()

    resultat = cache.get(cle)
    if resultat is not None:
        return resultat

    data = _post("/search", payload)

    sections = []
    for res in data.get("results") or []:
        for sec in res.get("sections") or []:
            articles = [{
                "id": ex.get("id"),
                "num": ex.get("num"),
                "etat": ex.get("legalStatus"),
                "date_debut": _date_iso(ex.get("dateDebut")),
                "extraits": [_surligner(v) for v in (ex.get("values") or [])],
            } for ex in (sec.get("extracts") or [])]
            if articles:
                sections.append({
                    "id": sec.get("id"),
                    "title": _surligner(sec.get("title")),
                    "articles": articles,
                })

    nb_articles = sum(len(s["articles"]) for s in sections)
    resultat = {
        "sections": sections,
        "total": data.get("totalArticleResultNumber") or nb_articles,
    }
    cache.set(cle, resultat, 60 * 60)
    return resultat