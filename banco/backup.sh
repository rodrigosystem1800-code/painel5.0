#!/usr/bin/env bash
# ============================================================
#  Painel 2.8 - Backup automatico das 3 bases MySQL
#  painel_geral / painel_user / painel_acessos
#
#  Uso:
#    sudo bash backup.sh                 # faz o backup agora
#    sudo bash backup.sh --install-cron  # agenda no cron (diario 03:00)
#    sudo bash backup.sh --list          # lista os backups
#    sudo bash backup.sh --restore ARQ   # restaura um .sql.gz
#    sudo bash backup.sh --uninstall-cron
#
#  Variaveis (opcionais):
#    APP_DIR=/var/www/html/painel   BACKUP_DIR=/var/backups/painel28
#    RETENTION_DAYS=14              CRON_HOUR=3  CRON_MINUTE=0
# ============================================================
set -uo pipefail

APP_DIR="${APP_DIR:-/var/www/html/painel}"
BACKUP_DIR="${BACKUP_DIR:-/var/backups/painel28}"
RETENTION_DAYS="${RETENTION_DAYS:-14}"
CRON_HOUR="${CRON_HOUR:-3}"
CRON_MINUTE="${CRON_MINUTE:-0}"
CRON_FILE="/etc/cron.d/painel28-backup"
LOG_FILE="${BACKUP_DIR}/backup.log"
LOCK_FILE="/var/lock/painel28-backup.lock"

# ---------- saida ----------
ts() { date '+%Y-%m-%d %H:%M:%S'; }
log() { echo "[$(ts)] $*"; }
die() { echo "[$(ts)] ERRO: $*" >&2; exit 1; }

# ---------- le DadosServidor.php ----------
# Le $_MDouglas['chave'] = 'valor';  (o arquivo e ISO-8859, por isso o tr)
read_cfg() {
  local key="$1" file="$APP_DIR/DadosServidor.php"
  [ -f "$file" ] || die "DadosServidor.php nao encontrado em $APP_DIR"
  tr -d '\r' < "$file" | sed -n "s/^[[:space:]]*\\\$_MDouglas\['${key}'\][[:space:]]*=[[:space:]]*'\(.*\)';.*/\1/p" | head -1
}

load_cfg() {
  DB_HOST="$(read_cfg servidor)"; DB_HOST="${DB_HOST:-localhost}"
  DB_USER="$(read_cfg usuario)"
  DB_PASS="$(read_cfg senha)"
  DB_GERAL="$(read_cfg painel_geral)";   DB_GERAL="${DB_GERAL:-painel_geral}"
  DB_USERDB="$(read_cfg painel_user)";   DB_USERDB="${DB_USERDB:-painel_user}"
  DB_ACESSOS="$(read_cfg painel_acessos)"; DB_ACESSOS="${DB_ACESSOS:-painel_acessos}"
  [ -n "$DB_USER" ] || die "Nao consegui ler o usuario MySQL de $APP_DIR/DadosServidor.php"
  [ -n "$DB_PASS" ] || die "Nao consegui ler a senha MySQL de $APP_DIR/DadosServidor.php"
}

