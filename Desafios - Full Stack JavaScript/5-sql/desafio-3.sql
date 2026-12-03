-- DATABASE CREATION:
CREATE DATABASE desafio3_carlos_macias_719;

-- TABLE CLEANUP:
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS comentarios;

-- RESPUESTA A LOS REQUERIMIENTOS --
-- 1. Setup de las tablas usuarios, posts y comentarios con la inserción de datos correspondientes.
-- -- -- -- -- -- -- --
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    "email" VARCHAR(50) NOT NULL,
    "nombre" VARCHAR(15) NOT NULL,
    "apellido" VARCHAR(15) NOT NULL,
    "rol" VARCHAR NOT NULL
);

INSERT INTO usuarios (email, nombre, apellido, rol) VALUES
    ('fergomez4826@gmail.com', 'Fernando', 'Gómez', 'administrador'),
    ('lilianawaltz007@gmail.com', 'Liliana', 'Waltz', 'usuario'),
    ('paulo.leal837@gmail.com', 'Paulo', 'Leal', 'usuario'),
    ('ingridherrera143639@gmail.com', 'Ingrid', 'Herrera', 'administrador'),
    ('jeanjimenez77@gmail.com', 'Jean', 'Jiménez', 'usuario');

CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    "título" VARCHAR(100) NOT NULL,
    "contenido" TEXT NOT NULL,
    "fecha_creacion" TIMESTAMP NOT NULL DEFAULT NOW(),
    "fecha_actualización" TIMESTAMP NOT NULL DEFAULT NOW(),
    "destacado" BOOLEAN NOT NULL,
    "usuario_id" BIGINT
);

INSERT INTO posts (título, contenido, destacado, usuario_id) VALUES
    ('Inicialización del proyecto', 'Bienvenidos al proyecto, dentro de los próximos treinta minutos habilitaré su acceso a las plataformas anexas para...', true, 1),
    ('Tareas generales', 'Debido a la naturaleza de este proyecto nos diustribuiremos de la siguiente forma: ...', true, 1),
    ('Problema con credenciales de acceso', 'Tengo problemas para acceder a las plataformas, alguien más tiene...', false, 3),
    ('Confirmación de acceso', 'Pude acceder correctamente a todos los recursos, pero hay colegas que aún no...', false, 5),
    ('Actualización sobre errores recientes', 'Notamos errores con los datos de algunos usuarios,les hemos enviado nuevas credenciales para...', true, NULL);

CREATE TABLE comentarios (
    id SERIAL PRIMARY KEY,
    "contenido" TEXT NOT NULL, 
    "fecha_creacion" TIMESTAMP NOT NULL DEFAULT NOW(), 
    "usuario_id" BIGINT,
    "post_id" BIGINT
);

INSERT INTO comentarios (contenido, usuario_id, post_id) VALUES
    ('Olvidé mencionarlo, comenten aquí los que tengan dudas sobre la reunión de la mañana', 1, 1),
    ('Ninguna duda, gracias.', 2, 1),
    ('¿Cuándo nos reuniremos con los clientes que se ausentaron en la mañana? Al final no tuvimos respuesta de su parte', 3, 1),
    ('El martes recibiremos al nuevo colaborador para el rol restante que les comenté, demosle una buena bienvenida!', 1, 2),
    ('¡Que ganas de conocerle! Sé que será una buena integración para el equipo', 2, 2);
-- -- -- -- -- -- -- --

-- 2. Cruza los datos de la tabla usuarios y posts, mostrando las siguientes columnas:
-- nombre y email del usuario junto al título y contenido del post.
SELECT usuarios.nombre, usuarios.email, posts.título AS título_post, posts.contenido AS contenido_post
FROM usuarios
INNER JOIN posts ON usuarios.id = posts.usuario_id;

-- 3. Muestra el id, título y contenido de los posts de los administradores.
-- -- a. El administrador puede ser cualquier id.
SELECT posts.id, posts.título AS título_post_admin, posts.contenido AS contenido_post_admin
FROM posts
INNER JOIN usuarios ON posts.usuario_id = usuarios.id
WHERE usuarios.rol = 'administrador'; 

-- 4. Cuenta la cantidad de posts de cada usuario.
-- -- a. La tabla resultante debe mostrar el id e email del usuario junto con la
-- -- cantidad de posts de cada usuario.
SELECT usuarios.id, usuarios.email, COUNT(posts.id) AS cantidad_posts
FROM usuarios
LEFT JOIN posts ON posts.usuario_id = usuarios.id
GROUP BY usuarios.id, usuarios.email;

-- 5. Muestra el email del usuario que ha creado más posts.
-- -- a. Aquí la tabla resultante tiene un único registro y muestra solo el email.
SELECT usuarios.email
FROM usuarios
INNER JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.email
ORDER BY COUNT(posts.id) DESC
LIMIT 1;

-- 6. Muestra la fecha del último post de cada usuario.
SELECT usuarios.id, usuarios.email, MAX(posts.fecha_creacion) AS fecha_último_post
FROM posts
INNER JOIN usuarios ON posts.usuario_id = usuarios.id
GROUP BY usuarios.id, usuarios.email;

-- 7. Muestra el título y contenido del post (artículo) con más comentarios.
SELECT posts.título, posts.contenido
FROM posts
INNER JOIN comentarios ON posts.id = comentarios.post_id
GROUP BY posts.id, posts.título, posts.contenido
ORDER BY COUNT(comentarios.post_id) DESC
LIMIT 1;

-- 8. Muestra en una tabla el título de cada post, el contenido de cada post y el contenido
-- -- de cada comentario asociado a los posts mostrados, junto con el email del usuario
-- -- que lo escribió.
SELECT
    posts.título, posts.contenido AS contenido_post,
    comentarios.contenido AS contenido_comentario,
    usuarios.email AS email_comentario
FROM posts 
INNER JOIN comentarios ON posts.id = comentarios.post_id
INNER JOIN usuarios ON usuarios.id = comentarios.usuario_id;

-- 9. Muestra el contenido del último comentario de cada usuario
SELECT usuarios.email, comentarios.contenido AS ultimo_comentario
FROM comentarios
INNER JOIN usuarios ON comentarios.usuario_id = usuarios.id
WHERE comentarios.id = (
    SELECT com2.id
    FROM comentarios AS com2
    WHERE com2.usuario_id = usuarios.id
    ORDER BY com2.fecha_creacion DESC, com2.id DESC
    LIMIT 1
)
GROUP BY usuarios.email, comentarios.contenido;

-- 10. Muestra los emails de los usuarios que no han escrito ningún comentario.
SELECT usuarios.email AS usuarios_sin_comentar
FROM usuarios
LEFT JOIN comentarios ON usuarios.id = comentarios.usuario_id
GROUP BY usuarios.id, usuarios.email
HAVING COUNT(comentarios.id) = 0;