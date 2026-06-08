#!/bin/bash
# =============================================================================
#  install.sh - Instalación de una nube privada con Nextcloud
#  Proyecto Fin de Ciclo (ASIR) - Yago Losada Elcano
#  Sistema: Ubuntu Server 24.04 LTS
# =============================================================================

set -e   # detiene el script si algún comando falla

echo ">> 1/5  Actualizando el sistema..."
sudo apt update && sudo apt upgrade -y

echo ">> 2/5  Instalando Nextcloud mediante Snap..."
# El paquete Snap incluye el servidor web (Apache), PHP y la base de datos,
# gestionando automáticamente sus dependencias y actualizaciones.
sudo snap install nextcloud

echo ""
echo ">> 3/5  Crea ahora la cuenta de administrador:"
echo "        Abre un navegador en  https://192.168.1.50"
echo "        Acepta el aviso del certificado y crea el usuario 'admin'."
read -p "        Cuando lo hayas hecho, pulsa Enter para continuar..."

echo ">> 4/5  Registrando el dominio de confianza..."
# Necesario para que Nextcloud acepte las conexiones por la IP del servidor.
sudo nextcloud.occ config:system:set trusted_domains 1 --value=192.168.1.50

echo ">> 5/5  Activando HTTPS (certificado autofirmado)..."
# Cifra todo el tráfico entre el navegador y el servidor.
sudo nextcloud.enable-https self-signed

echo ""
echo ">> Instalación completada. Accede en: https://192.168.1.50"
