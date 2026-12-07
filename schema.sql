CREATE DATABASE Desafio3_Kevin_ALcaino_997;
--\c Desafio3_Kevin_ALcaino_997;

-- CREACIÓN DE TABLAS USUARIOS, POSTS Y COMENTARIOS.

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
  ('Guia inicial', 'Contenido', '2026-01-10 10:00:00', '2026-01-10 10:00:00', true, 1),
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


