# SmartBooking (Sistema de Reservas Hoteleras)
Stack: Python 3.11+, Django 5, MySQL, HTML + CSS (Bootstrap).

## Configuración rápida (local)
1) Crea la BD MySQL (p.ej. `smartbooking`).
2) Copia `.env.example` a `.env` y ajusta credenciales.
3) Crea venv e instala:
   python -m venv .venv
   .venv\Scripts\activate    # Windows (o source .venv/bin/activate en Linux/Mac)
   pip install -r requirements.txt
4) Migraciones y run:
   python manage.py migrate
   python manage.py createsuperuser
   python manage.py runserver
5) Datos demo (opcional):
   python manage.py seed_demo

## Apps
- hotel (habitaciones)
- bookings (reservas)
- billing (facturas)
- core (home)

## Pruebas
pytest (unitarias) y ejemplo Selenium (requiere WebDriver).
