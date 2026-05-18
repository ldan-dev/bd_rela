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
SELECT COUNT(*) AS conteo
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
SELECT AVG(DATEDIFF(CURDATE(), cit_fecha)) AS prom_latencia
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


# SELECT CURRENT_TIME, ADDTIME(CURRENT_TIME, '1:00:00'), ADDDATE(CURRENT_TIME, INTERVAL 1 HOUR );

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






-- 14. Recupera el número de combinaciones ÚNICAS de nombres de contacto con los lugares de las citas.
SELECT COUNT(DISTINCT con_nombre, cit_lugar)
    FROM cita
    CROSS JOIN contacto; # 2240

SELECT COUNT(*) FROM cita; # 71
SELECT COUNT(*) FROM contacto; # 65

-- --------------------------------------------------------------------
-- 02 - En la base de las carreras:
USE carreras;

SELECT *
    FROM carrera
    JOIN estudiante
    ON carrera.car_id = estudiante.est_car_id;

-- 1. Recupera las distintas combinaciones de los apellidos paternos de los estudiantes con las abreviaturas de las carreras.
SELECT DISTINCT est_ap_pat, car_abrv
    FROM carrera
    CROSS JOIN estudiante;

-- 2. Recupera el número de estudiantes en el semestre 4 de la carrera con abreviatura LIDIA.
SELECT COUNT(*) AS n_estudiantes
    FROM carrera
    JOIN estudiante
    ON carrera.car_id = estudiante.est_car_id
    WHERE (car_abrv = 'LIDIA' AND est_semestre = 4);


-- 3. Recupera todas las columnas de estudiantes y carreras (usando RIGHT JOIN) para ver carreras aunque no tengan alumnos, filtrando por sedes que terminen en 'a'.
SELECT *
    FROM estudiante es
    RIGHT JOIN carrera car
        ON car.car_id = es.est_car_id
    WHERE (car_sede LIKE '%a')
    ;

# SELECT *
# FROM estudiante;
#
SELECT *
FROM carrera;

-- 4. Recupera la división, la abreviatura, el promedio y el nombre completo del estudiante (concatenado), para la sede 'Celaya'.
SELECT car_division,
       car_abrv,
       est_promedio_gral,
       CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name
    FROM estudiante es
    INNER JOIN carrera car
        ON es.est_car_id = car.car_id
    WHERE (car_sede = 'Celaya');

-- 5. Recupera la sede, el correo y el semestre, para estudiantes de la carrera 'Ingeniería Civil' que no están en primer semestre.
SELECT car_sede,
       est_correo,
       est_semestre
    FROM estudiante
    JOIN carrera car
        ON estudiante.est_car_id = car.car_id
    WHERE (car.car_nombre = 'Ingeniería Civil' AND est_semestre != 1);


-- 6. Recupera la sede, el nombre completo del estudiante (concatenado) y el promedio redondeado a 0 decimales, ordenando por promedio de forma descendente, para la división 'DICIS'.
SELECT car_sede,
       CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name,
       ROUND(est_promedio_gral) AS promedio
    FROM estudiante
    JOIN carreras.carrera car
        ON car.car_id = estudiante.est_car_id
    WHERE (car_division = 'DICIS')
    ORDER BY promedio DESC;


-- 7. Recupera la abreviatura de la carrera, el nombre completo del estudiante (concatenado) y la longitud de su apellido materno, para casos donde el apellido paterno sea igual al materno.
SELECT car_abrv,
       CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name,
       CHAR_LENGTH(est_ap_mat) AS len_ap_mat
    FROM estudiante
    INNER JOIN carreras.carrera car
        ON car.car_id = estudiante.est_car_id
    WHERE (est_ap_pat = est_ap_mat);


-- 8. Recupera la división, el nombre completo del estudiante (concatenado) y la fecha estimada de graduación (sumando 4 años al ingreso),
# para estudiantes que no son de último semestre (menor a 9). Ordena por fecha estimada de forma descendente.
SELECT car_division,
       CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name,
       (est_anio_ingreso + 4) AS anio_graduacion
    FROM estudiante
    INNER JOIN carreras.carrera
        ON estudiante.est_car_id = carrera.car_id
    WHERE (est_semestre < 9)
    ORDER BY anio_graduacion DESC ;


-- 9. Recupera la sede, el nombre completo del estudiante (concatenado) y la diferencia en años entre el ingreso y el año actual, para alumnos de la sede 'Salamanca' con promedio menor a 8.00.
SELECT car_sede,
       CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name,
       ( YEAR(CURRENT_DATE) - est_anio_ingreso) AS diferencia
    FROM estudiante
    INNER JOIN carrera
        ON estudiante.est_car_id = carrera.car_id
    WHERE (car_sede = 'Salamanca' AND est_promedio_gral < 8.00);


-- 10. Recupera el nombre de la carrera, el nombre completo del estudiante (concatenado) y el promedio formateado a un decimal, de estudiantes cuya carrera pertenece a la
# división 'DCEA' y su nombre tiene más de 6 caracteres. Ordena por apellido paterno de forma ascendente.
SELECT car_nombre,
       CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name,
       FORMAT(est_promedio_gral, 1) AS promedio
    FROM estudiante
    INNER JOIN carrera
        ON estudiante.est_car_id = carrera.car_id
    WHERE (car_division = 'DCEA' AND CHAR_LENGTH(est_nombre) > 6)
    ORDER BY est_ap_pat; # ASC es el defaul

-- 11. Recupera la abreviatura de la carrera, la división y el correo del estudiante en minúsculas, para estudiantes del semestre 5 al 8 cuyo promedio sea exactamente 8.50 o 9.50.
SELECT car_abrv,
       car_division,
       LOWER(est_correo) AS correo
    FROM estudiante
    INNER JOIN carrera
        ON car_id = estudiante.est_car_id
    WHERE ((est_semestre BETWEEN 5 AND 8) AND est_promedio_gral IN (8.5, 9.5) );


-- 12. Recupera el nombre de la carrera, la sede y el nombre completo del estudiante (concatenado) para aquellos con un promedio superior a 9.00 y que ingresaron antes del año 2023.
SELECT car_nombre,
       car_sede,
       CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name
    FROM estudiante
    INNER JOIN carrera
        ON car_id = estudiante.est_car_id
    WHERE (est_promedio_gral > 9.00 AND est_anio_ingreso < 2023);


-- 13. Recupera el nombre y la abreviatura de cada carrera, junto con la concatenación de (ap_pat, ap_mat, nombre), y el correo de los estudiantes de cada carrera.
# RIGHT porque dice *cada carrera*, no especifica q sea necesario tener o no estudiantes registrados en ella
SELECT car_nombre,
       car_abrv,
       CONCAT_WS(' ', est_ap_pat, est_ap_mat, est_nombre) AS full_name,
       est_correo
FROM estudiante
    RIGHT JOIN carrera car
        ON estudiante.est_car_id = car.car_id;


-- --------------------------------------------------------------------
-- 03 - En la base del catálogo de libreria:
USE libreria;

-- 1. Recupera el nombre del autor en mayúsculas, su nacionalidad y el título del libro, para libros publicados después del año 2015 por autores de nacionalidad 'Mexicana'.
SELECT UPPER(aut_nombre) AS nombre,
       aut_nacionalidad,
       li_titulo
    FROM autor au
    INNER JOIN libro li
        ON au.aut_id = li.li_autor_id
    WHERE (li.li_anio_publicacion > 2015 AND au.aut_nacionalidad = 'México');


