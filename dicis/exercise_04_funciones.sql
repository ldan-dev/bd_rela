-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/23/26
-- DESCRIPCIÓN: ejercicios sobre funciones agregadas, count, max, min, de fechas...

# +++++++++++ Funciones básicas +++++++++++
# --------------------------------------------------------------------
# 01 - En la base de la agenda:
USE agenda;
# 1. Recupera el promedio de la longitud de los nombres, redondeado a dos decimales, de contactos cuyo correo tenga más de 15 caracteres y su teléfono no empiece con '55' ni termine en '0'.

SELECT ROUND(AVG(CHAR_LENGTH(con_nombre)), 2) AS prom
FROM contacto
WHERE ( CHAR_LENGTH(con_correo) > 15 && con_telefono NOT LIKE '55%' && con_telefono NOT LIKE '%0');

# 2. Recupera cuántas citas únicas por lugar existen donde el nombre del lugar sea más largo que 10 caracteres y la cita ocurra entre enero y junio de 2025.
SELECT COUNT(DISTINCT cit_lugar) AS conteo
FROM cita
WHERE ( CHAR_LENGTH(cit_lugar) > 10 && cit_fecha BETWEEN '2025-01-01' AND '2025-06-30');

# 3. Recupera la concatenación de nombre y teléfono, concatenados con un '***' entre cadenas, reemplazando los espacios del nombre por asteriscos,
# de contactos con dominio '@gmail.com' y teléfonos que tengan el dígito '9' en cualquier posición.
SELECT CONCAT_WS('***' , REPLACE(con_nombre, ' ', '*') , con_telefono) AS nueva_col
FROM contacto
WHERE (con_correo LIKE '%@gmail.com' AND con_telefono LIKE '%9%' );

# 4. Recupera la longitud máxima de la dirección de los contactos cuyo nombre empiece con 'A' y su correo contenga al menos dos puntos ('.').
SELECT MAX(CHAR_LENGTH(con_direccion)) AS max_len
FROM contacto
WHERE (con_nombre LIKE 'A%' AND con_correo LIKE '%.%.%');

# 5. Recupera la suma de las longitudes de los correos de contactos cuyo nombre empiece y termine con la misma letra y tengan dirección registrada.
SELECT SUM(CHAR_LENGTH(con_correo))
FROM contacto
WHERE ( SUBSTR(con_nombre,1,1) = SUBSTR( REVERSE(con_nombre),1 ,1) AND con_direccion IS NOT NULL AND con_direccion != '');

# SELECT *
# FROM contacto
# WHERE ( SUBSTR(con_nombre,1,1) =  SUBSTR( REVERSE(con_nombre),1 ,1) );

# 6. Recupera el nombre en mayúsculas y el correo reemplazando 'gmail' por 'servidor', de contactos cuyo teléfono tenga la lada '442' y el nombre contenga 3 o más espacios.
SELECT UPPER(con_nombre) nombre,
       REPLACE(con_correo, 'gmail', 'servidor') correo
FROM contacto
WHERE (con_telefono LIKE '442%' AND ( CHAR_LENGTH(con_nombre) - CHAR_LENGTH(REPLACE(con_nombre, ' ', '')) ) >= 3 );

SELECT *
    FROM contacto;

# SELECT con_nombre,
#        REPLACE(con_nombre, ' ', '') sin_espacio,
#        CHAR_LENGTH(con_nombre) - CHAR_LENGTH(REPLACE(con_nombre, ' ', '')) diferencia
# FROM contacto
# ORDER BY diferencia DESC ;

# 7. Recupera cuántos contactos tienen un correo con una longitud que es exactamente el doble de la longitud de su teléfono.
SELECT COUNT(*) as total
    FROM contacto
    WHERE ( CHAR_LENGTH(con_correo) = 2 * CHAR_LENGTH(con_telefono) );


# 8. Recupera el nombre completo y la dirección en mayúsculas de contactos cuyo teléfono contenga tres veces el número '7' y su correo sea '@gmail.com'.
SELECT con_nombre AS nombre_completo,
       UPPER(con_direccion) AS direccion
    FROM contacto
    WHERE ( (CHAR_LENGTH(con_telefono) - CHAR_LENGTH(REPLACE(con_telefono, '7', ''))) = 3 AND con_correo LIKE '%@gmail.com' );


# 9. Recupera el nombre del día y la hora de las primeras 10 citas programadas para el año actual, ordenadas por fecha de forma ascendente.
SELECT DAYNAME(cit_fecha) dia,
       cit_hora
    FROM cita
    WHERE (YEAR(cit_fecha) = YEAR(CURRENT_DATE) )
    ORDER BY cit_fecha
    LIMIT 10;


# 10. Recupera cuántos días faltan o han pasado desde hoy hasta la fecha de las citas en la 'Plaza Cibeles, Irapuato', para citas de este mes.
SELECT DATEDIFF(CURRENT_DATE, cit_fecha) AS diferencia
    FROM cita
    WHERE (cit_lugar LIKE '%Plaza Cibeles, Irapuato%' AND MONTH(cit_fecha) = MONTH(CURRENT_DATE)); # %% en plaza cibeles porq puede ser el lugar un restaurante dentro, ej. Burger King Plaza Cibeles



