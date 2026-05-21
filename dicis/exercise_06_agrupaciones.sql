-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/30/26
-- DESCRIPCIÓN: ejercicios de agrupaciones

# ----- Orden en la sintaxis de las secciones del SELECT
#
# SELECT [DISTINCT]
# FROM
#     # JOINs - Uniones
# WHERE
# GROUP BY
# HAVING
# ORDER BY
#     # LIMIT


# --------------------------------------------------------------------
# 01 - En la base de la agenda:
USE agenda;

SELECT *
    FROM contacto
    INNER JOIN cita
    ON contacto.con_id = cita.cit_con_id;

    # 1. Recupera el nombre del contacto en mayúsculas de la tabla contacto y el conteo total de citas por contacto de la tabla cita, para contactos cuyo
    # correo no sea de 'outlook.com' y tengan citas programadas después del año 2023.
    SELECT UPPER(con_nombre) as nombre,
           COUNT(*) AS conteo
        FROM contacto
        INNER JOIN cita
        ON contacto.con_id = cita.cit_con_id
        WHERE (con_correo NOT LIKE '%outlook.com' AND YEAR(cit_fecha) > 2023)
        GROUP BY con_nombre;


    # 2. Recupera el nombre del mes de la cita de la tabla cita, y el conteo de citas distintas de la tabla cita para cada mes,
    # para citas que ocurren en algún lugar de 'Salamanca'.
    SELECT MONTHNAME(cit_fecha) AS mes,
           COUNT(DISTINCT cit_id) conteo
        FROM contacto
        INNER JOIN cita
        ON contacto.con_id = cita.cit_con_id
        WHERE (cit_lugar LIKE '%Salamanca%')
        GROUP BY mes;


    # 3. Recupera el nombre del contacto de la tabla contacto y la hora máxima de cita de la tabla cita, para contactos que viven en una dirección que contiene 'Av.'
    # y tienen citas registradas, agrupado por nombre y filtrando con HAVING aquellos que tengan más de 2 citas.
    SELECT con_nombre,
           MAX(cit_hora) AS hora_max
        FROM contacto
        INNER JOIN cita
            ON contacto.con_id = cita.cit_con_id
        WHERE (con_direccion LIKE '%Av.%')
        GROUP BY con_nombre
        HAVING COUNT(cit_id) > 2;


    # 4. Recupera el nombre del contacto de la tabla contacto y la fecha de la primera cita del contacto de la tabla cita, para contactos cuyo teléfono empiece con '55',
    # agrupado por nombre y ordenado por la fecha ascendente.
    SELECT con_nombre,
           MIN(cit_fecha) primer_fecha
        FROM contacto
        INNER JOIN cita
        ON contacto.con_id = cita.cit_con_id
        WHERE (con_telefono LIKE '55%')
        GROUP BY con_nombre
        ORDER BY primer_fecha ;


    # 5. Recupera el nombre del día de la semana de la cita de la tabla cita y la longitud promedio de los nombres de los contactos de la tabla contacto,
    # para citas en el año 2024 cuyo lugar tenga exactamente 10 caracteres, agrupado por el nombre del día.
    SELECT DAYNAME(cit_fecha) AS dia,
           AVG(CHAR_LENGTH(con_nombre)) promedio
        FROM contacto
        INNER JOIN cita
        ON contacto.con_id = cita.cit_con_id
        WHERE ( YEAR(cit_fecha) = 2024 AND CHAR_LENGTH(cit_lugar) = 10 )
        GROUP BY dia;

    # 6. Recupera el año, el nombre del mes, y el número de citas agendadas en cada mes de cada año.

    SELECT YEAR(cit_fecha) AS anio,
           MONTHNAME(cit_fecha) AS mes,
           COUNT(*) AS n_citas
        FROM cita
        GROUP BY anio, mes;
    #     GROUP BY mes, anio; # el orden importa???


    # 7. Recupera el nombre del contacto reemplazando espacios por guiones de la tabla contacto y el
    # conteo de citas de la tabla cita, para citas que ocurrieron en 'Sábado' (usando DAYNAME)
    # y cuya hora sea antes del mediodía, agrupado por el nombre modificado.

    SELECT REPLACE(con_nombre, ' ', '-') AS nombre,
           COUNT(*) AS n_citas
        FROM contacto con
        INNER JOIN cita cit
            ON con.con_id = cit.cit_con_id
        WHERE (DAYNAME(cit_fecha) = 'Saturday' AND cit_hora < '12:00:00')
        GROUP BY nombre;


    # 8. Recupera el lugar de la cita de la tabla cita y el máximo de días transcurridos desde hoy de la tabla cita,
    # para contactos con nombres que terminan en 'a' o 'o', agrupado por lugar.

    SELECT cit_lugar,
           MAX(DATEDIFF(CURRENT_DATE, cit_fecha)) AS max_dias
        FROM contacto con
        INNER JOIN cita cit
            ON con.con_id = cit.cit_con_id
        WHERE (con_nombre LIKE '%a' OR con_nombre LIKE '%o')
        GROUP BY cit_lugar;


    # 9. Recupera el nombre del contacto de la tabla contacto y el conteo de citas por hora específica de la tabla cita,
    # para citas que no sean en 'Domingo', agrupado por nombre y la hora de la cita.

    SELECT con_nombre,
           COUNT(*) AS conteo_citas
        FROM contacto con
        INNER JOIN cita cit
            ON con.con_id = cit.cit_con_id
        WHERE (DAYNAME(cit_fecha) != 'Sunday')
        GROUP BY con_nombre, cit_hora;


    # 10. Recupera el nombre del contacto de la tabla contacto y el conteo de lugares distintos visitados de la tabla cita,
    # agrupado por nombre y para contactos que visitaron 2 o más lugares.

    SELECT con_nombre,
           COUNT(DISTINCT cit_lugar) AS conteo_lugares
        FROM contacto con
        INNER JOIN cita cit
            ON con.con_id = cit.cit_con_id
        GROUP BY con_nombre
        HAVING conteo_lugares >= 2;


    # 11. Recupera los 3 lugares con más cantidad de citas.
    SELECT cit_lugar,
           COUNT(*) AS conteo
        FROM cita
        GROUP BY cit_lugar
        ORDER BY conteo DESC
        LIMIT 3;


    # 12. Recupera la lada de los teléfonos de los contactos y el número de citas agendadas para cada lada.
    # Solo cuando la cantidad de citas sea dos o más.
    # Devuelve el resultado ordenado primero por número de citas y luego por la lada, ambas de forma descendente.

    SELECT SUBSTR(con_telefono, 1, 3) AS lada,
           COUNT(*) AS n_citas
        FROM contacto con
        INNER JOIN cita cit
            ON con.con_id = cit.cit_con_id
        GROUP BY lada
        HAVING n_citas >= 2
        ORDER BY n_citas DESC , lada DESC;

