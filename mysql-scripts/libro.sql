CREATE TABLE libros.libro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100),
    descripcion VARCHAR(100),
    portada VARCHAR(100),
    idautor INT
);


-- Cambia el tipo de dato de la columna descripcion a TEXT para permitir descripciones más largas
ALTER TABLE `libros`.`libro` 
CHANGE COLUMN `descripcion` `descripcion` TEXT NULL DEFAULT NULL ;



-- Agrega libros a la tabla libro
INSERT INTO libros.libro (titulo, descripcion, portada, idautor)
VALUES
('Cien Años de Soledad',
 'Historia de la familia Buendia en el pueblo de Macondo.',
 'cien.jpg',
 1),

('El Amor en los Tiempos del Colera',
 'Relato sobre un amor que perdura durante décadas.',
 'amor.jpg',
 1),

('Harry Potter y la Piedra Filosofal',
 'Un joven descubre que es mago y entra a Hogwarts.',
 'hp1.jpg',
 2),

('Harry Potter y la Camara Secreta',
 'Harry investiga misteriosos ataques en Hogwarts.',
 'hp2.jpg',
 2),

('It',
 'Un grupo de amigos enfrenta una entidad maligna.',
 'it.jpg',
 3),

('El Resplandor',
 'Un escritor y su familia viven sucesos aterradores en un hotel.',
 'shining.jpg',
 3),

('1984',
 'Un hombre lucha contra un gobierno totalitario y vigilante.',
 '1984.jpg',
 4),

('Rebelion en la Granja',
 'Animales se rebelan contra los humanos para gobernarse.',
 'farm.jpg',
 4),

('Viaje al Centro de la Tierra',
 'Expedicion hacia las profundidades del planeta.',
 'viaje.jpg',
 5),

('20,000 Leguas de Viaje Submarino',
 'Aventura submarina a bordo del Nautilus.',
 'leguas.jpg',
 5);


 -- agregando mas titulos

 INSERT INTO libros.libro (titulo, descripcion, portada, idautor)
VALUES

-- Gabriel García Márquez (idautor = 1)
('Cronica de una Muerte Anunciada',
 'Investigacion sobre un asesinato anunciado por todo un pueblo.',
 'cronica.jpg', 1),

('El Otoño del Patriarca',
 'Retrato de un dictador y su soledad en el poder.',
 'patriarca.jpg', 1),

('Del Amor y Otros Demonios',
 'Historia de una joven acusada de posesion demoniaca.',
 'demonios.jpg', 1),

('La Hojarasca',
 'Relato sobre la vida y muerte de un medico en Macondo.',
 'hojarasca.jpg', 1),

('El Coronel No Tiene Quien le Escriba',
 'Un coronel espera una pension que nunca llega.',
 'coronel.jpg', 1),

('Memoria de Mis Putas Tristes',
 'Reflexion sobre el amor y la vejez.',
 'memoria.jpg', 1),

-- J.K. Rowling (idautor = 2)
('Harry Potter y el Prisionero de Azkaban',
 'Harry descubre secretos sobre su pasado.',
 'hp3.jpg', 2),

('Harry Potter y el Caliz de Fuego',
 'Harry participa en un peligroso torneo magico.',
 'hp4.jpg', 2),

('Harry Potter y la Orden del Fenix',
 'Los estudiantes enfrentan nuevas amenazas.',
 'hp5.jpg', 2),

('Harry Potter y el Misterio del Principe',
 'Se revelan secretos sobre Voldemort.',
 'hp6.jpg', 2),

('Harry Potter y las Reliquias de la Muerte',
 'La batalla final contra Voldemort comienza.',
 'hp7.jpg', 2),

('Animales Fantasticos y Donde Encontrarlos',
 'Guia de criaturas magicas del mundo magico.',
 'animales.jpg', 2),

-- Stephen King (idautor = 3)
('Carrie',
 'Una adolescente desarrolla poderes telequineticos.',
 'carrie.jpg', 3),

('Misery',
 'Un escritor es retenido por una admiradora obsesiva.',
 'misery.jpg', 3),

('Cementerio de Animales',
 'Una familia descubre un misterioso cementerio.',
 'cementerio.jpg', 3),

('Doctor Sueño',
 'Continuacion de la historia de El Resplandor.',
 'doctor.jpg', 3),

('La Torre Oscura',
 'Un pistolero busca la legendaria Torre Oscura.',
 'torre.jpg', 3),

('Apocalipsis',
 'Una pandemia destruye gran parte de la humanidad.',
 'apocalipsis.jpg', 3),

-- George Orwell (idautor = 4)
('Homenaje a Cataluña',
 'Experiencias del autor durante la Guerra Civil Española.',
 'cataluna.jpg', 4),

('Sin Blanca en Paris y Londres',
 'Relato de pobreza en dos grandes ciudades.',
 'paris.jpg', 4),

('Los Dias de Birmania',
 'Critica al colonialismo britanico en Asia.',
 'birmania.jpg', 4),

('La Hija del Clerigo',
 'Historia de una mujer en busca de identidad.',
 'clerigo.jpg', 4),

('Que No Muera la Aspidistra',
 'Un hombre rechaza los valores materialistas.',
 'aspidistra.jpg', 4),

('Subir a por Aire',
 'Reflexion sobre los cambios sociales y personales.',
 'aire.jpg', 4),

-- Julio Verne (idautor = 5)
('La Vuelta al Mundo en 80 Dias',
 'Apuesta para recorrer el mundo en tiempo record.',
 '80dias.jpg', 5),

('De la Tierra a la Luna',
 'Proyecto para viajar a la Luna mediante un cañon.',
 'luna.jpg', 5),

('La Isla Misteriosa',
 'Supervivencia y aventura en una isla desconocida.',
 'isla.jpg', 5),

('Cinco Semanas en Globo',
 'Exploracion de Africa en globo aerostatico.',
 'globo.jpg', 5),

('Miguel Strogoff',
 'Mensajero del zar enfrenta peligros en Rusia.',
 'strogoff.jpg', 5),

('La Casa de Vapor',
 'Viaje extraordinario a traves de la India.',
 'vapor.jpg', 5);