from django.contrib import admin
from .models import Invoice

@admin.register(Invoice)
class InvoiceAdmin(admin.ModelAdmin):
    list_display = ('number','reservation','amount','paid','created_at')
    list_filter = ('paid',)
    search_fields = ('number','reservation__id')
