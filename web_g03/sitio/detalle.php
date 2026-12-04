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