# 11. Recupera cuántas citas se realizaron en fin de semana ('Saturday', 'Sunday') y que hayan iniciado después de las 10:00:00.
SELECT COUNT(*) AS total
    FROM cita
    WHERE ( DAYNAME(cit_fecha) IN ('Saturday', 'Sunday') AND cit_hora > '10:00:00');


# 12. Recupera el nombre del mes y el año de las citas donde el lugar contenga 'Salamanca' y la cita se haya registrado para una fecha posterior a la actual.
SELECT MONTHNAME(cit_fecha) AS mes,
       YEAR(cit_fecha) AS anio
    FROM cita
    WHERE (cit_lugar LIKE '%Salamanca%' AND cit_fecha > CURRENT_DATE);


# 13. Recupera la hora máxima y la hora mínima de las citas programadas para la próxima semana.
SELECT MAX(cit_hora) AS hora_max,
       MIN(cit_hora) AS hora_min
    FROM cita
    WHERE (WEEKOFYEAR(cit_fecha) = WEEKOFYEAR(CURRENT_DATE) + 1);


# 14. Recupera cuántas citas únicas por lugar existen para la semana actual del año.
SELECT COUNT(DISTINCT cit_lugar) AS n_unicas
    FROM cita
    WHERE (WEEKOFYEAR(cit_fecha) = WEEKOFYEAR(CURRENT_DATE));


# 15. Recupera el lugar de la cita y la diferencia en días entre la fecha de la cita y el primer día de ese año (usando CONCAT para armar la fecha 'YYYY-01-01').
SELECT cit_lugar,
       DATEDIFF(cit_fecha, CONCAT(YEAR(cit_fecha), '-01-01') ) AS diferencia
    FROM cita;

# --------------------------------------------------------------------
# 02 - En la base de las carreras:
USE carreras;

# 1. Recupera el año de ingreso y el promedio general restando 0.5 puntos (simulando una penalización) de los estudiantes cuyo apellido paterno, al ser invertido, empiece con 'A' o 'E'.
SELECT est_anio_ingreso,
       (est_promedio_gral - 0.5) AS prom_penalizado
    FROM estudiante
    WHERE ( SUBSTR(REVERSE(est_ap_pat), 1, 1) IN ('A','E', 'a', 'e'));


# 2. Recupera el número de estudiantes que tienen un apellido materno registrado (no nulo), cuyo correo tenga una longitud superior a 20 caracteres y se encuentren entre el semestre 5 y 8.
SELECT COUNT(*) AS conteo
    FROM estudiante
    WHERE ( (est_ap_mat IS NOT NULL) AND (CHAR_LENGTH(est_correo) > 20) AND (est_semestre BETWEEN 5 AND 8));


# 3. Recupera una cadena que diga "Carrera: [Nombre] - División: [División]" (concatenando) en mayúsculas de aquellas carreras donde el nombre de la sede empiece y termine con la misma letra.
SELECT CONCAT_WS(' ', 'Carrera:', UPPER(car_nombre), '- División:',UPPER(car_division)) AS info
    FROM carrera
    WHERE ( SUBSTR(UPPER(car_sede), 1, 1) = SUBSTR(REVERSE(UPPER(car_sede)), 1, 1) );


# 4. Recupera el promedio de promedios, redondeado a dos decimales, de los estudiantes que ingresaron hace más de 5 años respecto al año actual,
# usando DATEDIFF (suponiendo una fecha de ingreso al 1 de enero).
SELECT ROUND(AVG(est_promedio_gral), 2) AS promedio
    FROM estudiante
#     WHERE (DATEDIFF(CURRENT_DATE, CONCAT(est_anio_ingreso, '-01-01') ) > 5*365 );
    WHERE (YEAR(CURRENT_DATE) - est_anio_ingreso >  5);



# 5. Recupera el nombre del estudiante en minúsculas y la longitud de su correo para aquellos que lleven más de 10 semestres inscritos y cuyo nombre contenga la letra 'x' o 'z'.

SELECT LOWER(est_nombre) AS nombre,
       CHAR_LENGTH(est_correo) AS long_correo
    FROM estudiante
    WHERE (est_semestre > 10 AND (est_nombre LIKE '%x%' OR est_nombre LIKE '%z%') );

# 6. Recupera la suma total de los promedios de los estudiantes que están en un semestre par y cuyo año de ingreso sea menor al año actual - 2 años.
SELECT SUM(est_promedio_gral) AS prom_todos
    FROM estudiante
    WHERE (est_semestre % 2 = 0 AND (est_anio_ingreso < YEAR(CURRENT_DATE) - 2) );


