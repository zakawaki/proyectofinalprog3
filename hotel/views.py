from django.shortcuts import render, get_object_or_404
from .models import Room

def room_list(request):
    qs = Room.objects.filter(active=True).order_by('number')

    q = request.GET.get('q', '').strip()
    t = request.GET.get('type', '').strip()
    pmin = request.GET.get('min_price', '').strip()
    pmax = request.GET.get('max_price', '').strip()

    if q:
        qs = qs.filter(description__icontains=q)  # o number__icontains
    if t:
        qs = qs.filter(room_type=t)
    if pmin:
        try:
            qs = qs.filter(price_per_night__gte=float(pmin))
        except ValueError:
            pass
    if pmax:
        try:
            qs = qs.filter(price_per_night__lte=float(pmax))
        except ValueError:
            pass

    return render(request, 'hotel/room_list.html', {
        'rooms': qs,
        'filters': {'q': q, 'type': t, 'min_price': pmin, 'max_price': pmax}
    })

def room_detail(request, pk):
    room = get_object_or_404(Room, pk=pk, active=True)
    return render(request, 'hotel/room_detail.html', {'room': room})
