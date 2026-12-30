#!/usr/bin/env bash
# =============================================================================
#  Painel 5.0 - gerar / renovar o certificado HTTPS
#
#  Uso:
#     sudo bash https.sh                          (pergunta dominio e e-mail)
#     sudo bash https.sh painel.exemplo.com eu@exemplo.com
#     sudo bash https.sh --self-signed painel.exemplo.com
#     sudo bash https.sh --status
#
#  O que faz:
#     - Let's Encrypt (certbot --apache) quando ha dominio + e-mail
#     - certificado self-signed em /etc/ssl/painel quando e IP, sem e-mail
#       ou quando o certbot falha
#     - grava o vhost 443 com redirect 80 -> 443 e recarrega o Apache
#     - testa https://<dominio>/login.php
# =============================================================================
set -euo pipefail

APP_DIR="${APP_DIR:-/var/www/html/painel}"
VHOST="/etc/apache2/sites-available/painel.conf"
SSL_DIR="/etc/ssl/painel"
DOMAIN="${1:-}"
EMAIL="${2:-}"
MODE="auto"

C_OK="\033[1;32m"; C_WARN="\033[1;33m"; C_ERR="\033[1;31m"; C_INF="\033[1;36m"; C_OFF="\033[0m"
log()  { echo -e "${C_INF}[*]${C_OFF} $*"; }
ok()   { echo -e "${C_OK}[OK]${C_OFF} $*"; }
warn() { echo -e "${C_WARN}[!]${C_OFF} $*"; }
die()  { echo -e "${C_ERR}[ERRO]${C_OFF} $*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "Execute como root:  sudo bash https.sh <dominio> <email>"

# ----------------------------- Opcoes ----------------------------------------
case "${1:-}" in
    --status)
        echo "--- certificados encontrados ---"
        if [ -d /etc/letsencrypt/live ]; then
            ls -1 /etc/letsencrypt/live 2>/dev/null || true
        fi
        if [ -f "$SSL_DIR/painel.crt" ]; then
            echo "self-signed: $SSL_DIR/painel.crt"
            openssl x509 -in "$SSL_DIR/painel.crt" -noout -subject -enddate 2>/dev/null || true
        fi
        echo "--- vhost ---"
        [ -f "$VHOST" ] && grep -E "ServerName|SSLCertificateFile" "$VHOST" || echo "(sem vhost painel.conf)"
        echo "--- certbot ---"
        command -v certbot >/dev/null 2>&1 && certbot certificates 2>/dev/null || echo "(certbot nao instalado)"
        exit 0
        ;;
    --self-signed)
        MODE="self"
        DOMAIN="${2:-}"
        EMAIL=""
        ;;
esac

# ----------------------------- Perguntas -------------------------------------
if [ -z "$DOMAIN" ]; then
    read -r -p "Dominio do painel (ex: painel.exemplo.com) ou IP: " DOMAIN
fi
[ -n "$DOMAIN" ] || die "Dominio obrigatorio."

IS_IP=0
if [[ "$DOMAIN" =~ ^[0-9]{1,3}(\.[0-9]{1,3}){3}$ ]]; then
    IS_IP=1
fi

if [ "$MODE" = "auto" ] && [ "$IS_IP" -eq 0 ] && [ -z "$EMAIL" ]; then
    read -r -p "E-mail para o certificado Let's Encrypt: " EMAIL
fi

# ----------------------------- Dependencias ----------------------------------
if ! command -v certbot >/dev/null 2>&1; then
    log "Instalando certbot..."
    apt-get update -qq >/dev/null 2>&1 || true
    DEBIAN_FRONTEND=noninteractive apt-get install -y -qq certbot python3-certbot-apache >/dev/null 2>&1 \
        || warn "Nao consegui instalar o certbot (vou usar self-signed)."
fi
a2enmod ssl rewrite headers >/dev/null 2>&1 || true

