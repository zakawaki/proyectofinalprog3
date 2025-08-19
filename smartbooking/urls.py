from django.contrib import admin
from django.urls import path, include
from django.views.generic import RedirectView


from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('accounts/', include('django.contrib.auth.urls')),   # login/logout/password
    path('accounts/', include('accounts.urls')),              # register/profile
    path('', include(('core.urls', 'core'), namespace='core')),  
    path('hotel/', include('hotel.urls')),
    path('bookings/', include('bookings.urls')),
    path('billing/', include(('billing.urls','billing'), namespace='billing')),
    path("", include("bookings.urls")),

]
