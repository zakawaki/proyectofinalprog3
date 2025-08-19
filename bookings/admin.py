from django.contrib import admin
from .models import Reservation

@admin.register(Reservation)
class ReservationAdmin(admin.ModelAdmin):
    list_display = ('id','user','room','check_in','check_out','status','created_at')
    list_filter = ('status','check_in','check_out')
    search_fields = ('user__username','room__number')
