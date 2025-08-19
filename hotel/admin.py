from django.contrib import admin
from .models import Room

@admin.register(Room)
class RoomAdmin(admin.ModelAdmin):
    list_display = ('number', 'room_type', 'price_per_night', 'active')
    list_filter = ('room_type', 'active')
    search_fields = ('number',)
