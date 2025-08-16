from django.urls import path
from .views import compile
urlpatterns=[
    path('compile/',compile),
]