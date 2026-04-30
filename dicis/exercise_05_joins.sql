-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/27/26
-- DESCRIPCIÓN: ejercicios de uniones de tablas

-- +++++++++++ JOINS (INNER, LEFT, RIGHT) +++++++++++
# --------------------------------------------------------------------

-- 01 - En la base de la agenda:
USE agenda;

-- 1. Recupera cuántas citas tienen los contactos cuyo teléfono empiece con '55' y la cita sea en un 'Monday'.
SELECT COUNT(*)
    FROM cita
    INNER JOIN contacto
    ON cita.cit_con_id = contacto.con_id
    WHERE (contacto.con_telefono LIKE '55%' AND DAYNAME(cita.cit_fecha) = 'MONDAY' );


-- 2. Recupera el nombre completo y dirección concatenados de contactos que tienen citas programadas para el mes de 'March' después de las 14:00:00.
SELECT CONCAT_WS(' ', con_nombre, con_direccion) AS datos
    FROM cita
    INNER JOIN contacto
    ON cita.cit_con_id = contacto.con_id
    WHERE ( MONTHNAME(cit_fecha) = 'March' AND cit_hora > '14:00:00' );


-- 3. Recupera el promedio de días de latencia (DATEDIFF) entre la fecha actual y las citas de contactos cuyo nombre tenga más de 10 caracteres.
SELECT AVG(DATEDIFF(CURDATE(), cit_fecha))
    FROM cita
    INNER JOIN contacto
    ON cita.cit_con_id = contacto.con_id
    WHERE (CHAR_LENGTH(con_nombre) > 10);


-- 4. Recupera contactos que no tienen citas registradas (usando LEFT JOIN) y cuyo correo sea de 'gmail.com'.
SELECT *
    FROM contacto con
    LEFT JOIN cita cit
    ON cit.cit_con_id = con.con_id
    WHERE (con.con_correo LIKE '%gmail.com' AND cit.cit_id IS NULL);

-- 5. Recupera el mínimo de la hora de cita para contactos con nombres que empiecen con 'A' o 'E', formateando la hora a solo 5 caracteres.
# SELECT cit.cit_id,
#        cit.cit_con_id,
#        SUBSTR(cit.cit_hora, 1, 5) AS hora,
#        con.con_id ,
#        con.con_nombre

SELECT MIN(SUBSTR(cit.cit_hora, 1, 5)) AS hora
    FROM cita cit
    INNER JOIN contacto con
    ON cit.cit_con_id = con.con_id
    WHERE (con.con_nombre LIKE 'A%' OR con.con_nombre LIKE 'E%');

-- 6. Recupera el nombre del contacto en mayúsculas y el lugar de la cita para aquellos cuyo correo no es '@outlook.com' y la cita es después de las 10:00:00
SELECT UPPER(con.con_nombre) AS nombre,
       cit.cit_lugar AS lugar
    FROM contacto con
    INNER JOIN cita cit
    ON con.con_id = cit.cit_con_id
    WHERE (con.con_correo NOT LIKE '%@outlook.com' AND cit.cit_hora > '10:00:00');


-- 7. Recupera el teléfono y la fecha de la cita con 2 días de antelación (con DATE_SUB) para contactos que viven en una 'Calle' y tienen cita en un 'Monday'.
SELECT con.con_telefono AS telefono,
       DATE_SUB(cit.cit_fecha, INTERVAL 2 DAY ) AS fecha_antelacion
    FROM contacto con
    INNER JOIN cita cit
    ON cit.cit_con_id = con.con_id
    WHERE (con.con_direccion LIKE '%Calle%' AND DAYNAME(cit.cit_fecha) = 'Monday');

# SELECT CURRENT_DATE();
# SELECT DATE_SUB( CURRENT_DATE , INTERVAL 2 DAY );

# SELECT *
#     FROM cita cit
#     INNER JOIN contacto con
#     ON cit.cit_con_id = con.con_id;

