from django.contrib.auth.decorators import login_required
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.db.models import Q
from django.http import HttpResponse
from reportlab.pdfgen import canvas

from .models import Reservation
from .forms import ReservationForm
from hotel.models import Room
from django.urls import reverse_lazy
from django.views.generic import UpdateView
from .models import Reservation   # si usas el modelo con Room


# Listar reservas del usuario logueado
@login_required
def my_reservations(request):
    reservations = Reservation.objects.filter(user=request.user)
    return render(request, 'bookings/my_reservations.html', {'reservations': reservations})


# Crear reserva con validación de disponibilidad
@login_required
def create_reservation(request):
    if request.method == 'POST':
        form = ReservationForm(request.POST)
        if form.is_valid():
            room = form.cleaned_data['room']
            ci = form.cleaned_data['check_in']
            co = form.cleaned_data['check_out']

            overlaps = Reservation.objects.filter(
                room=room, status='CONFIRMADA'
            ).filter(Q(check_in__lt=co) & Q(check_out__gt=ci)).exists()

            if overlaps:
                messages.error(request, "La habitación no está disponible en ese rango de fechas.")
            else:
                res = form.save(commit=False)
                res.user = request.user
                res.save()
                messages.success(request, "¡Reserva creada con éxito!")
                return redirect('bookings:my_reservations')
    else:
        form = ReservationForm()

    rooms = Room.objects.filter(active=True)
    return render(request, 'bookings/create_reservation.html', {'form': form, 'rooms': rooms})


# Cancelar reserva
@login_required
def cancel_reservation(request, pk):
    res = get_object_or_404(Reservation, pk=pk, user=request.user)
    res.status = 'CANCELADA'
    res.save()
    messages.info(request, "Reserva cancelada.")
    return redirect('bookings:my_reservations')


# Editar reserva
@login_required
def edit_reservation(request, pk):
    reserva = get_object_or_404(Reservation, pk=pk, user=request.user)
    if request.method == "POST":
        form = ReservationForm(request.POST, instance=reserva)
        if form.is_valid():
            form.save()
            return redirect('bookings:my_reservations')
    else:
        form = ReservationForm(instance=reserva)
    return render(request, 'bookings/edit_reservation.html', {'form': form})


# Generar comprobante PDF
@login_required
def generar_pdf(request, pk):
    reserva = get_object_or_404(Reservation, pk=pk, user=request.user)

    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = f'attachment; filename="reserva_{reserva.id}.pdf"'

    p = canvas.Canvas(response)
    p.setFont("Helvetica", 12)
    p.drawString(100, 800, "Comprobante de Reserva - SmartBooking")
    p.drawString(100, 770, f"Reserva ID: {reserva.id}")
    p.drawString(100, 750, f"Cliente: {reserva.user.username}")
    p.drawString(100, 730, f"Habitación: {reserva.room.numero}")  # ajusta si tu modelo Room tiene otro campo
    p.drawString(100, 710, f"Check-in: {reserva.check_in}")
    p.drawString(100, 690, f"Check-out: {reserva.check_out}")
    p.drawString(100, 670, f"Estado: {reserva.status}")

    p.showPage()
    p.save()
    return response


# Simulación de pagos
@login_required
def pago_paypal(request, pk):
    reserva = get_object_or_404(Reservation, pk=pk, user=request.user)
    reserva.status = "PAGADO (PayPal)"
    reserva.save()
    return redirect('bookings:my_reservations')

@login_required
def pago_stripe(request, pk):
    reserva = get_object_or_404(Reservation, pk=pk, user=request.user)
    reserva.status = "PAGADO (Stripe)"
    reserva.save()
    return redirect('bookings:my_reservations')



class ReservationUpdateView(UpdateView):
    model = Reservation
    fields = ['room', 'check_in', 'check_out', 'guests', 'status']
    template_name = 'bookings/reservation_form.html'
    success_url = reverse_lazy('bookings:my_reservations')