-- 2. Recupera el título, el nombre del autor y la edad del libro en años, para obras cuya edad sea mayor a 20 años, ordenado por antigüedad.
SELECT li.li_titulo AS titulo,
       au.aut_nombre AS nombre_aut,
       (YEAR(CURRENT_DATE) - li_anio_publicacion) AS edad_libro
    FROM autor au
    INNER JOIN libro li
        ON au.aut_id = li.li_autor_id
    WHERE ( (YEAR(CURRENT_DATE) - li_anio_publicacion) > 20)
    ORDER BY li_anio_publicacion;



-- 3. Recupera el título, el año publicaión y el nombre de la editorial en minúsculas, para libros de autores con nombres de más de 15 caracteres y publicados en 'España'.
# duda, en inner join no importa el orden aunque sean 3 joins verdad??
SELECT lib.li_titulo,
       lib.li_anio_publicacion,
       LOWER(edi.ed_nombre) AS editorial
    FROM libro lib
    INNER JOIN editorial edi
        ON lib.li_editorial_id = edi.ed_id
    INNER JOIN autor au
        ON lib.li_autor_id = au.aut_id
    WHERE (CHAR_LENGTH(au.aut_nombre) > 15 AND edi.ed_pais = 'España');


-- 4. Recupera el nombre de la editorial, el título del libro y el nombre del autor, para libros cuyo año de publicación sea par y la editorial no sea de 'México'.
SELECT edi.ed_nombre,
       lib.li_titulo,
       au.aut_nombre
	FROM libro lib
    INNER JOIN editorial edi
		ON lib.li_editorial_id = edi.ed_id
    INNER JOIN autor au
        ON lib.li_autor_id = au.aut_id
    WHERE (li_anio_publicacion % 2 = 0 AND edi.ed_pais != 'México');


-- 5. Recupera el título, el nombre del autor y el país de la editorial, donde el título tenga más caracteres que el nombre del autor.
SELECT lib.li_titulo,
       aut.aut_nombre,
       edi.ed_pais
	FROM libro lib
    INNER JOIN autor aut
		ON lib.li_autor_id = aut.aut_id
    INNER JOIN editorial edi
        ON edi.ed_id = lib.li_editorial_id
    WHERE (CHAR_LENGTH(lib.li_titulo) > CHAR_LENGTH(aut.aut_nombre));


-- 6. Recupera el título, el autor y el país de la editorial en mayúsculas, para libros publicados entre 1990 y 2010 por autores que no sean 'Estadounidense'.
SELECT lib.li_titulo,
       aut.aut_nombre,
       UPPER(edi.ed_pais) AS pais
	FROM libro lib
    INNER JOIN autor aut
		ON lib.li_autor_id = aut.aut_id
    INNER JOIN libreria.editorial edi
        ON edi.ed_id = lib.li_editorial_id
    WHERE ((lib.li_anio_publicacion BETWEEN 1990 AND 2010) AND aut.aut_nacionalidad != 'Estados Unidos');


-- 7. Recupera el título y el año de publicación incrementado en 50 años (para derechos de autor), filtrando por editoriales que tengan 'Press' en su nombre.
SELECT lib.li_titulo,
       (lib.li_anio_publicacion + 50) AS anio_derechos
	FROM libro lib
    INNER JOIN editorial edi
		ON lib.li_editorial_id = edi.ed_id
    WHERE (edi.ed_nombre LIKE '%Press%');


-- 8. Recupera el nombre del autor, el nombre de la editorial y el título, para libros publicados en el siglo XXI (>= 2001) y de autores de México, Argentina y España.
SELECT aut.aut_nombre,
       edi.ed_nombre,
       lib.li_titulo
	FROM autor aut
    INNER JOIN libro lib
		ON aut.aut_id = lib.li_autor_id
    INNER JOIN editorial edi
        ON edi.ed_id = lib.li_editorial_id
    WHERE (lib.li_anio_publicacion >= 2001 AND aut.aut_nacionalidad IN ('México', 'Argentina', 'España'));


-- 9. Recupera el título, la editorial y la edad del libro en años, para libros cuyo título empiece con la misma letra que el país de la editorial.

SELECT lib.li_titulo,
       edi.ed_nombre AS nombre_editorial,
       (YEAR(CURRENT_DATE) - lib.li_anio_publicacion) AS edad_libro
	FROM libro lib
    INNER JOIN editorial edi
		ON lib.li_editorial_id = edi.ed_id
    WHERE ( SUBSTR(lib.li_titulo, 1, 1) =SUBSTR(edi.ed_pais, 1, 1) );


-- 10. Recupera el título en minúsculas y la nacionalidad del autor, para libros donde el título contenga palabras prohibidas 'amor' o 'el' y sean de editoriales no mexicanas.
 # duda aqui, si se refiere a palabra, entonces el comodín lleva espacios?
# ej. '% amor %' o '% el % ?? y con prohibida se refiere a que debe o No debe de estar?
# le puse lower porque puede titularse por ej. Amor... con A mayuscula
SELECT LOWER(lib.li_titulo) AS titulo,
       aut.aut_nacionalidad
	FROM libro lib
    INNER JOIN autor aut
		ON lib.li_autor_id = aut.aut_id
    INNER JOIN libreria.editorial edi
        ON edi.ed_id = lib.li_editorial_id
    WHERE ( (LOWER(lib.li_titulo) LIKE '%amor%' OR LOWER(lib.li_titulo) LIKE '%el%') AND edi.ed_pais != 'México');


-- 11. Recupera el nombre del autor, el título y la longitud del título, para libros con títulos de más de 50 caracteres, ordenado por longitud.
SELECT aut.aut_nombre,
       lib.li_titulo,
       CHAR_LENGTH(lib.li_titulo) AS long_titulo
	FROM libro lib
    INNER JOIN autor aut
		ON lib.li_autor_id = aut.aut_id
    WHERE ( CHAR_LENGTH(lib.li_titulo) > 50 )
    ORDER BY long_titulo; # no especifica si asc o desc en la desc. por eso lo dejo en asc (default)


-- 12. Recupera el autor, el título y la editorial, donde el nombre del autor y el nombre de la editorial contengan la subcadena 'San'.
SELECT aut.aut_nombre AS autor,
       lib.li_titulo AS libro,
       edi.ed_nombre AS editorial
	FROM libro lib
    INNER JOIN autor aut
		ON lib.li_autor_id = aut.aut_id
    INNER JOIN editorial edi ON
        edi.ed_id = lib.li_editorial_id
    WHERE (aut.aut_nombre LIKE '%San%' AND edi.ed_nombre LIKE '%San%');


-- 13. Recupera el título, el autor y cuántos días han pasado desde el inicio del año de publicación hasta hoy. Ordena por número de días de forma descendente.
SELECT lib.li_titulo AS titulo,
       aut.aut_nombre AS autor,
       (YEAR(CURRENT_DATE) - li_anio_publicacion)*365 AS dias_pasados
#        DATEDIFF(CURRENT_DATE, CONCAT(lib.li_anio_publicacion, '-01-01') ) AS dias_pasados2 # si anio fuera en fecha (es year)
	FROM libro lib
    INNER JOIN autor aut
		ON lib.li_autor_id = aut.aut_id
    ORDER BY dias_pasados DESC ;