-- 8. Recupera el nombre, la dirección y el nombre del mes de la cita para contactos cuya dirección contenga 'Av' o 'Avenida' y la cita sea en un 'Wednesday'.
SELECT con.con_nombre,
       con.con_direccion,
       MONTHNAME(cit.cit_fecha) AS mes
    FROM cita cit
    INNER JOIN contacto con
    ON cit.cit_con_id = con.con_id
#     WHERE ((con.con_direccion LIKE '%Av%' OR con.con_direccion LIKE '%Avenida%') AND DAYNAME(cit.cit_fecha) = 'Wednesday');
    WHERE ((con.con_direccion LIKE '%Av%') AND DAYNAME(cit.cit_fecha) = 'Wednesday');

-- 9. Recupera el nombre del contacto y la hora de la cita sumando 1 hora, para contactos con correo '.com' y citas en la primera semana del año.
SELECT con.con_nombre,
       ADDTIME(cit.cit_hora, '1:00:00' ) AS hora
#        ADDDATE(cit.cit_hora, INTERVAL 1 HOUR ) AS hora
    FROM cita cit
    INNER JOIN contacto con
    ON cit.cit_con_id = con.con_id
    WHERE (con.con_correo LIKE '%.com' AND WEEKOFYEAR(cit.cit_fecha) = 1 );

# SELECT CURRENT_TIME, ADDTIME(CURRENT_TIME, '1:00:00'), ADDDATE(CURRENT_TIME, INTERVAL 1 HOUR )

-- 10. Recupera el nombre y el lugar en minúsculas de contactos que tienen cita en una hora par y cuya dirección sea mayor a 30 caracteres.
SELECT con_nombre,
       LOWER(cit_lugar) AS lugar
    FROM cita cit
    INNER JOIN contacto con
    ON cit.cit_con_id = con.con_id
    WHERE ( HOUR(cit.cit_hora) % 2 = 0 AND CHAR_LENGTH(con.con_direccion) > 30);


-- 11. Recupera el nombre del contacto y el día de la semana de la cita para contactos que no viven en 'CDMX' y cuya cita es en un mes que empieza con 'M' (March, May).
SELECT con_nombre,
       DAYNAME(cit_fecha) AS dia
    FROM cita cit
    INNER JOIN contacto con
    ON cit.cit_con_id = con.con_id
    WHERE (con_direccion NOT LIKE '%CDMX%' AND MONTHNAME(cit.cit_fecha) IN ('March', 'May'));
#     WHERE (con_direccion NOT LIKE '%CDMX%' AND MONTH(cit.cit_fecha) IN (3, 5));
#     WHERE (con_direccion NOT LIKE '%CDMX%' AND SUBSTR(MONTHNAME(cit.cit_fecha), 1, 1) = 'M');


-- 12. Recupera las distintas combinaciones de nombre de los contactos con los lugares de las citas.
SELECT DISTINCT con_nombre, cit_lugar
    FROM cita
    CROSS JOIN contacto;


-- 13. Recupera el número de combinaciones de nombres de contacto con los lugares de las citas.
SELECT COUNT(*)
    FROM cita
    CROSS JOIN contacto; # 4615

-- 14. Recupera el número de combinaciones ÚNICAS de nombres de contacto con los lugares de las citas.
SELECT COUNT(DISTINCT con_nombre, cit_lugar)
    FROM cita
    CROSS JOIN contacto; # 2240

SELECT COUNT(*) FROM cita; # 71
SELECT COUNT(*) FROM contacto; # 65

