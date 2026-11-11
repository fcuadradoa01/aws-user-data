#!/bin/bash
# Actualizar los paquetes del sistema:
sudo apt update -y
sudo apt upgrade -y
# Instalar Apache, PHP y las extensiones necesarias:
sudo apt install apache2 php php-mysql libapache2-mod-php php-cli php-curl php-gd php-mbstring php-xml php-zip php-intl php-gmp php-bcmath unzip -y
# descargar e instalar Nextcloud
cd /var/www/html
sudo wget https://download.nextcloud.com/server/releases/latest.zip
sudo unzip -q latest.zip
sudo mv nextcloud/* .
sudo rm -rf nextcloud latest.zip index.html
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 755 /var/www/html
# Reiniciar Apache
sudo systemctl restart apache2
