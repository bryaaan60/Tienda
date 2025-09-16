CREATE DATABASE bd_prendas_tienda;

use bd_prendas_tienda;

CREATE TABLE prendas ( 
id_prenda INT AUTO_INCREMENT PRIMARY KEY, 
Nombre_producto VARCHAR(100) NOT NULL, 
Descripcion TEXT, 
Categoria VARCHAR(50), 
Material VARCHAR(50), 
Color VARCHAR(30), 
Precio DECIMAL(10,2) NOT NULL, 
Stock INT NOT NULL, 
Talla VARCHAR(10),
Genero ENUM('Hombre', 'Mujer', 'Unisex'), 
Imagen VARCHAR(200)
);



drop table productos
CREATE TABLE productos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100),
  precio DECIMAL(10,2),
  categoria VARCHAR(50),
  marca VARCHAR(50),
  imagen VARCHAR(255)
);
INSERT INTO productos (nombre, precio, categoria, marca, imagen) VALUES
('Camiseta Negra', 25.00, 'Ropa', 'Nike', 'https://via.placeholder.com/200x150?text=Camiseta+Negra'),
('Auriculares Inalámbricos', 80.00, 'Tecnología', 'HP', 'https://via.placeholder.com/200x150?text=Auriculares'),
('Reloj Deportivo', 60.00, 'Accesorios', 'Nike', 'https://via.placeholder.com/200x150?text=Reloj+Deportivo'),
('Laptop Gamer', 1500.00, 'Tecnología', 'Asus', 'https://via.placeholder.com/200x150?text=Laptop+Gamer'),
('Chaqueta Invierno', 120.00, 'Ropa', 'Nike', 'https://via.placeholder.com/200x150?text=Chaqueta'),
('Teclado Mecánico', 70.00, 'Tecnología', 'Dell', 'https://via.placeholder.com/200x150?text=Teclado'),
('Zapatillas Running', 90.00, 'Ropa', 'Nike', 'https://via.placeholder.com/200x150?text=Zapatillas'),
('Mochila Deportiva', 40.00, 'Accesorios', 'HP', 'https://via.placeholder.com/200x150?text=Mochila'),
('Monitor 27 pulgadas', 200.00, 'Tecnología', 'Dell', 'https://via.placeholder.com/200x150?text=Monitor+27'),
('Mouse Gamer', 45.00, 'Tecnología', 'Asus', 'https://via.placeholder.com/200x150?text=Mouse+Gamer'),
('Sudadera Gris', 55.00, 'Ropa', 'Nike', 'https://via.placeholder.com/200x150?text=Sudadera'),
('Cámara Web HD', 95.00, 'Tecnología', 'HP', 'https://via.placeholder.com/200x150?text=Camara+Web'),
('Smartwatch', 180.00, 'Accesorios', 'Dell', 'https://via.placeholder.com/200x150?text=Smartwatch'),
('Polo Deportivo', 30.00, 'Ropa', 'Nike', 'https://via.placeholder.com/200x150?text=Polo+Deportivo'),
('Impresora Multifunción', 250.00, 'Tecnología', 'HP', 'https://via.placeholder.com/200x150?text=Impresora'),
('Cargador Portátil', 35.00, 'Accesorios', 'Asus', 'https://via.placeholder.com/200x150?text=Cargador'),
('Pantalón Jeans', 65.00, 'Ropa', 'Nike', 'https://via.placeholder.com/200x150?text=Jeans'),
('Router WiFi 6', 130.00, 'Tecnología', 'Dell', 'https://via.placeholder.com/200x150?text=Router+WiFi6'),
('Bolso Deportivo', 50.00, 'Accesorios', 'Nike', 'https://via.placeholder.com/200x150?text=Bolso'),
('Laptop Ultrabook', 1100.00, 'Tecnología', 'HP', 'https://via.placeholder.com/200x150?text=Ultrabook');


