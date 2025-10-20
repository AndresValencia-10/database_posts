-- Crear tabla de usurarios
CREATE TABLE users (
 id serial primary key,
 first_name VARCHAR(100),
 last_name VARCHAR(100),
 email VARCHAR(100)
);

-- Ver tabola de usuarios
SELECT * FROM users;

-- Agregar 3 ususrios a la tabla
INSERT INTO users (first_name, last_name, email) VALUES
('Andres', 'Valencia', 'andresvm@email.com'),
('Maria', 'Perdomo', 'mariap@email.com'),
('Jesus', 'Fernandez', 'jesusfdez@email.com');

-- Crear tabla posts
CREATE TABLE posts (
 id serial primary key,
 users_id int references users(id) on delete cascade,
 title VARCHAR(150),
 description TEXT
);

-- Ver tabla de posts
SELECT * FROM posts;

-- Agregar 5 posts
INSERT INTO posts (users_id, title, description) VALUES
(1, 'Mi primer post', 'Hola, este es mi primer post en la plataforma.'),
(2, 'Receta de cocina', 'Hoy les comparto una receta fácil de pan casero.'),
(3, 'Consejos para estudiar', 'Organiza tu tiempo y evita distracciones.'),
(1, 'Viaje a la montaña', 'El fin de semana pasado hice una ruta increíble.'),
(2, 'Aprendiendo SQL', 'Compartiré lo que he aprendido sobre bases de datos.');

-- Crear la tabla likes
CREATE TABLE likes (
 id SERIAL PRIMARY KEY,
 user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 post_id INT NOT NULL REFERENCES posts(id) ON DELETE CASCADE
);

-- Ver tabla de likes
SELECT * FROM likes;

-- Agregar 5 likes 
INSERT INTO likes (user_id, post_id) VALUES
(1, 2),  
(2, 1),
(3, 1), 
(1, 3),  
(2, 5);

-- Trae todos los posts y la información del usuario del campo user_id
SELECT 
    posts.id AS post_id,
    posts.title,
    posts.description,
    posts.users_id AS user_id,
    users.first_name,
    users.last_name,
    users.email
FROM posts
JOIN users ON posts.users_id = users.id;

-- Trae todos los posts, con la información de los usuarios que les dieron like.
SELECT 
    posts.id AS post_id,
    posts.title,
    posts.description,
    users.id AS user_id,
    users.first_name,
    users.last_name,
    users.email
FROM posts
JOIN likes ON posts.id = likes.post_id
JOIN users ON likes.user_id = users.id
ORDER BY posts.id;