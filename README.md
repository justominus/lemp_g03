# Implementación de una pila LEMP en dos servidores – Grupo 03

## Universidad Politécnica Salesiana

- **Carrera:** Computación
- **Asignatura:** Administración de Sistemas Operativos
- **Proyecto:** Primer parcial
- **Grupo:** 03

## 1. Descripción del proyecto

El proyecto consiste en la implementación de una arquitectura LEMP distribuida en dos servidores virtuales Ubuntu Server alojados en Microsoft Azure.

Se desarrolló un catálogo de bibliografía técnica que permite consultar un listado de libros y visualizar la información detallada de cada registro. La administración de los datos se realiza mediante phpMyAdmin.

## 2. Integrantes y responsabilidades

| Integrante | Responsabilidad | GitHub |
|---|---|---|
| Mario Zurita | Coordinación e informe técnico | danielg69pzurita-max |
| Alex Dubert | Servidor de base de datos | justominus |
| Marissa Pozo | Servidor web y aplicación PHP | Marissa-creator4 |
| Rony Cedeño | Seguridad y pruebas | RonyCede558 |

## 3. Arquitectura

La infraestructura está compuesta por dos servidores virtuales conectados mediante una red privada de Microsoft Azure.

| Característica | Servidor WEB | Servidor BD |
|---|---|---|
| Hostname | web-g03 | db-g03 |
| IP privada | 10.0.0.5 | 10.0.0.4 |
| Sistema operativo | Ubuntu Server 26.04.1 LTS | Ubuntu Server 26.04.1 LTS |
| Servicios | Nginx, PHP-FPM, phpMyAdmin | MariaDB |
| Puerto de aplicación | TCP 80 | TCP 3306 |

El servidor web procesa las solicitudes HTTP y establece la comunicación con MariaDB mediante la red privada.

## 4. Tecnologías utilizadas

- Ubuntu Server 26.04.1 LTS
- Microsoft Azure
- Nginx
- PHP 8.5
- PHP-FPM
- MariaDB
- phpMyAdmin
- UFW
- SSH
- Git y GitHub

## 5. Aplicación web

El sistema implementado corresponde a un catálogo de bibliografía técnica.

Sus funcionalidades principales son:

- Listado de libros.
- Consulta de información detallada.
- Clasificación por categorías.
- Administración de registros mediante phpMyAdmin.
- Conexión con una base de datos remota.

Nombre de dominio interno: `lemp-g03.internal`.

## 6. Base de datos

Nombre: `lemp_g03`.

El modelo relacional contiene dos tablas:

- `categorias`: almacena las categorías bibliográficas.
- `libros`: almacena la información de los libros y su categoría correspondiente.

Las tablas utilizan el motor InnoDB y una relación mediante clave foránea.

El esquema inicial contiene cinco categorías y diez libros. Durante las pruebas funcionales se incorporó un registro adicional.

## 7. Seguridad

Se implementaron y verificaron los siguientes controles:

| Código | Control | Resultado |
|---|---|---|
| S1 | Restricción del acceso SSH como root | Cumplido |
| S2 | Firewall UFW y control de conexiones entrantes | Parcial |
| S3 | Escucha privada de MariaDB | Cumplido |
| S4 | Configuración segura de MariaDB | Cumplido |
| S5 | Privilegios diferenciados de usuarios | Verificado |
| S6 | Protección del archivo de credenciales | Cumplido |
| S7 | Configuración segura de Nginx y PHP | Cumplido |
| S8 | Restricciones de autenticación en phpMyAdmin | Cumplido |

UFW permanece activo en ambos servidores con una política de denegación de conexiones entrantes por defecto. La restricción específica del origen SSH requiere una verificación adicional.

Las credenciales y los secretos de autenticación no se incluyen en los archivos publicados.

## 8. Pruebas funcionales

| Código | Prueba | Resultado |
|---|---|---|
| P1 | Comunicación entre servidores | Satisfactorio |
| P2 | Servicios Nginx y PHP-FPM | Satisfactorio |
| P3 | Servicio MariaDB | Satisfactorio |
| P4 | Listado de libros | Satisfactorio |
| P5 | Detalle de libros | Satisfactorio |
| P6 | Acceso a phpMyAdmin | Satisfactorio |
| P7 | Inserción y visualización de registros | Satisfactorio |
| P8 | Ausencia de Apache | Satisfactorio |
| P9 | Persistencia después del reinicio | Satisfactorio |
| P10 | Conectividad TCP entre servidores | Satisfactorio |

Las pruebas posteriores al reinicio confirmaron que los servicios permanecieron activos y habilitados, y que el catálogo conservó los registros almacenados.

## 9. Estructura del repositorio

El repositorio se organiza de acuerdo con la distribución de los servicios implementados en los dos servidores virtuales.

```text
lemp-g03/
├── README.md
├── .gitignore
├── db-g03/
│   ├── comandos.md
│   ├── schema.sql
│   └── config/
│       ├── 50-server.cnf
│       ├── usuarios-permisos.sql
│       └── ufw-bd.txt
└── web-g03/
    ├── comandos.md
    ├── sitio/
    └── config/
        ├── lemp-g03.conf
        ├── nginx.conf
        ├── php.ini
        ├── www.conf
        ├── phpmyadmin-lemp-g03.php
        ├── db.php.example
        └── ufw-web.txt
```

### Servidor de base de datos

- `db-g03/comandos.md`: comandos utilizados durante la instalación, configuración y verificación de MariaDB.
- `db-g03/schema.sql`: creación de la base de datos, tablas y registros iniciales.
- `db-g03/config/`: configuración de MariaDB, documentación de usuarios y privilegios y reglas del firewall UFW.

### Servidor web

- `web-g03/comandos.md`: comandos utilizados durante la instalación, configuración y verificación de los servicios web.
- `web-g03/sitio/`: código fuente de la aplicación web.
- `web-g03/config/`: archivos de configuración de Nginx, PHP, PHP-FPM, phpMyAdmin, modelo de conexión a MariaDB y reglas del firewall UFW.

Los archivos de configuración se incluyen con fines documentales. Las contraseñas, claves privadas, hashes de autenticación y secretos reales no se incluyen en las versiones publicadas.

## 10. Resultados

Se implementó una arquitectura LEMP distribuida, con separación entre los servicios web y de base de datos.

Las diez pruebas funcionales permitieron comprobar la comunicación entre servidores, el funcionamiento del catálogo, la administración de registros y la persistencia de los servicios después del reinicio.

## 11. Repositorio

https://github.com/justominus/lemp_g03

Proyecto académico desarrollado por el Grupo 03 de la Universidad Politécnica Salesiana.
