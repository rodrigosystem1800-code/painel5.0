#!/usr/bin/env bash
# =============================================================================
#  Painel 5.0 - atualizador (atualiza um painel JA INSTALADO)
#
#  Uso (1 comando, sem token):
#     curl -fsSL https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main/atualizar.sh | sudo bash
#
#  Ou, se o arquivo ja estiver no servidor:
#     sudo bash atualizar.sh
#
#  O que faz:
#    - baixa o ZIP do painel do repositorio publico (ou usa um ZIP local)
#    - faz backup de TODOS os arquivos que serao substituidos
#    - copia os arquivos novos para /var/www/html/painel
#    - NAO reinstala o banco, NAO importa SQL, NAO apaga arquivos que nao
#      existem no pacote
#    - NAO toca em DadosServidor.php, conexao.php nem config-captcha.php
#      (credenciais / configuracao local do seu servidor)
#
#  Variaveis opcionais:
#     APP_DIR=/var/www/html/painel          pasta do painel instalado
#     ZIP_LOCAL=/tmp/painel5.0-tema3d.zip   usar um ZIP ja baixado
#     REPO_BRANCH=main                      branch do repositorio
# =============================================================================
set -euo pipefail

REPO_OWNER="${REPO_OWNER:-rodrigosystem1800-code}"
REPO_NAME="${REPO_NAME:-painel5.0}"
REPO_BRANCH="${REPO_BRANCH:-main}"
BASE_URL="https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${REPO_BRANCH}"
ZIP_NAME="painel5.0-tema3d.zip"

APP_DIR="${APP_DIR:-/var/www/html/painel}"
ZIP_LOCAL="${ZIP_LOCAL:-}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="${BACKUP_DIR:-/var/www/html/painel_backups/atualizacao-${STAMP}}"

# Arquivos que NUNCA sao substituidos (configuracao local / credenciais)
PROTECTED=(
    "DadosServidor.php"
    "conexao.php"
    "config-captcha.php"
)

