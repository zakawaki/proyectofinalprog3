from django.core.management.base import BaseCommand
from django.contrib.auth.models import User
from hotel.models import Room
from bookings.models import Reservation
from datetime import date, timedelta
from decimal import Decimal

class Command(BaseCommand):
    help = "Crea datos demo (usuario, habitaciones, reserva)"

    def handle(self, *args, **kwargs):
        if not User.objects.filter(username='demo').exists():
            User.objects.create_user('demo', password='demo1234')
            self.stdout.write(self.style.SUCCESS("Usuario demo/demo1234 creado."))

        if Room.objects.count() == 0:
            Room.objects.create(number='101', room_type='STD', price_per_night=Decimal('50.00'), capacity=2, description='Cama Queen.')
            Room.objects.create(number='102', room_type='DLX', price_per_night=Decimal('80.00'), capacity=3, description='Cama King, vista.')
            Room.objects.create(number='201', room_type='STE', price_per_night=Decimal('120.00'), capacity=4, description='Suite familiar.')
            self.stdout.write(self.style.SUCCESS("Habitaciones demo creadas."))

        user = User.objects.get(username='demo')
        room = Room.objects.first()
        if not Reservation.objects.filter(user=user).exists():
            Reservation.objects.create(
                user=user, room=room,
                check_in=date.today()+timedelta(days=3),
                check_out=date.today()+timedelta(days=6),
                guests=2
            )
            self.stdout.write(self.style.SUCCESS("Reserva demo creada."))
