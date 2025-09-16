#!/bin/sh
set -e

# Script: crear usuario en htdigest
# Uso: ./crear_usuario.sh [usuario] [contraseña]

USER="${USERNAME:-admin}"
PASS="$PASSWORD"
REALM="WebDAV"
PASSFILE="/usr/local/apache2/user.passwd"

# Si no pasan usuario, usar "admin"
if [ -z "$USER" ]; then
  USER="admin"
fi

# Si no pasan contraseña, generar con pwgen
if [ -z "$PASS" ]; then
  if command -v pwgen >/dev/null 2>&1; then
    PASS=$(pwgen 20 1)
  else
    echo "Error: no se encontró pwgen"
    exit 1
  fi
fi

# Si el archivo ya existe, no lo borres (-c solo la primera vez)
if [ ! -f "$PASSFILE" ]; then
  htdigest -c "$PASSFILE" "$REALM" "$USER" <<EOF
$PASS
$PASS
EOF
else
  htdigest "$PASSFILE" "$REALM" "$USER" <<EOF
$PASS
$PASS
EOF
fi

echo "Usuario creado:"
echo "  Usuario: $USER"
echo "  Contraseña: $PASS"
echo "Archivo generado en: $PASSFILE"


exec httpd-foreground
