sudo hostnamectl set-hostname web-g03
sudo timedatectl set-timezone America/Guayaquil

sudo apt purge -y apache2 apache2-*
sudo apt autoremove -y
sudo apt update
sudo apt install -y nginx php-fpm php-mysql php-mbstring php-zip php-gd php-json php-curl

PHP_INI=$(php -r "echo php_ini_loaded_file();" | sed 's|/cli/|/fpm/|')
sudo sed -i 's/^expose_php = On/expose_php = Off/' "$PHP_INI"
sudo sed -i 's/^display_errors = On/display_errors = Off/' "$PHP_INI"
sudo sed -i 's/^expose_php = On/expose_php = Off/' /etc/php/*/cli/php.ini
sudo sed -i 's/^display_errors = On/display_errors = Off/' /etc/php/*/cli/php.ini
sudo systemctl restart php*-fpm

sudo mkdir -p /etc/lemp-g03
sudo tee /etc/lemp-g03/db.php > /dev/null << 'EOF'
<?php
$db_host = '10.0.0.4';
$db_name = 'lemp_g03';
$db_user = 'app_g03';
$db_pass = 'AppGrupo03Ups2026!';
EOF

sudo chown -R root:www-data /etc/lemp-g03
sudo chmod 750 /etc/lemp-g03
sudo chmod 640 /etc/lemp-g03/db.php
sudo mkdir -p /var/www/lemp-g03/public
sudo rm -f /var/www/html/conexion.php

sudo tee /var/www/lemp-g03/public/index.php > /dev/null << 'EOF'
<?php
require_once '/etc/lemp-g03/db.php';
$pdo = new PDO("mysql:host=$db_host;dbname=$db_name;charset=utf8mb4", $db_user, $db_pass, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
]);
$stmt = $pdo->query("SELECT l.id, l.titulo, l.autor, l.anio, c.nombre AS categoria FROM libros l JOIN categorias c ON l.categoria_id = c.id ORDER BY l.id");
$libros = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!DOCTYPE html>
<html lang="es">
<head><meta charset="UTF-8"><title>Catálogo LEMP - Grupo 03</title></head>
<body>
<h1>Catálogo de Bibliografía Técnica - Grupo 03</h1>
<table border="1" cellpadding="6">
<tr><th>ID</th><th>Título</th><th>Autor</th><th>Categoría</th><th>Acción</th></tr>
<?php foreach ($libros as $libro): ?>
<tr>
  <td><?= htmlspecialchars($libro['id']) ?></td>
  <td><?= htmlspecialchars($libro['titulo']) ?></td>
  <td><?= htmlspecialchars($libro['autor']) ?></td>
  <td><?= htmlspecialchars($libro['categoria']) ?></td>
  <td><a href="detalle.php?id=<?= htmlspecialchars($libro['id']) ?>">Ver detalle</a></td>
</tr>
<?php endforeach; ?>
</table>
</body>
</html>
EOF

sudo tee /var/www/lemp-g03/public/detalle.php > /dev/null << 'EOF'
<?php
require_once '/etc/lemp-g03/db.php';
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
if (!$id) { die("ID no válido."); }

$pdo = new PDO("mysql:host=$db_host;dbname=$db_name;charset=utf8mb4", $db_user, $db_pass, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
]);
$stmt = $pdo->prepare("SELECT l.*, c.nombre AS categoria FROM libros l JOIN categorias c ON l.categoria_id = c.id WHERE l.id = :id");
$stmt->execute(['id' => $id]);
$libro = $stmt->fetch(PDO::FETCH_ASSOC);
if (!$libro) { die("Registro no encontrado."); }
?>
<!DOCTYPE html>
<html lang="es">
<head><meta charset="UTF-8"><title>Detalle del Libro</title></head>
<body>
<h1>Detalle del Registro</h1>
<table border="1" cellpadding="6">
<tr><th>ID</th><td><?= htmlspecialchars($libro['id']) ?></td></tr>
<tr><th>Título</th><td><?= htmlspecialchars($libro['titulo']) ?></td></tr>
<tr><th>Autor</th><td><?= htmlspecialchars($libro['autor']) ?></td></tr>
<tr><th>Año</th><td><?= htmlspecialchars($libro['anio']) ?></td></tr>
<tr><th>Categoría</th><td><?= htmlspecialchars($libro['categoria']) ?></td></tr>
</table>
<p><a href="index.php">Volver al listado</a></p>
</body>
</html>
EOF

sudo ln -sfn /usr/share/phpmyadmin /var/www/lemp-g03/public/phpmyadmin
sudo chown -R www-data:www-data /var/www/lemp-g03

SECRET=$(openssl rand -base64 24 | tr -dc 'a-zA-Z0-9' | head -c 32)
sudo tee /etc/phpmyadmin/conf.d/lemp-g03.php > /dev/null << EOF
<?php
\$cfg['blowfish_secret'] = '${SECRET}';
\$i = 1;
\$cfg['Servers'][\$i]['host'] = '10.0.0.4';
\$cfg['Servers'][\$i]['port'] = '3306';
\$cfg['Servers'][\$i]['auth_type'] = 'cookie';
\$cfg['Servers'][\$i]['AllowRoot'] = false;
\$cfg['Servers'][\$i]['AllowNoPassword'] = false;
EOF

sudo sed -i 's/# server_tokens off;/server_tokens off;/' /etc/nginx/nginx.conf
PHP_SOCK=$(ls /run/php/php*-fpm.sock | head -n 1)

sudo tee /etc/nginx/sites-available/lemp-g03 > /dev/null << EOF
server {
    listen 80;
    server_name lemp-g03.internal _;

    root /var/www/lemp-g03/public;
    index index.php index.html;

    access_log /var/log/nginx/access_lemp-g03.log;
    error_log /var/log/nginx/error_lemp-g03.log;

    location / {
        try_files \$uri \$uri/ =404;
    }

    location ~ \.php\$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:${PHP_SOCK};
    }

    location ^~ /phpmyadmin {
        alias /usr/share/phpmyadmin/;
        index index.php;

        location ~ ^/phpmyadmin/(.+\.php)\$ {
            alias /usr/share/phpmyadmin/\$1;
            fastcgi_pass unix:${PHP_SOCK};
            fastcgi_index index.php;
            include fastcgi_params;
            fastcgi_param SCRIPT_FILENAME \$request_filename;
        }
    }

    location ~ /\. {
        deny all;
    }
}
EOF

sudo rm -f /etc/nginx/sites-enabled/default
sudo ln -sfn /etc/nginx/sites-available/lemp-g03 /etc/nginx/sites-enabled/lemp-g03
sudo nginx -t && sudo systemctl reload nginx

sudo sed -i 's/^#*PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sudo systemctl restart ssh

sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw --force enable
