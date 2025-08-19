from django.db import models
from bookings.models import Reservation

class Invoice(models.Model):
    reservation = models.OneToOneField(Reservation, on_delete=models.CASCADE, related_name='invoice')
    number = models.CharField(max_length=20, unique=True)
    amount = models.DecimalField(max_digits=10, decimal_places=2)
    created_at = models.DateTimeField(auto_now_add=True)
    paid = models.BooleanField(default=False)

    def __str__(self):
        return f"Factura {self.number} - Reserva {self.reservation_id}"