# --------------------------------------------------------------------
# 04 - En la base del prestamos: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
USE prestamos;

# SELECT CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto
# FROM prestamo pre;

# 1. Recupera el nombre del cliente, monto del préstamo y días de retraso para préstamos cuya fecha de vencimiento ya pasó y el monto supera los $5,000.
SELECT cli.cli_nombre AS nombre,
       CONCAT('$ ', FORMAT(pre_monto, 2), ' MXN') AS monto,
       DATEDIFF(CURRENT_DATE, pre_fecha_vencimiento) AS dias_retraso
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    WHERE (pre.pre_fecha_vencimiento < CURRENT_DATE AND pre.pre_monto > 5000);


# 2. Recupera el correo del cliente, el monto del pago y el métod0, para pagos realizados por 'Transferencia' en préstamos con tasa mayor al 10%.
SELECT cli.cli_correo AS correo,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto,
       pag.pag_metodo AS metodo
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE (pag.pag_metodo = 'Transferencia' AND pre.pre_tasa_interes > 10.00);


# 3. Recupera el nombre del cliente, el monto del préstamo y el interés anual calculado (monto * tasa / 100) redondeado a 2 decimales, para préstamos iniciados este año.
SELECT cli.cli_nombre AS nombre,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto,
       ROUND((pre.pre_monto * pre.pre_tasa_interes / 100), 2) AS interes_acum
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    WHERE (YEAR(pre.pre_fecha_inicio) = 2026);


# 4. Recupera el nombre del cliente, la fecha del pago y el nombre del día para pagos de más de $2,000 realizados en los últimos 60 días.
SELECT cli.cli_nombre AS nombre,
       pag.pag_fecha AS fecha_pago,
       DAYNAME(pag.pag_fecha) AS dia
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE ( pag.pag_monto > 2000 AND ( DATEDIFF(CURRENT_DATE, pag.pag_fecha) <= 60) ); # debe de haber pasado 60 o menos días


# 5. Recupera la dirección del cliente, el monto del pago y el año del préstamo, para pagos en 'Efectivo' asociados a préstamos vencidos.
SELECT cli.cli_direccion AS direccion,
       CONCAT('$ ', FORMAT(pag.pag_monto, 2), ' MXN') AS monto,
      YEAR(pre.pre_fecha_inicio) AS anio
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE (pag.pag_metodo = 'Efectivo' AND (CURRENT_DATE > pre_fecha_vencimiento) );


# 6. Recupera el nombre del cliente, la fecha de vencimiento y el número de semana, para préstamos que vencen en la semana actual.
SELECT cli.cli_nombre AS nombre,
       pre.pre_fecha_vencimiento AS fecha_venci,
       WEEKOFYEAR(pre.pre_fecha_vencimiento) AS n_seman
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    WHERE (
            WEEKOFYEAR(pre.pre_fecha_vencimiento) = WEEKOFYEAR(CURRENT_DATE)
               AND YEAR(pre.pre_fecha_vencimiento) = YEAR(CURRENT_DATE)
          ); # 'vencen en la semana actual' osea en este año en esta semana? para añadir la busqueda de year


# 7. Recupera el nombre y teléfono del cliente junto al monto pagado formateado a miles con dos decimales, para pagos realizados en el mes de 'March'.
SELECT cli.cli_nombre AS nombre,
       cli.cli_telefono AS n_tel,
       CONCAT('$ ', FORMAT(pag.pag_monto, 2), ' MXN') AS monto
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE (MONTHNAME(pag.pag_fecha) = 'March');


# 8. Recupera el id del préstamo, el monto del préstamo, el monto del pago y el porcentaje que representa el pago (pago/préstamo*100), para pagos menores al 10% del préstamo.
SELECT pre.pre_id,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto_pre,
       CONCAT('$ ', FORMAT(pag.pag_monto, 2), ' MXN') AS monto_pag,
       (pag.pag_monto / pre.pre_monto * 100) AS porcentaje
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE ( (pag.pag_monto / pre.pre_monto * 100) < 10.00);


# 9. Recupera el nombre del cliente, el teléfono y la fecha de inicio del préstamo, para clientes cuyo nombre empieza con 'R' o 'S' y pidieron más de $10,000.
SELECT cli.cli_nombre,
       cli.cli_telefono,
       pre.pre_fecha_inicio
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    WHERE ( (cli.cli_nombre LIKE 'R%' OR cli.cli_nombre LIKE 'S%') AND pre.pre_monto > 10000);


# 10. Recupera el nombre del cliente, la fecha de vencimiento del préstamo y el monto del préstamo con un recargo del 5% (monto * 1.05), para préstamos con más de 90 días de vencidos.
SELECT cli.cli_nombre,
       pre.pre_fecha_vencimiento,
       CONCAT('$ ', FORMAT(pre.pre_monto * 1.05, 2), ' MXN') AS monto_recargado
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    WHERE ( DATEDIFF(CURRENT_DATE, pre_fecha_vencimiento) > 90);


# 11. Recupera el nombre del cliente, el monto del préstamo y el mes de vencimiento, para préstamos que vencen en 'November' o 'December', ordenado por monto de mayor a menor.
SELECT cli_nombre,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto,
       MONTHNAME(pre.pre_fecha_vencimiento) AS mes
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    WHERE ( MONTHNAME(pre.pre_fecha_vencimiento) IN ('November', 'December') )
    ORDER BY pre.pre_monto DESC ;


# 12. Recupera el nombre del cliente, teléfono, monto del préstamo, fecha de vencimiento del préstamo y fecha del pago, para pagos realizados después del vencimiento, ordenado por fecha de pago.
SELECT cli.cli_nombre AS nombre,
       cli.cli_telefono AS tel,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto,
       pre.pre_fecha_vencimiento AS fecha_venc,
       pag.pag_fecha AS fecha_pago
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE (pag.pag_fecha > pre.pre_fecha_vencimiento)
    ORDER BY fecha_pago;


# 13. Recupera el nombre del cliente, monto del pago, nombre del día del pago, monto del préstamo y tasa del préstamo, para pagos realizados en 'Monday' de préstamos entre 5,000 y 15,000.
SELECT cli.cli_nombre AS nombre,
       CONCAT('$ ', FORMAT(pag.pag_monto, 2), ' MXN') AS monto_pago,
       DAYNAME(pag.pag_fecha) AS dia,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto_prestamo,
       pre.pre_tasa_interes AS tasa
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE (DAYNAME(pag.pag_fecha) = 'Monday' AND pre.pre_monto BETWEEN 5000 AND 15000);


# 14. Recupera el nombre del cliente, teléfono del cliente, monto del préstamo, monto del pago y porcentaje del pago con respecto al monto del préstamo,
# para pagos menores al 5% del total del préstamo, ordenado por nombre
SELECT cli.cli_nombre AS nombre,
       cli.cli_telefono AS tel,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto_prestamo,
       CONCAT('$ ', FORMAT(pag.pag_monto, 2), ' MXN') AS monto_pago,
       (pag.pag_monto / pre.pre_monto * 100) AS porcentaje
       FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    INNER JOIN pago pag
        ON pre.pre_id = pag.pag_pre_id
    WHERE ((pag.pag_monto / pre.pre_monto * 100) < 5.00)
    ORDER BY nombre;


