#!/bin/bash

source modules/system.sh
source modules/network.sh

clear

echo "====================================="
echo "        BIENVENIDO A SCANLUX         "
echo "====================================="
echo ""

echo -n "Escribe la direccion a analizar(Si se deja en blanco se pone 127.0.0.1 en automatico): "
echo ""
read DIRECCION

if [ -z "$DIRECCION" ]; then
	DIRECCION="127.0.0.1"
fi

while true; do
echo "Ingrese el modo (network/files/full)"

read MODO

if [ -z "$MODO" ]; then
	MODO="full"
fi

if [[ "$MODO" == "network" || "$MODO" == "files" || "$MODO" == "full" ]]; then 
	break
else
	echo "[!] Error: '$MODO' no es un modo valido, vuelva a intentar"
fi

done

echo "======================================"
echo "    INICIANDO AUDITORIA SCANLUX       "
echo "======================================"
echo ""


if [ "$MODO" == "full" ] || [ "$MODO" == "files" ]; then
    	echo -e "\n[*] Revisando archivos criticos..."
	checar_permisos "/etc/shadow"
    	checar_permisos "/etc/passwd"
echo ""
fi




if [ "$MODO" == "full" ] || [ "$MODO" == "network" ]; then
    	echo -e "\n[*] Escaneando red en: $DIRECCION"
    	scanear_puertos "$DIRECCION"
echo ""
fi




echo "======================================"
echo "       AUDITORIA FINALIZADA           "
echo "======================================"


