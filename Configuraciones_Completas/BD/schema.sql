CREATE DATABASE IF NOT EXISTS lemp_g03 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lemp_g03;

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE libros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    anio INT NOT NULL,
    categoria_id INT NOT NULL,
    CONSTRAINT fk_libro_categoria FOREIGN KEY (categoria_id) REFERENCES categorias(id)
) ENGINE=InnoDB;

INSERT INTO categorias (nombre) VALUES
('Sistemas Operativos'), ('Redes de Computadores'), ('Bases de Datos'),
('Seguridad Informática'), ('Programación Web');

INSERT INTO libros (titulo, autor, anio, categoria_id) VALUES
('Sistemas Operativos Modernos', 'Andrew Tanenbaum', 2022, 1),
('Fundamentos de Linux y Shell', 'William Shotts', 2021, 1),
('Redes de Computadoras', 'James Kurose', 2021, 2),
('TCP/IP Illustrated', 'Kevin Fall', 2020, 2),
('Fundamentos de Bases de Datos', 'Abraham Silberschatz', 2020, 3),
('MariaDB High Performance', 'Pierre Mavro', 2019, 3),
('Criptografía y Seguridad en Redes', 'William Stallings', 2021, 4),
('Hardening de Servidores Linux', 'Donald Tevault', 2023, 4),
('PHP y MySQL Desarrollo Web', 'Luke Welling', 2022, 5),
('Arquitectura de Aplicaciones Web', 'Martin Fowler', 2020, 5);
