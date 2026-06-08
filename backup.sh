#!/bin/bash
# =============================================================================
#  backup.sh - Copia de seguridad completa de Nextcloud
#  Proyecto Fin de Ciclo (ASIR) - Yago Losada Elcano
# =============================================================================
#
#  nextcloud.export genera una copia completa que incluye:
#    - la base de datos
#    - los archivos de configuración
#    - los datos de los usuarios
#
#  La copia se guarda en: /var/snap/nextcloud/common/backups/
#  Para restaurarla:       sudo nextcloud.import <ruta_de_la_copia>
# =============================================================================

echo ">> Generando copia de seguridad de Nextcloud..."
sudo nextcloud.export

echo ""
echo ">> Copia creada en: /var/snap/nextcloud/common/backups/"
echo ">> Recomendación: copia esa carpeta a un soporte externo (USB, NAS...)."
