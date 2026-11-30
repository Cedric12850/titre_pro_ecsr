import math
import random
from django.http import JsonResponse
from django.shortcuts import get_object_or_404, redirect, render
from django.views import View
from django.views.generic import CreateView, ListView, DetailView, TemplateView
from django.urls import reverse_lazy

from account.mixins import RoleRequiredMixin
from .legifrance import (
    LegifranceError,
    get_article,
    get_articles_section,
    get_sommaire_code_route,
    rechercher_code_route,
)
from .models import Categorie, ContentBlock, Reglementation, Theme
from .forms import ContentBlockFormSet, ReglementationFormSet, ThemeForm


class ThemeCreateView(CreateView):
    model = Theme
    form_class = ThemeForm
    template_name = 'themes/theme_add.html'
    success_url = reverse_lazy('themes:theme-list')


class ThemeListView(ListView):
    model = Theme
    template_name = 'themes/theme_list.html'
    context_object_name = 'themes'

    # Liste provisoire de stagiaires
    STAGIAIRES = [
        {"prenom": "Chamsia"},
        {"prenom": "Cyril"},
        {"prenom": "Clément"},
        {"prenom": "Greg"},
        {"prenom": "Jeff"},
        {"prenom": "Antoine"},
        {"prenom": "Thibault"},
        {"prenom": "Christophe"},
    ]

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['categories'] = Categorie.objects.all()

        # --- Choix aléatoire d'un thème ---
        if "choisir" in self.request.GET:
            themes = list(Theme.objects.all())
            if themes:
                context['theme_aleatoire'] = random.choice(themes)

        # --- Choix aléatoire d'un stagiaire ---
        if "choisir_eleve" in self.request.GET and self.STAGIAIRES:
            context['eleve_aleatoire'] = random.choice(self.STAGIAIRES)

        return context


class ThemeDetailView(DetailView):
    model = Theme
    template_name = 'themes/theme_detail.html'
    context_object_name = 'theme'

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)

        reglementations = self.object.reglementations.all().prefetch_related('sanctions')

        # Séparation des sanctions principales et complémentaires
        for reg in reglementations:
            reg.sanctions_principales = reg.sanctions.filter(complementaire=False)
            reg.sanctions_complementaires = reg.sanctions.filter(complementaire=True)

        context['content_blocks'] = self.object.content_blocks.all()
        context['reglementations'] = reglementations

        return context


class ThemeCustomizeView(RoleRequiredMixin, View):
    allowed_roles = ["ADMIN", "FORMATEUR"]

    def get(self, request, slug):
        theme = get_object_or_404(Theme, slug=slug)
        contentblock_formset = ContentBlockFormSet(
            queryset=ContentBlock.objects.filter(theme=theme),
            prefix='contentblock'
        )
        reglementation_formset = ReglementationFormSet(
            queryset=Reglementation.objects.filter(theme=theme),
            prefix='reglementation'
        )
        return render(request, 'themes/theme_customize.html', {
            'theme': theme,
            'contentblock_formset': contentblock_formset,
            'reglementation_formset': reglementation_formset,
        })

    def post(self, request, slug):
        theme = get_object_or_404(Theme, slug=slug)
        contentblock_formset = ContentBlockFormSet(
            request.POST,
            request.FILES,
            queryset=ContentBlock.objects.filter(theme=theme),
            prefix='contentblock'
        )
        reglementation_formset = ReglementationFormSet(
            request.POST,
            queryset=Reglementation.objects.filter(theme=theme),
            prefix='reglementation'
        )

        if contentblock_formset.is_valid() and reglementation_formset.is_valid():
            # Sauvegarder les ContentBlocks
            contentblocks = contentblock_formset.save(commit=False)
            for cb in contentblocks:
                cb.theme = theme
                cb.save()
            for cb_del in contentblock_formset.deleted_objects:
                cb_del.delete()

            # Sauvegarder les Reglementations
            reglementations = reglementation_formset.save(commit=False)
            for reg in reglementations:
                reg.theme = theme
                reg.save()
            for reg_del in reglementation_formset.deleted_objects:
                reg_del.delete()

            return redirect('themes:theme-detail', slug=theme.slug)

        # En cas d'erreur, réafficher les formulaires avec les erreurs
        return render(request, 'themes/theme_customize.html', {
            'theme': theme,
            'contentblock_formset': contentblock_formset,
            'reglementation_formset': reglementation_formset,
        })


# ---------------------------------------------------------------
# Code de la route (API Légifrance, sans stockage en base)
# ---------------------------------------------------------------
class CodeRouteSommaireView(TemplateView):
    template_name = "themes/code_route_sommaire.html"

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        try:
            context["sommaire"] = get_sommaire_code_route()
        except LegifranceError as e:
            context["erreur"] = str(e)
        return context


class CodeRouteArticleView(View):
    def get(self, request):
        try:
            article = get_article(request.GET.get("id", ""))
        except LegifranceError as e:
            return JsonResponse({"erreur": str(e)}, status=502)

        return JsonResponse({
            "num": article["num"],
            "etat": article["etat"],
            "texte_html": article["texte_html"],
            "nota_html": article["nota_html"],
            "date_debut": article["date_debut"].strftime("%d/%m/%Y") if article["date_debut"] else "",
            "date_fin": article["date_fin"].strftime("%d/%m/%Y") if article["date_fin"] else "",
        })


class CodeRouteSectionView(View):
    def get(self, request):
        try:
            data = get_articles_section(request.GET.get("id", ""))
        except LegifranceError as e:
            return JsonResponse({"erreur": str(e)}, status=502)
        return JsonResponse(data)


class CodeRouteRechercheView(TemplateView):
    template_name = "themes/code_route_recherche.html"
    PAGE_SIZE = 20

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        q = self.request.GET.get("q", "").strip()
        exacte = self.request.GET.get("exacte") == "1"
        try:
            page = max(int(self.request.GET.get("page", 1)), 1)
        except ValueError:
            page = 1

        context.update({"q": q, "exacte": exacte, "page": page})

        if q:
            try:
                resultat = rechercher_code_route(q, exacte, page, self.PAGE_SIZE)
            except LegifranceError as e:
                context["erreur"] = str(e)
            else:
                nb_pages = max(math.ceil(resultat["total"] / self.PAGE_SIZE), 1)
                context.update({
                    "sections": resultat["sections"],
                    "total": resultat["total"],
                    "nb_pages": nb_pages,
                    "page_precedente": page - 1 if page > 1 else None,
                    "page_suivante": page + 1 if page < nb_pages else None,
                })
        return context