-- --------------------------------------------------------------------
--
-- 02 - En la base de las carreras:
--
-- 1. Recupera las distintas combinaciones de los apellidos paternos de los estudiantes con las abreviaturas de las carreras.
--
-- 2. Recupera el número de estudiantes en el semestre 4 de la carrera con abreviatura LIDIA.
--
-- 3. Recupera todas las columnas de estudiantes y carreras (usando RIGHT JOIN) para ver carreras aunque no tengan alumnos, filtrando por sedes que terminen en 'a'.
--
-- 4. Recupera la división, la abreviatura, el promedio y el nombre completo del estudiante (concatenado), para la sede 'Celaya'.
--
-- 5. Recupera la sede, el correo y el semestre, para estudiantes de la carrera 'Ingeniería Civil' que no están en primer semestre.
--
-- 6. Recupera la sede, el nombre completo del estudiante (concatenado) y el promedio redondeado a 0 decimales, ordenando por promedio de forma descendente, para la división 'DICIS'.
--
-- 7. Recupera la abreviatura de la carrera, el nombre completo del estudiante (concatenado) y la longitud de su apellido materno, para casos donde el apellido paterno sea igual al materno.
--
-- 8. Recupera la división, el nombre completo del estudiante (concatenado) y la fecha estimada de graduación (sumando 4 años al ingreso), para estudiantes que no son de último semestre (menor a 9). Ordena por fecha estimada de forma descendente.
--
-- 9. Recupera la sede, el nombre completo del estudiante (concatenado) y la diferencia en años entre el ingreso y el año actual, para alumnos de la sede 'Salamanca' con promedio menor a 8.00.
--
-- 10. Recupera el nombre de la carrera, el nombre completo del estudiante (concatenado) y el promedio formateado a un decimal, de estudiantes cuya carrera pertenece a la división 'DCEA' y su nombre tiene más de 6 caracteres. Ordena por apellido paterno de forma ascendente.
--
-- 11. Recupera la abreviatura de la carrera, la división y el correo del estudiante en minúsculas, para estudiantes del semestre 5 al 8 cuyo promedio sea exactamente 8.50 o 9.50.
--
-- 12. Recupera el nombre de la carrera, la sede y el nombre completo del estudiante (concatenado) para aquellos con un promedio superior a 9.00 y que ingresaron antes del año 2023.
--
-- 1. Recupera el nombre y la abreviatura de cada carrera, junto con la concatenación de (ap_pat, ap_mat, nombre), y el correo de los estudiantes de cada carrera.
--
-- --------------------------------------------------------------------
--
-- 03 - En la base del catálogo de libreria:
--
-- 1. Recupera el nombre del autor en mayúsculas, su nacionalidad y el título del libro, para libros publicados después del año 2015 por autores de nacionalidad 'Mexicana'.
--
-- 2. Recupera el título, el nombre del autor y la edad del libro en años, para obras cuya edad sea mayor a 20 años, ordenado por antigüedad.
--
-- 3. Recupera el título, el año publicaión y el nombre de la editorial en minúsculas, para libros de autores con nombres de más de 15 caracteres y publicados en 'España'.
--
-- 4. Recupera el nombre de la editorial, el título del libro y el nombre del autor, para libros cuyo año de publicación sea par y la editorial no sea de 'México'.
--
-- 5. Recupera el título, el nombre del autor y el país de la editorial, donde el título tenga más caracteres que el nombre del autor.
--
-- 6. Recupera el título, el autor y el país de la editorial en mayúsculas, para libros publicados entre 1990 y 2010 por autores que no sean 'Estadounidense'.
--
-- 7. Recupera el título y el año de publicación incrementado en 50 años (para derechos de autor), filtrando por editoriales que tengan 'Press' en su nombre.
--
-- 8. Recupera el nombre del autor, el nombre de la editorial y el título, para libros publicados en el siglo XXI (>= 2001) y de autores de México, Argentina y España.
--
-- 9. Recupera el título, la editorial y la edad del libro en años, para libros cuyo título empiece con la misma letra que el país de la editorial.
--
-- 10. Recupera el título en minúsculas y la nacionalidad del autor, para libros donde el título contenga palabras prohibidas 'amor' o 'el' y sean de editoriales no mexicanas.
--
-- 11. Recupera el nombre del autor, el título y la longitud del título, para libros con títulos de más de 50 caracteres, ordenado por longitud.
--
-- 12. Recupera el autor, el título y la editorial, donde el nombre del autor y el nombre de la editorial contengan la subcadena 'San'.
--
-- 13. Recupera el título, el autor y cuántos días han pasado desde el inicio del año de publicación hasta hoy. Ordena por número de días de forma descendente.
