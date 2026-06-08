ALTER TABLE libros.libro
ADD CONSTRAINT fk_autor
FOREIGN KEY (idautor)
REFERENCES libros.autor(id);