# ---------- backup ----------
do_backup() {
  load_cfg
  mkdir -p "$BACKUP_DIR" || die "Nao consegui criar $BACKUP_DIR"
  chmod 700 "$BACKUP_DIR"

  # trava: evita dois backups ao mesmo tempo
  exec 9>"$LOCK_FILE" || die "Nao consegui abrir $LOCK_FILE"
  if ! flock -n 9; then
    log "Ja existe um backup em execucao - saindo."
    exit 0
  fi

  local stamp dir tmp
  stamp="$(date '+%Y%m%d-%H%M%S')"
  dir="${BACKUP_DIR}/${stamp}"
  tmp="${dir}.tmp"
  mkdir -p "$tmp" || die "Nao consegui criar $tmp"

  local dbs=("$DB_GERAL" "$DB_USERDB" "$DB_ACESSOS")
  local ok=0 fail=0

  for db in "${dbs[@]}"; do
    local out="${tmp}/${db}.sql.gz"
    if mysqldump --single-transaction --quick --routines --triggers --events \
         --default-character-set=utf8mb4 \
         -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASS" "$db" 2>"${tmp}/${db}.err" \
         | gzip -9 > "$out"; then
      # mysqldump pode sair 0 com erro de conexao em alguns casos: confere o gzip
      if gzip -t "$out" 2>/dev/null && [ -s "$out" ]; then
        log "OK   ${db} -> $(du -h "$out" | cut -f1)"
        ok=$((ok+1))
      else
        log "FALHA ${db} (arquivo vazio ou corrompido)"
        cat "${tmp}/${db}.err" >&2
        fail=$((fail+1))
      fi
    else
      log "FALHA ${db}"
      cat "${tmp}/${db}.err" >&2
      fail=$((fail+1))
    fi
    rm -f "${tmp}/${db}.err"
  done

  if [ "$fail" -gt 0 ]; then
    log "Backup INCOMPLETO (${ok} ok, ${fail} falhas) - mantendo em ${tmp}"
    mv "$tmp" "${dir}-incompleto" 2>/dev/null
    return 1
  fi

  # manifesto
  {
    echo "data=$(ts)"
    echo "host=$(hostname)"
    echo "bases=${DB_GERAL},${DB_USERDB},${DB_ACESSOS}"
    echo "arquivos=$(ls -1 "$tmp" | tr '\n' ' ')"
  } > "${tmp}/manifest.txt"

  mv "$tmp" "$dir" || die "Nao consegui finalizar $dir"
  chmod -R go-rwx "$dir"

  # retencao: apaga pastas mais antigas que RETENTION_DAYS
  local removed=0
  while IFS= read -r old; do
    [ -n "$old" ] || continue
    rm -rf "$old" && removed=$((removed+1))
  done < <(find "$BACKUP_DIR" -maxdepth 1 -mindepth 1 -type d \
             \( -name '20*' -o -name '20*-incompleto' \) \
             -mtime +"$RETENTION_DAYS" -print 2>/dev/null)

  log "Backup concluido: ${dir} (${ok} bases, retencao ${RETENTION_DAYS}d, removidos ${removed})"
  return 0
}

# ---------- cron ----------
install_cron() {
  [ "$(id -u)" -eq 0 ] || die "Precisa de root para instalar o cron (use sudo)."
  local script
  script="$(readlink -f "$0")"
  cat > "$CRON_FILE" <<EOF
# Painel 2.8 - backup automatico das 3 bases MySQL
# gerado por backup.sh em $(ts)
SHELL=/bin/bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
APP_DIR=${APP_DIR}
BACKUP_DIR=${BACKUP_DIR}
RETENTION_DAYS=${RETENTION_DAYS}
${CRON_MINUTE} ${CRON_HOUR} * * * root ${script} >> ${BACKUP_DIR}/cron.log 2>&1
EOF
  chmod 644 "$CRON_FILE"
  mkdir -p "$BACKUP_DIR"
  log "Cron instalado em ${CRON_FILE}: todos os dias as $(printf '%02d:%02d' "$CRON_HOUR" "$CRON_MINUTE")"
  log "Retencao: ${RETENTION_DAYS} dias | destino: ${BACKUP_DIR}"
  if command -v systemctl >/dev/null 2>&1; then
    systemctl is-active --quiet cron 2>/dev/null || systemctl is-active --quiet crond 2>/dev/null \
      || log "AVISO: servico cron nao esta ativo - rode: systemctl enable --now cron"
  fi
}

uninstall_cron() {
  rm -f "$CRON_FILE" && log "Cron removido (${CRON_FILE})"
}

list_backups() {
  [ -d "$BACKUP_DIR" ] || { log "Nenhum backup em ${BACKUP_DIR}"; return 0; }
  find "$BACKUP_DIR" -maxdepth 1 -mindepth 1 -type d -name '20*' -printf '%f\n' 2>/dev/null \
    | sort | while read -r d; do
        printf '%s  %s\n' "$d" "$(du -sh "${BACKUP_DIR}/${d}" 2>/dev/null | cut -f1)"
      done
}

# ---------- restore ----------
do_restore() {
  local src="${1:-}"
  [ -n "$src" ] || die "Informe o arquivo .sql.gz ou a pasta do backup."
  [ -d "$src" ] || die "Backup nao encontrado: $src"
  load_cfg
  local dbs=("$DB_GERAL" "$DB_USERDB" "$DB_ACESSOS")
  for db in "${dbs[@]}"; do
    local f="${src}/${db}.sql.gz"
    [ -f "$f" ] || die "Falta ${f}"
    log "Restaurando ${db}..."
    gzip -dc "$f" | mysql -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASS" "$db" \
      || die "Falha ao restaurar ${db}"
  done
  log "Restore concluido de ${src}"
}

# ---------- main ----------
case "${1:-}" in
  --install-cron)   install_cron ;;
  --uninstall-cron) uninstall_cron ;;
  --list)           list_backups ;;
  --restore)        do_restore "${2:-}" ;;
  --help|-h)        sed -n '2,20p' "$0" ;;
  "")               do_backup ;;
  *)                die "Opcao desconhecida: $1 (use --help)" ;;
esac