# 15. Recupera el nombre del cliente, teléfono del cliente, fecha de vencimiento, días restantes para el vencimiento y monto del préstamo,
# para préstamos que vencen en los próximos 15 días a partir de hoy.
SELECT cli.cli_nombre AS nombre,
       cli.cli_telefono AS tel,
       pre.pre_fecha_vencimiento AS fecha_venc,
       (DATEDIFF(pre_fecha_vencimiento, CURRENT_DATE)) AS dias_restantes,
       CONCAT('$ ', FORMAT(pre.pre_monto, 2), ' MXN') AS monto_prestamo
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
    WHERE (pre.pre_fecha_vencimiento BETWEEN CURRENT_DATE AND DATE_ADD(CURRENT_DATE, INTERVAL 15 DAY));

#SELECT DATEDIFF('2026-08-01', CURRENT_DATE);

# --------------------------------------------------------------------
# 06 - En la base de la gestión de empleados: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
USE gestion_empleados;

SELECT CONCAT('$ ', FORMAT(pue.pue_salario, 2), ' MXN') AS salario
    FROM puesto pue;

# 1. Recupera el nombre completo concatenado del empleado, el salario del puesto y el piso del departamento, para empleados con salario > 15,000 en el piso '2', ordenado por salario.
SELECT (CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat)) AS full_name,
       CONCAT('$ ', FORMAT(pue.pue_salario, 2), ' MXN') AS salario,
       dep.dep_ubicacion
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
    INNER JOIN departamento dep
        ON dep.dep_id = pue.pue_dep_id
    WHERE (pue.pue_salario > 15000 AND dep.dep_ubicacion = 'Piso 2')
    ORDER BY pue.pue_salario;


# 2. Recupera el nombre completo concatenado del empleado, la fecha de la asistencia y la hora de entrada de la asistencia,
# para entradas después de las 09:00 AM en el mes actual del año actual.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       asi.asi_fecha,
       asi.asi_hora_entrada
	FROM empleado emp
    INNER JOIN asistencia asi
		ON emp.emp_id = asi.asi_emp_id
    WHERE (asi.asi_hora_entrada > '09:00:00' AND MONTH(asi.asi_fecha) = MONTH(CURRENT_DATE) AND YEAR(asi.asi_fecha) = YEAR(CURRENT_DATE));



# 3. Recupera el nombre completo concatenado del empleado, el nombre del puesto del puesto y los años de antigüedad, para puestos que iniciaron hace más de 5 años.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       pue.pue_nombre,
       (YEAR(CURRENT_DATE) - YEAR(pue.pue_fecha_inicio)) AS antiguedad
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
    WHERE ((YEAR(CURRENT_DATE) - YEAR(pue.pue_fecha_inicio)) > 5 );#AND pue.pue_fecha_fin IS NULL );
# is null para ver los puestos que tengan años de antiguedad validos, porque por ej. puede haber alguien que trabajo del 2015 al 2025, osea 10 años de antiguedad, pero ya no trabaja en 2026,
# entonces, si deberia de traer essa info? si ya no trabaja no importa su antiguiedad o si?
    

# 4. Recupera el correo en minúsculas del empleado, el teléfono del empleado, el nombre del puesto  y el nombre del departamento, para puestos que contengan la palabra 'Gerente' o 'Director'.
SELECT LOWER(emp.emp_correo) AS correo,
       emp.emp_telefono,
       pue.pue_nombre,
       dep.dep_nombre
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
    INNER JOIN departamento dep
        ON dep.dep_id = pue.pue_dep_id
    WHERE (pue.pue_nombre LIKE '%Gerente%' OR  pue.pue_nombre LIKE '%Director%');

# 5. Recupera el nombre completo concatenado del empleado, la fecha de la asistencia y las horas estimadas de estancia (Salida - Entrada),
# para registros de asistencia donde la salida ocurrió después de las 18:00 horas.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       asi.asi_fecha AS fecha,
#        ADDTIME((asi_hora_salida), - (asi_hora_entrada)) AS horas_estancia, # o este?
       (HOUR(asi_hora_salida) - HOUR(asi_hora_entrada)) AS horas_estancia # esta sería la correcta porque dice horas estimadas?
	FROM empleado emp
    INNER JOIN asistencia asi
		ON emp.emp_id = asi.asi_emp_id
    WHERE (asi.asi_hora_salida > '18:00:00');


# 6. Recupera el nombre completo concatenado del empleado, el salario actual del puesto y el salario con un 10% de aumento (pue * 1.1)
# con formato de miles redondeado a 2 decimales, para departamentos cuyo nombre tenga más de 10 caracteres.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
        FORMAT(pue.pue_salario, 2) AS salario,
       FORMAT((pue.pue_salario * 1.10), 2) AS salario_aumentado
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
    INNER JOIN departamento dep
        ON pue.pue_dep_id = dep.dep_id
    WHERE (CHAR_LENGTH(dep.dep_nombre) > 10);


# 7. Recupera el nombre completo concatenado del empleado, el nombre del puesto y la fecha de fin del puesto, para puestos donde la fecha de fin no es nula.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       pue.pue_nombre,
       pue.pue_fecha_fin
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
    WHERE (pue_fecha_fin IS NOT NULL );


# 8. Recupera el nombre completo concatenado del empleado, el nombre del día de la semana de la asistencia y el piso del departamento,
# para registros de asistencias realizadas en sábado o domingo.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       DAYNAME(asi.asi_fecha) AS fecha,
       dep.dep_ubicacion AS piso
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
	INNER JOIN asistencia asi
	    ON emp.emp_id = asi.asi_emp_id
    INNER JOIN departamento dep
        ON pue.pue_dep_id = dep.dep_id
    WHERE ( DAYNAME(asi.asi_fecha) IN ('Saturday', 'Sunday') );



# 9. Recupera el nombre completo concatenado del empleado, el correo del empleado y la ubicación del departamento, para departamentos cuya descripción contenga 'Mantenimiento' o 'Limpieza'.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       emp.emp_correo AS correo,
       dep.dep_ubicacion AS ubicacion
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
    INNER JOIN departamento dep
        ON pue.pue_dep_id = dep.dep_id
    WHERE (LOWER(dep.dep_descripcion) LIKE '%mantenimiento%' OR LOWER(dep.dep_descripcion) LIKE '%limpieza%');



# 10. Recupera el nombre completo concatenado del empleado, la hora de salida de la asistencia y el piso del departamento, para horas de salida registradas después de las 22:00 horas.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       asi.asi_hora_salida,
       dep.dep_ubicacion AS piso
	FROM empleado emp
    INNER JOIN puesto pue
		ON emp.emp_id = pue.pue_emp_id
    INNER JOIN asistencia asi
        ON emp.emp_id = asi.asi_emp_id
    INNER JOIN departamento dep
        ON pue.pue_dep_id = dep.dep_id
    WHERE (asi_hora_salida > '22:00:00');


# --------------------------------------------------------------------
# 07 - En la base de conferencias:
USE conferencias;


