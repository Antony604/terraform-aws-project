#!/bin/bash
dnf update -y
dnf install -y nginx
systemctl enable nginx
systemctl start nginx

cat > /usr/share/nginx/html/index.html <<'HTMLEOF'
<!DOCTYPE html>
<html>
<head>
  <title>Project-03</title>
</head>
<body style="font-family:sans-serif;text-align:center;margin-top:80px">
  <h1>Deployed with Terraform and GitHub Actions</h1>
  <p>Infrastructure as Code, automated end to end.</p>
</body>
</html>
HTMLEOF