# --------------------------------------------------------------------
# 02 - En la base de las carreras:
USE carreras;

# 1. Recupera el nombre de la carrera de la tabla carrera y el promedio general de los estudiantes redondeado a 2 decimales de la tabla estudiante para cada carrera, para estudiantes que ingresaron después del año 2020 y cuyo promedio sea superior a 7.00, agrupado por nombre de carrera y ordenado por promedio de forma descendente.
#
# 2. Recupera la abreviatura de la carrera de la tabla carrera, el semestre de la tabla estudiante y el conteo de estudiantes por cada semestre de la tabla estudiante, para estudiantes con correos de 'ugto.mx' en sedes que no sean 'Yuriria', agrupado por carrera y semestre.
#
# 3. Recupera el nombre de la sede de la tabla carrera y el promedio general más alto de la tabla estudiante por sede, para estudiantes de semestre 5 o superior con apellidos que empiecen con 'M', agrupado por sede.
#
# 4. Recupera la división en mayúsculas de la tabla carrera y la suma total de promedios de la tabla estudiante, para estudiantes que ingresaron en un año par y pertenecen a carreras cuyo nombre contenga la palabra 'Ingeniería', agrupado por división.
#
# 5. Recupera el nombre de la carrera en minúsculas de la tabla carrera y el conteo de estudiantes distintos de la tabla estudiante, para estudiantes con promedio entre 8.00 y 10.00, agrupado por carrera y ordenado por el conteo de forma ascendente.
#
# 6. Recupera la sede de la tabla carrera y el promedio general mínimo de la tabla estudiante, para estudiantes que no son de primer semestre y cuyo correo no contenga 'outlook' o 'gmail', agrupado por sede.
#
# 7. Recupera la abreviatura de la carrera de la tabla carrera y el promedio de promedios formateado a 2 decimales de la tabla estudiante,
# para estudiantes con ingreso en 2021 o antes, agrupado por carrera y filtrando para carreras con más de 3 estudiantes.

