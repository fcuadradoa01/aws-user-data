#!/bin/bash
# Actualizar los paquetes del sistema:
sudo apt update -y
sudo apt upgrade -y
# Instalar Apache, unzip, PHP y las extensiones necesarias:
sudo apt install apache2 php php-mysql libapache2-mod-php php-cli php-curl php-gd php-mbstring php-xml php-xmlrpc php-zip -y
# descargar e instalar WordPress
cd /var/www/html
sudo wget https://wordpress.org/latest.tar.gz
sudo tar -xvzf latest.tar.gz
sudo mv wordpress/* .
sudo rm -rf wordpress latest.tar.gz
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 755 /var/www/html