#!/bin/bash

# Cargar configuración
source "$(dirname "$0")/../config/backup.conf"

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="backup-$DATE.tar.gz"

echo "[$(date)] Iniciando backup..." >> $LOG_FILE

# Validar que SOURCE existe
if [ ! -d "$SOURCE" ]; then
  echo "[$(date)] ERROR: Carpeta origen no existe" >> $LOG_FILE
  exit 1
fi

# Crear backup
tar -czf "$DEST/$BACKUP_NAME" "$SOURCE"

# Verificar resultado
if [ $? -eq 0 ]; then
  echo "[$(date)] Backup creado: $BACKUP_NAME" >> $LOG_FILE
else
  echo "[$(date)] ERROR al crear backup" >> $LOG_FILE
  exit 1
fi

# Eliminar backups antiguos
find "$DEST" -type f -name "*.tar.gz" -mtime +$RETENTION_DAYS -exec rm {} \;

echo "[$(date)] Limpieza completada" >> $LOG_FILE
echo "[$(date)] Backup finalizado" >> $LOG_FILE
