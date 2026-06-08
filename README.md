# Nube privada con Nextcloud sobre Ubuntu Server

Proyecto Fin de Ciclo — Administración de Sistemas Informáticos en Red (ASIR)
C.P.R. Liceo «La Paz»

**Autor:** Yago Losada Elcano
**Tutor:** Manuel Rico López

---

## Descripción

Este proyecto implementa una **nube privada de almacenamiento** basada en
[Nextcloud](https://nextcloud.com/), instalada sobre **Ubuntu Server 24.04 LTS**
y virtualizada con **VirtualBox**. El objetivo es ofrecer una alternativa propia
a servicios comerciales como Google Drive, Dropbox o OneDrive, manteniendo el
control total de los datos sin cuotas periódicas ni renunciar a la privacidad.

El servicio es accesible desde cualquier equipo de la red local mediante un
navegador web o la aplicación oficial para móvil, y ofrece almacenamiento de
archivos, compartición mediante enlaces, calendario, contactos, correo,
ofimática en línea, notas y mensajería.

## Características

- Almacenamiento y sincronización de archivos
- Compartición mediante enlaces (con contraseña y caducidad opcionales)
- Gestión multiusuario
- Calendario, Contactos, Correo, Nextcloud Office, Notas y Talk
- Acceso cifrado por HTTPS
- Acceso desde la aplicación móvil (Android / iOS)

## Requisitos

- VirtualBox
- Máquina virtual con Ubuntu Server 24.04 LTS (4 GB de RAM, 2 CPUs, 30 GB de disco)
- Conexión de red en modo **adaptador puente**

## Configuración del entorno

| Parámetro            | Valor             |
|----------------------|-------------------|
| Dirección IP         | 192.168.1.50      |
| Puerta de enlace     | 192.168.1.1       |
| Usuario del sistema  | yago              |
| Acceso al servicio   | https://192.168.1.50 |

## Instalación

Ejecuta el script de instalación incluido:

```bash
chmod +x install.sh
./install.sh
```

O bien, de forma manual:

```bash
# 1. Actualizar el sistema
sudo apt update && sudo apt upgrade -y

# 2. Instalar Nextcloud (incluye servidor web, PHP y base de datos)
sudo snap install nextcloud

# 3. Crear el administrador desde el navegador: https://192.168.1.50

# 4. Registrar el dominio de confianza
sudo nextcloud.occ config:system:set trusted_domains 1 --value=192.168.1.50

# 5. Activar HTTPS
sudo nextcloud.enable-https self-signed
```

> **Nota:** los pasos 4 y 5 solo funcionan **después** de crear la cuenta de
> administrador en el paso 3, ya que hasta entonces Nextcloud no está
> completamente instalado.

## Uso

1. Acceder a `https://192.168.1.50` desde un navegador.
2. Aceptar la advertencia del certificado autofirmado (cifrado correcto; el
   aviso aparece porque el certificado no lo emite una autoridad reconocida).
3. Iniciar sesión y utilizar el servicio: subir archivos, compartir, gestionar
   usuarios, calendario, etc.

## Copias de seguridad

Para generar una copia completa (base de datos, configuración y archivos):

```bash
chmod +x backup.sh
./backup.sh
```

Para restaurar una copia:

```bash
sudo nextcloud.import <ruta_de_la_copia>
```

## Estructura del repositorio

```
.
├── README.md          Documentación del proyecto
├── install.sh         Script de instalación de Nextcloud
├── backup.sh          Script de copia de seguridad
├── capturas/          Capturas de la instalación y el funcionamiento
└── docs/              Memoria del proyecto (PDF)
```

## Tecnologías utilizadas

- Ubuntu Server 24.04 LTS
- VirtualBox
- Nextcloud (paquete Snap)
- OpenSSH
- HTTPS (certificado autofirmado)