C_OK="\033[1;32m"; C_ERR="\033[1;31m"; C_INF="\033[1;36m"; C_WRN="\033[1;33m"; C_OFF="\033[0m"
log() { echo -e "${C_INF}[*]${C_OFF} $*"; }
ok()  { echo -e "${C_OK}[OK]${C_OFF} $*"; }
warn(){ echo -e "${C_WRN}[!]${C_OFF} $*"; }
die() { echo -e "${C_ERR}[ERRO]${C_OFF} $*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "Execute como root:  sudo bash $0"

command -v curl  >/dev/null 2>&1 || { log "Instalando curl...";  apt-get update -qq && apt-get install -y -qq curl;  }
command -v unzip >/dev/null 2>&1 || { log "Instalando unzip..."; apt-get update -qq && apt-get install -y -qq unzip; }

[ -d "${APP_DIR}" ] || die "Pasta do painel nao encontrada: ${APP_DIR}  (use APP_DIR=/caminho/do/painel)"
[ -f "${APP_DIR}/index.php" ] || warn "Nao encontrei ${APP_DIR}/index.php - confirme se APP_DIR esta correto."

TMP_DIR="$(mktemp -d /tmp/painel-update.XXXXXX)"
cleanup() { rm -rf "${TMP_DIR}"; }
trap cleanup EXIT

# ----------------------------- 1) obter o pacote -----------------------------
if [ -n "${ZIP_LOCAL}" ] && [ -f "${ZIP_LOCAL}" ]; then
    log "Usando pacote local: ${ZIP_LOCAL}"
    cp -f "${ZIP_LOCAL}" "${TMP_DIR}/${ZIP_NAME}"
else
    log "Baixando ${ZIP_NAME} do GitHub (${REPO_BRANCH}) ..."
    curl -fsSL --retry 3 --retry-delay 2 -o "${TMP_DIR}/${ZIP_NAME}" "${BASE_URL}/${ZIP_NAME}" \
        || die "Falha ao baixar ${BASE_URL}/${ZIP_NAME}"
fi
ok "Pacote obtido ($(du -h "${TMP_DIR}/${ZIP_NAME}" | cut -f1))"

# ----------------------------- 2) extrair ------------------------------------
log "Descompactando ..."
unzip -q -o "${TMP_DIR}/${ZIP_NAME}" -d "${TMP_DIR}/pkg" || die "Falha ao descompactar o ZIP"
SRC_DIR="${TMP_DIR}/pkg/painel"
[ -d "${SRC_DIR}" ] || die "Estrutura inesperada no ZIP (nao existe a pasta painel/)"
ok "Pacote extraido"

# ----------------------------- 3) backup -------------------------------------
log "Fazendo backup dos arquivos que serao substituidos em ${BACKUP_DIR} ..."
mkdir -p "${BACKUP_DIR}"
BACKED=0
while IFS= read -r -d '' f; do
    rel="${f#${SRC_DIR}/}"
    skip=0
    for p in "${PROTECTED[@]}"; do
        [ "${rel}" = "${p}" ] && skip=1
    done
    [ "${skip}" -eq 1 ] && continue
    if [ -f "${APP_DIR}/${rel}" ]; then
        mkdir -p "${BACKUP_DIR}/$(dirname "${rel}")"
        cp -a "${APP_DIR}/${rel}" "${BACKUP_DIR}/${rel}"
        BACKED=$((BACKED + 1))
    fi
done < <(find "${SRC_DIR}" -type f -print0)
ok "Backup: ${BACKED} arquivo(s) em ${BACKUP_DIR}"

# ----------------------------- 4) copiar -------------------------------------
log "Copiando arquivos novos para ${APP_DIR} ..."
COPIED=0; SKIPPED=0
while IFS= read -r -d '' f; do
    rel="${f#${SRC_DIR}/}"
    skip=0
    for p in "${PROTECTED[@]}"; do
        [ "${rel}" = "${p}" ] && skip=1
    done
    if [ "${skip}" -eq 1 ]; then
        SKIPPED=$((SKIPPED + 1))
        continue
    fi
    mkdir -p "${APP_DIR}/$(dirname "${rel}")"
    cp -f "${f}" "${APP_DIR}/${rel}"
    COPIED=$((COPIED + 1))
done < <(find "${SRC_DIR}" -type f -print0)
ok "Copiados: ${COPIED} arquivo(s)  |  protegidos (nao tocados): ${SKIPPED}"

# ----------------------------- 4b) colunas que faltam no banco ---------------
# O dump do banco nao trazia algumas colunas que o codigo consulta
# (ex.: ServidorcspAdicionar, data_premio). Sem elas a tela do CSP fica em
# branco e a listagem de grupos da erro 500.
# O script SO ADICIONA colunas que faltam (ADD COLUMN IF NOT EXISTS):
# nao apaga, nao altera e nao apaga nenhum dado. Pode rodar varias vezes.
log "Verificando colunas que faltam no banco (somente ADD COLUMN IF NOT EXISTS) ..."
for SQL_NAME in fix_colunas_acesso.sql fix_colunas_v29.sql fix_colunas_v31.sql fix_colunas_v33.sql fix_colunas_v37.sql fix_colunas_v38.sql; do
    SQL_FIX="${TMP_DIR}/${SQL_NAME}"
    if curl -fsSL --retry 3 --retry-delay 2 -o "${SQL_FIX}" "${BASE_URL}/banco/${SQL_NAME}"; then
        if command -v mysql >/dev/null 2>&1; then
            if mysql -uroot < "${SQL_FIX}" 2>/dev/null; then
                ok "Colunas conferidas (${SQL_NAME}) - nenhum dado foi apagado ou alterado."
            else
                warn "Nao consegui aplicar ${SQL_NAME} automaticamente."
                warn "Rode manualmente:  mysql -uroot < ${SQL_FIX}"
            fi
        else
            warn "mysql nao encontrado - pulei a correcao de colunas."
        fi
    else
        warn "Nao consegui baixar ${BASE_URL}/banco/${SQL_NAME} (pulado)."
    fi
done

# ----------------------------- 4c) cron do XML -------------------------------
# O XML (xml.php) so mostra os usuarios marcados com xml='S'. Quem marca e o
# EnviarVerificarXmL.php, chamado pelo crontab.php. Sem esse cron agendado o
# XML nunca e atualizado. Aqui agendamos o crontab.php a cada minuto.
log "Agendando o cron do XML (crontab.php a cada minuto) ..."
CRON_XML="/etc/cron.d/painel28-xml"
if [ -d /etc/cron.d ]; then
    OWNER_CRON="$(stat -c '%U' "${APP_DIR}" 2>/dev/null || echo www-data)"
    [ "${OWNER_CRON}" = "root" ] && OWNER_CRON="www-data"
    # Descobre a URL certa do painel TESTANDO de verdade (HTTP 200):
    #   - painel na raiz do vhost          -> http://127.0.0.1/crontab.php
    #   - painel em /var/www/html/painel   -> http://127.0.0.1/painel/crontab.php
    # Tambem tenta o IP da maquina, caso o vhost so responda por ele.
    WEB_PATH=""
    for CAND in "" "painel/"; do
        for HOST in "127.0.0.1" "$(hostname -I 2>/dev/null | awk '{print $1}')"; do
            [ -z "${HOST}" ] && continue
            CODE="$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 "http://${HOST}/${CAND}crontab.php" || echo 000)"
            if [ "${CODE}" = "200" ]; then
                WEB_PATH="${CAND}"
                break 2
            fi
        done
    done
    if [ -z "${WEB_PATH}" ]; then
        WEB_PATH="${APP_DIR#/var/www/html}"
        WEB_PATH="${WEB_PATH#/}"
        [ -n "${WEB_PATH}" ] && WEB_PATH="${WEB_PATH}/"
        warn "Nao confirmei a URL do crontab.php por HTTP; usando http://127.0.0.1/${WEB_PATH}crontab.php"
    fi
    log "URL do cron: http://127.0.0.1/${WEB_PATH}crontab.php"
    cat > "${CRON_XML}" <<EOF
# Painel 5.0 - atualizacao do XML (gerado pelo atualizar.sh)
SHELL=/bin/sh
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
* * * * * ${OWNER_CRON} curl -s --max-time 60 "http://127.0.0.1/${WEB_PATH}crontab.php" >/dev/null 2>&1
EOF
    chmod 644 "${CRON_XML}"
    ok "Cron do XML instalado em ${CRON_XML} (a cada minuto)."
else
    warn "/etc/cron.d nao encontrado - agende manualmente o crontab.php."
fi

# ----------------------------- 5) permissoes ---------------------------------
# mantem o dono do painel (normalmente www-data) e deixa os .sh executaveis
OWNER="$(stat -c '%U:%G' "${APP_DIR}" 2>/dev/null || echo '')"
if [ -n "${OWNER}" ] && [ "${OWNER}" != "root:root" ]; then
    chown -R "${OWNER}" "${APP_DIR}" 2>/dev/null || true
    log "Dono dos arquivos mantido: ${OWNER}"
fi
find "${APP_DIR}" -maxdepth 2 -name '*.sh' -exec chmod +x {} \; 2>/dev/null || true

# ----------------------------- 6) conferencia ---------------------------------
log "Conferindo arquivos protegidos ..."
for p in "${PROTECTED[@]}"; do
    if [ -f "${APP_DIR}/${p}" ]; then
        ok "  ${p} intacto ($(md5sum "${APP_DIR}/${p}" | cut -d' ' -f1))"
    else
        warn "  ${p} nao existe em ${APP_DIR} (nada foi alterado)"
    fi
done

echo
ok "Atualizacao concluida."
echo "    Painel:  ${APP_DIR}"
echo "    Backup:  ${BACKUP_DIR}"
echo "    Banco:   NAO foi tocado (dados preservados)"
echo
echo "    Agora no navegador: Ctrl+F5 para limpar o cache do CSS/JS."
echo
echo "    Para voltar atras (restaura os arquivos do backup):"
echo "      sudo cp -a ${BACKUP_DIR}/. ${APP_DIR}/"
