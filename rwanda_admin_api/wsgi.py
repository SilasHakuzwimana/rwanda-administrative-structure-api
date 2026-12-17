"""
WSGI config for rwanda_admin_api project.

It exposes the WSGI callable as a module-level variable named ``application``.

For more information on this file, see
https://docs.djangoproject.com/en/5.1/howto/deployment/wsgi/
"""

import os

from django.core.wsgi import get_wsgi_application

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'rwanda_admin_api.settings')

def warm_cache():
    """Warm cache on application startup"""
    try:
        # Imported here: models are only available once Django is set up
        from location.models import Country, Province, District, Sector, Cell, Village

        # Run queries to warm cache
        list(Country.objects.all())
        list(Province.objects.all())
        list(District.objects.all())
        list(Sector.objects.all())
        list(Cell.objects.all())
        list(Village.objects.all()[:1000])
        print("✅ Cache warmed on startup")
    except Exception as e:
        print(f"⚠️ Cache warm failed: {e}")

application = get_wsgi_application()
warm_cache()
