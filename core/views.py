from django.shortcuts import render
from django.urls import path
from . import views



def home(request):
    return render(request, 'core/home.html')

app_name = 'core'   # 👈 importante para el namespace

urlpatterns = [
    path('', views.home, name='home'),
]