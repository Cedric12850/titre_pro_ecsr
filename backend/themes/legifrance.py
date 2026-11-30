from datetime import date, datetime
import re

import requests
from django.conf import settings
from django.core.cache import cache

CODE_ROUTE_TEXT_ID = "LEGITEXT000006074228"
CODE_ROUTE_SCT_CID = "LEGISCTA000006074228"
ARTICLE_ID_RE = re.compile(r"^LEGIARTI\d{12}$")



class LegifranceError(Exception):
    pass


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
    resp = requests.post(
        f"{settings.LEGIFRANCE_API_URL}{endpoint}",
        json=payload,
        headers={"Authorization": f"Bearer {_get_token()}"},
        timeout=20,
    )
    if resp.status_code == 401:
        # token expiré côté serveur : on le purge et on réessaie une fois
        cache.delete("piste_access_token")
        resp = requests.post(
            f"{settings.LEGIFRANCE_API_URL}{endpoint}",
            json=payload,
            headers={"Authorization": f"Bearer {_get_token()}"},
            timeout=20,
        )
    if resp.status_code != 200:
        raise LegifranceError(f"Erreur Légifrance ({resp.status_code})")
    return resp.json()


def _normaliser(section):
    """Transforme un nœud de l'API en structure simple pour le template."""
    enfants = sorted(section.get("sections") or [], key=lambda s: s.get("intOrdre", 0))
    articles = sorted(section.get("articles") or [], key=lambda a: a.get("intOrdre", 0))
    return {
        "id": section.get("id"),
        "title": section.get("title"),
        "etat": section.get("etat"),
        "children": [_normaliser(s) for s in enfants],
        "articles": [
            {"id": a.get("id"), "num": a.get("num"), "etat": a.get("etat")}
            for a in articles
        ],
    }


def get_sommaire_code_route():
    """Sommaire du Code de la route, mis en cache 24 h (hors base de données)."""
    aujourdhui = date.today().isoformat()
    cache_key = f"legifrance_sommaire_code_route_{aujourdhui}"

    sommaire = cache.get(cache_key)
    if sommaire is not None:
        return sommaire

    data = _post("/consult/code", {
        "abrogated": False,            # False = uniquement les textes en vigueur
        "textId": CODE_ROUTE_TEXT_ID,
        "searchedString": "code de la route",
        "date": aujourdhui,
        "fromSuggest": True,
        "sctCid": CODE_ROUTE_SCT_CID,
    })

    sommaire = {
        "title": data.get("title"),
        "children": [_normaliser(s) for s in sorted(
            data.get("sections") or [], key=lambda s: s.get("intOrdre", 0)
        )],
    }
    cache.set(cache_key, sommaire, 60 * 60 * 24)
    return sommaire



def _ts_vers_date(ms):
    """L'API renvoie des timestamps en millisecondes."""
    if not ms:
        return None
    try:
        return datetime.fromtimestamp(ms / 1000).date()
    except (OSError, OverflowError, ValueError):
        return None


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