# SO_Chiguachi — Mi servidor en producción

## 1. Información del proyecto

- **Asignatura:** Sistemas Operativos
- **Estudiante:** Emmanuel David Chiguachi Holguín
- **Proyecto:** Trabajo final — Mi servidor en producción
- **Sistema operativo:** Ubuntu Server
- **Entorno de virtualización:** VirtualBox

---

## 2. Introducción

En este documento se describe el proceso de instalación, configuración, administración y aseguramiento de un servidor Ubuntu Server mediante VirtualBox.

También se documentan los procedimientos necesarios para reconstruir el entorno, verificar su funcionamiento y comprobar las configuraciones realizadas.

## 3. Procedimientos de configuración

En esta sección se documentarán los procedimientos necesarios para reconstruir el servidor.

1. Instalación de Ubuntu Server y configuración de SSH.
2. Creación de usuarios, grupos y permisos.
3. Configuración de servicios, procesos y límites.
4. Configuración de almacenamiento LVM y respaldos.
5. Instalación y configuración de Docker.
6. Aplicación de medidas de seguridad (Hardening).

### 3.1. Instalación de Ubuntu Server y SSH

Se documentará la instalación del sistema operativo, la configuración de red y la habilitación del acceso remoto mediante SSH.

**Comandos de comprobación:**

    hostname
    ip addr
    sudo systemctl status ssh

### 3.2. Usuarios, grupos y permisos

Se documentará la creación de usuarios, grupos, asignación de permisos y configuración de privilegios mediante sudo.

**Comandos de comprobación:**

    getent passwd beto
    getent passwd carla
    getent passwd elena
    getent group auditoria
    getent group finanzas
    sudo -l -U beto
    ls -ld /srv/proyecto
    getfacl /srv/proyecto

**Evidencia de permisos y ACL:**

![Permisos y ACL de /srv/proyecto](evidencias/usuarios/getfacl-proyecto.png)

### 3.3. Servicios, procesos y límites

Se documentará la configuración del servicio `estado`, incluyendo su inicio automático, recuperación ante fallos, ejecución con privilegios limitados y restricciones de recursos.

**Comandos de comprobación:**

    systemctl is-enabled estado
    sudo systemctl kill -s KILL estado
    systemctl is-active estado
    systemd-analyze security estado --no-pager
    systemctl show estado -p MemoryMax -p TasksMax

### 3.4. Almacenamiento LVM y respaldos

Se documentará la configuración de los volúmenes lógicos, los puntos de montaje y los mecanismos de respaldo y restauración de archivos.

**Comandos de comprobación:**

    sudo lvs datos
    sudo vgs datos
    findmnt -no OPTIONS /srv/respaldos
    systemctl list-timers respaldo.timer --no-pager

También se documentará una prueba de eliminación y restauración de archivos, verificando que se conserven los permisos correspondientes.

### 3.5. Instalación y configuración de Docker

Se documentará la instalación y configuración de Docker, junto con la creación del contenedor `estado-c` y sus restricciones de seguridad y recursos.

**Comandos de comprobación:**

    sudo docker ps -a
    sudo docker exec estado-c id
    sudo docker stats --no-stream estado-c
    curl -s http://127.0.0.1:8081/ | head -3

### 3.6. Medidas de seguridad (Hardening)

Se describirán las medidas aplicadas para mejorar la seguridad del servidor, incluyendo los cambios realizados en la configuración y los resultados obtenidos mediante Lynis.

---

## 4. Comprobación del funcionamiento

En esta sección se incluirán los comandos utilizados para verificar el funcionamiento del servidor, sus resultados y las respectivas evidencias.

Se comprobarán los siguientes componentes:

- **Usuarios y permisos:** privilegios de Beto, permisos del directorio `/srv/proyecto` y ACL.
- **Servicios:** inicio automático, recuperación ante fallos y límites de recursos del servicio `estado`.
- **Almacenamiento:** volúmenes LVM, opciones de montaje y ejecución de respaldos.
- **Contenedor:** usuario de ejecución, consumo de memoria y disponibilidad del servicio mediante localhost.
- **Seguridad:** resultados de Lynis y validación de las medidas de Hardening.

---

## 5. Binarios SUID encontrados

En esta sección se registrarán los archivos con el permiso SUID encontrados durante la revisión del servidor.

Se explicará la función de cada archivo y la razón por la que cuenta con este permiso.

| Binario | Ubicación | Función o justificación |
|---|---|---|
| Pendiente de completar | Pendiente | Pendiente de analizar |

**Comando utilizado para la búsqueda:**

    sudo find / -xdev -perm -4000 -type f

Se identificarán y analizarán especialmente los binarios encontrados fuera de `/usr/bin` y `/usr/lib`.

---

## 6. Hardening y resultados de Lynis

Se documentarán los resultados del análisis de seguridad realizado con Lynis antes y después de aplicar las medidas de Hardening.

- **Índice inicial de Lynis:** pendiente de completar.
- **Índice final de Lynis:** pendiente de completar.

### Cambio 1: Pendiente de completar

- **Qué se cambió:**
- **Por qué se realizó el cambio:**
- **Cómo se comprobó:**

### Cambio 2: Pendiente de completar

- **Qué se cambió:**
- **Por qué se realizó el cambio:**
- **Cómo se comprobó:**

### Cambio 3: Pendiente de completar

- **Qué se cambió:**
- **Por qué se realizó el cambio:**
- **Cómo se comprobó:**

**Archivos de evidencia:**

- `docs/lynis-linea-base.txt`
- `docs/lynis-final.txt`

---

## 7. Evidencias del proyecto

En esta sección se incorporarán las capturas de pantalla de los procedimientos realizados y los resultados obtenidos durante la configuración y verificación del servidor.

Las evidencias estarán organizadas en las siguientes carpetas:

- `evidencias/usuarios/`
- `evidencias/servicios/`
- `evidencias/almacenamiento/`
- `evidencias/docker/`
- `evidencias/seguridad/`

---

## 8. Conclusiones

En esta sección se describirán los conocimientos adquiridos durante el desarrollo del proyecto, las dificultades encontradas y las soluciones implementadas.

También se presentarán los resultados obtenidos en la instalación, configuración, administración y aseguramiento del servidor Ubuntu Server.