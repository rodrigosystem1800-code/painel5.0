#!/usr/bin/env bash
# =============================================================================
#  Painel 5.0 (tema 3D / Dark Glass) - instalador automatico para Ubuntu
#  Apache + PHP 8 + MariaDB
#
#  Uso:
#     sudo bash install.sh
#
#  O script baixa o pacote (painel5.0-tema3d.zip) e o banco de dados
#  (painel28_completo.sql) sozinho, descompacta em /var/www/html/painel,
#  cria as 3 bases, importa o dump, configura o Apache e agenda o backup.
#
#  HTTPS: nao e feito aqui. Depois da instalacao rode:
#     sudo bash https.sh seu.dominio.com seu@email.com
# =============================================================================
set -euo pipefail

# ----------------------------- Configuracao ----------------------------------
DB_NAME_GERAL="painel_geral"
DB_NAME_USER="painel_user"
DB_NAME_ACESSOS="painel_acessos"
DB_USER="painel"
DB_PASS="${DB_PASS:-}"
APP_DIR="/var/www/html/painel"
GH_BASE="https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main"
ZIP_URL="${GH_BASE}/painel5.0-tema3d.zip"
SQL_URL="${GH_BASE}/banco/painel28_completo.sql"
ADMIN_USER="admin"
ADMIN_PASS="admin123"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SQL_FILE="$SCRIPT_DIR/painel28_completo.sql"
ZIP_FILE="$SCRIPT_DIR/painel5.0-tema3d.zip"
# o zip costuma estar na pasta de cima (banco/../painel5.0-tema3d.zip)
if [ ! -f "$ZIP_FILE" ] && [ -f "$SCRIPT_DIR/../painel5.0-tema3d.zip" ]; then
    ZIP_FILE="$SCRIPT_DIR/../painel5.0-tema3d.zip"
fi

# ----------------------------- Cores / log -----------------------------------
C_OK="\033[1;32m"; C_WARN="\033[1;33m"; C_ERR="\033[1;31m"; C_INF="\033[1;36m"; C_OFF="\033[0m"
log()  { echo -e "${C_INF}[*]${C_OFF} $*"; }
ok()   { echo -e "${C_OK}[OK]${C_OFF} $*"; }
warn() { echo -e "${C_WARN}[!]${C_OFF} $*"; }
die()  { echo -e "${C_ERR}[ERRO]${C_OFF} $*" >&2; exit 1; }

# ----------------------------- Verificacoes ----------------------------------
[ "$(id -u)" -eq 0 ] || die "Execute como root:  sudo bash install.sh"

if [ -r /etc/os-release ]; then
    . /etc/os-release
    case "${ID:-}" in
        ubuntu|debian) : ;;
        *) warn "Distribuicao '${ID:-desconhecida}' nao testada. Continuando mesmo assim." ;;
    esac
else
    warn "Nao consegui ler /etc/os-release. Continuando."
fi

if [ -z "$DB_PASS" ]; then
    # apenas letras e numeros: evita problemas de escape no PHP e no SQL
    DB_PASS="$(openssl rand -base64 32 | tr -dc 'A-Za-z0-9' | cut -c1-20)"
    log "Senha do banco gerada automaticamente."
fi

echo
log "Pasta do app ..: $APP_DIR"
log "Banco .........: $DB_NAME_GERAL / $DB_NAME_USER / $DB_NAME_ACESSOS"
log "Usuario MySQL .: $DB_USER"
echo

# ----------------------------- 1. Pacotes ------------------------------------
log "1/8  Atualizando lista de pacotes..."
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq

log "2/8  Instalando Apache, PHP 8 e MariaDB..."
apt-get install -y -qq \
    apache2 \
    mariadb-server \
    php \
    libapache2-mod-php \
    php-mysql \
    php-curl \
    php-mbstring \
    php-xml \
    php-gd \
    php-zip \
    php-intl \
    unzip \
    curl \
    ca-certificates \
    openssl >/dev/null

PHP_VER="$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')"
ok "PHP $PHP_VER instalado."

# ----------------------------- 2. Servicos -----------------------------------
log "3/8  Ativando servicos..."
systemctl enable --now mariadb >/dev/null 2>&1 || service mariadb start
systemctl enable --now apache2 >/dev/null 2>&1 || service apache2 start

for i in $(seq 1 30); do
    if mysqladmin ping >/dev/null 2>&1; then break; fi
    sleep 1
done
mysqladmin ping >/dev/null 2>&1 || die "MariaDB nao respondeu."
ok "MariaDB e Apache ativos."

# ----------------------------- 3. Download + unzip ---------------------------
log "4/8  Baixando e descompactando o painel..."
if [ ! -f "$ZIP_FILE" ]; then
    log "  Baixando o pacote do painel..."
    curl -fsSL -o /tmp/painel5.0-tema3d.zip "$ZIP_URL" || die "Falha ao baixar o pacote ($ZIP_URL)."
    ZIP_FILE="/tmp/painel5.0-tema3d.zip"
fi
ok "Pacote: $ZIP_FILE ($(du -h "$ZIP_FILE" | cut -f1))"

