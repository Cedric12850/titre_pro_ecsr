from django.urls import path

from .views import (
    CodeRouteArticleView,
    CodeRouteRechercheView,
    CodeRouteSectionView,
    CodeRouteSommaireView,
    ThemeCreateView,
    ThemeCustomizeView,
    ThemeDetailView,
    ThemeListView,
)

app_name = 'themes'

urlpatterns = [
    path('add/', ThemeCreateView.as_view(), name='theme-add'),
    path('list/', ThemeListView.as_view(), name='theme-list'),

    # Code de la route (routes fixes avant celles à slug)
    path('code-de-la-route/', CodeRouteSommaireView.as_view(), name='code-route'),
    path('code-de-la-route/article/', CodeRouteArticleView.as_view(), name='code-route-article'),
    path('code-de-la-route/section/', CodeRouteSectionView.as_view(), name='code-route-section'),
    path('code-de-la-route/recherche/', CodeRouteRechercheView.as_view(), name='code-route-recherche'),

    # Routes avec slug toujours en dernier
    path('<slug:slug>/', ThemeDetailView.as_view(), name='theme-detail'),
    path('<slug:slug>/customize/', ThemeCustomizeView.as_view(), name='theme-customize'),
]