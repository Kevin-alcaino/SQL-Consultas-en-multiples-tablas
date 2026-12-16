CREATE DATABASE Desafio3_Kevin_ALcaino_997;
--\c Desafio3_Kevin_ALcaino_997;

-- 1) CREACIÓN DE TABLAS USUARIOS, POSTS Y COMENTARIOS.

-- TABLA USUARIOS: id, correo, nombre, apellido, rol.
CREATE TABLE usuarios (
  id SERIAL, 
  correo VARCHAR(50), 
  nombre VARCHAR(50) ,
  apellido VARCHAR(50) ,
  rol VARCHAR(50)
);
-- SE INSERTAN 5 USUARIOS EN LA TABLA USUARIOS.
INSERT INTO usuarios (correo, nombre, apellido, rol) VALUES
  ('admin@correo.cl', 'Camila', 'Rojas', 'administrador'),
  ('juan.perez@correo.cl', 'Juan', 'Perez', 'usuario'),
  ('maria.lopez@correo.cl', 'Maria', 'Lopez', 'usuario'),
  ('carlos.diaz@correo.cl', 'Carlos', 'Diaz', 'usuario'),
  ('lucia.vera@correo.cl', 'Lucia', 'Vera', 'usuario');

--TABLA POSTS: id, titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id.
CREATE TABLE posts (
  id SERIAL,
  titulo VARCHAR(50),
  contenido TEXT,
  fecha_creacion TIMESTAMP,
  fecha_actualizacion TIMESTAMP,
  destacado BOOLEAN,
  usuario_id BIGINT
);
-- SE INSERTAN 5 POSTS EN LA TABLA POSTS.
INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id) VALUES
  ('Guia inicial', 'Primeros pasos en SQL', '2026-01-10 10:00:00', '2026-01-10 10:00:00', true, 1),
  ('Novedades', 'Nuevas Tecnologias', '2026-01-12 11:30:00', '2026-01-12 11:30:00', false, 1),
  ('Tips de SQL', 'Atajos y mejores prácticas', '2026-01-15 09:15:00', '2026-01-15 09:15:00', true, 2),
  ('Consultas JOIN', 'Operaciones de unión entre tablas', '2026-01-18 16:45:00', '2026-01-18 16:45:00', false, 2),
  ('Borrador sin autor', 'Contenido Anonimo', '2026-01-20 14:00:00', '2026-01-20 14:00:00', false, NULL);


--TABLA COMENTARIOS: id, contenido, fecha_creacion, usuario_id, post_id.
CREATE TABLE comentarios (
  id SERIAL,
  contenido TEXT,
  fecha_creacion TIMESTAMP,
  usuario_id BIGINT,
  post_id BIGINT
);
-- SE INSERTAN 5 COMENTARIOS EN LA TABLA COMENTARIOS.
INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id) VALUES
  ('Excelente guia', '2026-01-11 08:20:00', 1, 1),
  ('Muy util gracias', '2026-01-11 09:10:00', 2, 1),
  ('Me sirvio bastante', '2026-01-11 12:00:00', 3, 1),
  ('Buen articulo', '2026-01-13 15:05:00', 1, 2),
  ('Esperando mas temas', '2026-01-13 17:40:00', 2, 2);

-- 2) Cruza los datos de la tabla usuarios y posts, mostrando las siguientes columnas: nombre y email del usuario junto al título y contenido del post.
SELECT usuarios.nombre, usuarios.correo, posts.titulo, posts.contenido
 FROM usuarios 
 INNER JOIN posts 
 ON usuarios.id = posts.usuario_id;



-- 3) Muestra el id, título y contenido de los posts de los administradores. El administrador puede ser cualquier id.
SELECT posts.id, posts.titulo,  posts.contenido 
FROM posts 
INNER JOIN usuarios 
ON usuarios.id = posts.usuario_id 
WHERE usuarios.rol = 'administrador';

-- 4) Cuenta la cantidad de posts de cada usuario. La tabla resultante debe mostrar el id e email del usuario junto con la cantidad de posts de cada usuario.
SELECT usuarios.id, usuarios.correo, COUNT(posts.id) AS cantidad_posts
FROM usuarios
LEFT JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.correo;

-- 5) Muestra el email del usuario que ha creado más posts. Aquí la tabla resultante tiene un único registro y muestra solo el email.
SELECT usuarios.correo
FROM usuarios
INNER JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.correo     
ORDER BY COUNT(posts.id) DESC
LIMIT 1;

-- 6) Muestra la fecha del último post de cada usuario.
SELECT usuarios.id, usuarios.correo, MAX(posts.fecha_creacion) AS fecha_ultimo_post
FROM usuarios
LEFT JOIN posts ON usuarios.id = posts.usuario_id 
GROUP BY usuarios.id, usuarios.correo;

-- 7) Muestra el título y contenido del post (artículo) con más comentarios
SELECT posts.titulo, posts.contenido
FROM posts 
INNER JOIN comentarios ON posts.id = comentarios.post_id
GROUP BY posts.id, posts.titulo, posts.contenido
ORDER BY COUNT(comentarios.id) DESC
LIMIT 1;

-- 8) Muestra en una tabla el título de cada post, el contenido de cada post y el contenidode cada comentario asociado a los posts mostrados, junto con el email del usuario que lo escribió.
SELECT posts.titulo, posts.contenido AS contenido_post, comentarios.contenido AS contenido_comentario, usuarios.correo
FROM posts
INNER JOIN comentarios ON posts.id = comentarios.post_id
INNER JOIN usuarios ON comentarios.usuario_id = usuarios.id;

-- 9) Muestra el contenido del último comentario de cada usuario.
SELECT usuarios.id, usuarios.correo, comentarios.contenido 
FROM comentarios 
INNER JOIN usuarios ON comentarios.usuario_id = usuarios.id
WHERE comentarios.fecha_creacion IN (
  SELECT MAX(fecha_creacion) 
  FROM comentarios 
  GROUP BY usuario_id
);

-- 10 ) Muestra los emails de los usuarios que no han escrito ningún comentario.
SELECT usuarios.correo
FROM usuarios
LEFT JOIN comentarios ON usuarios.id = comentarios.usuario_id
WHERE comentarios.id IS NULL;