#!/usr/bin/env bash
# =============================================================================
#  Painel 5.0 - instalador automatico (1 comando, sem token)
#
#  Modo A - pacote ja enviado pelo PuTTY (funciona sempre, sem internet):
#     sudo bash /tmp/painel/instalar.sh
#
#  Modo B - baixar tudo sozinho do GitHub (repositorio publico, sem token):
#     curl -fsSL https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main/instalar.sh | sudo bash
# =============================================================================
set -euo pipefail

REPO_OWNER="${REPO_OWNER:-rodrigosystem1800-code}"
REPO_NAME="${REPO_NAME:-painel5.0}"
REPO_BRANCH="${REPO_BRANCH:-main}"
BASE_URL="https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${REPO_BRANCH}"

WORK_DIR="/tmp/painel"
ZIP_LOCAL="${WORK_DIR}/painel5.0-instalador.zip"

C_OK="\033[1;32m"; C_ERR="\033[1;31m"; C_INF="\033[1;36m"; C_OFF="\033[0m"
log() { echo -e "${C_INF}[*]${C_OFF} $*"; }
ok()  { echo -e "${C_OK}[OK]${C_OFF} $*"; }
die() { echo -e "${C_ERR}[ERRO]${C_OFF} $*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "Execute como root:  sudo bash $0"

command -v curl >/dev/null 2>&1 || { log "Instalando curl..."; apt-get update -qq && apt-get install -y -qq curl; }
command -v unzip >/dev/null 2>&1 || { log "Instalando unzip..."; apt-get update -qq && apt-get install -y -qq unzip; }

# ----------------------------- Modo A: pacote local --------------------------
if [ -f "${ZIP_LOCAL}" ]; then
    log "Pacote local encontrado: ${ZIP_LOCAL}"
    log "Descompactando em ${WORK_DIR} ..."
    unzip -o -q "${ZIP_LOCAL}" -d "${WORK_DIR}"
    chmod +x "${WORK_DIR}/banco/"*.sh 2>/dev/null || true
    ok "Arquivos prontos em ${WORK_DIR}"
else
    # ------------------------- Modo B: baixar tudo do GitHub (publico) -------
    log "Baixando os arquivos do painel do GitHub para ${WORK_DIR} ..."
    mkdir -p "${WORK_DIR}/banco"
    FILES=(
        "banco/install.sh"
        "banco/backup.sh"
        "banco/https.sh"
        "banco/painel28_completo.sql"
        "banco/fix_colunas_acesso.sql"
        "banco/fix_colunas_v29.sql"
        "banco/fix_colunas_v31.sql"
        "banco/fix_colunas_v33.sql"
        "banco/LEIA-ME.txt"
        "painel5.0-tema3d.zip"
        "tutorial_instalacao_painel28.pdf"
    )
    for f in "${FILES[@]}"; do
        log "  -> ${f}"
        curl -fsSL --retry 3 --retry-delay 2 -o "${WORK_DIR}/${f}" "${BASE_URL}/${f}" \
            || die "Falha ao baixar ${f} de ${BASE_URL}/${f}"
    done
    chmod +x "${WORK_DIR}/banco/"*.sh
    ok "Arquivos baixados em ${WORK_DIR}"
fi

# ----------------------------- Instalacao ------------------------------------
log "Iniciando a instalacao automatica..."
cd "${WORK_DIR}"
bash "${WORK_DIR}/banco/install.sh"

ok "Instalacao concluida."
echo
echo "  Acesse:  http://SEU-IP/login.php"
echo "  Usuario: admin    Senha: admin123"
echo