# 7. Recupera el nombre de la carrera reemplazando la palabra 'Ingeniería' por 'Ing.' y mostrando su abreviatura invertida, para registros de la sede 'Salamanca'
# que tengan una abreviatura de más de 4 letras.
SELECT REPLACE(car_nombre, 'Ingeniería', 'Ing.') AS nombre,
       REVERSE(car_abrv) AS abreviatura
    FROM carrera
    WHERE (car_sede = 'Salamanca');


# 8. Recupera cuántas sedes distintas existen en la tabla carrera cuya longitud de nombre sea mayor a 10 caracteres y pertenezcan a las divisiones 'DCEA' o 'DICIS'.
SELECT COUNT(DISTINCT car_sede) AS conteo
    FROM carrera
    WHERE (CHAR_LENGTH(car_nombre) > 10 AND car_division IN ('DCEA', 'DICIS'));


# 9. Recupera el nombre completo en mayúsculas (concatenado) de los estudiantes cuyo promedio sea superior al promedio estático de 8.5 y que tengan
# un apellido paterno que empiece con 'S' pero no termine con 'z'.
SELECT CONCAT_WS(' ', est_nombre, est_ap_pat, est_ap_mat) AS full_name
    FROM estudiante
    WHERE (est_promedio_gral > 8.5 AND est_ap_pat LIKE 'S%' AND est_ap_pat NOT LIKE '%z');


# 10. Recupera el promedio general más alto y el más bajo, formateados a un decimal, de los estudiantes que ingresaron antes del año 2024 y cuyo correo no pertenece al dominio '@gmail.com'.
SELECT ROUND(MAX(est_promedio_gral), 1) AS max_prom,
       ROUND(MIN(est_promedio_gral), 1) AS min_prom
    FROM estudiante
    WHERE (est_anio_ingreso < 2024 AND est_correo NOT LIKE '%@gmail.com');


# --------------------------------------------------------------------
# 03 - En la base del catálogo de libreria:
USE libreria;

# 1. Recupera el promedio de la longitud de los nombres de autores cuya nacionalidad no sea 'Mexicana' y que tengan la letra 'r' en su nombre al menos dos veces.
SELECT AVG(CHAR_LENGTH(aut_nombre)) AS prom_lo
    FROM autor
    WHERE (aut_nacionalidad != 'México' AND (CHAR_LENGTH(LOWER(aut_nombre)) - CHAR_LENGTH(REPLACE(LOWER(aut_nombre), 'r', ''))) >=2  );
    # dividir entre CHAR_LENGTH('r') si se busca más de 1 caracter, sino, se puede omitir);

SELECT * FROM autor;

# 2. Recupera el nombre en mayúsculas y la nacionalidad invertida de los autores cuyo nombre empiece con 'A' o 'E' y tenga una longitud total par.
SELECT UPPER(aut_nombre) AS nombre,
       REVERSE(aut_nacionalidad) AS nacionalidad
    FROM autor
    WHERE ((aut_nombre LIKE 'A%' OR aut_nombre LIKE 'E%') AND CHAR_LENGTH(aut_nombre) % 2 = 0);


# 3. Recupera cuántas nacionalidades distintas existen donde el nombre del autor contenga el título 'Dr.' y su longitud (del nombre del autor) sea superior a 15 caracteres.
SELECT COUNT(DISTINCT aut_nacionalidad) AS conteo
    FROM autor
    WHERE (aut_nombre LIKE '%Dr.%' AND CHAR_LENGTH(aut_nombre) > 15);


# 4. Recupera la longitud máxima del nombre de las editoriales cuyo país tenga exactamente 6 letras y el teléfono no contenga el dígito '0'.
SELECT MAX(CHAR_LENGTH(ed_nombre)) AS maxima
    FROM editorial
    WHERE (CHAR_LENGTH(ed_pais) = 6 AND ed_telefono NOT LIKE '%0%');


# 5. Recupera el título del libro en mayúsculas y el año de publicación restando 10 años, para libros publicados después del año 2000 con títulos de más de 30 caracteres.
SELECT UPPER(li_titulo) AS titulo,
       (li_anio_publicacion - 10) AS anio
    FROM libro
    WHERE (li_anio_publicacion > 2000 AND CHAR_LENGTH(li_titulo) > 30);


# 6. Recupera el total de libros cuyo título contenga la palabra 'Amor' o 'Misterio' y hayan sido publicados en un año bisiesto (divisibles por 4).
SELECT COUNT(*) conteo
    FROM libro
    WHERE ((li_titulo LIKE '%Amor%' OR li_titulo LIKE '%Misterio%') AND li_anio_publicacion % 4 = 0);

# 7. Recupera el año de publicación promedio, redondeado a cero decimales, de los libros cuyo título empiece con 'El' o 'La' y termine con la letra 's'.
SELECT ROUND(AVG(li_anio_publicacion)) AS promedio
    FROM libro
    WHERE ((li_titulo LIKE 'El%' OR li_titulo LIKE 'La%') AND li_titulo LIKE '%s' );


# 8. Recupera una cadena que diga "Publicado el: [Mes]" (usando MONTHNAME) y el año, de los libros publicados hace más de 20 años respecto al año actual.
SELECT *
    FROM libro; # como se hace si anio_publicacion es YEAR? no tiene mes!


