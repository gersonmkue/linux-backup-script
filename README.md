# Linux Backup Script

## 📌 Overview

Sistema de backup automatizado en Linux que permite crear, gestionar y limpiar copias de seguridad de forma programada usando cron.

Este proyecto está enfocado en demostrar habilidades prácticas de administración de sistemas, automatización y manejo de datos en entornos Linux.

## 🧱 Project Structure
linux-backup-script/
```
├── bin/
│   └── backup.sh
├── config/
│   └── backup.conf
├── logs/
│   └── backup.log
├── backups/
├── README.md
└── .gitignore
```
## ⚙️  Configuration

Editar el archivo:
```
config/backup.conf
```
Ejemplo:
```
SOURCE="$HOME/proyectos"
DEST="$HOME/linux-backup-script/backups"
RETENTION_DAYS=7
LOG_FILE="$HOME/linux-backup-script/logs/backup.log"
```
## ▶️  Usage

Ejecutar manualmente:
```
./bin/backup.sh
```
## 🔍 Verification

Verificar backups generados:
```
ls backups/
```
Ver logs del sistema:
```
cat logs/backup.log
```

## ⏱️  Automation (cron)

Editar tareas programadas:
```
crontab -e
```
Ejemplo: ejecutar diariamente a las 2 AM
```
0 2 * * * /home/usuario/linux-backup-script/bin/backup.sh
```
## 🧠 Features

Backup comprimido con tar
Logs de ejecución con timestamps
Eliminación automática de backups antiguos
Configuración externa (.conf)
Automatización con cron

## ⚠️  Limitations

No usa backups incrementales (usa compresión completa)
No incluye cifrado de datos
No hay envío a almacenamiento remoto

## 🚀 Future Improvements

Implementación con rsync (incremental)
Cifrado con gpg
Integración con almacenamiento en la nube (rclone)
Notificaciones por email
Integración como servicio (systemd)

## 🧪 Technical Notes

Este proyecto simula un escenario básico de administración de sistemas donde se requiere:

Protección de datos
Automatización de tareas
Mantenimiento de almacenamiento
Observabilidad mediante logs
