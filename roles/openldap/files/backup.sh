#!/bin/bash

# Répertoires et fichiers
BACKUP_DIR="{{ backup_dir}"
LOG_FILE="{{ backup_dir }}/ldap_backup.log"
DATE=$(date +"%Y%m%d%H%M")
CONFIG_BACKUP="${BACKUP_DIR}/backup/ldap-config-${DATE}.ldif"
DATA_BACKUP="${BACKUP_DIR}/backup/ldap-data-${DATE}.ldif"

# Créer le répertoire de backup et le fichier de log s'ils n'existent pas
mkdir -p $BACKUP_DIR
touch $LOG_FILE

# Fonction pour écrire dans le log avec horodatage
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') $1" | tee -a $LOG_FILE
}

# Sauvegarder la configuration
log_message "Starting OpenLDAP configuration backup..."
sudo slapcat -n 0 -l $CONFIG_BACKUP
if [ $? -eq 0 ]; then
    log_message "Configuration backup successful: $CONFIG_BACKUP"
else
    log_message "Configuration backup failed!"
    exit 1
fi

# Sauvegarder les données
log_message "Starting OpenLDAP data backup..."
sudo slapcat -n 1 -l $DATA_BACKUP
if [ $? -eq 0 ]; then
    log_message "Data backup successful: $DATA_BACKUP"
else
    log_message "Data backup failed!"
    exit 1
fi

# Fin
log_message "Backup process completed successfully!"




0 0 * * * /usr/local/bin/ldap_backup.sh

sudo systemctl stop slapd

sudo rm -rf /var/lib/ldap/*
sudo rm -rf /etc/ldap/slapd.d/*

sudo slapadd -n 0 -l /path/to/backup/config.ldif
sudo slapadd -n 1 -l /path/to/backup/data.ldif

sudo chown -R openldap:openldap /var/lib/ldap
sudo chown -R openldap:openldap /etc/ldap/slapd.d

sudo systemctl start slapd