# ----------------------------- Let's Encrypt ---------------------------------
HTTPS_OK=0
if [ "$MODE" = "auto" ] && [ "$IS_IP" -eq 0 ] && [ -n "$EMAIL" ] && command -v certbot >/dev/null 2>&1; then
    log "Pedindo certificado Let's Encrypt para $DOMAIN..."
    if certbot --apache --non-interactive --agree-tos -m "$EMAIL" -d "$DOMAIN" --redirect >/tmp/certbot.log 2>&1; then
        HTTPS_OK=1
        ok "Certificado Let's Encrypt emitido para $DOMAIN."
        ok "Renovacao automatica: systemctl list-timers | grep certbot"
    else
        warn "Certbot falhou (veja /tmp/certbot.log). Usando self-signed."
    fi
elif [ "$IS_IP" -eq 1 ]; then
    warn "Dominio e um IP: Let's Encrypt nao emite certificado para IP. Usando self-signed."
elif [ "$MODE" = "self" ]; then
    log "Modo self-signed solicitado."
elif [ -z "$EMAIL" ]; then
    warn "Sem e-mail: usando certificado self-signed."
fi

# ----------------------------- Self-signed -----------------------------------
if [ "$HTTPS_OK" -eq 0 ]; then
    mkdir -p "$SSL_DIR"
    openssl req -x509 -nodes -newkey rsa:2048 -days 3650 \
        -keyout "$SSL_DIR/painel.key" -out "$SSL_DIR/painel.crt" \
        -subj "/C=BR/ST=SP/L=Sao Paulo/O=CSPainel/CN=${DOMAIN}" >/dev/null 2>&1
    chmod 600 "$SSL_DIR/painel.key"
    chmod 644 "$SSL_DIR/painel.crt"

    cat > "$VHOST" <<EOF
<VirtualHost *:80>
    ServerName ${DOMAIN}
    RewriteEngine On
    RewriteRule ^ https://%{HTTP_HOST}%{REQUEST_URI} [R=301,L]
    ErrorLog  \${APACHE_LOG_DIR}/painel-error.log
    CustomLog \${APACHE_LOG_DIR}/painel-access.log combined
</VirtualHost>

<VirtualHost *:443>
    ServerName ${DOMAIN}
    DocumentRoot ${APP_DIR}

    SSLEngine on
    SSLCertificateFile    ${SSL_DIR}/painel.crt
    SSLCertificateKeyFile ${SSL_DIR}/painel.key

    <Directory ${APP_DIR}>
        Options -Indexes +FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>

    DirectoryIndex index.php index.html
    ErrorLog  \${APACHE_LOG_DIR}/painel-ssl-error.log
    CustomLog \${APACHE_LOG_DIR}/painel-ssl-access.log combined
</VirtualHost>
EOF
    a2ensite painel >/dev/null 2>&1 || true
    apache2ctl configtest >/dev/null 2>&1 || die "Configuracao HTTPS invalida (apache2ctl configtest)."
    systemctl reload apache2 2>/dev/null || service apache2 reload
    ok "HTTPS com certificado self-signed ativo em $SSL_DIR."
fi

# ----------------------------- Teste -----------------------------------------
CODE="$(curl -sk -o /dev/null -w '%{http_code}' "https://127.0.0.1/login.php" -H "Host: ${DOMAIN}" || echo 000)"
if [ "$CODE" = "200" ]; then
    ok "https://${DOMAIN}/login.php respondeu 200."
else
    warn "login.php respondeu $CODE. Veja: tail -50 /var/log/apache2/painel-ssl-error.log"
fi

echo
echo "  URL ....: https://${DOMAIN}/login.php"
if [ "$HTTPS_OK" -eq 1 ]; then
    echo "  Cert ....: Let's Encrypt (renovacao automatica)"
else
    echo "  Cert ....: self-signed ($SSL_DIR/painel.crt)"
    echo "  Para um certificado valido, aponte o DNS para este servidor e rode:"
    echo "     sudo bash https.sh ${DOMAIN} seu@email.com"
fi
