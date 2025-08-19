from django.db.models.signals import post_save
from django.dispatch import receiver
from decimal import Decimal
from bookings.models import Reservation
from .models import Invoice

def generate_invoice_number(invoice_id: int) -> str:
    return f"INV-{invoice_id:06d}"

@receiver(post_save, sender=Reservation)
def create_invoice_on_reservation(sender, instance: Reservation, created, **kwargs):
    if not created:
        return
    # Evita duplicados
    if hasattr(instance, 'invoice'):
        return
    nights = instance.nights
    price = instance.room.price_per_night
    amount = (Decimal(nights) * price) if nights > 0 else price

    invoice = Invoice.objects.create(
        reservation=instance,
        number="TEMP",  # será actualizado abajo
        amount=amount,
        paid=False
    )
    invoice.number = generate_invoice_number(invoice.id)
    invoice.save(update_fields=['number'])
