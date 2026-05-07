#!/bin/bash

scanear_puertos() {
	
	local direccion=$1
	
	echo "[+] Escaneando puertos abiertos en $direccion..."
	echo ""    
	
	local resultado=$(nmap -sV "$direccion" | grep -i "open" | awk '{print "Puerto: " $1 " - Servicio: " $3}')

	if [ -z "$resultado" ]; then
		echo "[V] No se detectaron servicios abiertos (sistema seguro)"

	else
		echo "$result"

	fi


}
