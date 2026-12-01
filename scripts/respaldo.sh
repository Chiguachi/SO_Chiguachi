#!/bin/bash
set -e

echo "===== INICIO DEL RESPALDO ====="

rsync -a --delete --exclude=sistema /srv/respaldos/ /srv/copias/

rsync -aA --delete /srv/proyecto/ /srv/copias/proyecto/

rsync -a --delete /etc/ /srv/copias/sistema/etc/

rsync -a --delete /home/ /srv/copias/sistema/home/

echo "===== RESPALDO COMPLETADO ====="

