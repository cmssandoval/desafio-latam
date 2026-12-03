CREATE TABLE INSCRITOS(cantidad INT, fecha DATE, fuente VARCHAR);
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 44, '2021-01-01', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 56, '2021-01-01', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 39, '2021-01-02', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 81, '2021-01-02', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 12, '2021-01-03', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 91, '2021-01-03', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 48, '2021-01-04', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 45, '2021-01-04', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 55, '2021-01-05', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 33, '2021-01-05', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 18, '2021-01-06', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 12, '2021-01-06', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 34, '2021-01-07', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 24, '2021-01-07', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 83, '2021-01-08', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente)
VALUES ( 99, '2021-01-08', 'Página' );


-- 1
SELECT COUNT(*) AS "Cantidad de registros"
FROM inscritos;

-- 2
SELECT SUM(cantidad) AS "Total inscritos"
FROM inscritos;

-- 3
SELECT *
FROM inscritos
WHERE fecha = (
    SELECT MIN(fecha)
    FROM inscritos);

-- 4
SELECT fecha AS "Día",
    SUM(cantidad) AS "Inscritos por día"
FROM inscritos
GROUP BY fecha; 

-- 5
SELECT fuente AS "Fuente",
    SUM(cantidad) AS "Inscritos por fuente"
FROM inscritos
GROUP BY fuente;

-- 6
SELECT fecha AS "Día de más inscripciones",
    SUM(cantidad) AS "Cantidad de inscripciones"
FROM inscritos
GROUP BY fecha
ORDER BY SUM(cantidad) DESC
LIMIT 1;

-- 7
SELECT fecha AS "Día de más inscripciones mediante blog",
    cantidad AS "Cantidad de inscripciones"
FROM inscritos
WHERE fuente = 'Blog'
AND cantidad = (SELECT MAX(cantidad)
    FROM inscritos
    WHERE fuente = 'Blog');

-- 8
SELECT fecha AS "Día",
    AVG(cantidad) AS "Promedio de inscripciones"
FROM inscritos
GROUP BY fecha;

-- 9
SELECT fecha AS "Días con más de 50 inscripciones",
    SUM(cantidad) AS "Cantidad de inscripciones"
FROM inscritos
GROUP BY fecha
HAVING SUM(cantidad) > 50;

-- 10
SELECT fecha AS "Día (desde el tercer día)",
    AVG(cantidad) AS "Promedio de inscripciones"
FROM inscritos
WHERE fecha >= '2021-01-03'
GROUP BY fecha;