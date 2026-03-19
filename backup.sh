#!/bin/bash

set -e

# ==============================
# CONFIGURACIÓN
# ==============================

DEST_DIR="./backups"
LOG_DIR="./logs"
LOG_FILE="$LOG_DIR/backup.log"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
MAX_BACKUPS=7

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# ==============================
# VALIDACIÓN DE PARÁMETRO
# ==============================

SOURCE_DIR="$1"

if [ -z "$SOURCE_DIR" ]; then
    echo -e "${RED}Error: Debes proporcionar un directorio.${NC}"
    echo "Uso: $0 <directorio_origen>"
    exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo -e "${RED}Error: El directorio no existe.${NC}"
    exit 1
fi

# ==============================
# CREAR DIRECTORIOS SI NO EXISTEN
# ==============================

mkdir -p "$DEST_DIR"
mkdir -p "$LOG_DIR"

# ==============================
# PROCESO DE BACKUP
# ==============================

BACKUP_NAME="backup_$DATE.tar.gz"

echo -e "${YELLOW}Iniciando backup...${NC}"

tar -czf "$DEST_DIR/$BACKUP_NAME" "$SOURCE_DIR" 2>> "$LOG_FILE"

echo -e "${GREEN}Backup creado: $BACKUP_NAME${NC}"
echo "[$DATE] Backup exitoso: $BACKUP_NAME" >> "$LOG_FILE"

# ==============================
# RETENCIÓN DE BACKUPS
# ==============================

TOTAL_BACKUPS=$(ls -1 "$DEST_DIR" | wc -l)

if [ "$TOTAL_BACKUPS" -gt "$MAX_BACKUPS" ]; then
    echo -e "${YELLOW}Aplicando política de retención...${NC}"
    ls -t "$DEST_DIR" | tail -n +$((MAX_BACKUPS + 1)) | while read file; do
        rm "$DEST_DIR/$file"
        echo "[$DATE] Backup eliminado por retención: $file" >> "$LOG_FILE"
    done
fi

echo -e "${GREEN}Proceso finalizado correctamente.${NC}"
