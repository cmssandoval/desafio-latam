CREATE DATABASE desafio_carlos_macias_777;

CREATE TABLE clientes (
    "email" VARCHAR(50),
    "nombre" VARCHAR,
    "teléfono" VARCHAR(16),
    "empresa" VARCHAR(50),
    "prioridad" SMALLINT,
);

INSERT INTO clientes VALUES ('fergomez4826@gmail.com', 'Fernando Gómez', '+56 9 8456 6925', 'TecnoCar', 4);
INSERT INTO clientes VALUES ('lilianawaltz007@gmail.com', 'Liliana Waltz', '+56 9 5736 9625', 'Giant Technologies', 6);
INSERT INTO clientes VALUES ('paulo.leal837@gmail.com', 'PauloLeal', '+56 9 2569 1826', 'OfiPlus Corporation', 4);
INSERT INTO clientes VALUES ('ingridherrera143639@gmail.com', 'Ingrid Herrera', '+56 9 6479 5648', 'Yaler Studios', 10);
INSERT INTO clientes VALUES ('jeanjimenez77@gmail.com', 'Jean Jiménez', '+56 9 2457 4572', 'Query Masters', 7);
INSERT INTO clientes VALUES ('kcdummont409@gmail.com', 'Karl Dummont', '+56 9 1426 3146', 'Devil Enterprises', 9);
INSERT INTO clientes VALUES ('estrellajorqueram8459@gmail.com', 'Estrella Jorquera', '+56 9 5745 5724', 'Shiny Star Limitada', 8);
INSERT INTO clientes VALUES ('miguelspereira2243@gmail.com', 'Miguel Pereira', '+56 9 1334 5322', 'Nautica Machines', 2);
INSERT INTO clientes VALUES ('mquevedo1234@gmail.com', 'Mónica Quevedo', '+56 9 5145 4235', 'Holo Matics', 3);
INSERT INTO clientes VALUES ('emiliacd576@gmail.com', 'Emilia Cifuentes', '+56 9 3514 6423', 'Gorple Industries', 6);

SELECT * FROM clientes ORDER BY prioridad DESC LIMIT 3;

SELECT * FROM clientes WHERE prioridad > 5;