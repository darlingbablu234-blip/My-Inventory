#!/bin/bash
set -e

# Run migrations
python manage.py migrate

# Collect static files
python manage.py collectstatic --noinput

# Start Gunicorn server
gunicorn myinventory.wsgi:application --bind 0.0.0.0:8000 --workers 4
