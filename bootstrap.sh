/opt/venv/bin/pip install django gunicorn psycopg2-binary redis

cat >> /opt/mysite/mysite/settings.py <<EOF
DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.postgresql",
        "NAME": "djangodb",
        "USER": "django",
        "PASSWORD": "${db_password}",
        "HOST": "${db_host}",
        "PORT": "5432",
    }
}
CACHES = {
    "default": {
        "BACKEND": "django.core.cache.backends.redis.RedisCache",
        "LOCATION": "redis://${redis_host}:6379",
    }
}
EOF

/opt/venv/bin/python /opt/mysite/manage.py migrate