# 9. Recupera la suma total de caracteres de todos los títulos de libros publicados entre 1990 y 2010 que incluyan la palabra 'Historia'.
SELECT SUM(CHAR_LENGTH(li_titulo)) AS total
    FROM libro
    WHERE ((li_anio_publicacion BETWEEN 1990 AND 2010) AND li_titulo LIKE '%Historia%');


# 10. Recupera el total de autores cuya nacionalidad sea 'Estadounidense' y su nombre contenga exactamente un punto (ej. iniciales).
SELECT COUNT(*) AS total
    FROM autor
    WHERE (aut_nacionalidad = 'Estados Unidos' AND (CHAR_LENGTH(aut_nombre) - CHAR_LENGTH(REPLACE(aut_nombre, '.', ''))) = 1  );



# --------------------------------------------------------------------
# 04 - En la base del prestamos:
USE prestamos;

# 1. Recupera el nombre en mayúsculas y el correo reemplazando '.com' por '.mx', para clientes cuya dirección contenga la palabra 'Avenida' y su nombre sea mayor a 15 caracteres.
SELECT UPPER(cli_nombre) AS nombre,
       REPLACE(cli_correo, '.com', '.mx') AS correo
    FROM cliente
    WHERE (cli_direccion LIKE '%Avenida%' AND CHAR_LENGTH(cli_nombre) > 15);


# 2. Recupera el promedio de la tasa de interés, de préstamos que iniciaron en el año actual y cuyo monto es superior a $50,000 MXN.
SELECT AVG(pre_tasa_interes) AS prom_tasa
    FROM prestamo
    WHERE ( YEAR(pre_fecha_inicio) = YEAR(CURRENT_DATE) AND pre_monto > 50000 );


# 3. Recupera la diferencia de días (latencia) entre la fecha de inicio y vencimiento para préstamos que vencen en el mes de 'December' con una tasa mayor al 10%.
SELECT DATEDIFF(pre_fecha_vencimiento, pre_fecha_inicio) AS latencia
    FROM prestamo
    WHERE (MONTHNAME(pre_fecha_vencimiento) = 'December' AND pre_tasa_interes > 10);

# 4. Recupera el monto máximo de préstamos cuya fecha de inicio haya sido un 'Monday' o 'Friday' y el interés sea el valor por defecto (5.00).
SELECT MAX(pre_monto) AS max_monto
    FROM prestamo
    WHERE (DAYNAME(pre_fecha_inicio) IN ('Monday', 'Friday') AND pre_tasa_interes = 5.00);


# 5. Recupera una nueva fecha de vencimiento sumando 6 meses a los préstamos que vencen este mes, siempre que el monto sea menor a $5,000 MXN.
SELECT ( DATE_ADD(pre_fecha_vencimiento, INTERVAL 6 MONTH) ) AS nueva_fecha
    FROM prestamo
    WHERE ( MONTH(pre_fecha_vencimiento) = MONTH(CURRENT_DATE) AND YEAR(pre_fecha_vencimiento) = YEAR(CURRENT_DATE) AND pre_monto < 5000);


# 6. Recupera la suma de montos de préstamos que iniciaron en la primera semana del año (semana 1) 2026 y tienen un interés entero.
SELECT SUM(pre_monto) AS suma
    FROM prestamo
    WHERE (WEEKOFYEAR(pre_fecha_inicio) = 1 AND YEAR(pre_fecha_inicio) = 2026 AND pre_tasa_interes = ROUND(pre_tasa_interes) );


# 7. Recupera el año y nombre del mes de inicio concatenados de préstamos cuyo vencimiento sea posterior al año 2027 y el monto sea un número par.
SELECT CONCAT_WS(' ', YEAR(pre_fecha_inicio), MONTHNAME(pre_fecha_inicio) ) AS anio_mes
    FROM prestamo
    WHERE ( YEAR(pre_fecha_vencimiento) > 2027 AND pre_monto % 2 = 0);

# 8. Recupera el interés proyectado (Monto * Tasa / 100) redondeado a dos decimales para préstamos que vencen en menos de 30 días desde hoy.
SELECT ROUND(pre_monto * pre_tasa_interes / 100, 2) AS interes_proyectado
    FROM prestamo
#     WHERE ( DATEDIFF(CURRENT_DATE, pre_fecha_vencimiento) < 30 );
#     WHERE ( pre_fecha_vencimiento BETWEEN CURRENT_DATE AND DATE_ADD(CURRENT_DATE, INTERVAL 30 DAY ) < 30 );
    WHERE pre_fecha_vencimiento BETWEEN CURRENT_DATE AND DATE_ADD(CURRENT_DATE, INTERVAL 30 DAY);


# 9. Recupera el monto del pago formateado a moneda y el nombre del día en que se realizó, para pagos hechos con 'Tarjeta' que no fueron en domingo.
SELECT FORMAT(pag_monto, 2) AS monto,
       DAYNAME(pag_fecha) AS dia_inicio
    FROM pago
    WHERE (pag_metodo = 'Tarjeta' AND DAYOFWEEK(pag_fecha) != 1); # 1 = sunday


