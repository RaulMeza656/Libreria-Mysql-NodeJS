CREATE TABLE libros.autor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20),
    apellido VARCHAR(50)
);

-- Agrega autores a la tabla autor
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Gabriel', 'Garcia Marquez');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('J.K.', 'Rowling');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Stephen', 'King');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('George', 'Orwell');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Julio', 'Verne');


