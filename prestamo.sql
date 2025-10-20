CREATE DATABASE IF NOT EXISTS prestamo;
USE prestamo;

CREATE TABLE IF NOT EXISTS laptops (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_serie VARCHAR(100) NOT NULL UNIQUE,
    marca VARCHAR(50),
    modelo VARCHAR(50),
    estado ENUM('Disponible','Prestada','Perdida','Dañada') DEFAULT 'Disponible'
);

CREATE TABLE IF NOT EXISTS prestamos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(100) NOT NULL,
    tipo_usuario ENUM('Estudiante','Profesor') DEFAULT 'Estudiante',
    id_laptop INT NOT NULL,
    fecha_prestamo DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_devolucion DATETIME DEFAULT NULL,
    observaciones TEXT NULL,
    FOREIGN KEY (id_laptop) REFERENCES laptops(id)
);