# 1. Recupera el nombre completo concatenado del estudiante de la tabla estudiante y el nombre de la carrera en mayúsculas de la tabla carrera,
# para aquellos alumnos cuya carrera pertenece a la división 'DCIS' y su correo no contiene la extensión '.com', ordenado por el apellido paterno del estudiante.
SELECT CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS nombre_completo,
       UPPER(car.car_nombre) AS nombre_carrera
	FROM estudiante est
    INNER JOIN carrera car
		ON est.est_car_id = car.car_id
    WHERE (car.car_division = 'DCIS' AND est.est_correo NOT LIKE '%.com')
    ORDER BY est_ap_pat;


# 2. Recupera el nombre completo concatenado del estudiante de la tabla estudiante, la hora de llegada de la tabla asistencia y el nombre de la conferencia de la tabla conferencia,
# para las asistencias donde la llegada fue después de las 11:00 AM y la conferencia ocurrió en el año 2025.
SELECT CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS nombre_completo,
       asi.asi_hora_llegada,
       con.con_nombre AS nombre_conferencia
	FROM estudiante est
    INNER JOIN asistencia asi
		ON est.est_id = asi.asi_est_id
    INNER JOIN conferencia con
        ON asi.asi_con_id = con.con_id
    WHERE (asi.asi_hora_llegada > '11:00:00' AND YEAR(con.con_fecha) = 2025);


# 3. Recupera el nombre de la conferencia de la tabla conferencia, el ponente de la tabla conferencia y la hora de llegada de la tabla asistencia,
# para eventos realizados donde el ponente tenga un nombre que empiece con 'Dr.' o 'Mtro.'.
SELECT con.con_nombre AS conferencia,
       con.con_ponente AS ponente,
       asi.asi_hora_llegada
    FROM conferencia con
    INNER JOIN asistencia asi
        ON con.con_id = asi.asi_con_id
    WHERE (con.con_ponente LIKE 'Dr.%' OR con.con_ponente LIKE 'Mtro.%');

# 4. Recupera el título de la conferencia de la tabla conferencia, el lugar de la tabla conferencia y el nombre del estudiante de la tabla estudiante,
# para conferencias con duración mayor a 2 horas y estudiantes cuyo apellido materno sea nulo.
SELECT con.con_nombre,
       con.con_lugar,
       est.est_nombre
	FROM conferencia con
    INNER JOIN asistencia asi
		ON con.con_id = asi.asi_con_id
    INNER JOIN estudiante est
        ON asi.asi_est_id = est.est_id
    WHERE (con.con_duracion > '02:00:00' AND est.est_ap_mat IS NULL );



# 5. Recupera la abreviatura de la división de la tabla carrera, el nombre de la carrera de la tabla carrera y el correo modificado 
# (reemplazando @ por [at]) de la tabla estudiante, para carreras con abreviaturas de exactamente 4 caracteres.
SELECT car.car_division AS division,
       car.car_nombre AS carrera,
       REPLACE(est.est_correo, '@', '[at]') AS correo
	FROM carrera car
    INNER JOIN estudiante est
		ON car.car_id = est.est_car_id
    WHERE (CHAR_LENGTH(car.car_abrv) = 4);


# 6. Recupera el nombre del ponente de la tabla conferencia, la fecha de la tabla conferencia y la hora de llegada de la tabla asistencia,
# para asistencias registradas en el día 'Monday' de cualquier semana del año actual.
SELECT con.con_ponente AS ponente,
       con.con_fecha AS fecha,
       asi.asi_hora_llegada AS hora_llegada
	FROM conferencia con
    INNER JOIN asistencia asi
		ON con.con_id = asi.asi_con_id
    WHERE (DAYNAME(con.con_fecha) = 'Monday' AND YEAR(con.con_fecha) = YEAR(CURRENT_DATE));

# 7. Recupera el nombre de la conferencia de la tabla conferencia y la diferencia de días hasta hoy de la tabla conferencia,
# para eventos que ya ocurrieron y cuyo lugar sea 'Aula 101', ordenado por fecha descendente.

SELECT con_nombre AS nombre_conferencia,
       DATEDIFF(CURRENT_DATE, con_fecha) AS dias_diferencia
    FROM conferencia
    WHERE (con_fecha < CURRENT_DATE AND con_lugar = 'Aula 101')
    ORDER BY con_fecha DESC;

# 8. Recupera el nombre completo concatenado del estudiante de la tabla estudiante, la sede de la tabla carrera y la hora de llegada de la tabla asistencia,
# para estudiantes de 'LISC' que llegaron antes de las 09:00 AM.
SELECT CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS nombre_completo,
       car.car_sede AS sede,
       asi.asi_hora_llegada AS hora_llegada
	FROM estudiante est
    INNER JOIN carrera car
		ON est.est_car_id = car.car_id
    INNER JOIN asistencia asi
        ON est.est_id = asi.asi_est_id
    WHERE (car.car_abrv = 'LISC' AND asi.asi_hora_llegada < '09:00:00');


# 9. Recupera el nombre completo concatenado del estudiante, su división de las tablas estudiante y carrera, y la fecha de llegada (usando la fecha de la conferencia)
# de la tabla conferencia, para alumnos cuyo nombre empieza con 'A', 'E' o 'I'.
SELECT CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS nombre_completo,
       car.car_division AS division,
       con.con_fecha AS fecha_llegada
	FROM estudiante est
    INNER JOIN carrera car
		ON est.est_car_id = car.car_id
    INNER JOIN asistencia asi
        ON est.est_id = asi.asi_est_id
    INNER JOIN conferencia con
        ON asi.asi_con_id = con.con_id
#     WHERE (est.est_nombre LIKE 'A%' OR est.est_nombre LIKE 'E%' OR est.est_nombre LIKE 'I%');
    WHERE (SUBSTR(est_nombre, 1, 1) IN ('A', 'E', 'I'));



# 10. Recupera el nombre completo del estudiante (concatenado) de la tabla estudiante, la sede de la tabla carrera y el lugar de la conferencia de la tabla conferencia,
# para estudiantes cuya carrera tiene un nombre de más de 25 caracteres y asistieron a conferencias en un 'Aula' durante el mes de 'October'.
SELECT CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS nombre_completo,
       car.car_sede AS sede,
       con.con_lugar AS lugar
	FROM estudiante est
    INNER JOIN carrera car
		ON est.est_car_id = car.car_id
    INNER JOIN asistencia asi
        ON est.est_id = asi.asi_est_id
    INNER JOIN conferencia con
        ON asi.asi_con_id = con.con_id
    WHERE (CHAR_LENGTH(car.car_nombre) > 25 AND con.con_lugar LIKE '%Aula%' AND MONTHNAME(con.con_fecha) = 'October');

