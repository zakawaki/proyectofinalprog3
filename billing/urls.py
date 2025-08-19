from django.urls import path
from . import views

app_name ="billing"   #

urlpatterns = [
    
    path('', views.invoice_list, name='invoice_list'),
    path('<int:pk>/', views.invoice_detail, name='invoice_detail'),
    path('<int:pk>/mark-paid/', views.mark_paid, name='mark_paid'),
    path('<int:invoice_id>/factura_pdf/', views.factura_pdf, name='factura_pdf'),

]
