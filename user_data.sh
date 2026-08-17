#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y nginx

cat > /usr/share/nginx/html/index.html <<'EOF'
<!doctype html>
<html lang="en">
  <head><meta charset="utf-8"><title>Nginx is ready</title></head>
  <body><h1>Nginx is ready</h1><p>Deploy your application files to /usr/share/nginx/html.</p></body>
</html>
EOF

systemctl enable --now nginx
