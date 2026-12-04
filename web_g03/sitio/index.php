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
