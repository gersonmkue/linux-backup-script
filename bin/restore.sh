#!/bin/bash

source "$(dirname "$0")/../config/backup.conf"

if [ -z "$1" ]; then
  echo "Uso: ./restore.sh nombre-del-backup.tar.gz"
  exit 1
fi

BACKUP_FILE="$DEST/$1"

if [ ! -f "$BACKUP_FILE" ]; then
  echo "Backup no encontrado"
  exit 1
fi

tar -xzf "$BACKUP_FILE" -C /

echo "Restauración completada"
