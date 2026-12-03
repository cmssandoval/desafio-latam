-- DATABASE CLEANUP --
DROP DATABASE IF EXISTS prueba_sql_carlos_macias_189;
-- DATABASE CREATION --
CREATE DATABASE prueba_sql_carlos_macias_189;

-- TABLE CLEANUP --
DROP TABLE IF EXISTS peliculas;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS peliculatag;

DROP TABLE IF EXISTS preguntas;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS respuestas;

-- RESOLUCIÓN DE REQUERIMIENTOS --

-- * PRESENTACIÓN DE MODELO DE DATOS 1 * --

-- 1. Revisa el tipo de relación y crea el modelo correspondiente.
-- Respeta las claves primarias, foráneas y tipos de datos. (1 punto)
CREATE TABLE peliculas (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    anno INTEGER
);

CREATE TABLE tags (
    id INTEGER PRIMARY KEY,
    tag VARCHAR(32)
);

CREATE TABLE peliculatag (
    pelicula_id INTEGER,
    tag_id INTEGER,
    CONSTRAINT fk_pelicula FOREIGN KEY (pelicula_id)
        REFERENCES peliculas (id),
    CONSTRAINT fk_tag FOREIGN KEY (tag_id)
        REFERENCES tags (id)
);

-- 2. Inserta 5 películas y 5 tags; la primera película debe tener 3 tags
-- asociados, la segunda película debe tener 2 tags asociados. (1 punto)
INSERT INTO peliculas (id, nombre, anno) VALUES
(1, 'El Padrino', 1972),
(2, 'Batman: El caballero de la noche', 2008),
(3, 'El señor de los anillos: La comunidad del anillo', 2001),
(4, 'El origen', 2010),
(5, 'El viaje de Chihiro', 2001);

INSERT INTO tags (id, tag) VALUES
(1, 'Tragedia'),
(2, 'Crimen'),
(3, 'Drama'),
(4, 'Thriller'),
(5, 'Ciencia Ficción');

INSERT INTO peliculatag (pelicula_id, tag_id) VALUES
(1,1), (1,2), (1,3),    -- Tragedia, Crimen, Drama
(2,2), (2,4),           -- Crimen, Thriller
(3,1),                  -- Drama
(4,4), (4,5),           -- Thriller
(5, NULL);              -- Fuera de lista: Animación, Anime, Fantasía

-- 3. Cuenta la cantidad de tags que tiene cada película.
-- Si una película no tiene tags debe mostrar 0. (1 punto)
SELECT peliculas.nombre, COUNT(peliculatag.tag_id) AS cantidad_de_tags
FROM peliculas
LEFT JOIN peliculatag ON peliculatag.pelicula_id = peliculas.id
GROUP BY peliculas.id
ORDER BY cantidad_de_tags;

-- * PRESENTACIÓN DE MODELO DE DATOS 2 * --

-- 4. Crea las tablas correspondientes respetando los nombres, tipos,
-- claves primarias y foráneas y tipos de datos. (1 punto)
CREATE TABLE preguntas (
    id INTEGER PRIMARY KEY,
    pregunta VARCHAR(255),
    respuesta_correcta VARCHAR
);

CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    edad INTEGER
);

CREATE TABLE respuestas (
    id INTEGER PRIMARY KEY,
    respuesta VARCHAR(255),
    usuario_id INTEGER,
    pregunta_id INTEGER,
    CONSTRAINT fk_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id),
    CONSTRAINT fk_pregunta FOREIGN KEY (pregunta_id)
        REFERENCES preguntas (id)
);

-- 5. Agrega 5 usuarios y 5 preguntas:

-- -- a. La primera pregunta debe estar respondida correctamente
-- -- dos veces, por dos usuarios diferentes.

-- -- b. La segunda pregunta debe estar contestada correctamente
-- -- solo por un usuario.

-- -- c. Las otras dos preguntas deben tener respuestas incorrectas.

-- Contestada correctamente significa que la respuesta indicada en
-- la tabla respuestas es exactamente igual al texto indicado en la
-- tabla de preguntas. (1 punto)
INSERT INTO usuarios (id, nombre, edad) VALUES
(1, 'Fernando Leal', 17),
(2, 'Ingrid Waltz', 17),
(3, 'Liliana Gómez', 46),
(4, 'Paulo Herrera', 27),
(5, 'Estrella Dummont', 23);

INSERT INTO preguntas (id, pregunta, respuesta_correcta) VALUES
(1, '¿De qué color es el sol?', 'Blanco'),
(2, '¿Cuántos planetas hay en el sistema solar?', '8'),
(3, '¿Cuál es el ingrediente principal del pollo frito?', 'Pollo'),
(4, '¿Cuántos huesos tiene el esqueleto de un ratón?', '120'),
(5, '¿Cuántos objetos hay en The Binding of Isaac: Repentance?', '719');

