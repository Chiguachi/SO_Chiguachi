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

Se realizaron cambios de seguridad en el servidor para reducir riesgos y limitar los privilegios y recursos disponibles para los servicios.

### Resultados de Lynis

- **Índice inicial registrado:** 58.
- **Índice final:** 61.
- **Pruebas realizadas en la auditoría final:** 263.
- **Advertencias finales:** 2.

El índice final aumentó 3 puntos respecto al resultado inicial registrado. Esta comparación es orientativa, ya que no se conservó el informe completo de la auditoría inicial.

### Cambio 1: Endurecimiento del acceso SSH

- **Qué se cambió:** Se creó el archivo `99-hardening.conf` con límites para los intentos de autenticación, conexiones inactivas y desactivación del reenvío X11.
- **Por qué se realizó:** Para reducir intentos de acceso no autorizado y limitar funciones de SSH que no eran necesarias.
- **Cómo se comprobó:** Se ejecutó `sudo sshd -t` para validar la configuración y se reinició el servicio SSH.

### Cambio 2: Restricciones del servicio estado

- **Qué se cambió:** Se configuró el servicio `estado` con límites de memoria de 128 MiB y un máximo de 32 tareas, además de restricciones de ejecución.
- **Por qué se realizó:** Para limitar el consumo de recursos y reducir el impacto de posibles fallos o comportamientos inesperados del servicio.
- **Cómo se comprobó:** Se consultaron `MemoryMax` y `TasksMax` mediante `systemctl show` y se ejecutó `systemd-analyze security estado --no-pager`, que registró una exposición de 4.1.

### Cambio 3: Protección del almacenamiento de respaldos

- **Qué se cambió:** Se configuró el montaje de `/srv/respaldos` con las opciones `nosuid`, `nodev` y `noexec`.
- **Por qué se realizó:** Para impedir la ejecución de archivos desde ese volumen, evitar el uso de archivos especiales de dispositivo y desactivar el efecto de permisos SUID.
- **Cómo se comprobó:** Se consultaron las opciones del montaje mediante `findmnt -no OPTIONS /srv/respaldos`.

### Evidencias y resultados

El informe final de Lynis se encuentra en:

- `evidencias/seguridad/lynis-final.txt`
- `evidencias/seguridad/lynis-final-report.dat`

---

## 7. Evidencias del proyecto

Durante el desarrollo del proyecto se recopilaron capturas de pantalla que permiten comprobar los procedimientos realizados y el funcionamiento de los diferentes componentes del servidor Ubuntu Server.

Las evidencias se organizaron en carpetas según el área de configuración correspondiente, facilitando su consulta y verificación.

La estructura de evidencias es la siguiente:

- **`evidencias/usuarios/`**: contiene las capturas relacionadas con la creación de usuarios, asignación de privilegios, permisos y configuración de ACL del directorio `/srv/proyecto`.

- **`evidencias/servicios/`**: contiene las evidencias de la configuración y comprobación de los servicios del servidor, incluyendo el acceso mediante SSH.

- **`evidencias/almacenamiento/`**: contiene las capturas de la configuración de volúmenes LVM, grupos de volúmenes, puntos de montaje, opciones de seguridad y ejecución de respaldos y restauraciones.

- **`evidencias/docker/`**: contiene las evidencias de la creación, ejecución y comprobación del contenedor Docker, incluyendo sus restricciones de recursos y disponibilidad del servicio.

- **`evidencias/seguridad/`**: contiene los resultados de las auditorías realizadas con Lynis, las herramientas de seguridad instaladas, la configuración de SSH, el análisis de archivos SUID y las verificaciones finales del sistema.

Estas evidencias complementan la documentación técnica y permiten demostrar que las configuraciones y pruebas descritas fueron realizadas en el servidor.

---

## 8. Conclusiones

El desarrollo de este proyecto permitió aplicar los conocimientos adquiridos en la asignatura de Sistemas Operativos mediante la instalación, configuración, administración y aseguramiento de un servidor Ubuntu Server virtualizado en VirtualBox.

Durante el proceso se trabajó con la administración de usuarios y grupos, la asignación de permisos, la configuración de privilegios mediante sudo y el uso de ACL para controlar el acceso a los recursos del sistema.

También se configuraron servicios administrados por systemd, estableciendo mecanismos de recuperación ante fallos y límites de consumo de memoria y procesos. Esto permitió comprender la importancia de controlar los recursos y garantizar la disponibilidad de los servicios.

En el apartado de almacenamiento se implementaron volúmenes lógicos mediante LVM, puntos de montaje con opciones de seguridad y mecanismos automatizados de respaldo. Además, se realizó una prueba de eliminación y restauración de archivos para comprobar la recuperación de la información y la conservación de sus permisos ACL.

Por otra parte, se utilizó Docker para ejecutar un servicio aislado, aplicando restricciones de memoria y ejecución con un usuario sin privilegios administrativos. Esto permitió comprender la utilidad de la virtualización basada en contenedores para desplegar servicios de manera controlada.

Finalmente, se realizaron medidas de endurecimiento del sistema mediante la configuración de SSH, la revisión de permisos especiales SUID y auditorías de seguridad con Lynis. El índice de endurecimiento registrado pasó de 58 en la evaluación inicial a 61 en la evaluación final.

Una de las principales dificultades fue comprender y relacionar las diferentes herramientas de administración del sistema operativo. Sin embargo, mediante la ejecución de comandos, la revisión de configuraciones y las pruebas de funcionamiento fue posible solucionar los inconvenientes y completar las actividades propuestas.

En conclusión, el proyecto permitió fortalecer los conocimientos prácticos sobre administración de servidores Linux, seguridad informática, almacenamiento, automatización, servicios y contenedores, comprendiendo la importancia de documentar y verificar cada configuración para facilitar la reproducción y el mantenimiento de un entorno de producción.