SELECT car_abrv AS abreviatura,
       FORMAT(AVG(est_promedio_gral), 2) AS promedio
	FROM estudiante est
    INNER JOIN carrera car
		ON est.est_car_id = car.car_id
    WHERE (est_anio_ingreso <= 2021)
	GROUP BY car.car_abrv
    HAVING COUNT(est_id) > 3;

# 8. Recupera la abreviatura de la carrera de la tabla carrera y la longitud del nombre más largo de los estudiantes de la tabla estudiante por carrera, para estudiantes de semestre 2 al 4, agrupado por carrera.
#
# 9. Recupera el año de ingreso de la tabla estudiante, la división de la tabla carrera y el promedio general promedio de la tabla estudiante por cada división de la tabla carrera, para estudiantes de la división 'DICIS' o 'DCEA', agrupado por año y división.
#
# 10. Recupera la sede en mayúsculas de la tabla carrera y la antigüedad promedio de los estudiantes (calculada restando el año de ingreso al año actual) de la tabla estudiante, para estudiantes de semestres >5, agrupado por sede.
#
# 11. Recupera el nombre de la carrera de la tabla carrera y el semestre más alto de la tabla estudiante por carrera, para carreras con sede en 'Salamanca' o 'Guanajuato', agrupado por carrera y ordenado por semestre máximo descendente.
#
# --------------------------------------------------------------------
# 03 - En la base del catálogo de libreria:
USE libreria;

# 1. Recupera la nacionalidad del autor de la tabla autor y el conteo de libros de la tabla libro, libros publicados después del año 2000 donde el título no contenga la palabra 'Ensayo'. Agrupa por nacionalidad y ordena por el conteo de forma descendente.
#
# 2. Recupera el nombre de la editorial en mayúsculas de la tabla editorial, el país de la tabla editorial y el promedio del año de publicación de la tabla libro. Solo para editoriales de 'México' o 'España'. Agrupa por nombre y país.
#
# 3. Recupera el nombre del autor de la tabla autor, el nombre de la editorial de la tabla editorial y el año de publicación máximo de la tabla libro. Solo para libros publicados antes del año actual. Agrupa por autor y editorial, devolviendo solo los grupos con más de 3 libros.
#
# 4. Recupera la nacionalidad del autor de la tabla autor, el país de la editorial de la tabla editorial y el conteo de libros de la tabla libro. Solo cuando el libro se haya publicado después de 1990. Agrupa por nacionalidad y país de editorial.
#
# 5. Recupera el nombre de la editorial de la tabla editorial y la longitud máxima de los títulos de los libros de la tabla libro. Filtra por libros cuyo año de publicación sea un número par y la editorial no sea de 'USA'. Agrupa por nombre de editorial y ordena por la longitud máxima de forma descendente.
#
# 6. Recupera el año de publicación de la tabla libro y el conteo de autores distintos de la tabla autor que publicaron en ese año.
#
# 7. Recupera el país de la editorial de la tabla editorial y el conteo de libros de la tabla libro. Usa un LEFT JOIN para incluir editoriales sin libros, filtrando por países que tengan más de 5 caracteres en su nombre.
#
# 8. Recupera el nombre del autor de la tabla autor, el nombre de la editorial de la tabla editorial y el año de publicación mínimo de la tabla libro. Solo para libros publicados en los últimos 20 años respecto a la fecha actual. Agrupa por autor y editorial, ordenando por el año mínimo de forma ascendente.
#
# 9. Recupera el año de publicación de la tabla libro y el conteo de editoriales distintas de la tabla editorial. Solo para libros cuyo autor sea italiano, español o mexicano. Agrupa por año y filtra para años con más de 2 editoriales participantes.
#
# 10. Recupera el país de la editorial de la tabla editorial y la diferencia de años entre el libro más viejo y el más nuevo de la tabla libro. Agrupa por país.
#
# 11. Recupera el nombre del autor de la tabla autor y el número de libros publicados de la tabla libro. Usa un RIGHT JOIN para ver todos los libros incluso sin autor. Agrupa por autor y ordena por conteo descendente.
#
# 12. Recupera el nombre del autor de la tabla autor y el conteo de editoriales distintas de la tabla editorial con las que ha trabajado. Agrupa por autor y ordena por el conteo de editoriales de forma descendente.
#
# 13. Recupera el nombre de la editorial de la tabla editorial y el conteo de libros de la tabla libro.
# Filtra por libros publicados el día de hoy pero en años pasados. Agrupa por editorial.

