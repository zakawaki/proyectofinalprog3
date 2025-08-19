from django.urls import path
from . import views

app_name = 'hotel'
urlpatterns = [
    path('rooms/', views.room_list, name='room_list'),
    path('rooms/<int:pk>/', views.room_detail, name='room_detail'),
]