# 10. Recupera el monto mínimo y máximo de los pagos realizados en el último trimestre del año 2025.
SELECT MIN(pag_monto) AS minimo,
       MAX(pag_monto) AS maximo
    FROM pago
    WHERE ( DAYOFYEAR(pag_fecha) > 2 * DAYOFYEAR('2025-12-31') / 3 AND YEAR(pag_fecha) = 2025); # ultimo trimestre, osea debe ser mayor a 2/3 de los días
#     WHERE ( QUARTER(pag_fecha) = 4 AND YEAR(pag_fecha) = 2025); # ultimo trimestre, osea debe ser mayor a 2/3 de los días


# 11. Recupera el promedio de pagos realizados en la semana 52 de cualquier año, redondeado entero.
SELECT ROUND(AVG(pag_monto)) AS prom_pago
    FROM pago
    WHERE ( WEEKOFYEAR(pag_fecha) = 52 );


# --------------------------------------------------------------------
# 05 - En la base del catálogo de películas:
USE catalogo_peliculas;

# 1. Recupera el conteo de películas cuyo mes de fecha de estreno corresponde al mes actual.
SELECT COUNT(*) AS conteo
    FROM pelicula
    WHERE ( MONTH(pel_fecha_estreno) = MONTH(CURRENT_DATE) );

# 2. Recupera el promedio de duración en horas, redondeado a dos decimales, de las películas de 'Acción' cuya clasificación no sea 'D' y cuyo título contenga más de 10 caracteres.
SELECT ROUND(AVG(pel_duracion), 2) AS promedio
    FROM pelicula
    WHERE (pel_genero = 'Acción' AND pel_clasificacion != 'D' AND CHAR_LENGTH(pel_titulo) > 10);

# SELECT * FROM pelicula;

# 3. Recupera el título en mayúsculas y la fecha de estreno proyectada (sumando 6 meses con DATE_ADD) para películas dirigidas por alguien cuyo nombre empiece con 'S' y estrenadas en un lunes.
SELECT UPPER(pel_titulo) AS titulo,
       DATE_ADD(pel_fecha_estreno, INTERVAL 6 MONTH) AS estreno_proyectado
    FROM pelicula
    WHERE (pel_director LIKE 'S%' AND DAYOFWEEK(pel_fecha_estreno) = 2); # 2 -> lunes


# 4. Recupera cuántos géneros distintos existen para películas con una duración superior a las 2 horas y cuya sinopsis mencione la palabra 'historia' (sin importar mayúsculas).
SELECT COUNT(DISTINCT pel_genero) AS generos
    FROM pelicula
    WHERE (pel_duracion > '2:00:00' AND LOWER(pel_sinopsis) LIKE '%historia%');


# 5. Recupera el nombre del mes de estreno y la semana del año para películas de 'Drama' donde el título tenga una longitud par y el director no tenga la cadena 'Smith'.
SELECT MONTHNAME(pel_fecha_estreno) AS mes,
       WEEKOFYEAR(pel_fecha_estreno) AS sem_anio
    FROM pelicula
    WHERE (pel_genero = 'Drama' AND CHAR_LENGTH(pel_titulo) % 2 = 0 AND pel_director NOT LIKE '%Smith%');


# 6. Recupera la longitud máxima del nombre real de actores de género 'M' (Mujer) cuya nacionalidad sea 'México' o 'España' y que hayan nacido antes de 1985.
SELECT MAX(CHAR_LENGTH(act_nombre_real)) AS max_len
    FROM actor
    WHERE (act_genero = 'M' AND act_pais IN ('México', 'España') AND YEAR(act_fecha_nacimiento) < 1985 );


# 7. Recupera el nombre artístico en minúsculas y la edad aproximada en años de actores cuyo nombre real sea diferente al artístico.
SELECT LOWER(act_nombre) AS nom_artistico,
       ROUND(DATEDIFF(CURRENT_DATE , act_fecha_nacimiento ) / 365) AS edad_aprox
    FROM actor
    WHERE (act_nombre_real != act_nombre);


# 8. Recupera cuántos países únicos hay registrados para actores cuyo nombre termina en 'A' y que nacieron en un fin de semana (Saturday o Sunday).
SELECT COUNT(DISTINCT act_pais) AS paises_dis
    FROM actor
    WHERE (act_nombre LIKE '%A' AND DAYNAME(act_fecha_nacimiento) IN ('Saturday', 'Sunday'));
#    WHERE (act_nombre LIKE '%A' AND DAYOFWEEK(act_fecha_nacimiento) IN (1, 7));


# 9. Recupera la suma de la longitud de todos los nombres artísticos de actores cuyo nombre artístico contenga el título 'Jr.' y su fecha de nacimiento sea anterior a 1990.
SELECT SUM(CHAR_LENGTH(act_nombre)) AS sum_len
    FROM actor
    WHERE (act_nombre LIKE '%Jr.%' AND YEAR(act_fecha_nacimiento) < 1990);

