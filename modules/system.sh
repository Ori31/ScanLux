#!/bin/bash

checar_permisos() {

	local archivo=$1
    
	if [ ! -e "$archivo" ]; then
       
		echo -e "[!] Archivo $archivo no encontrado"
        	return
	fi

	local perm=$(stat -c "%a" "$archivo")
    
	if [ "$perm" -gt 640 ]; then
        	echo -e "[!] ALERTA: $archivo tiene permisos muy abiertos ($perm)"
	else
		echo -e "[V] $archivo tiene permisos seguros ($perm)"
	fi
}
