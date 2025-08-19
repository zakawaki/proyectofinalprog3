from django.contrib.auth.decorators import login_required
from django.shortcuts import render, get_object_or_404, redirect
from django.contrib import messages
from .models import Invoice

@login_required
def invoice_list(request):
    invoices = Invoice.objects.filter(reservation__user=request.user)
    return render(request, 'billing/invoice_list.html', {'invoices': invoices})

@login_required
def invoice_detail(request, pk):
    invoice = get_object_or_404(Invoice, pk=pk, reservation__user=request.user)
    return render(request, 'billing/invoice_detail.html', {'invoice': invoice})

@login_required
def mark_paid(request, pk):
    invoice = get_object_or_404(Invoice, pk=pk, reservation__user=request.user)
    invoice.paid = True
    invoice.save()
    messages.success(request, "Factura marcada como pagada.")
    return redirect('billing:invoice_detail', pk=pk)

@login_required
def nueva_reserva(request):
    ...
    
    


def factura_pdf(request, invoice_id):
    invoice = get_object_or_404(Invoice, id=invoice_id)

    # 👇 Aquí por ahora devolvemos un PDF vacío como prueba
    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = f'attachment; filename="factura_{invoice.id}.pdf"'

    # Solo un PDF básico en binario (puedes luego meter reportlab o xhtml2pdf)
    response.write(b'%PDF-1.4\n1 0 obj<<>>endobj\ntrailer<<>>\n%%EOF')
    return response