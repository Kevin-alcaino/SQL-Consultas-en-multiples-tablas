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

--TABLA COMENTARIOS: id, contenido, fecha_creacion, usuario_id, post_id.
CREATE TABLE comentarios (
  id SERIAL,
  contenido TEXT,
  fecha_creacion TIMESTAMP,
  usuario_id BIGINT,
  post_id BIGINT
);