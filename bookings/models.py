from django.db import models
from django.contrib.auth.models import User
from hotel.models import Room

class Reservation(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='reservations')
    room = models.ForeignKey(Room, on_delete=models.PROTECT, related_name='reservations')
    check_in = models.DateField()
    check_out = models.DateField()
    guests = models.PositiveIntegerField(default=1)
    created_at = models.DateTimeField(auto_now_add=True)
    status = models.CharField(max_length=20, default='CONFIRMADA', choices=[
        ('CONFIRMADA','Confirmada'),
        ('CANCELADA','Cancelada'),
        ('FINALIZADA','Finalizada'),
        ('PAGADO_PAYPAL','Pagado (PayPal)'),
        ('PAGADO_STRIPE','Pagado (Stripe)'),
    ])

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return f"Reserva #{self.id} - {self.user} - {self.room}"

    @property
    def nights(self):
        return (self.check_out - self.check_in).days

    @staticmethod
    def is_available(room, check_in, check_out):
        return not Reservation.objects.filter(
            room=room,
            check_in__lt=check_out,
            check_out__gt=check_in
        ).exists()


estado_pago = models.CharField(max_length=20, default="pendiente")


# Modelo Habitacion
class Habitacion(models.Model):
    numero = models.CharField(max_length=10, unique=True)
    tipo = models.CharField(max_length=50)  # ej: simple, doble, suite
    precio = models.DecimalField(max_digits=10, decimal_places=2)
    disponible = models.BooleanField(default=True)

    def __str__(self):
        return f"Habitación {self.numero} - {self.tipo}"

# Modelo Reserva
class Reserva(models.Model):
    habitacion = models.ForeignKey(Habitacion, on_delete=models.CASCADE)
    usuario = models.ForeignKey(User, on_delete=models.CASCADE)
    fecha_inicio = models.DateField()
    fecha_fin = models.DateField()
    estado_pago = models.CharField(max_length=20, default="pendiente")

    def __str__(self):
        return f"Reserva {self.id} - {self.usuario.username}"