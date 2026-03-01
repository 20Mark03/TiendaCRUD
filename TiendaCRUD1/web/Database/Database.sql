CREATE DATABASE tienda;

CREATE TABLE productos(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    precio DOUBLE,
    stock INT
);
INSERT INTO productos (nombre, precio, stock)
VALUES ('Laptop', 25000, 5);

USE tienda;
SELECT * FROM productos;

