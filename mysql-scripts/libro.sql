
CREATE TABLE `libro` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `paginas` int(11) NOT NULL,
  `fecha_publicacion` date NOT NULL,
  `editorial` varchar(100) NOT NULL,
  `idautor` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_libro_autor` (`idautor`),
  CONSTRAINT `fk_libro_autor` FOREIGN KEY (`idautor`) REFERENCES `autor` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



INSERT INTO `libros`.`libro`
(`titulo`, `paginas`, `fecha_publicacion`, `editorial`, `idautor`)
VALUES
('It', 1138, '1986-09-15', 'Viking Press', 1),
('The Shining', 447, '1977-01-28', 'Doubleday', 1),
('Carrie', 199, '1974-04-05', 'Doubleday', 1),
('Misery', 310, '1987-06-08', 'Viking Press', 1),
('Pet Sematary', 374, '1983-11-14', 'Doubleday', 1),
('Harry Potter and the Philosopher Stone', 223, '1997-06-26', 'Bloomsbury', 2),
('Harry Potter and the Chamber of Secrets', 251, '1998-07-02', 'Bloomsbury', 2),
('Harry Potter and the Prisoner of Azkaban', 317, '1999-07-08', 'Bloomsbury', 2),
('Harry Potter and the Goblet of Fire', 636, '2000-07-08', 'Bloomsbury', 2),
('Harry Potter and the Order of the Phoenix', 766, '2003-06-21', 'Bloomsbury', 2),
('Murder on the Orient Express', 256, '1934-01-01', 'Collins Crime Club', 3),
('And Then There Were None', 272, '1939-11-06', 'Collins Crime Club', 3),
('The Murder of Roger Ackroyd', 312, '1926-06-01', 'William Collins Sons', 3),
('Death on the Nile', 288, '1937-11-01', 'Collins Crime Club', 3),
('The ABC Murders', 256, '1936-01-06', 'Collins Crime Club', 3),
('Foundation', 255, '1951-06-01', 'Gnome Press', 4),
('I Robot', 253, '1950-12-02', 'Gnome Press', 4),
('Foundation and Empire', 247, '1952-10-01', 'Gnome Press', 4),
('Second Foundation', 210, '1953-01-01', 'Gnome Press', 4),
('The Gods Themselves', 288, '1972-03-01', 'Doubleday', 4),
('Cien anos de soledad', 417, '1967-05-30', 'Editorial Sudamericana', 5),
('El amor en los tiempos del colera', 368, '1985-09-05', 'Editorial Oveja Negra', 5),
('Cronica de una muerte anunciada', 122, '1981-01-01', 'Editorial La Oveja Negra', 5),
('El coronel no tiene quien le escriba', 96, '1961-01-01', 'Editorial Aguirre', 5),
('La hojarasca', 148, '1955-01-01', 'Ediciones S.L.B.', 5),
('Doctor Sleep', 531, '2013-09-24', 'Scribner', 1),
('11/22/63', 849, '2011-11-08', 'Scribner', 1),
('Harry Potter and the Half Blood Prince', 607, '2005-07-16', 'Bloomsbury', 2),
('Harry Potter and the Deathly Hallows', 607, '2007-07-21', 'Bloomsbury', 2),
('Crooked House', 256, '1949-03-01', 'Collins Crime Club', 3),
('Evil Under the Sun', 256, '1941-06-01', 'Collins Crime Club', 3),
('The Caves of Steel', 224, '1953-02-01', 'Doubleday', 4),
('The Naked Sun', 288, '1957-10-01', 'Doubleday', 4),
('Del amor y otros demonios', 176, '1994-01-01', 'Editorial Norma', 5),
('Memoria de mis putas tristes', 128, '2004-10-01', 'Random House', 5),
('The Stand', 823, '1978-10-03', 'Doubleday', 1),
('The Casual Vacancy', 503, '2012-09-27', 'Little Brown', 2),
('The Mysterious Affair at Styles', 296, '1920-10-01', 'John Lane', 3),
('Prelude to Foundation', 403, '1988-06-01', 'Doubleday', 4),
('El general en su laberinto', 285, '1989-01-01', 'Editorial Oveja Negra', 5);