# SCANLUX 
**Herramienta de Auditoría de Seguridad para Linux**

Scanlux es una herramienta de auditoría de seguridad escrita en Bash. Está diseñada para realizar diagnósticos rápidos de seguridad en entornos Linux mediante una interfaz de terminal, eliminando la necesidad de memorizar banderas o parámetros.

El script usa análisis de privilegios del sistema de archivos con el escaneo de servicios de red.

## Características

* **Auditoría de Permisos:** Verifica los permisos octales de archivos críticos (`/etc/shadow`, `/etc/passwd`) para prevenir vulnerabilidades de escalada de privilegios.
* **Escaneo de Red:** Integración automatizada con `nmap` para identificar puertos abiertos y alertar sobre servicios expuestos.

## Requisitos Previos

Scanlux está diseñado para funcionar en distribuciones Linux. Requiere las siguientes dependencias:

* `bash`
* `nmap`
* `gawk` / `awk`

Para instalar las dependencias en sistemas basados en pacman:

```bash
sudo pacman -S nmap gawk
```

## Uso

Clona el repositorio, otorga permisos de ejecución e inicia la herramienta. El script te solicitará los datos necesarios.

```bash
git clone https://github.com/tu-usuario/scanlux.git
cd scanlux
chmod +x scanlux.sh
./scanlux.sh
```

### Ejecución

1. **Selección de Objetivo:** El sistema te pedirá la dirección IP a auditar. Si presionas `Enter` sin escribir nada, usará `127.0.0.1` por defecto.
2. **Selección de Modo:**
   * `full`: Ejecuta tanto el escaneo de red como la revisión de archivos críticos (Por defecto).
   * `network`: Omite la revisión del sistema y realiza únicamente el escaneo de puertos en el objetivo.
   * `files`: Omite el escaneo de red y verifica únicamente los permisos locales.

