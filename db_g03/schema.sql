-- Crear base de datos con soporte completo UTF-8
CREATE DATABASE IF NOT EXISTS lemp_g03
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE lemp_g03;

-- Tabla secundaria (mínimo 5 registros)
CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    ubicacion VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla principal relacionada por clave foránea (mínimo 10 registros)
CREATE TABLE equipos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(120) NOT NULL,
    marca VARCHAR(60) NOT NULL,
    estado ENUM('Operativo', 'Mantenimiento', 'Baja') NOT NULL DEFAULT 'Operativo',
    especificaciones TEXT NOT NULL,
    fecha_ingreso DATE NOT NULL,
    categoria_id INT NOT NULL,
    CONSTRAINT fk_equipos_categoria
        FOREIGN KEY (categoria_id) REFERENCES categorias(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertar 5 registros en la tabla secundaria (categorias)
INSERT INTO categorias (nombre, ubicacion) VALUES
('Computadores de Escritorio', 'Laboratorio A - Planta Baja'),
('Servidores y Redes', 'Cuarto de Datos - Piso 1'),
('Microcontroladores y IoT', 'Laboratorio de Electrónica'),
('Periféricos y Monitores', 'Bodega Técnica'),
('Equipos Portátiles', 'Sala de Préstamos');

-- Insertar 10 registros en la tabla principal (equipos)
INSERT INTO equipos (codigo, nombre, marca, estado, especificaciones, fecha_ingreso, categoria_id) VALUES
('LAB-001', 'Estación de Trabajo Dell OptiPlex 7090', 'Dell', 'Operativo', 'Intel Core i7-11700, 16GB RAM DDR4, 512GB NVMe SSD', '2025-02-10', 1),
('LAB-002', 'Servidor Rack PowerEdge R450', 'Dell', 'Operativo', 'Intel Xeon Silver 4310, 64GB RAM ECC, 2TB RAID 1', '2025-01-15', 2),
('LAB-003', 'Switch Administrable 24 Puertos Gigabit', 'Cisco', 'Operativo', 'Catalyst 2960-X, 24 puertos PoE+, 4 SFP', '2024-11-20', 2),
('LAB-004', 'Kit de Desarrollo ESP32 DevKit V1', 'Espressif', 'Operativo', 'Dual-Core 240MHz, Wi-Fi + Bluetooth, 30 pines', '2026-01-12', 3),
('LAB-005', 'Monitor IPS 24 pulgadas Full HD', 'LG', 'Operativo', 'Resolución 1920x1080, 75Hz, HDMI y DisplayPort', '2025-05-03', 4),
('LAB-006', 'Laptop ThinkPad T14 Gen 3', 'Lenovo', 'Mantenimiento', 'AMD Ryzen 7 PRO, 16GB RAM, pantalla táctil 14"', '2024-09-18', 5),
('LAB-007', 'Placa Arduino Mega 2560 Rev3', 'Arduino', 'Operativo', 'ATmega2560, 54 pines digitales E/S, 16 entradas analógicas', '2026-02-01', 3),
('LAB-008', 'Estación HP ProDesk 400 G7', 'HP', 'Operativo', 'Intel Core i5-10500, 16GB RAM, 512GB SSD', '2025-03-22', 1),
('LAB-009', 'Router Empresarial MikroTik RB4011', 'MikroTik', 'Operativo', '10 puertos Gigabit, SFP+ 10Gbps, RouterOS L5', '2025-06-14', 2),
('LAB-010', 'Laptop Latitude 5430', 'Dell', 'Baja', 'Intel Core i5-1235U, 8GB RAM, falla en tarjeta madre', '2023-08-30', 5);
