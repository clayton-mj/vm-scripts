#!/bin/bash

echo "======================================="
echo "   AUDITORIA DE SERVIÇOS WEB - VM"
echo "======================================="
echo ""

echo ">>> DATA:"
date
echo ""

echo ">>> IP DA MÁQUINA:"
hostname -I
echo ""

echo ">>> PORTAS ABERTAS:"
ss -tulnp
echo ""

echo ">>> SERVIÇOS ATIVOS:"
systemctl list-units --type=service --state=running
echo ""

echo ">>> PROCESSOS RELACIONADOS A WEB:"
ps aux | egrep -i 'nginx|apache|httpd|php|mysql|mariadb|postgres|docker|node|pm2' | grep -v grep
echo ""

echo ">>> NGINX INSTALADO?"
if command -v nginx >/dev/null 2>&1; then
    echo "NGINX instalado em: $(which nginx)"
    echo "Sites habilitados:"
    ls -lah /etc/nginx/sites-enabled/ 2>/dev/null
    echo ""
    echo "Diretório padrão:"
    grep root /etc/nginx/sites-enabled/* 2>/dev/null
else
    echo "NGINX não encontrado."
fi
echo ""

echo ">>> APACHE INSTALADO?"
if command -v apache2 >/dev/null 2>&1; then
    echo "Apache instalado em: $(which apache2)"
    ls -lah /etc/apache2/sites-enabled/ 2>/dev/null
else
    echo "Apache não encontrado."
fi
echo ""

echo ">>> PHP INSTALADO?"
php -v 2>/dev/null || echo "PHP não encontrado."
echo ""

echo ">>> MYSQL/MARIADB?"
systemctl status mysql 2>/dev/null | grep Active || echo "MySQL não ativo."
systemctl status mariadb 2>/dev/null | grep Active || echo "MariaDB não ativo."
echo ""

echo ">>> POSTGRESQL?"
systemctl status postgresql 2>/dev/null | grep Active || echo "PostgreSQL não ativo."
echo ""

echo ">>> DOCKER?"
if command -v docker >/dev/null 2>&1; then
    docker ps
else
    echo "Docker não instalado."
fi
echo ""

echo ">>> VERIFICANDO PROXY_PASS (NGINX):"
grep -R "proxy_pass" /etc/nginx/ 2>/dev/null
echo ""

echo ">>> CONTEÚDO /var/www:"
ls -lah /var/www 2>/dev/null
echo ""

echo ">>> CONTEÚDO /var/www/html:"
ls -lah /var/www/html 2>/dev/null
echo ""

echo "======================================="
echo "   FIM DA AUDITORIA"
echo "======================================="

