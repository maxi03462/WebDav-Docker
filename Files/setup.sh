#!/bin/sh
set -e

DEBIAN_FRONTEND=noninteractive

apt update
apt -y upgrade
apt install -y pwgen

# Limpiamos los restos de APT
rm -rf /var/lib/apt/lists/*

mkdir -p /usr/local/apache2/var
touch /usr/local/apache2/var/DavLock
chown -R www-data:www-data /usr/local/apache2/var

mkdir -p /usr/local/apache2/uploads
touch /usr/local/apache2/uploads/Hola
chown -R www-data:www-data /usr/local/apache2/uploads



