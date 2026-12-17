# 📊 Desafío 3 SQL - Consultas en Múltiples Tablas.

Este repositorio contiene el desarrollo del desafío práctico sobre **Consultas en Múltiples Tablas** en SQL utilizando **PostgreSQL**. El objetivo principal es aplicar uniones (`INNER JOIN` y `LEFT JOIN`), funciones de agregado (`COUNT`, `MAX`), agrupaciones (`GROUP BY`), filtros (`WHERE`, `IS NULL`) y subconsultas sobre un modelo relacional de usuarios, posts y comentarios.

## 🛠️ Tecnologías Utilizadas

### 🛠️ Tecnologías Utilizadas

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-1E293B?style=flat-square&logo=postgresql&logoColor=417598) ![psql / pgAdmin](https://img.shields.io/badge/psql%20%2F%20pgAdmin-1E293B?style=flat-square&logo=postgresql&logoColor=417598) ![Git & GitHub](https://img.shields.io/badge/Git%20%26%20GitHub-1E293B?style=flat-square&logo=github&logoColor=white)

---

## 🗄️ Estructura y Carga de Datos.

Para replicar el entorno y ejecutar las consultas, primero se crea la base de datos `Desafio3_Kevin_ALcaino_997`, se definen las tablas `usuarios`, `posts` y `comentarios` y se insertan los registros iniciales:

```sql
CREATE DATABASE Desafio3_Kevin_ALcaino_997;
--\c Desafio3_Kevin_ALcaino_997;

-- 1) CREACIÓN DE TABLAS USUARIOS, POSTS Y COMENTARIOS.

-- TABLA USUARIOS: id, correo, nombre, apellido, rol.
CREATE TABLE usuarios (
  id SERIAL, 
  correo VARCHAR(50), 
  nombre VARCHAR(50),
  apellido VARCHAR(50),
  rol VARCHAR(50)
);
-- SE INSERTAN 5 USUARIOS EN LA TABLA USUARIOS.
INSERT INTO usuarios (correo, nombre, apellido, rol) VALUES
  ('admin@correo.cl', 'Camila', 'Rojas', 'administrador'),
  ('juan.perez@correo.cl', 'Juan', 'Perez', 'usuario'),
  ('maria.lopez@correo.cl', 'Maria', 'Lopez', 'usuario'),
  ('carlos.diaz@correo.cl', 'Carlos', 'Diaz', 'usuario'),
  ('lucia.vera@correo.cl', 'Lucia', 'Vera', 'usuario');
```
<img width="708" height="171" alt="image" src="https://github.com/user-attachments/assets/850d3b33-8e88-4568-9397-238cc6983258" />

```sql
-- TABLA POSTS: id, titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id.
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
```
<img width="1008" height="168" alt="image" src="https://github.com/user-attachments/assets/e70a8353-72cb-4e77-9c45-67bcdb0c8f28" />


```sql
-- TABLA COMENTARIOS: id, contenido, fecha_creacion, usuario_id, post_id.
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
```
<img width="593" height="168" alt="image" src="https://github.com/user-attachments/assets/0296adf0-6f44-4aa6-8a35-85ff622faae7" />

---

## 🔍 Requerimientos y Soluciones SQL.

### 2. Cruce de usuarios y posts.
Muestra `nombre` y `correo` del usuario junto al `titulo` y `contenido` del post.

```sql
SELECT usuarios.nombre, usuarios.correo, posts.titulo, posts.contenido
FROM usuarios 
INNER JOIN posts ON usuarios.id = posts.usuario_id;
```
<img width="689" height="141" alt="image" src="https://github.com/user-attachments/assets/7c3a978d-271f-4f4f-b197-736ccc0de284" />

---

### 3. Posts de administradores.
Muestra el `id`, `titulo` y `contenido` de los posts creados por usuarios con rol `administrador`.

```sql
SELECT posts.id, posts.titulo, posts.contenido 
FROM posts 
INNER JOIN usuarios ON usuarios.id = posts.usuario_id 
WHERE usuarios.rol = 'administrador';
```
<img width="405" height="94" alt="image" src="https://github.com/user-attachments/assets/66a29702-2663-4bd2-b45a-0282b50ae5e3" />

---

### 4. Cantidad de posts por usuario.
Muestra el `id` y `correo` de cada usuario junto con la cantidad total de posts creados.

```sql
SELECT usuarios.id, usuarios.correo, COUNT(posts.id) AS cantidad_posts
FROM usuarios
LEFT JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.correo;
```
<img width="376" height="167" alt="image" src="https://github.com/user-attachments/assets/cce0326e-4d65-4c1c-bbb4-a7526b66fd05" />

---

### 5. Usuario con más posts.
Muestra en un único registro el `correo` del usuario que ha creado más posts.

```sql
SELECT usuarios.correo
FROM usuarios
INNER JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.correo
ORDER BY COUNT(posts.id) DESC
LIMIT 1;
```
<img width="196" height="69" alt="image" src="https://github.com/user-attachments/assets/82ed2ac0-dce3-4caf-8d7a-52381ae3e153" />

---

### 6. Fecha del último post por usuario.
Muestra el `id`, `correo` y la fecha de creación más reciente (`MAX`) de post para cada usuario.

```sql
SELECT usuarios.id, usuarios.correo, MAX(posts.fecha_creacion) AS fecha_ultimo_post
FROM usuarios
LEFT JOIN posts ON usuarios.id = posts.usuario_id 
GROUP BY usuarios.id, usuarios.correo;
```
<img width="448" height="165" alt="image" src="https://github.com/user-attachments/assets/21f33949-a1ef-4c89-a358-8dd55a5869aa" />

---

### 7. Post con más comentarios.
Muestra el `titulo` y `contenido` del post que acumula mayor cantidad de comentarios.

```sql
SELECT posts.titulo, posts.contenido
FROM posts 
INNER JOIN comentarios ON posts.id = comentarios.post_id
GROUP BY posts.id, posts.titulo, posts.contenido
ORDER BY COUNT(comentarios.id) DESC
LIMIT 1;
```
<img width="338" height="64" alt="image" src="https://github.com/user-attachments/assets/d16dccb2-1586-4513-a840-760b5ffadcbe" />

---

### 8. Detalle de posts, comentarios y autores del comentario.
Muestra el `titulo` de cada post, el `contenido` del post, el `contenido` de cada comentario asociado y el `correo` del usuario que escribió el comentario.

```sql
SELECT posts.titulo, posts.contenido AS contenido_post, comentarios.contenido AS contenido_comentario, usuarios.correo
FROM posts
INNER JOIN comentarios ON posts.id = comentarios.post_id
INNER JOIN usuarios ON comentarios.usuario_id = usuarios.id;
```
<img width="636" height="169" alt="image" src="https://github.com/user-attachments/assets/5eb64b39-dcd9-471f-abd5-e60a475c91ee" />

---

### 9. Contenido del último comentario de cada usuario.
Muestra el `id`, `correo` y `contenido` del comentario más reciente de cada usuario mediante subconsulta.

```sql
SELECT usuarios.id, usuarios.correo, comentarios.contenido 
FROM comentarios 
INNER JOIN usuarios ON comentarios.usuario_id = usuarios.id
WHERE comentarios.fecha_creacion IN (
  SELECT MAX(fecha_creacion) 
  FROM comentarios 
  GROUP BY usuario_id
);
```
<img width="398" height="116" alt="image" src="https://github.com/user-attachments/assets/52acd232-e334-4b40-a32b-e76de266ba64" />

---

### 10. Usuarios sin comentarios.
Muestra los correos de los usuarios que no han escrito ningún comentario.

```sql
SELECT usuarios.correo
FROM usuarios
LEFT JOIN comentarios ON usuarios.id = comentarios.usuario_id
WHERE comentarios.id IS NULL;
```
<img width="197" height="92" alt="image" src="https://github.com/user-attachments/assets/9853d72c-ae26-4bca-9fa4-0d2d2915be9d" />

---

## 🙋‍♂️ Autor
© 2026. Kevin Alcaino. Todos los derechos reservados.