if [ ! -f "$SQL_FILE" ]; then
    log "  Baixando o banco de dados..."
    curl -fsSL -o /tmp/painel28_completo.sql "$SQL_URL" || die "Falha ao baixar o banco ($SQL_URL)."
    SQL_FILE="/tmp/painel28_completo.sql"
fi
ok "Banco: $SQL_FILE"

rm -rf /var/www/html/painel
mkdir -p /var/www/html
unzip -q -o "$ZIP_FILE" -d /var/www/html
[ -d "$APP_DIR" ] || die "O pacote nao criou $APP_DIR (estrutura inesperada)."
ok "Ficheiros em $APP_DIR"

# ----------------------------- 4. Banco --------------------------------------
log "5/8  Criando banco, usuario e importando o dump..."
mysql -uroot <<SQL
CREATE DATABASE IF NOT EXISTS \`${DB_NAME_GERAL}\`   CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE DATABASE IF NOT EXISTS \`${DB_NAME_USER}\`    CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE DATABASE IF NOT EXISTS \`${DB_NAME_ACESSOS}\` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
ALTER USER '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON \`${DB_NAME_GERAL}\`.*   TO '${DB_USER}'@'localhost';
GRANT ALL PRIVILEGES ON \`${DB_NAME_USER}\`.*    TO '${DB_USER}'@'localhost';
GRANT ALL PRIVILEGES ON \`${DB_NAME_ACESSOS}\`.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
SQL

mysql -uroot < "$SQL_FILE" || die "Falha ao importar $SQL_FILE"
TABLES=$(mysql -uroot -N -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema IN ('${DB_NAME_GERAL}','${DB_NAME_USER}','${DB_NAME_ACESSOS}');")
ok "Banco importado: $TABLES tabelas."

# Colunas que faltam no dump (somente ADD COLUMN IF NOT EXISTS, nao apaga dados)
for SQL_FIX in "$SCRIPT_DIR/fix_colunas_v29.sql" "$SCRIPT_DIR/fix_colunas_v31.sql" "$SCRIPT_DIR/fix_colunas_v33.sql"; do
    if [ -f "$SQL_FIX" ]; then
        mysql -uroot < "$SQL_FIX" 2>/dev/null && ok "Colunas conferidas: $(basename "$SQL_FIX")" \
            || warn "Nao consegui aplicar $(basename "$SQL_FIX")"
    fi
done

# ----------------------------- 5. Config do painel ---------------------------
log "6/8  Ajustando DadosServidor.php..."
CFG="$APP_DIR/DadosServidor.php"
[ -f "$CFG" ] || die "DadosServidor.php nao encontrado em $APP_DIR"

# O ficheiro e ISO-8859 com CRLF: substitui apenas as linhas de credenciais,
# mantendo o resto do ficheiro intacto.
cp -a "$CFG" "$CFG.bak"
sed -i "s|^\(\$_MDouglas\['servidor'\] = '\).*';|\1localhost';|" "$CFG"
sed -i "s|^\(\$_MDouglas\['usuario'\] = '\).*';|\1${DB_USER}';|" "$CFG"
sed -i "s|^\(\$_MDouglas\['senha'\] = '\).*';|\1${DB_PASS}';|" "$CFG"
sed -i "s|^\(\$_MDouglas\['painel_geral'\] = '\).*';|\1${DB_NAME_GERAL}';|" "$CFG"
sed -i "s|^\(\$_MDouglas\['painel_user'\] = '\).*';|\1${DB_NAME_USER}';|" "$CFG"
sed -i "s|^\(\$_MDouglas\['painel_acessos'\] = '\).*';|\1${DB_NAME_ACESSOS}';|" "$CFG"

grep -q "'${DB_PASS}'" "$CFG" || die "Nao consegui gravar a senha em DadosServidor.php"
ok "Credenciais gravadas."

# ----------------------------- 6. PHP / Apache -------------------------------
log "7/8  Configurando PHP e Apache..."
PHP_INI="/etc/php/${PHP_VER}/apache2/php.ini"
if [ -f "$PHP_INI" ]; then
    sed -i 's/^short_open_tag = .*/short_open_tag = On/' "$PHP_INI"
    sed -i 's/^upload_max_filesize = .*/upload_max_filesize = 64M/' "$PHP_INI"
    sed -i 's/^post_max_size = .*/post_max_size = 64M/' "$PHP_INI"
    sed -i 's/^max_execution_time = .*/max_execution_time = 300/' "$PHP_INI"
    sed -i 's/^memory_limit = .*/memory_limit = 256M/' "$PHP_INI"
    sed -i 's/^;*date.timezone = .*/date.timezone = America\/Sao_Paulo/' "$PHP_INI"
fi

a2enmod rewrite headers >/dev/null 2>&1 || true
a2dissite 000-default >/dev/null 2>&1 || true

VHOST="/etc/apache2/sites-available/painel.conf"
cat > "$VHOST" <<EOF
<VirtualHost *:80>
    DocumentRoot ${APP_DIR}

    <Directory ${APP_DIR}>
        Options -Indexes +FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>

    DirectoryIndex index.php index.html
    ErrorLog  \${APACHE_LOG_DIR}/painel-error.log
    CustomLog \${APACHE_LOG_DIR}/painel-access.log combined
</VirtualHost>
EOF

a2ensite painel >/dev/null 2>&1
apache2ctl configtest >/dev/null 2>&1 || die "Configuracao do Apache invalida."
systemctl reload apache2 || service apache2 reload

chown -R www-data:www-data "$APP_DIR"
find "$APP_DIR" -type d -exec chmod 755 {} \;
find "$APP_DIR" -type f -exec chmod 644 {} \;
ok "Apache configurado (DocumentRoot $APP_DIR)."

# ----------------------------- 7. Teste --------------------------------------
log "8/8  Testando o painel e agendando o backup..."
HTTP_CODE="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1/login.php" || echo 000)"
if [ "$HTTP_CODE" = "200" ]; then
    ok "login.php respondeu 200."
else
    warn "login.php respondeu $HTTP_CODE. Verifique: tail -50 /var/log/apache2/painel-error.log"
fi

BACKUP_SCRIPT="$SCRIPT_DIR/backup.sh"
if [ -f "$BACKUP_SCRIPT" ]; then
    chmod +x "$BACKUP_SCRIPT" 2>/dev/null || true
    if APP_DIR="$APP_DIR" bash "$BACKUP_SCRIPT" --install-cron; then
        ok "Backup automatico agendado (diario as 03:00, retencao 14 dias)."
        BACKUP_CRON_OK=1
    else
        warn "Nao consegui agendar o backup automatico. Rode depois: sudo bash $BACKUP_SCRIPT --install-cron"
        BACKUP_CRON_OK=0
    fi
else
    warn "backup.sh nao encontrado em $SCRIPT_DIR - backup automatico nao agendado."
    BACKUP_CRON_OK=0
fi

# ----------------------------- 7b. Cron do XML -------------------------------
# O XML (xml.php) so lista usuarios marcados com xml='S'. Quem marca e o
# EnviarVerificarXmL.php, chamado pelo crontab.php. Sem este cron o XML nunca
# e atualizado.
if [ -d /etc/cron.d ]; then
    # Descobre a URL certa do painel (DocumentRoot = APP_DIR -> raiz, ou /painel/)
    WEB_PATH=""
    for CAND in "" "painel/"; do
        CODE="$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 "http://127.0.0.1/${CAND}crontab.php" || echo 000)"
        if [ "${CODE}" = "200" ]; then WEB_PATH="${CAND}"; break; fi
    done
    if [ -z "${WEB_PATH}" ]; then
        WEB_PATH="${APP_DIR#/var/www/html}"
        WEB_PATH="${WEB_PATH#/}"
        [ -n "${WEB_PATH}" ] && WEB_PATH="${WEB_PATH}/"
    fi
    cat > /etc/cron.d/painel28-xml <<EOF
# Painel 5.0 - atualizacao do XML (gerado pelo install.sh)
SHELL=/bin/sh
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
* * * * * www-data curl -s --max-time 60 "http://127.0.0.1/${WEB_PATH}crontab.php" >/dev/null 2>&1
EOF
    chmod 644 /etc/cron.d/painel28-xml
    ok "Cron do XML agendado (crontab.php a cada minuto)."
else
    warn "/etc/cron.d nao encontrado - agende manualmente o crontab.php."
fi

# ----------------------------- Resumo ----------------------------------------
SERVER_IP="$(hostname -I 2>/dev/null | awk '{print $1}')"
[ -n "$SERVER_IP" ] || SERVER_IP="SEU-IP"

echo
echo "============================================================================="
echo -e "${C_OK}  INSTALACAO CONCLUIDA${C_OFF}"
echo "============================================================================="
echo "  URL ............: http://${SERVER_IP}/login.php"
echo "  Pasta ..........: ${APP_DIR}"
echo "  Usuario admin ..: ${ADMIN_USER}"
echo "  Senha admin ....: ${ADMIN_PASS}"
echo
echo "  Banco de dados .: ${DB_NAME_GERAL} / ${DB_NAME_USER} / ${DB_NAME_ACESSOS}"
echo "  Usuario MySQL ..: ${DB_USER}"
echo "  Senha MySQL ....: ${DB_PASS}"
echo "  (guardada em ${APP_DIR}/DadosServidor.php)"
echo
echo "  HTTPS ..........: NAO configurado (o painel esta em http://)"
echo "                    Para ativar o HTTPS com um dominio, rode:"
echo "                    sudo bash ${SCRIPT_DIR}/https.sh seu.dominio.com seu@email.com"
if [ "${BACKUP_CRON_OK:-0}" -eq 1 ]; then
    echo "  Backup .........: diario as 03:00 -> /var/backups/painel28 (retencao 14 dias)"
    echo "                    cron em /etc/cron.d/painel28-backup"
else
    echo "  Backup .........: NAO agendado - rode: sudo bash ${SCRIPT_DIR}/backup.sh --install-cron"
fi
echo
echo "  IMPORTANTE: troque a senha do admin no primeiro acesso."
echo "============================================================================="
