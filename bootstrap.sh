#!/bin/bash
set -euxo pipefail

apt-get update && apt-get install -y python3-venv nginx git

cd /opt
python3 -m venv venv
/opt/venv/bin/pip install django gunicorn
/opt/venv/bin/django-admin startproject mysite /opt/mysite

# Bind to the instance so ALLOWED_HOSTS doesn't reject it
sed -i "s/ALLOWED_HOSTS = \[\]/ALLOWED_HOSTS = ['*']/" /opt/mysite/mysite/settings.py

cat > /etc/systemd/system/django.service <<'EOF'
[Unit]
Description=Django via gunicorn
After=network.target

[Service]
WorkingDirectory=/opt/mysite
ExecStart=/opt/venv/bin/gunicorn --bind 127.0.0.1:8000 mysite.wsgi:application
Restart=always

[Install]
WantedBy=multi-user.target
EOF

cat > /etc/nginx/sites-available/default <<'EOF'
server {
    listen 80;
    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
EOF

systemctl daemon-reload
systemctl enable --now django
systemctl restart nginx