# 10. Recupera el salario promedio, formateado a dos decimales y con separadores de miles, de los personajes de categoría 'Protagónico' cuyo salario sea superior a 1,000,000 USD.
SELECT FORMAT(AVG(ele_salario), 2) AS sal_prom
    FROM elenco
    WHERE (ele_categoria = 'Protagónico' AND ele_salario > 1000000);


# 11. Recupera el personaje en mayúsculas y el salario con un incremento del 15% para aquellos roles de 'Soporte' cuyo nombre de personaje empiece con 'M'.
SELECT UPPER(ele_personaje) AS personaje,
       (ele_salario * 1.15) AS sal_extra
    FROM elenco
    WHERE (ele_categoria = 'Soporte' AND ele_personaje LIKE 'M%');


# 12. Recupera la suma total de salarios de los personajes de categoría 'Extra' donde el nombre del personaje tenga más de 15 caracteres y el salario sea un múltiplo exacto de 1,000.
SELECT SUM(ele_salario) AS total
    FROM elenco
    WHERE (ele_categoria = 'Extra' AND CHAR_LENGTH(ele_personaje) > 15 AND ele_salario % 1000 = 0);

# 13. Recupera el personaje reemplazando cualquier mención de 'Dr.' por 'Doctor' y el salario redondeado a la unidad más cercana, para salarios entre 50,000 y 500,000 USD.
SELECT REPLACE(ele_personaje, 'Dr.', 'Doctor') AS personaje,
       ROUND(ele_salario) AS salario
    FROM elenco
    WHERE ( ele_salario BETWEEN 50000 AND 500000 );


# 14. Recupera cuántos personajes de 'Soporte' tienen nombres de longitud impar.
SELECT COUNT(*) AS total
    FROM elenco
    WHERE (ele_categoria = 'Soporte' AND CHAR_LENGTH(ele_personaje) % 2 != 0);


# --------------------------------------------------------------------
# 06 - En la base de la gestión de empleados:
USE gestion_empleados;

# 1. Recupera el total las entradas registradas después de las 09:00:00 en días que no sean fin de semana del año actual
SELECT COUNT(*) AS n_entradas
    FROM asistencia
    WHERE (asi_hora_entrada > '09:00:00' AND YEAR(asi_fecha) = 2026 AND DAYNAME(asi_fecha) NOT IN ('Saturday', 'Sunday'));


# 2. Recupera el promedio de horas trabajadas (diferencia entre salida y entrada) de las asistencias que ocurrieron en la semana 10 del año 2026.
# SELECT (AVG( DATEDIFF(asi_hora_salida, asi_hora_entrada) ) / 24) AS prom_horas
SELECT AVG( HOUR(asi_hora_salida) - HOUR(asi_hora_entrada) ) AS prom_horas
    FROM asistencia
    WHERE (WEEKOFYEAR(asi_fecha) = 10 AND YEAR(asi_fecha) = 2026);


# 3. Recupera el nombre del mes en mayúsculas y la hora de entrada de registros donde la entrada fue antes de las 07:30:00 y la salida después de las 18:00:00.
SELECT UPPER(MONTHNAME(asi_fecha)) AS mes,
       asi_hora_entrada
    FROM asistencia
    WHERE (asi_hora_entrada < '07:30:00' AND asi_hora_salida > '18:00:00');


# 4. Recupera la hora de entrada más tardía (máxima) de las asistencias registradas en un 'Friday' que hayan tenido una duración menor a 5 horas.
SELECT MAX(asi_hora_entrada) AS h_max
    FROM asistencia
    WHERE ( DAYNAME(asi_fecha) = 'Friday' AND (HOUR(asi_hora_salida) - HOUR(asi_hora_entrada)) < 5 );


# 5. Recupera cuántos días únicos de asistencia existen donde la salida se registró después de las 20:00:00
SELECT COUNT(DISTINCT asi_fecha) AS n_unicos
    FROM asistencia
    WHERE (asi_hora_salida > '20:00:00' );

# 6. Recupera el año y el número de semana de asistencias donde la hora de salida sea nula o la diferencia de tiempo sea exactamente de 8 horas.
SELECT YEAR(asi_fecha) AS anio,
       asi_hora_salida,
       asi_hora_entrada,
       WEEKOFYEAR(asi_fecha) AS n_semana
    FROM asistencia
    WHERE (asi_hora_salida IS NULL OR (HOUR(asi_hora_salida) - HOUR(asi_hora_entrada) = 8) );
#     WHERE (asi_hora_salida IS NULL OR DATEDIFF(asi_hora_salida, asi_hora_entrada)/24 = 8 );



# 7. Recupera el total de horas (solo las horas) de entrada (valor numérico) de los registros que caen en un 'Tuesday' y pertenecen al año 2025.
SELECT SUM(HOUR(asi_hora_entrada)) AS h_total
    FROM asistencia
    WHERE ( DAYNAME(asi_fecha) = 'Tuesday' AND YEAR(asi_fecha) = 2025);


