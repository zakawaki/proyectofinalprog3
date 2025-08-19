from django.urls import path
from . import views
from .views import ReservationUpdateView


app_name = 'bookings'

urlpatterns = [
    path('', views.my_reservations, name='my_reservations'),  # lista de reservas
    path('crear/', views.create_reservation, name='create_reservation'),  # crear reserva
    path('<int:pk>/cancelar/', views.cancel_reservation, name='cancel_reservation'),  # cancelar reserva
    path('<int:pk>/editar/', views.edit_reservation, name='edit_reservation'),  # editar reserva
    path('<int:pk>/pdf/', views.generar_pdf, name='generar_pdf'),  # comprobante PDF
    path('<int:pk>/paypal/', views.pago_paypal, name='pago_paypal'),  # pago PayPal
    path('<int:pk>/stripe/', views.pago_stripe, name='pago_stripe'),  # pago Stripe
    path('<int:pk>/edit/', ReservationUpdateView.as_view(), name='reservation_edit'),
]
