from django import forms
from .models import Reservation
from django.utils import timezone

class ReservationForm(forms.ModelForm):
    class Meta:
        model = Reservation
        fields = ['room', 'check_in', 'check_out', 'guests']
        widgets = {
            'check_in': forms.DateInput(attrs={'type': 'date'}),
            'check_out': forms.DateInput(attrs={'type': 'date'}),
        }

    def clean(self):
        cleaned = super().clean()
        ci = cleaned.get('check_in')
        co = cleaned.get('check_out')
        today = timezone.now().date()

        # Validación de fecha de entrada
        if ci:
            if ci < today:
                self.add_error('check_in', "La fecha de entrada no puede ser en el pasado.")

        # Validación de fecha de salida
        if ci and co:
            if co <= ci:
                self.add_error('check_out', "La fecha de salida debe ser mayor que la de entrada.")

        return cleaned