CREATE TABLE productos_hombre (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100),
  precio DECIMAL(10,2),
  categoria VARCHAR(50),
  marca VARCHAR(50),
  imagen VARCHAR(255)
);
INSERT INTO productos_hombre (nombre, precio, categoria, marca, imagen) VALUES
('Camiseta Negra', 25.00, 'Ropa', 'Nike', 'img/polo.png'),
('Auriculares Inalámbricos', 80.00, 'Tecnología', 'HP', 'img/polo.png'),
('Reloj Deportivo', 60.00, 'Accesorios', 'Nike', 'img/polo.png'),
('Laptop Gamer', 1500.00, 'Tecnología', 'Asus', 'img/polo.png'),
('Chaqueta Invierno', 120.00, 'Ropa', 'Nike', 'img/polo.png'),
('Teclado Mecánico', 70.00, 'Tecnología', 'Dell', 'img/polo.png'),
('Zapatillas Running', 90.00, 'Ropa', 'Nike', 'img/polo.png'),
('Mochila Deportiva', 40.00, 'Accesorios', 'HP', 'img/polo.png'),
('Monitor 27 pulgadas', 200.00, 'Tecnología', 'Dell', 'img/polo.png'),
('Mouse Gamer', 45.00, 'Tecnología', 'Asus', 'img/polo.png'),
('Sudadera Gris', 55.00, 'Ropa', 'Nike', 'img/polo.png'),
('Cámara Web HD', 95.00, 'Tecnología', 'HP', 'img/polo.png'),
('Smartwatch', 180.00, 'Accesorios', 'Dell', 'img/polo.png'),
('Polo Deportivo', 30.00, 'Ropa', 'Nike', 'img/polo.png'),
('Impresora Multifunción', 250.00, 'Tecnología', 'HP', 'img/polo.png'),
('Cargador Portátil', 35.00, 'Accesorios', 'Asus', 'img/polo.png'),
('Pantalón Jeans', 65.00, 'Ropa', 'Nike', 'img/polo.png'),
('Router WiFi 6', 130.00, 'Tecnología', 'Dell', 'img/polo.png'),
('Bolso Deportivo', 50.00, 'Accesorios', 'Nike', ''),
('Laptop Ultrabook', 1100.00, 'Tecnología', 'HP', '');
CREATE TABLE productos_mujer (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100),
  precio DECIMAL(10,2),
  categoria VARCHAR(50),
  marca VARCHAR(50),
  imagen VARCHAR(255)
);
INSERT INTO productos_mujer (nombre, precio, categoria, marca, imagen) VALUES
('Camiseta Negra', 25.00, 'Ropa', 'Nike', 'img/pant_mujer.png'),
('Auriculares Inalámbricos', 80.00, 'Tecnología', 'HP', 'img/pant_mujer.png'),
('Reloj Deportivo', 60.00, 'Accesorios', 'Nike', 'img/pant_mujer.png'),
('Laptop Gamer', 1500.00, 'Tecnología', 'Asus', 'img/pant_mujer.png'),
('Chaqueta Invierno', 120.00, 'Ropa', 'Nike', 'img/pant_mujer.png'),
('Teclado Mecánico', 70.00, 'Tecnología', 'Dell', 'img/pant_mujer.png'),
('Zapatillas Running', 90.00, 'Ropa', 'Nike', 'img/pant_mujer.png'),
('Mochila Deportiva', 40.00, 'Accesorios', 'HP', 'img/pant_mujer.png'),
('Monitor 27 pulgadas', 200.00, 'Tecnología', 'Dell', 'img/pant_mujer.png'),
('Mouse Gamer', 45.00, 'Tecnología', 'Asus', 'img/pant_mujer.png'),
('Sudadera Gris', 55.00, 'Ropa', 'Nike', 'img/pant_mujer.png'),
('Cámara Web HD', 95.00, 'Tecnología', 'HP', 'img/pant_mujer.png'),
('Smartwatch', 180.00, 'Accesorios', 'Dell', 'img/pant_mujer.png'),
('Polo Deportivo', 30.00, 'Ropa', 'Nike', 'img/pant_mujer.png'),
('Impresora Multifunción', 250.00, 'Tecnología', 'HP', 'img/pant_mujer.png'),
('Cargador Portátil', 35.00, 'Accesorios', 'Asus', 'img/pant_mujer.png'),
('Pantalón Jeans', 65.00, 'Ropa', 'Nike', 'img/pant_mujer.png'),
('Router WiFi 6', 130.00, 'Tecnología', 'Dell', 'img/pant_mujer.png'),
('Bolso Deportivo', 50.00, 'Accesorios', 'Nike', 'img/pant_mujer.png'),
('Laptop Ultrabook', 1100.00, 'Tecnología', 'HP', 'img/pant_mujer.png');


CREATE TABLE productos_niño (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100),
  precio DECIMAL(10,2),
  categoria VARCHAR(50),
  marca VARCHAR(50),
  imagen VARCHAR(255)
);

INSERT INTO productos_niño (nombre, precio, categoria, marca, imagen) VALUES
('Camiseta Negra', 25.00, 'Ropa', 'Nike', 'img/conj_niño.png'),
('Auriculares Inalámbricos', 80.00, 'Tecnología', 'HP', 'img/conj_niño.png'),
('Reloj Deportivo', 60.00, 'Accesorios', 'Nike', 'img/conj_niño.png'),
('Laptop Gamer', 1500.00, 'Tecnología', 'Asus', 'img/conj_niño.png'),
('Chaqueta Invierno', 120.00, 'Ropa', 'Nike', 'img/conj_niño.png'),
('Teclado Mecánico', 70.00, 'Tecnología', 'Dell', 'img/conj_niño.png'),
('Zapatillas Running', 90.00, 'Ropa', 'Nike', 'img/conj_niño.png'),
('Mochila Deportiva', 40.00, 'Accesorios', 'HP', 'img/conj_niño.png'),
('Monitor 27 pulgadas', 200.00, 'Tecnología', 'Dell', 'img/conj_niño.png'),
('Mouse Gamer', 45.00, 'Tecnología', 'Asus', 'img/conj_niño.png'),
('Sudadera Gris', 55.00, 'Ropa', 'Nike', 'img/conj_niño.png'),
('Cámara Web HD', 95.00, 'Tecnología', 'HP', 'img/conj_niño.png'),
('Smartwatch', 180.00, 'Accesorios', 'Dell', 'img/conj_niño.png'),
('Polo Deportivo', 30.00, 'Ropa', 'Nike', 'img/conj_niño.png'),
('Impresora Multifunción', 250.00, 'Tecnología', 'HP', 'img/conj_niño.png'),
('Cargador Portátil', 35.00, 'Accesorios', 'Asus', 'img/conj_niño.png'),
('Pantalón Jeans', 65.00, 'Ropa', 'Nike', 'img/conj_niño.png'),
('Router WiFi 6', 130.00, 'Tecnología', 'Dell', 'img/conj_niño.png'),
('Bolso Deportivo', 50.00, 'Accesorios', 'Nike', 'img/conj_niño.png'),
('Laptop Ultrabook', 1100.00, 'Tecnología', 'HP', 'img/conj_niño.png');

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(255) NOT NULL
);

drop table carrito
select * from usuarios
CREATE TABLE carrito (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);
