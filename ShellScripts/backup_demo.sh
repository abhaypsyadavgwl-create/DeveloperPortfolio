#!/usr/bin/env bash
# Create a small demo folder and back it up.
set -euo pipefail

SOURCE_DIR="demo_project"
BACKUP_DIR="backups"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
DESTINATION="${BACKUP_DIR}/demo_project_${TIMESTAMP}"

mkdir -p "${SOURCE_DIR}" "${BACKUP_DIR}"
printf "This is a sample project file.\n" > "${SOURCE_DIR}/notes.txt"
cp -R "${SOURCE_DIR}" "${DESTINATION}"

echo "Backup completed successfully."
echo "Source: ${SOURCE_DIR}"
echo "Backup: ${DESTINATION}"
