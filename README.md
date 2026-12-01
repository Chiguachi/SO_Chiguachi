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

## Evidencias de Alamacenamiento
**Monatajes de volumenes  de respaldo:**
![Montaje de respaldos](evidencias/almacenamiento/Almacenamiento-LVM-respaldos.png)
conte
**Contenido de los discos:**
![Contenido de discos](evidencias/almacenamiento/Almacenamiento-LVM-respaldos.png)

## Administracion de almacenamientos y respaldos
Se realizo la configuracion y verificacion de los volumenes logicos mediante LVM, utilizando los grupos de volumenes y volumenes logicos los cuales etsan destiandos al almcenamiento
se comprobaron los siguientes aspectos:
- Volumenes LV: Es la identificacion de los volumenes logicos y grupos de volumenes mediante lvs y vgs
- Montaje de respaldos: verificacion de montaje de /srv/respaldos mediante findmnt
- Opciones de seguridad: Comprobacion de las opciones NOSUDI, nodev y noexec
- Temporizador de respaldos: Consulta el estado de respaldo.timer
- Contenido de discos: revision de los archivos alamcenados en /srv/respaldos/ /srv/copias/

**Evidencias de configuracion y verifiacion de respaldos:**
![configuracion de lVM y respaldos](evidencias/almacenamiento/volumenes-grupos-montaje-opciones%20de%20seguridad.png)
![verificacion de respaldo](evidencias/almacenamiento/Tareas%20automatizadas%20con%20cron%20y%20comparacion%20y%20verificacion%20de%20copias.png)

### 3.5. Instalación y configuración de Docker

Se verifico la instalacion de Docker en el servidor de ubuntu y tambien se verifico el funcionamiento de su servcio, tambien se comprobo la disponibilidad de imagenes y el estado de los contenedores registrados 
**1. Verificacaion de la version instalada:**
Comandos ejecutados:

`docker version`

**2.Comprobamos el servicio de Docker:**
`sudo systemctl is-active docker`

**3.Consultamos los contenedores:**
`sudo docker ps -a`

**4.Consultamos la imagen Disponible:**
`sudo docker images`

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

## 5. Seguridad y endurecimiento del servidor

### 5.1. Auditoría de seguridad con Lynis

Se instaló Lynis y se ejecutó una auditoría del sistema para identificar aspectos de seguridad que requieren atención.

**Comando utilizado:**
`sudo lynis audit system --quick`

La auditoría registró un índice de endurecimiento de 58 y 263 pruebas realizadas.

![Auditoría de seguridad Lynis](evidencias/seguridad/01-Auditoria-lynis.png)

### 5.2. Herramientas de seguridad instaladas

Se instalaron herramientas adicionales para apoyar las tareas de auditoría y seguridad del sistema-->

**Comandos utilizados:**
`sudo apt install -y lynis`
`sudo apt install -y libpam-tmpdir apt-show-versions`


![Herramientas de seguridad instaladas](evidencias/seguridad/02-herramientas-seguridad.png)

### 5.3. Endurecimiento del servicio SSH

Se creó una configuración adicional para reforzar el acceso SSH, limitando los intentos de autenticación y desactivando el reenvío X11.

**Archivo configurado:**

`/etc/ssh/sshd_config.d/99-hardening.conf`

![Configuración de seguridad SSH](evidencias/seguridad/03-configuracion-ssh.png)


### 5.4. Análisis de archivos SUID

Se realizó una revisión de los archivos que tienen activado el permiso especial SUID (*Set User ID*).

Este permiso permite que un ejecutable se ejecute utilizando los privilegios de su propietario, en lugar de los privilegios del usuario que lo ejecuta. Por esta razón, es importante identificar y revisar estos archivos para reducir posibles riesgos de seguridad.

Durante la revisión se identificaron 16 archivos:
- 11 ubicados en `/usr/bin`.
- 5 ubicados en `/usr/lib`.

También se identificó el archivo `Xorg.wrap`, con permisos `6755`.

**Evidencia del análisis:**

![Análisis de archivos SUID](evidencias/seguridad/04-Analisis-suid.png)


### 5.5. Verificación final

Se comprobaron la sintaxis de SSH, el estado del servicio `estado`, su nivel de exposición y la programación del temporizador de respaldos.

![Verificaciones finales](evidencias/seguridad/05-verificacion-Final.png)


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