SELECT edi.ed_nombre,
       COUNT(li_id) AS n_libros
	FROM libro lib
    INNER JOIN editorial edi
		ON lib.li_editorial_id = edi.ed_id # no tenemos fecha de publicación, solo año!!
	GROUP BY ed_nombre;


# --------------------------------------------------------------------
# 04 - En la base del prestamos: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
USE prestamos;


# 1. Recupera el nombre del cliente de la tabla cliente, el monto del préstamo de la tabla prestamo y
# la suma total de sus pagos de la tabla pago; agrupado por cliente y monto del préstamo.


# 2. Recupera el método de pago de la tabla pago, el nombre del mes del pago de la tabla pago y el conteo de pagos realizados de la tabla pago, así como el monto del préstamo asociado de la tabla prestamo; agrupado por método, mes y monto del préstamo.
#
# 3. Recupera el nombre del cliente en mayúsculas de la tabla cliente, el ID del préstamo de la tabla prestamo y el promedio de sus pagos de la tabla pago; para préstamos con más de 365 días de vigencia, agrupado por cliente y préstamo.
#
# 4. Recupera el nombre del cliente de la tabla cliente, la fecha de inicio del préstamo de la tabla prestamo y el monto máximo pagado de la tabla pago; para pagos realizados por 'Transferencia', agrupado por cliente y fecha de inicio, ordenado por el monto máximo de forma descendente.
#
# 5. Recupera el nombre del cliente en minúsculas de la tabla cliente, la tasa de interés de la tabla prestamo y el número de pagos de la tabla pago; agrupado por correo y tasa, filtrando grupos con más de 2 pagos.
#
# 6. Recupera el nombre del cliente y su teléfono de la tabla cliente, el id del préstamo de la tabla prestamo y el monto total pagado de la tabla pago; para préstamos con monto superior a 10,000, agrupado por la concatenación y el folio del préstamo.
#
# 7. Recupera el ID del préstamo de la tabla prestamo, la fecha de vencimiento de la tabla prestamo y la suma de pagos de la tabla pago; para préstamos que vencen en los próximos 30 días, agrupado por préstamo y fecha de vencimiento.
#
# 8. Recupera el nombre del cliente de la tabla cliente, el monto del préstamo restando
# los pagos totales de la tabla prestamo y pago (balance restante),
# agrupado por cliente y monto del préstamo, ordenado por el balance restante de forma ascendente.

SELECT cli.cli_nombre,
       CONCAT('$ ', FORMAT(pre_monto - SUM(p.pag_monto), 2) , ' MXN') AS balance_restante
	FROM cliente cli
    INNER JOIN prestamo pre
		ON cli.cli_id = pre.pre_cli_id
	INNER JOIN pago p
	    ON pre.pre_id = p.pag_pre_id
    GROUP BY cli_id, pre_monto
    ORDER BY CONCAT('$ ', FORMAT(pre_monto - SUM(p.pag_monto), 2) , ' MXN');


