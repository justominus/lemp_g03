# Proyecto Primer Parcial — Pila LEMP en Dos Servidores (`lemp-g03`)

**Asignatura:** Administración de Sistemas Operativos (Carrera de Computación — UPS)  
**Docente:** Ing. Rodrigo Tufiño  
**Número de grupo:** `g03`  
**Plataforma:** Ubuntu Server 26.04 (Zona horaria `America/Guayaquil`)

---

## Integrantes y distribución de roles

| Integrante | Rol principal | Usuario de GitHub |
| :--- | :--- | :--- |
| **Mario Zurita** | Coordinación e informe | — |
| **Alex Dubert** | Servidor de base de datos (`db-g03`) | `@justominus` |
| **Marissa Pozo** | Servidor web y PHP (`web-g03`) | `@Marissa-creator4` |
| **Rony Cedeño** | Seguridad y pruebas | `@RonyCede558` |

---

## Servidores e IPs

| Hostname | IP asignada | Función principal | Puertos habilitados |
| :--- | :--- | :--- | :--- |
| `web-g03` *(en proceso)* | *En proceso* | Servidor web (Nginx, PHP-FPM, sitio PHP y phpMyAdmin) | `22/tcp`, `80/tcp` |
| `db-g03` | `192.168.64.5` | Servidor de base de datos (MariaDB `lemp_g03`) | `22/tcp`, `3306/tcp` (solo desde `IP_WEB`) |

---

## Descripción breve de la arquitectura

La solución separa el servidor web del servidor de base de datos para que el navegador del cliente nunca se comunique directamente con MariaDB:

1. **Cliente (`lemp-g03.internal`):** Realiza peticiones HTTP al puerto `80` del servidor web (`web-g03`).
2. **Servidor web (`web-g03`):** Nginx escucha en el puerto `80`, atiende el sitio PHP en `/var/www/lemp-g03/public` (`index.php` y `detalle.php`) y publica `phpMyAdmin` en `/phpmyadmin`, delegando la ejecución PHP a PHP-FPM mediante socket UNIX. Las credenciales de conexión se almacenan fuera del directorio público en `/etc/lemp-g03/db.php`.
3. **Servidor de base de datos (`db-g03` - `192.168.64.5`):** MariaDB escucha únicamente en su IP privada (`192.168.64.5`) y puerto `3306`, aceptando conexiones exclusivamente desde la IP del servidor web con usuarios de privilegios mínimos (`app_g03` con `SELECT` para el sitio y `admin_g03` para administración desde `phpMyAdmin`).

```text
[MV Cliente] --(HTTP :80)--> [web-g03: Nginx + PHP-FPM + phpMyAdmin] --(MariaDB :3306)--> [db-g03 (192.168.64.5): MariaDB (lemp_g03)]