# --------------------------------------------------------------------
# 08 - En la base de la clínica: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
#
# 1. Recupera el nombre completo concatenado del paciente de la tabla paciente, su fecha de nacimiento de la tabla paciente, el diagnóstico de la tabla cita y el nombre del médico de la tabla medico, para citas realizadas en el año actual donde el diagnóstico contenga la palabra 'Diabetes' y los honorarios del médico sean mayores a 600, ordenado por fecha.
#
# 2. Recupera el nombre del medicamento de la tabla medicamento, sus sustancias activas en minúsculas de la tabla medicamento, la dosis de la tabla receta y el diagnóstico de la tabla cita, para pacientes que recibieron una receta cuya frecuencia sea 'Cada 8 horas' y el medicamento contenga 'Ácido' en su nombre.
#
# 3. Recupera el nombre del médico de la tabla medico, su especialidad en mayúsculas de la tabla medico, los honorarios formateados a moneda sin decimales de la tabla medico y el resumen de la cita de la tabla cita, para médicos de la especialidad 'Cardiología' u 'Oncología' con honorarios entre 800 y 2000, ordenado por honorarios.
#
# 4. Recupera el nombre del paciente de la tabla paciente, la edad estimada en años de la tabla paciente, y la fecha de la cita de la tabla cita, para pacientes que nacieron antes de 1975 y cuya cita fue programada en un día 'Monday'.
#
# 5. Recupera el correo modificado del paciente (reemplazando '@' por '[at]') de la tabla paciente, el teléfono de la tabla paciente y el diagnóstico de la tabla cita, para citas ocurridas en los últimos 30 días donde el diagnóstico no sea 'Checkup'.
#
# 6. Recupera el nombre del medicamento de la tabla medicamento, su presentación de la tabla medicamento, la frecuencia de la tabla receta y el nombre del médico de la tabla medico, para médicos cuyos honorarios son menores a 800 y recetaron presentaciones en 'Tabletas'.
#
# 7. Recupera el nombre del paciente de la tabla paciente, el nombre del medicamento de la tabla medicamento y la dosis de la tabla receta, para medicamentos cuyas sustancias activas contengan 'Paracetamol' y el paciente sea hombre ('H').
#
# 8. Recupera el nombre completo del médico de la tabla medico, la fecha de la cita de la tabla cita y el nombre del paciente de la tabla paciente, para citas donde la diferencia de días entre la fecha de la cita y hoy sea mayor a 365 días.
#
# 9. Recupera el nombre del paciente de la tabla paciente, su teléfono de la tabla paciente y el nombre del medicamento de la tabla medicamento que le han recetado a cada uno, usando un RIGHT JOIN para asegurar que aparezcan todos los medicamentos, incluso si no han sido recetados en ninguna cita aún.
#
# 10. Recupera el nombre completo concatenado del paciente de la tabla paciente, la fecha de la cita de la tabla cita y el nombre del médico en mayúsculas de la tabla medico, para pacientes atendidos en 'Cardiología' cuya cita fue programada en el año 2025 y el médico tiene honorarios superiores a 500, ordenado por fecha de cita.
#
# 11. Recupera el nombre del médico de la tabla medico, sus honorarios con un descuento del 15% (en formato de miles redondeado a 0 decimales) de la tabla medico y la fecha de la cita de la tabla cita, para citas ocurridas en fin de semana (sábado o domingo) y médicos cuya especialidad sea 'General' o 'Pediatría'.
#
# --------------------------------------------------------------------
# 09 - En la base de banco: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
#
#
# 1. Recupera el nombre del cliente (concatenado) de la tabla cliente, el número de cuenta de la tabla cuenta y el nombre de la sucursal en mayúsculas de la tabla sucursal, para cuentas abiertas en el año 2023 cuya sucursal se encuentre en una dirección que contenga la palabra 'Centro' y el saldo sea superior a 50000, ordenado por saldo de forma descendente.
#
# 2. Recupera el nombre completo concatenado del cliente de la tabla cliente, su RFC de la tabla cliente y el tipo de cuenta de la tabla cuenta, para clientes que nacieron antes de 1980 y tienen cuentas de tipo 'Empresarial'.
#
# 3. Recupera el número de tarjeta de la tabla tarjeta, su estado de la tabla tarjeta y el saldo de la tabla cuenta, para tarjetas que vencen en los próximos 6 meses y pertenecen a cuentas con saldos menores a 1000.
#
# 4. Recupera el monto de la transferencia de la tabla transferencia, el concepto de la tabla transferencia y el número de la cuenta origen de la tabla cuenta, para transferencias exitosas enviadas por el medio 'App' con montos superiores a 10000 y conceptos que no sean nulos.
#
# 5. Recupera el tipo de movimiento de la tabla movimiento, el monto de la tabla movimiento y el nombre del cliente de la tabla cliente, para retiros realizados en fin de semana (sábado o domingo) por montos mayores a 5000 de clientes con correos de 'gmail.com'.
#
# 6. Recupera el nombre del cliente de la tabla cliente, la antigüedad en días de su cuenta de la tabla cuenta y el saldo de la tabla cuenta, para cuentas abiertas hace más de 5 años.
#
# 7. Recupera el número de tarjeta enmascarado (reemplazando los primeros 12 dígitos por '*') de la tabla tarjeta, el CVV de la tabla tarjeta y el nombre del cliente de la tabla cliente, para tarjetas en estado 'Bloqueada' vinculadas a clientes que no tienen RFC registrado.
#
# 8. Recupera el nombre de la sucursal de la tabla sucursal, el nombre compleot del cliente de la tabla cliente y el mes de apertura de la cuenta de la tabla cuenta, para cuentas cuya sucursal tenga las palabras 'Norte' o 'Sur'.
#
# 9. Recupera el nombre completo del cliente de la tabla cliente, el correo de la tabla cliente y el tipo de movimiento de la tabla movimiento, para clientes que realizaron movimientos sin concepto registrado durante el mes de 'January'.
#
# 10. Recupera el monto de la transferencia de la tabla transferencia, el nombre del cliente origen de la tabla cliente y el nombre del cliente destino de la tabla cliente, para transferencias exitosas mayores a 20000 entre cuentas personales.
#
# --------------------------------------------------------------------
# 10 - En la base de tienda: Todos los precios, montos, totales y subtotales deben estar formateados a moneda y redondeados a 2 decimales.
#
# 1. Recupera el nombre del producto en minúsculas de la tabla producto, su precio de la tabla producto y el nombre de la categoría de la tabla categoria, para productos con precio mayor a 2000 que pertenezcan a categorías con descripciones que no sean nulas.
#
# 2. Recupera el nombre del producto de la tabla producto, el precio de la tabla producto y el nombre de la categoría en mayúsculas de la tabla categoria, para productos con un stock menor a 50 unidades pertenecientes a categorías que no incluyan la palabra 'Ratón' en su nombre, ordenado por precio.
#
# 3. Recupera el nombre del cliente de la tabla cliente, el total del pedido de la tabla pedido y la fecha del pedido de la tabla pedido, para pedidos realizados en el año actual cuyo monto total sea superior a 500 y el cliente se haya registrado antes del año 2024.
#
# 4. Recupera el nombre del producto de la tabla producto, su descripción reemplazando 'dañado' por 'reparado' de la tabla producto y la cantidad solicitada de la tabla detalle_pedido, para pedidos donde la cantidad sea mayor a 10 piezas y el producto tenga un precio entre 100 y 1000.
#
# 5. Recupera el nombre del cliente de la tabla cliente, el id de la tabla pedido, el método de pago de la tabla pago y el monto del pago, para pagos realizados por 'Transferencia' en un día 'Monday' con un monto que sea exactamente igual al total del pedido registrado.
#
# 6. Recupera el correo del cliente en minúsculas de la tabla cliente, el teléfono de la tabla cliente y la fecha del pedido de la tabla pedido, para clientes cuyo teléfono empiece con '442' y hayan realizado pedidos durante la última semana de cualquier año.
#
# 7. Recupera el nombre del producto de la tabla producto, la cantidad de piezas de la tabla detalle_pedido y el nombre del cliente de la tabla cliente, para compras donde el cliente tiene un correo de 'outlook.com' y la cantidad de productos es mayor a 5.
#
# 8. Recupera el nombre del cliente de la tabla cliente, el total del pedido de la tabla pedido y el método de pago de la tabla pago, para clientes que pagaron con 'Tarjeta' y cuyo nombre de cliente tiene más de 15 caracteres.
#
# 9. Recupera el nombre del producto de la tabla producto, la cantidad de la tabla detalle_pedido y el día de la semana del pedido de la tabla pedido, para productos de la categoría 'Salud' vendidos en días 'Wednesday' o 'Friday'.
#
# 10. Recupera el nombre del producto en mayúsculas de la tabla producto, el nombre de la categoría de la tabla categoria y la cantidad de la tabla detalle_pedido, para productos cuyo stock es menor a 10 unidades pero han sido solicitados en cantidades mayores a 5 en un mismo detalle
#
# 11. Recupera el nombre completo concatenado del cliente de la tabla cliente, su antigüedad de registro en días de la tabla cliente y el total del pedido de la tabla pedido, para clientes registrados hace más de 500 días que realizaron pedidos durante el mes actual.
#
# 12. Recupera el nombre del producto de la tabla producto, el precio de la tabla producto y el subtotal del detalle de la tabla detalle_pedido, para productos cuyo precio restando un 10% de descuento sea mayor a 1000 y el detalle del pedido pertenezca a un pedido realizado durante la noche (entre las 22:00 y las 23:59).
#
#
#
# 1. Recupera la concatenación de (ap_pat, ap_mat, nombre) y el correo electrónico de los empleados, junto con su puesto y salario.
#
# 2. Recupera la concatenación de (ap_pat, ap_mat, nombre) y el correo electrónico de los empleados, junto con los puestos, los salarios y los ids de sus departamentos. Incluye a los empleados que no hayan tenido una asignación. Devuelve el resultado ordenado primero por id del deparmento y luego por la concatenación, ambas de forma ascendente.
#
# 3. Recupera el nombre (convertido a mayúsculas) y la ubicación del departamento, junto con la concatenación de (ap_pat, ap_mat, nombre) y el correo electrónico de los empleados que hayan tenido asignaciones en cada departamento. Incluye los deparmentos que no tengan empleados asignados. Devuelve el resultado ordenado primero por nombre del departamento de forma descendente y luego por la concatenación de forma ascendente.
#
# 4. Recupera el nombre (convertido a mayúsculas) y la ubicación del departamento, la concatenación de (ap_pat, ap_mat, nombre) y el correo electrónico de los empleados, la fecha de inicio y el puesto de cada empleado. Solo para el departamento con nombre 'Recursos Humanos'. Incluye el nombre del departamento aunque no tenga empleados. Ordena el resultado por la concatenación de forma ascendente y luego por el salario de forma descendente.
#
# 5. Recupera el nombre (convertido a mayúsculas) y la ubicación del departamento, la concatenación de (ap_pat, ap_mat, nombre) y el correo electrónico de los empleados, el año, el mes, el día de la fecha de inicio y el puesto de cada empleado. Solo para los departamentos que tengan en su nombre la palabra 'ventas' y que los empleados tengan salarios mayores a $10,000.00. Ordena el resultado por nombre del departamento, luego por el salario y finalmente por la concatenación, todas de forma descendete.
#
# 6. Recupera el nombre del departamento, el salario promedio, el salario mínimo y el salario máximo de los empleados que hayan trabajado en él. Solo para el departamento con nombre 'Recursos Humanos'. Incluye el departamento aunque no tenga empleados. Redondea a dos decimales.
#
# 7. Recupera el salario mínimo, el salario máximo y el salario promedio de las asignaciones que haya tenido el empleado con correo electrónico 'jgh@gmail.com'. Redondea a dos decimales.
#
# 8. Recupera los nombres de los distintos puestos que hay en el departamento de 'Recursos Humanos'.
#
# 9. Recupera el salario mínimo, el salario máximo y el salario promedio de las asignaciones del departamento de 'Recursos Humanos' con fechas de inicio en el 2023. Redondea a dos decimales.
#
# 10. Recupera los distintos nombres de departamentos en los hayan trabajado empleados que tengan el apellido paterno o materno 'López' (alguno de los dos).
#
# 11. Recupera el promedio de días entre la fecha de inicio y la fecha actual para todos los empleados con asignaciones en el departamento de recursos humanos. Redondea a dos decimales.
#
# 12. Recupera el número de trabajadores que iniciaron a trabajar en el 2023 en los departamentos que tengan la palabra 'ventas' en su nombre.

