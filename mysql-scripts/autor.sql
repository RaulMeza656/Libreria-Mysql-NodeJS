
 CREATE TABLE `autor` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Agrega autores a la tabla autor
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Stephen', 'King');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Joanne', 'Rowling');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Agatha', 'Christie');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Isaac', 'Asimov');
INSERT INTO `libros`.`autor` (`nombre`, `apellido`) VALUES ('Gabriel Garcia', 'Marquez');
