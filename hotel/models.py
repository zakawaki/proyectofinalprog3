from django.db import models

class Room(models.Model):
    ROOM_TYPES = [
        ('STD', 'Estándar'),
        ('DLX', 'Deluxe'),
        ('STE', 'Suite'),
    ]
    number = models.CharField(max_length=10, unique=True)
    room_type = models.CharField(max_length=3, choices=ROOM_TYPES)
    price_per_night = models.DecimalField(max_digits=10, decimal_places=2)
    capacity = models.PositiveIntegerField(default=2)  # 👈 NUEVO
    description = models.TextField(blank=True)
    active = models.BooleanField(default=True)

    def __str__(self):
        return f"Habitación {self.number} ({self.get_room_type_display()})"