# 8. Recupera el salario promedio mensual, redondeado a dos decimales, de los puestos que contienen la palabra 'Sistemas' y no tienen una fecha de fin definida.
SELECT ROUND(AVG(pue_salario), 2) AS prom_mensual
    FROM puesto
    WHERE (pue_nombre LIKE '%Sistemas%' AND pue_fecha_fin IS NULL);


# 9. Recupera el nombre del puesto en minúsculas y el salario formateado con un incremento del 12% para aquellos que iniciaron hace más de 500 días
SELECT LOWER(pue_nombre) AS puesto,
       FORMAT(pue_salario * 1.12, 2) AS salario_nuevo
    FROM puesto
     WHERE (DATEDIFF(CURRENT_DATE, pue_fecha_inicio) > 500);
#     WHERE (DATEDIFF(pue_fecha_fin, pue_fecha_inicio) > 500);


# 10. Recupera la suma de salarios de los puestos cuyo nombre empiece con 'Auxiliar' o 'Asistente' y su salario sea un número par.
SELECT SUM(pue_salario) AS suma
    FROM puesto
    WHERE ( (pue_nombre LIKE 'Auxiliar%' OR pue_nombre LIKE 'Asistente%') AND pue_salario % 2 = 0);


# 11. Recupera el nombre del puesto reemplazando 'Jefe' por 'Líder' y mostrando la fecha de inicio sumándole 1 año.
SELECT REPLACE(pue_nombre, 'Jefe', 'Líder') AS puesto,
       DATE_ADD(pue_fecha_inicio, INTERVAL 1 YEAR ) AS fecha
    FROM puesto;


# 12. Recupera cuántos nombres de puestos únicos existen que hayan iniciado en el primer semestre de 2026 y cuyo salario sea inferior a $15,000 MXN.
SELECT COUNT(DISTINCT pue_nombre) n_unicos
    FROM puesto
    WHERE ( YEAR(pue_fecha_inicio) = 2026 AND (pue_fecha_inicio BETWEEN '2026-01-01' AND '2026-06-30') AND pue_salario < 15000 );