INSERT INTO respuestas (id, respuesta, usuario_id, pregunta_id) VALUES
(1, 'Blanco', 1, 1), (2, 'Blanco', 2, 1), (3, 'Rojo', 3, 1), (4, 'Amarillo', 4, 1), (5, 'Naranjo', 5, 1),
(6, '9', 1, 2), (7, '10', 2, 2), (8, '8', 3, 2), (9, '9', 4, 2), (10, '7', 5, 2),
(11, 'Gallina', 1, 3), (12, 'Frito', 2, 3), (13, 'Aceite', 3, 3), (14, 'Condimento', 4, 3), (15, 'Perro', 5, 3),
(16, 'No sé', 1, 4), (17, '1000', 2, 4), (18, '10', 3, 4), (19, '67', 4, 4), (20, '119', 5, 4),
(21, '717', 1, 5), (22, '900', 2, 5), (23, '56', 3, 5), (24, '700', 4, 5), (25, '911', 5, 5);


-- 6. Cuenta la cantidad de respuestas correctas totales por usuario
-- (independiente de la pregunta). (1 punto)
SELECT usuarios.nombre, COUNT(preguntas.id) AS cantidad_resp_correctas
FROM usuarios
LEFT JOIN respuestas ON respuestas.usuario_id = usuarios.id
LEFT JOIN preguntas ON respuestas.pregunta_id = preguntas.id AND respuestas.respuesta = preguntas.respuesta_correcta
GROUP BY usuarios.id
ORDER BY cantidad_resp_correctas DESC;

-- 7. Por cada pregunta, en la tabla preguntas, cuenta cuántos usuarios
-- respondieron correctamente. (1 punto)
SELECT preguntas.pregunta, COUNT(usuarios.id) AS cant_usuarios_resp_correctas
FROM preguntas
LEFT JOIN respuestas ON preguntas.respuesta_correcta = respuestas.respuesta
    AND respuestas.respuesta = preguntas.respuesta_correcta
LEFT JOIN usuarios ON usuarios.id = respuestas.usuario_id
GROUP BY preguntas.id
ORDER BY cant_usuarios_resp_correctas DESC;

-- 8. Implementa un borrado en cascada de las respuestas al borrar un
-- usuario. Prueba la implementación borrando el primer usuario. (1 punto)
ALTER TABLE respuestas
    DROP CONSTRAINT fk_usuario;
ALTER TABLE respuestas
    ADD CONSTRAINT fk_usuario
    FOREIGN KEY (usuario_id)
    REFERENCES usuarios (id)
    ON DELETE CASCADE;

SELECT * FROM respuestas WHERE usuario_id = 1;
DELETE FROM usuarios WHERE id = 1;
SELECT * FROM respuestas WHERE usuario_id = 1;

-- 9. Crea una restricción que impida insertar usuarios menores de 18
-- años en la base de datos. (1 punto)
ALTER TABLE usuarios
    ADD CONSTRAINT edad_minima
    CHECK (edad >= 18);

-- ! DARÁ ERROR ! --
-- Modificar datos para evitar error:
UPDATE usuarios SET edad = 30 WHERE id = 1;
UPDATE usuarios SET edad = 26 WHERE id = 2;
-- ...por cada usuario < 18 edad

-- * INTENTAR AGREGAR LA CONSTRAINT OTRA VEZ * --
ALTER TABLE usuarios
    ADD CONSTRAINT edad_minima
    CHECK (edad >= 18);

-- * FUNCIONARÁ * --
-- Intentar insertar un usuario con edad < 18;
INSERT INTO usuarios (id, nombre, edad) VALUES (6, 'Julio Hormazábal', 16);
-- * DARÁ ERROR, DEMOSTRANDO FUNCIONAMIENTO DE CONSTRAINT * --

INSERT INTO usuarios (id, nombre, edad) VALUES (6, 'Julio Hormazábal', 18);
-- * FUNCIONARÁ, DEMOSTRANDO FUNCIONAMIENTO DE CONSTRAINT * --

-- 10. Altera la tabla existente de usuarios agregando el campo email.
-- Debe tener la restricción de ser único. (1 punto)
ALTER TABLE usuarios
    ADD COLUMN email VARCHAR(50),
    ADD CONSTRAINT email_unico UNIQUE (email);

-- * Habrá NULL en todas las filas * --
SELECT * FROM usuarios;

-- * Inserción de emails para probar el duplicado * --
UPDATE usuarios AS usu
SET
    email = datos.email
FROM (VALUES
    (2, 'iwaltz@gmail.com'),
    (3, 'lgomez@gmail.com'),
    (4, 'pherrera@gmail.com'),
    (5, 'edummont@gmail.com')
) AS datos(id, email)
WHERE usu.id = datos.id;

-- * Ahora tendrán los emails correspondientes a cada usuario *--
SELECT * FROM usuarios;

-- ! Intento de inserción de email duplicado ! --
UPDATE usuarios SET email = 'fleal@gmail.com' WHERE usuarios.id = 6;        -- ! Error
UPDATE usuarios SET email = 'jhormazabal@gmail.com' WHERE usuarios.id = 6;  -- * Correcto