# ---------------------------------------------------------------------------------------------------
# 05 - En la base de conferencias:
# 1. Recupera la concatenación de (ap_pat, ap_mat, nombre), la carrera y el correo de los estudiantes, junto con el id del evento y la hora de llegada para el evento con id = 1. Devuelve el resultado ordenado por hora de llegada de forma ascendente. Limita el resultado a solo 10 registros.
#
# 2. Recupera la concatenación de (ap_pat, ap_mat, nombre), la carrera y el correo de los estudiantes, junto con el id del evento y la hora de llegada a todos los eventos que haya asistido cada estudiante. Incluye los estudiantes que no hayan asistido a eventos. Devuelve el resultado ordenado por el id del evento y luego por la concatenación, ambas de forma ascendente.
#
# 3. Recupera el nombre (convertido a mayúsculas), la fecha, la hora, el lugar y el ponente de los eventos, junto con el id del estudiante y la hora llegada de todos los estudiantes que hayan asistido a cada evento. Incluye los eventos que no tengan asistencias. Devuelve el resultado ordenado por fecha de forma ascendente y luego por el id del estudiante en forma descendente.
#
# 4. Recupera el nombre(convertido a mayúsculas), la fecha, la hora, el lugar y el ponente de los eventos; la concatenación de (ap_pat, ap_mat, nombre), la carrera y el correo de los estudiantes; y la hora de llegada de cada estudiante a cada evento. Incluye los eventos que no tengan asistencia. Devuelve el resultado ordenado por fecha, luego por hora, luego por lugar, y al último por la concatenación, todas de forma ascendente.
#
# 5. Recupera el nombre, la fecha, la hora, el lugar y el ponente de los eventos; la concatenación de (ap_pat, ap_mat, nombre), la carrera y el correo de los estudiantes; y la hora de llegada de cada estudiante a cada evento. Incluye los estudiantes que no hayan asistido a eventos. Devuelve el resultado ordenado por la concatenación de forma ascendente, luego por la fecha, luego por la hora, ambas de forma descendente y al final por el nombre del evento de forma ascendente.
#
# 6. Recupera el nombre, el año, el nombre del mes y el día, la hora, el lugar y el ponente de los eventos; la concatenación de (ap_pat, ap_mat, nombre), la carrera y el correo de los estudiantes; y la hora de llegada de cada estudiante a cada evento. Solo para los eventos realizados a las 10.00h de marzo de cualquier año. Incluye los eventos que no tengan asistencias. Devuelve el resultado ordenado por fecha de forma descendente, y luego por la concatenación de forma ascendente.
#
# 7. Recupera el nombre, la fecha, la hora, el lugar y el ponente de los eventos; la concatenación de (ap_pat, ap_mat, nombre), la carrera y el correo de los estudiantes; y la hora de llegada de cada estudiante a cada evento. Solo para los eventos con duración entre 45 y 60 minutos, y para los estudiantes cuyo apellido paterno o maternos termine en 'ez'. Incluye los eventos que no tengan asistencias. Devuelve el resultado ordenado por fecha de forma descendente, y luego por la concatenación de forma ascendente.
#
# 8. Recupera el nombre, la fecha, la hora, el lugar y el ponente de los eventos; la concatenación de (ap_pat, ap_mat, nombre), la carrera y el correo de los estudiantes; y la hora de llegada de cada estudiante a cada evento. Solo para los estudiantes que tengan hora de llegada con más de 10 minutos posterior a la hora de inicio del evento. Devuelve el resultado ordenado por fecha de forma descendente, y luego por la concatenación de forma ascendente.
#
# 9. Recupera los distintos nombres de los eventos a los que hayan asistido estudiantes de la carrera LISC.
#
# 10. Recupera el número de asistencias a eventos que tenga el estudiante con correo 'jtg@ugto.mx'.
#
# 11. Recupera el promedio de la duración de todas las asistencias a eventos de los estudiantes de la carrera LIDIA, redondea a dos decimales.
#
# 12. Recupera el número de eventos a los que llegó más de 10 minutos después el estudiante con correo 'jtg@ugto.mx'.
# ---------------------------------------------------------------------------------------------------
# 06 - En la base de la clínica:
# 1. Recupera la concatenación de (nombre, ap_pat, ap_mat) y el teléfono de los pacientes; la fecha_hora de sus citas; la concatenación de (nombre, ap_pat, ap_mat), la especialidad, consultorio y honorarios de los médicos que tienen esas citas. Incluye a los pacientes que no tengan citas. Devuelve el resultado ordenado primero por fecha_hora de la cita de forma descendente, luego por la concatenación del paciente y finalmente por la concatenación del médico, ambas de forma ascendente.
#
# 2. Recupera la concatenación de (nombre, ap_pat, ap_mat), la especialidad, consultorio y honorarios de los médicos, junto con el año, el mes, el nombre del mes, el día y la hora de sus citas. Incluye a los médicos que no tengan citas. Solo para los médicos de especialidad 'Dermatología' y citas con fechas de 2023. Devuelve el resultado ordenado por (mes, día) de forma descendente.
#
# 3. Recupera todos los atributos del paciente con id = 1, junto con todos los atributos de sus citas y todos los atributos de los médicos asociados a esas citas. Devuelve el resultado ordenado primero por fecha_hora de la cita, y luego por especialidad del médico, ambas de forma ascendente.
#
# 4. Recupera la concatenación de (nombre, ap_pat, ap_mat) y el teléfono de los pacientes; la fecha_hora y el diagnóstico de sus citas; la concatenación de (nombre, ap_pat, ap_mat), la especialidad, consultorio y honorarios de los médicos que tienen esas citas. Solo para los pacientes que tengan apellido paterno o materno 'López'. Incluye a los pacientes que no tengan citas. Devuelve le resultado ordenado por la fecha_hora de forma descendente.
#
# 5. Recupera el número de citas que han ocurrido en marzo del 2023 para los médicos con especialidad 'General'.
#
# 6. Recupera los honorarios mínimos, máximos y promedio de los médicos que tuvieron citas en marzo de cualquier año. Redondea a dos decimales.
#
# 7. Recupera los honorarios mínimos, máximos y promedio de los médicos de la especialidad 'Dermatología' que tuvieron citas en el 2023. Redondea a dos decimales.
#
# 8. Recupera la mínima diferencia de días entre las fechas de las citas y la fecha actual, para las citas de los pacientes que tengan el apellido paterno o materno 'López'.
#
# 9. Recupera los distintos consultorios de los médicos que han atendido citas en 2023.
#
# 10. Recupera las distintas combinaciones de (año, nombre del mes) para las citas de los médicos con especialidad 'Cardiología'.
#
# 11. Recupera los honorarios mínimos, máximos y promedio que ha pagado el paciente con correo electrónico 'ght@gmail.com' en las citas que tuvo en el año 2023.
#
# 12. Recupera las distintas concatenación de (nombre, ap_pat, ap_mat) y especialidad de los médicos con los que ha tenido citas el paciente con correo 'ght@gmail.com'.
# ---------------------------------------------------------------------------------------------------
# 07 - En la base de las transferencias:
# 1. Recupera la concatenación de (nombre, ap_pat, ap_mat), la dirección y el teléfono de los clientes, junto con el número, la fecha de apertura, el tipo y el saldo de sus cuentas. Incluye a los clientes que no tengan cuentas. Devuelve el resultado ordenado primero por fecha de apertura de forma descendente, y luego por la concatenación de forma ascendente.
#
# 2. Recupera el id, la concatenación de (nombre, ap_pat, ap_mat) y el teléfono de los clientes; el número, el tipo y el saldo de sus cuentas; la fecha_hora, el monto, la referencia, el id de la cuenta origan y el id de la cuenta destino de las transferencias hechas por los clientes (cuenta origen). Incluye a las cuentas que no tengan transferencias. Devuelve el resultado ordenado primero por número de cuenta de forma ascendente, luego por el monto y finalmente por la fecha_hora de la transferencia, ambos de forma descendente.
#
# 3. Recupera el número, la clabe, el tipo y el saldo de las cuentas, junto con la fecha_hora, el concepto, la referencia, el medio y el monto de las transferencias hechas a cada cuenta (cuenta destino). Solo para las cuentas de tipo 'empresarial'. Devuelve el resultado ordenado por fecha_hora de forma descendente.
#
# 4. Recupera el monto mínimo, el monto máximo, el monto promedio y la suma total de los montos de las transferencias hechas en el 2023 hacia las cuentas de tipo 'empresarial' (destino).
#
# 5. Recupera el saldo promedio de las cuentas de tipo personal de los clientes que hayan nacido en junio de cualquier año.
#
# 6. Recupera el número de cuentas que hay de clientes que tengan teléfono iniciando en '464'.
#
# 7. Recupera el número de transferencias hechas a cuentas de clientes que tengan teléfono iniciando en '464'.
#
# 8. Recupera el monto mínimo, el monto máximo y el monto promedio de las transferencias hechas a través de la 'app' a cuentas de tipo 'empresarial' cuyos dueños (clientes) hayan nacido en octubre de cualquier año.
#
# 9. Recupera el monto máximo de las transferencias hechas a través de la 'web' por los clientes que tengan el apellido paterno o materno 'López'.
#
# 10. Recupera las distintas cuentas de tipo 'personal' que hayan hecho transferencias en el 2023 por un monto mayor a $15,000.00


# -------------------------------------
# 08 - pelis

# Ejercicio 1: Recuperar el id, el nombre y el país de los actores,
# y los ids de las películas en las que han participado. Incluir
# a los actores aunque no tengan películas asociadas.


# Ejercicio 2: Incluir, el personaje, la categoría y el
# salario de cada actor en cada película



# Ejercicio 3: Agregar el título y el género de cada película,
# manteniendo los actores que no tengan películas asociadas

## Ejercicio 4: Recuperar el título de las películas que hayan
## pagado el salario más alto de todas.

# Ejercicio: Contar a los actores únicos que han participado
# en cada género de películas. No se cuenta dos veces al
# mismo actor en el mismo género.