# --------------------------------------------------------------------
# 07 - En la base de conferencias:
#
# 1. Recupera el promedio de la hora de inicio, redondeado a un entero, para conferencias cuya duración sea superior a 1.5 horas y que ocurran en un 'Auditorio' o 'Aula'.
#
# 2. Recupera el nombre del ponente en mayúsculas y su longitud, de aquellos cuya conferencia es en un 'Friday' y el nombre del evento contiene la palabra 'Tecnología'.
#
# 3. Recupera cuántos lugares distintos tienen programadas conferencias que inician antes de las 10:00:00 y cuya fecha es posterior a la fecha actual.
#
# 4. Recupera la duración máxima registrada para conferencias que se llevan a cabo en un 'Monday' y cuyo nombre de ponente contiene un punto (ej. 'Dr.').
#
# 5. Recupera la suma total de las horas (valor numérico) de las conferencias programadas para el mes de 'April' cuya duración mínima sea de 30 minutos.
#
# 6. Recupera el total de asistencias donde la hora de llegada fue registrada exactamente (00:00 en minutos y segundos).
#
# 7. Recupera el promedio de la hora de llegada (solo el valor de la hora) para registros realizados durante la mañana (antes de las 12:00:00).
#
# 8. Recupera la hora de llegada restándole 10 minutos para aquellos que llegaron entre las 09:00:00 y las 11:00:00.
#
# 9. Recupera la hora de llegada máxima (la más tardía) de los registros que ocurrieron antes de las 12:00:00.
# --------------------------------------------------------------------
# 08 - En la base de la clínica:
#
# 1. Recupera el promedio de honorarios, redondeado a dos decimales, de médicos con especialidad 'Cardiología' o 'Neurología' cuyo nombre empiece con 'A' y tenga más de 12 caracteres.
#
# 2. Recupera el nombre completo concatenado y la especialidad en mayúsculas, de médicos cuyos honorarios más el 16% de IVA superen los $1,000 MXN.
#
# 3. Recupera la diferencia entre el honorario máximo y mínimo de especialistas en 'Medicina Interna' cuyos correos electrónicos no sean de dominio '@gmail.com'.
#
# 4. Recupera cuántas especialidades distintas tienen médicos con teléfonos que inician con '55' y cuyos honorarios están en el rango de $600 a $1,200 MXN.
#
# 5. Recupera cuántos medicamentos contienen 'Ciprofloxacino' o 'Levofloxacino' en sus sustancias activas y su presentación sea 'Tabletas' o 'Cápsulas'.
#
# 6. Recupera el nombre del medicamento y la presentación, de aquellos cuya sustancia activa incluya 'Paracetamol' o 'Ibuprofeno' y el nombre tenga más de 10 caracteres.
#
# 7. Recupera la longitud máxima de la cadena de sustancias activas para medicamentos que no contienen 'mg' en su descripción de dosis y son de presentación 'Suspensión'.
#
# 8. Recupera el promedio de la hora de las citas (solo la hora), de registros realizados en el mes de 'March' cuyo diagnóstico contenga 'Colitis' o 'Gastritis'.
#
# 9. Recupera cuántas citas se programaron en un 'Monday' o 'Friday' que iniciaron después de las 14:00:00 y antes de las 18:00:00.
#
# 10. Recupera el diagnóstico en mayúsculas y la fecha de la cita sumando 14 días, para citas del año actual con resumen de más de 20 caracteres.
#
# 11. Recupera la diferencia en días entre hoy y las citas cuyo diagnóstico mencione 'glucosa', 'prediabetes' o 'resistencia'.
#
# 12. Recupera cuántas frecuencias de administración distintas existen en recetas donde la dosis contenga 'ml' y las indicaciones mencionen 'ayunas'.
#
# 13. Recupera la dosis y las indicaciones concatenadas, convirtiendo todo a minúsculas, para recetas cuya frecuencia incluya la palabra 'horas' y tenga longitud > 10.
#
# --------------------------------------------------------------------
# 09 - En la base de banco:
#
# 1. Recupera el promedio del saldo, redondeado a dos decimales, de las cuentas 'Empresarial' abiertas en lunes o viernes antes del año 2020.
#
# 2. Recupera la suma total de saldos de cuentas abiertas hace más de 365 días (usando DATEDIFF) que tengan un saldo entre $10,000 y $100,000 MXN.
#
# 3. Recupera la CLABE y el tipo de cuenta en mayúsculas de aquellas abiertas en un fin de semana con saldo mayor a cero.
#
# 4. Recupera las tarjetas en estado 'Activa' que expiran en los próximos 6 meses (usando DATE_ADD) y cuyo número de tarjeta termine en '0'.
#
# 5. Recupera el mínimo de la fecha de expiración para tarjetas cuyo CVV contenga el número '7' y su estado no sea 'Vencida' ni 'Bloqueada'.
#
# 6. Recupera el monto máximo de transferencia, formateado a moneda con dos decimales, realizado vía 'App' con estado 'Exitosa' durante las horas de la madrugada (00:00 a 05:00).
#
# 7. Recupera el concepto en minúsculas y la fecha de la transferencia de aquellas enviadas por 'Web' donde el concepto tenga más de 20 caracteres.
#
# 8. Recupera la suma de montos de transferencias cuya referencia sea nula o contenga la palabra 'prueba' y hayan ocurrido en el año 2025.
#
# 9. Recupera cuántas transferencias fueron 'Rechazada' en un día que no fuera fin de semana y cuyo monto sea superior al promedio estructural de $5,000.
#
# 10. Recupera el promedio de monto de movimientos de tipo 'Retiro' cuyo concepto contenga 'ATM' y ocurrieron después de las 22:00 horas.
#
# 11. Recupera la longitud máxima del concepto para movimientos de tipo 'Depósito' realizados en un 'Wednesday' con montos que terminen en .50 centavos.
#
# --------------------------------------------------------------------
# 10 - En la base de tienda:
#
# 1. Recupera el número de categorías cuyo nombre tenga más de 10 caracteres y su descripción contenga términos como 'salud' o 'bienestar'.
#
# 2. Recupera la longitud máxima del nombre de las categorías que no tienen descripción registrada (IS NULL) o cuya descripción sea muy breve (menos de 20 caracteres).
#
# 3. Recupera el precio promedio redondeado de los productos cuyo nombre incluya 'Suplemento' y tengan un stock inferior a 50 unidades.
#
# 4. Recupera cuántos precios distintos existen para productos cuyo stock sea un número par y su nombre tenga una longitud superior a 15 caracteres.
#
# 5. Recupera la suma del valor total del inventario (precio * stock) para productos que contengan la palabra 'Omega' o 'Magnesio' en su descripción.
#
# 6. Recupera el número de pedidos realizados en el mes de 'April' del año 2025 cuyo total sea superior a $5,000 MXN.
#
# 7. Recupera el monto máximo de pedido registrado en un 'Monday' o 'Wednesday' después de las 18:00 horas.
#
# 8. Recupera el total de ventas neto restando un 10% (descuento) para pedidos cuya fecha sea anterior a 30 días respecto a hoy.
#
# 9. Recupera la suma de todos los pagos realizados con 'Tarjeta' durante los fines de semana (Sábado o Domingo).
#
# 10. Recupera el monto del pago formateado a moneda, con 2 decimales, además con el prefijo 'MXN: ' para transferencias realizadas en las últimas 2 horas de marzo de cualquier año.
#
# 11. Recupera la fecha de pago sumándole 5 días para pagos en 'Efectivo' menores a $500.
#
# 12. Recupera la suma los subtotales de aquellos detalles que incluyan más de 10 piezas y cuyo subtotal sea inferior a $2,000.
#
# 13. Recupera el subtotal mínimo para registros donde la cantidad sea 1 o 2 y el subtotal sea un número par.