# 9. Recupera el año de la fecha de inicio de la tabla prestamo, el conteo de clientes únicos de la tabla cliente y el monto promedio prestado redondeado de la tabla prestamo, agrupado por año.
#
# 10. Recupera el nombre del cliente de la tabla cliente y la fecha del primer pago de la tabla pago, para préstamos iniciados hace más de 30 días, agrupado por cliente y ordenado por la fecha de forma ascedente.
#
# 11. Recupera el nombre del cliente de la tabla cliente y el máximo de días transcurridos entre inicio y vencimiento de la tabla prestamo, agrupado por cliente y filtrando aquellos con plazos máximos mayores a 180 días.
#
# 12. Recupera el nombre del cliente de la tabla cliente, el ID del préstamo de la tabla prestamo y el conteo de pagos de la tabla pago, agrupado por cliente y préstamo, filtrando por préstamos con más de 3 pagos.
#
# --------------------------------------------------------------------
# 06 - En la base de la gestión de empleados: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
USE gestion_empleados;

# 1. Recupera el nombre del departamento de la tabla departamento, y el salario promedio de la tabla puesto, agrupado por departamento.
#
# 2. Recupera el nombre del puesto de la tabla puesto y el conteo de empleados distintos de la tabla empleado, agrupado por nombre del puesto y filtrando con HAVING aquellos con más de 2 empleados.
#
# 3. Recupera el nombre completo concatenado de la tabla empleado y la suma total de salarios de la tabla puesto, para empleados cuyo apellido paterno tenga más de 5 caracteres, agrupado por el nombre completo y ordenado por la suma de forma descendente.
#
# 4. Recupera el nombre del día de la semana de la tabla asistencia y el conteo de asistencias de la tabla asistencia, para entradas registradas a las 09:00:00 horas o antes en el mes actual, agrupado por el nombre del día y ordenado por el conteo de asistencias.
#
# 5. Recupera el nombre del departamento en mayúsculas de la tabla departamento y el salario máximo de la tabla puesto, agrupado por departamento.
#
# 6. Recupera el nombre del mes de la asistencia de la tabla asistencia y el total de empleados distintos de la tabla asistencia, para asistencias donde la hora de salida sea posterior a las 18:00:00 horas, agrupado por el nombre del mes y ordenado por mes de forma ascendente.
#
# 7. Recupera el nombre del puesto en minúsculas de la tabla puesto y la suma de salarios de la tabla puesto, para puestos con salarios entre 9,000 y 15,000, agrupado por puesto y filtrando para sumas superiores a 30,000.
#
# 8. Recupera el nombre del departamento de la tabla departamento y el promedio de la duración de los puestos en días de la tabla puesto, para puestos que ya finalizaron, agrupado por departamento.
#
# 9. Recupera el id y el apellido paterno del empleado de la tabla empleado y el conteo de retardos (entradas después de las 09:15:00)
# de la tabla asistencia, agrupado por apellido y filtrando con HAVING empleados con más de un retardo.

SELECT emp.emp_id,
       emp_ap_pat,
       COUNT(*) AS conteo_retardos
	FROM empleado emp
    INNER JOIN asistencia asi
		ON emp.emp_id = asi.asi_emp_id
    WHERE (asi_hora_entrada > '09:15:00')
        GROUP BY emp_id, emp_ap_pat
        HAVING conteo_retardos > 1;


# 10. Recupera el nombre de la ubicación de la tabla departamento y la longitud máxima del nombre del puesto de la tabla puesto, para puestos que iniciaron en el año actual y departamentos con descripción, agrupado por ubicación.
#
# 11. Recupera el id y nombre del empleado de la tabla empleado y la fecha de asistencia más reciente de la tabla asistencia, agrupado por correo.
#
# 12. Recupera el nombre del puesto de la tabla puesto y el promedio de la hora de salida (solo la hora) de la tabla asistencia, agrupado por puesto y filtrando salidas promedio después de las 17:00.
#
# 13. Recupera el ID del empleado de la tabla empleado y el promedio de la duración de su jornada
# (resta de horas de salida y entrada) de la tabla asistencia, agrupado por empleado y filtrando jornadas promedio mayores a 8 horas

SELECT emp_id,
#        AVG(asi_hora_salida - asi_hora_entrada) AS promedio_jornada
       AVG(HOUR(asi_hora_salida) - HOUR(asi_hora_entrada)) AS promedio_jornada
	FROM empleado emp
    INNER JOIN asistencia asi
		ON emp.emp_id = asi.asi_emp_id
    GROUP BY emp_id
        HAVING promedio_jornada > 8;
#         HAVING promedio_jornada > 80000;
