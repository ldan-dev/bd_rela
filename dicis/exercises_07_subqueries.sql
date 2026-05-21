-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 11/7/26
-- DESCRIPCIÓN: ejercicios de subconcultas

# ----- Orden en la sintaxis de las secciones del SELECT
#
# SELECT [DISTINCT]
#     #
# FROM
#     # JOINs - Uniones
#     #
# WHERE
#     #
# GROUP BY
#     #
# HAVING
#     #
# ORDER BY
#     # LIMIT

# 9 y 12 de la ultima bd (tienda) es el examen


# +++++++++++ Subconsultas +++++++++++
# --------------------------------------------------------------------
# 01 - En la base de la agenda:
USE agenda;

# 1. Recupera los datos de los contactos que hayan tenido más de 2 citas. Recupera también el número de citas para comprobar.

# 1.1 citas de cada contacto
SELECT *
FROM contacto
         INNER JOIN cita cit
                    ON contacto.con_id = cit.cit_con_id;

# 1.2 numero de citas por contacto
SELECT con_id,
       COUNT(*) AS n_citas
FROM contacto
         INNER JOIN cita cit
                    ON contacto.con_id = cit.cit_con_id
GROUP BY con_id
HAVING n_citas > 2;

# 1.3 tod0 junto
SELECT *,
       (SELECT COUNT(*) AS n_citas
        FROM contacto c_
                 INNER JOIN cita cit
                            ON con.con_id = cit.cit_con_id
        WHERE con.con_id = c_.con_id
        GROUP BY con_id
        HAVING n_citas > 2) AS conteo

FROM contacto con
WHERE (con_id IN (SELECT con_id
                  FROM contacto
                           INNER JOIN cita cit
                                      ON contacto.con_id = cit.cit_con_id
                  GROUP BY con_id
                  HAVING COUNT(*) > 2)
          );



# # 1.3 juntar todo:
# SELECT *,
#         (
#             SELECT COUNT(*)
#                 FROM contacto c2
#                 INNER JOIN cita cit
#                     ON c2.con_id = cit.cit_con_id
#                 WHERE c1.con_id = c2.con_id
#                 GROUP BY con_id
#             ) AS n_citas
#     FROM contacto c1
#     INNER JOIN cita cit
#         ON c1.con_id = cit.cit_con_id
#     WHERE ((
#             SELECT COUNT(*)
#                 FROM contacto c2
#                 INNER JOIN cita cit
#                     ON c2.con_id = cit.cit_con_id
#                 WHERE c1.con_id = c2.con_id
#                 GROUP BY con_id
#             ) ) > 2;
#     #GROUP BY con_id;
#
# # ya terminado:
# SELECT c1.con_id,
#         (
#             SELECT COUNT(*)
#                 FROM contacto c2
#                 INNER JOIN cita cit
#                     ON c2.con_id = cit.cit_con_id
#                 WHERE c1.con_id = c2.con_id
#                 GROUP BY con_id
#             ) AS n_citas
#     FROM contacto c1
#     INNER JOIN cita cit
#         ON c1.con_id = cit.cit_con_id
#     WHERE ((
#             SELECT COUNT(*)
#                 FROM contacto c2
#                 INNER JOIN cita cit
#                     ON c2.con_id = cit.cit_con_id
#                 WHERE c1.con_id = c2.con_id
#                 GROUP BY con_id
#             ) ) > 2
#     GROUP BY con_id;


# 2. Recupera el promedio de citas por contacto.

# 2.1 contar cuantas citas por contacto hay
SELECT con.con_id,
       COUNT(*) AS n_cit
FROM cita
         INNER JOIN contacto con
                    ON cita.cit_con_id = con.con_id
GROUP BY con.con_id;


# 2.2 tod0 completo
SELECT AVG(n_cit) AS prom_n
FROM (SELECT COUNT(*) AS n_cit
      FROM cita
               INNER JOIN contacto con
                          ON cita.cit_con_id = con.con_id
      GROUP BY con.con_id) tb_conteo;


# 3. Recupera el nombre del contacto y el correo electrónico de aquellos contactos que tienen un número de citas superior
# al promedio de citas de todos los contactos registrados.


SELECT c1.con_nombre,
       c1.con_correo,
       (SELECT con.con_id,
               COUNT(*) AS n_cit
        FROM cita
                 INNER JOIN contacto con
                            ON cita.cit_con_id = con.con_id
        WHERE c1.con_id = con.con_id
        GROUP BY con.con_id) tb

FROM contacto c1
         INNER JOIN cita cit
                    ON c1.con_id = cit.cit_con_id;
;

SELECT c1.con_nombre, c1.con_correo
FROM contacto c1
         INNER JOIN cita cit ON c1.con_id = cit.cit_con_id
GROUP BY c1.con_id, c1.con_nombre, c1.con_correo
HAVING COUNT(*) > (SELECT AVG(n_cit)
                   FROM (SELECT COUNT(*) AS n_cit
                         FROM cita
                         GROUP BY cit_con_id) tb_conteo);

# 9 y 12 de la ultima bd (tienda) es el examen


# 4. Recupera el nombre del contacto y el lugar de la cita, para las citas programadas para la fecha más
# lejana registrada en el sistema, siempre que el contacto tenga una dirección registrada (no nula).

# fecha más lejana en el sistema:
SELECT c_le.cit_fecha AS fecha_lejana
FROM cita c_le
ORDER BY fecha_lejana DESC
LIMIT 1;


SELECT MAX(c_le.cit_fecha) AS fecha_lejana
FROM cita c_le;

# tod0 junto
SELECT con.con_nombre,
       cit.cit_lugar
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id

WHERE (con_direccion IS NOT NULL AND cit.cit_fecha = (SELECT MAX(c_le.cit_fecha) AS fecha_lejana
                                                      FROM cita c_le)
          );

# 5. Recupera los datos de los contactos que han tenido citas en más de un lugar diferente.

# ej.
SELECT *
FROM cita
WHERE cit_con_id = 5;
# 4 , via alta esta 2 veces

# 1. ver id de los contactos y cuantas apariciones tienen
SELECT con_id,
       COUNT(DISTINCT cit_lugar) AS apariciones_contacto
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id
HAVING apariciones_contacto > 1 # ha estado en más de un lugar diferente
ORDER BY apariciones_contacto DESC;

# 2. solo recuperando la lista de los ids para la consulta final
SELECT con_id
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id
HAVING COUNT(DISTINCT cit_lugar) > 1;
# ha estado en más de un lugar diferente

# 3. consulta final
SELECT *
FROM contacto
WHERE con_id IN (SELECT con_id
                 FROM contacto con
                          INNER JOIN cita cit
                                     ON con.con_id = cit.cit_con_id
                 GROUP BY con_id
                 HAVING COUNT(DISTINCT cit_lugar) > 1);



# 6. Recupera los datos de cada contacto y los datos de su cita más reciente
# con más reciente es la fecha y la hora? o solo fecha????

# 6.1 cita más reciente por contacto
SELECT con_id,
       MAX(DISTINCT cit_fecha) AS fecha_reciente # no estoy seguro si el distinct si va
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id
ORDER BY con_id;


SELECT *
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
WHERE (con_id, cit_fecha) IN (SELECT con_id,
                                     MAX(DISTINCT cit_fecha) AS fecha_reciente
                              FROM contacto con
                                       INNER JOIN cita cit
                                                  ON con.con_id = cit.cit_con_id

                              GROUP BY con_id
                              ORDER BY con_id);


# 7. Recupera los datos de los contactos que no hayan tenido citas en los últimos 2 meses.

SELECT *
FROM contacto;
# 64

# 7.1 citas en los últimos meses:
SELECT *
FROM cita
WHERE (cit_fecha BETWEEN SUBDATE(CURRENT_DATE, INTERVAL 2 MONTH) AND CURRENT_DATE);
# solo 2 contactos (29 y 43) por lo tanto, sin estos son 62 contactos

# 7.2 solo recuperar el id de la cita:
SELECT cit_id
FROM cita
WHERE (cit_fecha BETWEEN SUBDATE(CURRENT_DATE, INTERVAL 2 MONTH) AND CURRENT_DATE);

# 7.3 usandolo como subconsulta


SELECT *
FROM contacto
WHERE (
          con_id NOT IN (SELECT con.con_id
                         FROM contacto con
                                  LEFT JOIN cita cit # traer contactos aunque no tengan citas
                                            ON con.con_id = cit.cit_con_id
                         WHERE (cit_fecha BETWEEN SUBDATE(CURRENT_DATE, INTERVAL 2 MONTH) AND CURRENT_DATE))
          );


# 8. Recupera los datos de los contactos que han tenido una cita en la misma fecha que el contacto con más citas.

# 8.1 obtener el contacto con más citas (conteo para comprobar):
SELECT con_id,
       COUNT(con_id) AS conteo
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id
ORDER BY conteo DESC
LIMIT 1;

# 8.2 solo el id (del contacto con más citas)
SELECT con_id
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id
ORDER BY COUNT(con_id) DESC
LIMIT 1;

# 8.3 obtener las fechas de citas del contacto con más citas:
SELECT DISTINCT cit_fecha
# SELECT *
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
WHERE con.con_id = (SELECT con_id
                    FROM contacto con
                             INNER JOIN cita cit
                                        ON con.con_id = cit.cit_con_id
                    GROUP BY con_id
                    ORDER BY COUNT(con_id) DESC
                    LIMIT 1);


# 8.4 ver citas con esas fechas
SELECT *
FROM contacto con0
         INNER JOIN cita cit0
                    ON con0.con_id = cit0.cit_con_id
WHERE cit_fecha IN (SELECT DISTINCT cit_fecha
                    FROM contacto con
                             INNER JOIN cita cit
                                        ON con.con_id = cit.cit_con_id
                    WHERE con.con_id = (SELECT con_id
                                        FROM contacto con
                                                 INNER JOIN cita cit
                                                            ON con.con_id = cit.cit_con_id
                                        GROUP BY con_id
                                        ORDER BY COUNT(con_id) DESC
                                        LIMIT 1));

# 8.5 ids de contactos con citas en el mismo dia que el que tiene más citas
SELECT DISTINCT con_id
FROM contacto con0
         INNER JOIN cita cit0
                    ON con0.con_id = cit0.cit_con_id
WHERE cit_fecha IN (SELECT DISTINCT cit_fecha
                    FROM contacto con
                             INNER JOIN cita cit
                                        ON con.con_id = cit.cit_con_id
                    WHERE con.con_id = (SELECT con_id
                                        FROM contacto con
                                                 INNER JOIN cita cit
                                                            ON con.con_id = cit.cit_con_id
                                        GROUP BY con_id
                                        ORDER BY COUNT(con_id) DESC
                                        LIMIT 1));

SELECT *
FROM contacto
WHERE (
          con_id IN (SELECT DISTINCT con_id
                     FROM contacto con0
                              INNER JOIN cita cit0
                                         ON con0.con_id = cit0.cit_con_id
                     WHERE cit_fecha IN (SELECT DISTINCT cit_fecha
                                         FROM contacto con
                                                  INNER JOIN cita cit
                                                             ON con.con_id = cit.cit_con_id
                                         WHERE con.con_id = (SELECT con_id
                                                             FROM contacto con
                                                                      INNER JOIN cita cit
                                                                                 ON con.con_id = cit.cit_con_id
                                                             GROUP BY con_id
                                                             ORDER BY COUNT(con_id) DESC
                                                             LIMIT 1)))
          );

# si no quiere el contacto con más citas y solo los otros:

SELECT DISTINCT con_id
FROM contacto con0
         INNER JOIN cita cit0
                    ON con0.con_id = cit0.cit_con_id
WHERE (cit_fecha IN (SELECT DISTINCT cit_fecha
                     FROM contacto con
                              INNER JOIN cita cit
                                         ON con.con_id = cit.cit_con_id
                     WHERE con.con_id = (SELECT con_id
                                         FROM contacto con
                                                  INNER JOIN cita cit
                                                             ON con.con_id = cit.cit_con_id
                                         GROUP BY con_id
                                         ORDER BY COUNT(con_id) DESC
                                         LIMIT 1))
    AND con_id != (SELECT con_id
                   FROM contacto con
                            INNER JOIN cita cit
                                       ON con.con_id = cit.cit_con_id
                   GROUP BY con_id
                   ORDER BY COUNT(con_id) DESC
                   LIMIT 1)
          );


SELECT *
FROM contacto
WHERE (
          con_id IN (SELECT DISTINCT con_id
                     FROM contacto con0
                              INNER JOIN cita cit0
                                         ON con0.con_id = cit0.cit_con_id
                     WHERE (cit_fecha IN (SELECT DISTINCT cit_fecha
                                          FROM contacto con
                                                   INNER JOIN cita cit
                                                              ON con.con_id = cit.cit_con_id
                                          WHERE con.con_id = (SELECT con_id
                                                              FROM contacto con
                                                                       INNER JOIN cita cit
                                                                                  ON con.con_id = cit.cit_con_id
                                                              GROUP BY con_id
                                                              ORDER BY COUNT(con_id) DESC
                                                              LIMIT 1))
                         AND con_id != (SELECT con_id
                                        FROM contacto con
                                                 INNER JOIN cita cit
                                                            ON con.con_id = cit.cit_con_id
                                        GROUP BY con_id
                                        ORDER BY COUNT(con_id) DESC
                                        LIMIT 1)
                               ))
          );


# 9. Recupera los datos de los contactos que han 1 más citas en cada (año, mes).

# 9.1 conteo de citas:
SELECT con_id,
       COUNT(con_id) AS n_citas
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id;

# 9.2 citas agrupadas por año y mes (donde n > 1)
# SELECT YEAR(cit_fecha) AS anio,
#        MONTHNAME(cit_fecha) AS mes,
#     COUNT(*) AS n_citas
# 	FROM contacto con
#     INNER JOIN cita cit
# 		ON con.con_id = cit.cit_con_id
#     GROUP BY anio, mes
#     HAVING n_citas > 1;

SELECT con_id,
       YEAR(cit_fecha)      AS anio,
       MONTHNAME(cit_fecha) AS mes,
       COUNT(cit_id)        AS n_citas
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id, anio, mes
HAVING n_citas > 1;

# 9.3 recuperar solo el id:
SELECT con_id
FROM contacto con
         INNER JOIN cita cit
                    ON con.con_id = cit.cit_con_id
GROUP BY con_id, YEAR(cit_fecha), MONTHNAME(cit_fecha)
HAVING COUNT(cit_id) > 1;


# recuperar la información de estos
SELECT *
FROM contacto
WHERE con_id IN (SELECT con_id
                 FROM contacto con
                          INNER JOIN cita cit
                                     ON con.con_id = cit.cit_con_id
                 GROUP BY con_id, YEAR(cit_fecha), MONTHNAME(cit_fecha)
                 HAVING COUNT(cit_id) > 1);

# --------------------------------------------------------------------
# 02 - En la base de las carreras:
# 1. Recupera la cantidad de estudiantes en los semestres 1, 2, 3 a 6 y de 7 en adelante por carrera.
#
# 2. Recupera los datos de las carreras con mayor cantidad de estudiantes.
#
# 3. Recupera los datos de los estudiantes que pertenecen a la carrera con más cantidad de estudiantes.
#
# 4. Recupera el promedio del número de estudiantes por carrera.
#
# 5. Recupera los datos de las carreras que tengan más estudiantes que el promedio (ejercicio previo).
#
# 6. Recupera el semestre promedio por carrera.
#
# 7. Recupera el total de estudiantes por división y el porcentaje al que corresponde del total de estudiantes.
#
# 8. Recupera los datos de las carreras con más estudiantes por división.
#
# 9. Recupera el nombre de la carrera, el nombre del estudiante y el promedio general de aquellos alumnos que poseen el promedio más alto dentro de su propia carrera.
#
# 10. Recupera el nombre del estudiante y la abreviatura de su carrera de aquellos que tienen el promedio más bajo de su año de ingreso, agrupado por nombre y abreviatura.
#
# 11. Recupera el nombre de la carrera y la cantidad total de estudiantes para cada carrera; para carreras pertenecientes a la división que tiene la mayor cantidad de alumnos registrados en el sistema.
#
# 12. Recupera el nombre del estudiante, su promedio y su año de ingreso de la tabla estudiante; para alumnos cuyo promedio general está dentro de los 5 promedios más altos de toda la sede a la que pertenecen.
#
# --------------------------------------------------------------------
# 03 - En la base del catálogo de libreria:
#
# 1. Recupera el nombre de la editorial en mayúsculas y su país de origen; para editoriales que han publicado libros de autores cuya nacionalidad es 'Mexicana' y que cuentan con más de 5 títulos registrados en total.
#
# 2. Recupera el título del libro y el año de publicación; de los libros que fueron publicados en años donde el promedio de libros por autor fue el más alto históricamente.
#
# 3. Recupera el nombre del autor y el título de su libro más reciente; para autores que solo han publicado con una única editorial en toda su carrera.
#
# 4. Recupera el país de la editorial de la tabla editorial y la cantidad total de libros publicados por país; para países que tienen un número de libros superior al promedio de libros publicados por país.
#
# 5. Recupera el nombre del autor y el conteo de sus libros; para autores que han publicado en el mismo año que el autor con el nombre 'Gabriel García Márquez'.
#
# 6. Recupera el nombre de la editorial y el país de la editorial; para aquellas que han publicado más libros de autores extranjeros (nacionalidad distinta al país de la editorial) que libros de autores nacionales.
#
# 7. Recupera el nombre del autor y su nacionalidad; para autores que han publicado al menos un libro en cada uno de los años en los que la editorial con nombre 'Grupo Planeta' publicó libros.
#
# 8. Recupera el promedio del número de libros publicados por año.
#
# --------------------------------------------------------------------
# 04 - En la base del prestamos: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
#
# 1. Recupera el ID del préstamo y el nombre del cliente; para préstamos donde el monto total pagado en la tabla pago es menor al 50% del monto original del préstamo registrado en la tabla prestamo.
#
# 2. Recupera el nombre del cliente y su correo electrónico; de aquellos clientes que han realizado al menos un pago con el método 'Tarjeta' por un monto superior al promedio de todos los pagos realizados mediante 'Transferencia'.
#
# 3. Recupera el nombre del cliente y su número de teléfono; de aquellos clientes que han pagado la totalidad de su deuda (suma de pagos igual o mayor al monto del préstamo) en todos sus préstamos registrados.
#
# 4. Recupera el nombre del cliente y su correo electrónico; de aquellos clientes que han realizado pagos en más de un método distinto (Efectivo, Tarjeta o Transferencia).
#
# 5. Recupera el nombre del cliente y su teléfono; para clientes que tienen al menos un préstamo cuyo vencimiento ocurrió antes de la fecha en que realizaron su último pago.
#
# 6. Recupera los datos de los clientes que han tenido más préstamos en cada año, y la cantidad de préstamos que tuvieron en cada año.
#
# 7. Recupera los datos de los clientes que han pagado más en cada (año, mes), junto con la cantidad que pagaron en cada (año, mes).
#
# 8. Recupera el ID del préstamo, el monto original y el monto restante por pagar (original - suma de pagos).
#
# 9. Recupera el año, y promedio de número de pagos por prestamo por año.
#
# --------------------------------------------------------------------
# 06 - En la base de la gestión de empleados: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
#
# 1. Recupera el nombre del departamento y la ubicación de la tabla; para aquellos departamentos que tienen más empleados que el promedio de empleados por departamento en toda la empresa.
#
# 2. Recupera el nombre completo concatenado del empleado y su correo electrónico; de aquellos empleados que han registrado al menos una asistencia con una duración de jornada (diferencia entre salida y entrada) superior a la jornada promedio global.
#
# 3. Recupera el nombre del departamento y el conteo de empleados únicos; para departamentos con la nómina más grande de toda la empresa.
#
# 4. Recupera el nombre completo concatenado del empleado y su dirección; para empleados que han registrado una falta (asistencia) en el mes actual.
#
# 5. Recupera el nombre completo concatenado del empleado y su puesto; de aquellos empleados que tienen un salario superior al salario máximo del departamento de 'Recursos Humanos'.
#
# 6. Recupera el conteo de asistencias y el nombre del día; para los días de la semana donde la asistencia total fue menor al promedio de asistencias diarias de todo el año 2025.
#
# 7. Recupera el nombre completo concatenado del empleado y su puesto; de aquellos empleados cuyo salario es mayor al promedio de salarios de su propio departamento
#
# 8. Recupera el nombre completo concatenado del empleado y la fecha de ingreso en su puesto; para empleados que fueron contratados antes de la fecha de ingreso del empleado que tiene el salario más alto de toda la empresa.
#
# 9. Recupera el nombre del departamento y el mes con más asistencias de la tabla asistencia; para departamentos que tienen más de 5 empleados.
#
# 10. Recupera el ID del empleado y la cantidad de asistencias; para empleados que han asistido más veces que el promedio de asistencias de los empleados de su mismo departamento.
#
# 11. Recupera el nombre completo concatenado de los empleados que tuvieron más cantidad de días con jornadas laborales incompletas (hora salida - hora de entrada < 8) por cada año.
#
# --------------------------------------------------------------------
# 07 - En la base de conferencias:
#
# 1. Recupera el nombre de la carrera y el conteo de estudiantes por carrera; para carreras que tienen una población estudiantil superior al promedio de estudiantes de todas las carreras de su misma división.
#
# 2. Recupera el nombre de la conferencia y su fecha; para conferencias que tuvieron una asistencia mayor a la asistencia promedio de las conferencias realizadas en el mismo lugar.
#
# 3. Recupera el nombre de la división y el total de asistencias acumuladas para cada división; solo para divisiones cuyo total de asistencias supera la suma de asistencias de la división 'DICIS'.
#
# 4. Recupera el nombre completo del estudiante y el nombre de su carrera; para estudiantes que llegaron tarde (asi_hora_llegada > con_hora) a más de 3 conferencias.
#
# 5. Recupera el ID y el nombre completo del estudiante, y el total de conferencias asistidas; para estudiantes que han asistido a más conferencias que el promedio de asistencias de los estudiantes de su carrera.
#
# 6. Recupera el nombre de la carrera y su sede; para carreras que tienen un porcentaje de participación (asistentes únicos / total de estudiantes) superior al promedio de participación de todas las carreras de su misma división.
#
# 7. Recupera el ID y el nombre completo del estudiante, y el nombre de la carrera; para estudiantes que registraron su llegada antes de la hora de inicio de la conferencia (con_hora) en todas las conferencias a las que asistieron.
#
# 8. Recupera el nombre del ponente y el conteo de conferencias por ponente; para ponentes que han dado más conferencias que el promedio de conferencias por ponente en el año actual.
#
# 9. Recupera el nombre completo del estudiante y su correo; para estudiantes que han asistido a más del 50% de las conferencias que se han impartido en su propia sede.
#
# 10. Recupera el nombre de la conferencia y el total de asistentes por conferencia; para conferencias realizadas en el día de la semana que haya tenido menor promedio de asistencia histórica.
#
# 11. Recupera el nombre completo del estudiante; para estudiantes que han asistido a conferencias en más de 3 sedes diferentes.
# --------------------------------------------------------------------
# 08 - En la base de la clínica: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
#
#
# --------------------------------------------------------------------
# 09 - En la base de banco: Todos los montos deben estar formateados a moneda y redondeados a 2 decimales.
#
# 1. Recupera el número de cuenta y el saldo; para cuentas cuyo saldo es superior al promedio de saldo de todas las cuentas de su misma sucursal.
#
# 2. Recupera el ID y el monto de la tabla transferencia; para transferencias cuyo monto es 5 veces superior al monto promedio de las transferencias enviadas por esa misma cuenta origen.
#
# 3. Recupera el nombre de la sucursal y su teléfono; para sucursales que gestionan un saldo total acumulado mayor al promedio de saldo de todas las sucursales del banco.
#
# 4. Recupera el nombre del cliente y su correo de la tabla cliente; para clientes cuyas cuentas no han registrado ningún movimiento en los últimos 180 días.
#
# 5. Recupera el número de cuenta y el saldo; de aquellas cuentas que han recibido transferencias exitosas provenientes exclusivamente de cuentas de tipo 'Empresarial'.
#
# 6. Recupera el ID de la tarjeta y el estado; de aquellas tarjetas asociadas a cuentas que tienen un saldo de cero y pertenecen a clientes nacidos antes de 1960.
#
# 7. Recupera el número de cuenta y el monto del movimiento; para retiros realizados en cajeros que superan el promedio de depósitos de esa misma cuenta.
#
# 8. Recupera el número de tarjeta de la tabla tarjeta; para tarjetas cuyo estado es 'Bloqueada' y que pertenecen a las cuentas que ha realizado la mayor cantidad de transferencias 'Rechazada'.
#
# 9. Recupera el nombre completo del cliente y el saldo de su cuenta; para aquellos que poseen el saldo más alto dentro de su respectiva sucursal de origen.
#
# 10. Recupera el número de cuenta; para cuentas donde el monto total de transferencias enviadas y exitosas es superior al monto total recibido de forma exitosa.
#
# 11. Recupera el RFC del cliente de la tabla cliente; para clientes menores de 30 años cuyo saldo consolidado (suma de todas sus cuentas) supera el saldo promedio de los clientes mayores de 50 años.
#
# 12. Recupera el concepto de transferencia; para transferencias realizadas a la misma cuenta destino con el mismo monto exacto en un lapso menor a 10 minutos (posible error de sistema o usuario).
#
# 13. Recupera el número de tarjeta; para tarjeta con estado 'Bloqueada' o 'Apagada' que pertenecen a cuentas que han tenido más de 5 movimientos en la última semana.
#
# 14. Recupera el número de cuenta de tipo 'Empresarial'; que tienen un monto promedio por transferencia enviada inferior al monto promedio de las cuentas de tipo 'Personal'.
#
# 15. Recupera el nombre del cliente y su teléfono; para aquellos que tienen una tarjeta 'Vencida' pero han recibido depósitos en su cuenta en los últimos 3 días.
#
# 16. Recupera el número de cuenta y el saldo; para cuentas de tipo 'Personal' con saldo mayor a 5000 MXN que no han registrado movimientos ni transferencias en todo el año actual.
#
#
# --------------------------------------------------------------------
# 10 - En la base de tienda: Todos los precios, montos, totales y subtotales deben estar formateados a moneda y redondeados a 2 decimales.
USE tienda;


# 1. Recupera el ID del pedido y el monto del pago; para aquellos pagos cuyo monto no coincide exactamente con el total del pedido relacionado (ped_total) en la tabla pedido.
#
# 2. Recupera el nombre del cliente y su correo; para aquellos clientes cuyo gasto total acumulado representa más del 5% de los ingresos totales históricos de la tienda.
#
# 3. Recupera el ID del pedido y su total; de aquellos pedidos que contienen más de 3 tipos de productos distintos en su detalle.
#
# 4. Recupera el nombre del mes y el total de ingresos por mes (tabla pago); para los meses donde la recaudación total fue mayor al promedio mensual de ingresos de su año correspondiente.
#
# 5. Recupera el nombre del cliente y su correo; para clientes que han realizado pedidos en todos los meses del último semestre de 2025.
#
# 6. Recupera el nombre del producto y el stock actual de aquellos productos cuyo inventario es menor al promedio de unidades vendidas mensualmente durante el año actual.
#
# 7. Recupera el nombre de la categoría y el nombre del producto que ha generado la mayor cantidad de ingresos (suma de subtotales) dentro de su respectiva categoría.
#
# 8. Recupera el nombre del cliente que ha comprado productos de la categoría 'Electrónica' pero que nunca ha realizado una compra en la categoría 'Salud'.
#
# 9. Recupera el nombre del cliente y su teléfono de aquellos que estaban en el top 25%
# de compradores el año pasado pero que no han realizado ningún pedido en los últimos 3 meses.

# 9.1 datos de los clientes y pedidos del año pasado
SELECT *
FROM cliente cli
         INNER JOIN pedido ped
                    ON cli.cli_id = ped.ped_cli_id
WHERE (YEAR(ped_fecha_hora) = (YEAR(CURRENT_DATE) - 1));

# 9.2 id y n_compras por cliente
SELECT cli_id,
       COUNT(cli_id) AS n_compras
FROM cliente cli
         INNER JOIN pedido ped
                    ON cli.cli_id = ped.ped_cli_id
WHERE (YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1)
GROUP BY cli_id;

# top 25%: (9/4) = 2.5 = 2
SELECT cli_id,
       COUNT(cli_id) AS n_compras
FROM cliente cli
         INNER JOIN pedido ped
                    ON cli.cli_id = ped.ped_cli_id
WHERE (YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1)
GROUP BY cli_id
LIMIT 2;

# contar cuantos registros son:
SELECT COUNT(*) AS n_2025
FROM (SELECT cli_id,
             COUNT(cli_id) AS n_compras
      FROM cliente cli
               INNER JOIN pedido ped
                          ON cli.cli_id = ped.ped_cli_id
      WHERE (YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1)
      GROUP BY cli_id) tb;

# 9.3 obtener el 25% de los clientes con más compras
# SELECT cli_id,
#        COUNT(cli_id) AS n_compras
# 	FROM cliente cli
#     INNER JOIN pedido ped
# 		ON cli.cli_id = ped.ped_cli_id
#     WHERE (YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1 )
#     GROUP BY cli_id
#     ORDER BY n_compras DESC
#     LIMIT (n_rows)/4;

SELECT cli_id,
       COUNT(cli_id) AS n_compras
FROM cliente cli
         INNER JOIN pedido ped
                    ON cli.cli_id = ped.ped_cli_id
WHERE (YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1)
GROUP BY cli_id
ORDER BY n_compras DESC
LIMIT 1;


# 9.4 clientes que no han realizado ningún pedido en los últimos 3 meses (22 ids)
SELECT *
FROM cliente cli
         INNER JOIN pedido ped
                    ON cli.cli_id = ped.ped_cli_id
WHERE (DATE(ped_fecha_hora)
    NOT IN ( # pedidos en los ultimos meses
           SELECT DATE(p.ped_fecha_hora)
           FROM cliente c
                    INNER JOIN pedido p
                               ON c.cli_id = p.ped_cli_id
           WHERE DATE(p.ped_fecha_hora) BETWEEN SUBDATE(CURRENT_DATE, INTERVAL 3 MONTH) AND CURRENT_DATE)
          );

# solo su id: (9 ids)
SELECT DISTINCT ped.ped_cli_id
FROM cliente cli
         INNER JOIN pedido ped
                    ON cli.cli_id = ped.ped_cli_id
WHERE (DATE(ped_fecha_hora)
    IN ( # pedidos en los ultimos meses
           SELECT DATE(p.ped_fecha_hora)
           FROM cliente c
                    INNER JOIN pedido p
                               ON c.cli_id = p.ped_cli_id
           WHERE DATE(p.ped_fecha_hora) BETWEEN SUBDATE(CURRENT_DATE, INTERVAL 3 MONTH) AND CURRENT_DATE)
          )
ORDER BY ped.ped_cli_id;

SELECT *
FROM pedido;

# codigo final:
SELECT cli.cli_nombre,
       cli.cli_telefono
FROM cliente cli
WHERE cli.cli_id IN (

    -- ====================================================================
    -- SUBCONSULTA 1: OBTENER A LOS DEL TOP 25% DEL AÑO PASADO
    -- ====================================================================
    SELECT t1.ped_cli_id
    FROM (
             -- Base: Clientes y lo que gastaron el año pasado
             SELECT ped_cli_id, SUM(ped_total) AS gasto
             FROM pedido
             WHERE YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1
             GROUP BY ped_cli_id) t1

    WHERE (
              -- Lógica de Ranking: ¿Cuántos clientes gastaron MÁS o IGUAL que t1?
              SELECT COUNT(*)
              FROM (SELECT ped_cli_id, SUM(ped_total) AS gasto
                    FROM pedido
                    WHERE YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1
                    GROUP BY ped_cli_id) t2
              WHERE t2.gasto >= t1.gasto) <= (
              -- Matemáticas: Calcular el 25% (0.25) de los clientes totales de ese año
              SELECT COUNT(DISTINCT ped_cli_id) * 0.25
              FROM pedido
              WHERE YEAR(ped_fecha_hora) = YEAR(CURRENT_DATE) - 1))
  AND cli.cli_id NOT IN (

    -- ====================================================================
    -- SUBCONSULTA 2: EXCLUIR A LOS QUE COMPRARON EN LOS ÚLTIMOS 3 MESES
    -- ====================================================================
    SELECT ped_cli_id
    FROM pedido
    WHERE ped_fecha_hora >= DATE_SUB(CURRENT_DATE, INTERVAL 3 MONTH));


SELECT *
FROM pedido;

SELECT *
FROM cliente;

# 10. Recupera el nombre del producto y el stock de productos que no se han vendido ni una sola vez en los últimos 6 meses y cuyo stock es superior a 100 unidades.
#
# 11. Recupera el nombre de la categoría cuyo volumen de ventas total es superior al promedio de ventas de todas las categorías juntas.
#
# 12. Recupera el nombre de la categoría que más vendió en cada mes de cada año.

# 12.1 $_total de productos vendidos por mes y año
SELECT cat.cat_nombre            AS categoria,
       YEAR(p.ped_fecha_hora)    AS anio,
       MONTHNAME(ped_fecha_hora) AS mes,
       SUM(ped_total)            AS prod_vendidos
FROM categoria cat
         INNER JOIN producto pro
                    ON cat.cat_id = pro.prod_cat_id
         INNER JOIN detalle_pedido dp
                    ON pro.prod_id = dp.det_prod_id
         INNER JOIN pedido p
                    ON dp.det_ped_id = p.ped_id
GROUP BY categoria, anio, mes
ORDER BY anio, mes, prod_vendidos DESC;

# v2
SELECT YEAR(ped.ped_fecha_hora) AS anio,
       MONTH(ped.ped_fecha_hora) AS mes_num,
       MONTHNAME(ped.ped_fecha_hora) AS mes,
       cat.cat_nombre,
       SUM(det.det_subtotal) AS total_vendido
    FROM categoria cat
    INNER JOIN producto pro ON cat.cat_id = pro.prod_cat_id
    INNER JOIN detalle_pedido det ON pro.prod_id = det.det_prod_id
    INNER JOIN pedido ped ON det.det_ped_id = ped.ped_id
    GROUP BY anio, mes_num, mes, cat.cat_id, cat.cat_nombre;


SELECT *
FROM (
    SELECT cat.cat_nombre            AS categoria,
       YEAR(p.ped_fecha_hora)    AS anio,
       MONTHNAME(ped_fecha_hora) AS mes,
       SUM(ped_total)            AS prod_vendidos
FROM categoria cat
         INNER JOIN producto pro
                    ON cat.cat_id = pro.prod_cat_id
         INNER JOIN detalle_pedido dp
                    ON pro.prod_id = dp.det_prod_id
         INNER JOIN pedido p
                    ON dp.det_ped_id = p.ped_id
GROUP BY categoria, anio, mes
ORDER BY anio, mes, prod_vendidos DESC
     ) tb1;




SELECT SUM(ped_total) AS prod_vendidos
FROM categoria cat
         INNER JOIN producto pro
                    ON cat.cat_id = pro.prod_cat_id
         INNER JOIN detalle_pedido dp
                    ON pro.prod_id = dp.det_prod_id
         INNER JOIN pedido p
                    ON dp.det_ped_id = p.ped_id
GROUP BY cat_nombre, YEAR(ped_fecha_hora), MONTHNAME(ped_fecha_hora)
ORDER BY YEAR(ped_fecha_hora), MONTHNAME(ped_fecha_hora), prod_vendidos DESC;


# el que más vendio por mes

SELECT cat.cat_nombre            AS categoria,
       YEAR(pedi.ped_fecha_hora)    AS anio,
       MONTHNAME(ped_fecha_hora) AS mes,
       MAX(ped_total)            AS prod_vendidos

FROM categoria cat
         INNER JOIN producto pro
                    ON cat.cat_id = pro.prod_cat_id
         INNER JOIN detalle_pedido dp
                    ON pro.prod_id = dp.det_prod_id
         INNER JOIN pedido pedi
                    ON dp.det_ped_id = pedi.ped_id

GROUP BY categoria, anio, mes;



# v1:
-- Paso 3: Unir las ventas por categoría con los máximos para saber QUIÉN fue el que más vendió
SELECT q_ventas.anio,
       q_ventas.mes_nombre,
       q_ventas.cat_nombre AS categoria_top,
       CONCAT('$ ', FORMAT(q_ventas.total_vendido, 2), ' MXN') AS ingresos
FROM (
    -- Paso 1: Sacar cuánto vendió CADA categoría en cada mes y año
    SELECT YEAR(p.ped_fecha_hora) AS anio,
           MONTHNAME(p.ped_fecha_hora) AS mes_nombre,
           MONTH(p.ped_fecha_hora) AS mes_num,
           c.cat_id,
           c.cat_nombre,
           SUM(dp.det_subtotal) AS total_vendido
    FROM categoria c
    INNER JOIN producto pr ON c.cat_id = pr.prod_cat_id
    INNER JOIN detalle_pedido dp ON pr.prod_id = dp.det_prod_id
    INNER JOIN pedido p ON dp.det_ped_id = p.ped_id
    GROUP BY anio, mes_nombre, mes_num, c.cat_id, c.cat_nombre
) AS q_ventas

INNER JOIN (
    -- Paso 2: Descubrir cuál fue el NÚMERO MÁXIMO vendido en cada mes y año (sin importar la categoría)
    SELECT anio,
           mes_num,
           MAX(total_vendido) AS maximo_del_mes
    FROM (
        -- (Se repite la consulta base del Paso 1 para que MySQL pueda calcular el máximo)
        SELECT YEAR(p.ped_fecha_hora) AS anio,
               MONTH(p.ped_fecha_hora) AS mes_num,
               SUM(dp.det_subtotal) AS total_vendido
        FROM producto pr
        INNER JOIN detalle_pedido dp ON pr.prod_id = dp.det_prod_id
        INNER JOIN pedido p ON dp.det_ped_id = p.ped_id
        GROUP BY anio, mes_num, pr.prod_cat_id
    ) AS ventas_agrupadas
    GROUP BY anio, mes_num
) AS q_maximos
  -- El JOIN mágico: Cruza el año, el mes y empareja la venta de la categoría con el récord máximo
  ON q_ventas.anio = q_maximos.anio
 AND q_ventas.mes_num = q_maximos.mes_num
 AND q_ventas.total_vendido = q_maximos.maximo_del_mes

ORDER BY q_ventas.anio DESC, q_ventas.mes_num DESC;

# v2:
# recuperar el nombre de la categoria que mas vendio en cada mes de cada ano
SELECT
	q1.ped_anio,
	q1.ped_mes,
	q1.cat_nombre,
	q1.det_total_ventas
	FROM (
		# calcular ventas totales por categoria, mes y ano
		SELECT
			c.cat_nombre,
			YEAR(p.ped_fecha_hora) AS ped_anio,
			MONTH(p.ped_fecha_hora) AS ped_mes,
			SUM(d.det_subtotal) AS det_total_ventas
			FROM categoria AS c
			INNER JOIN producto AS pr
				ON c.cat_id = pr.prod_cat_id
			INNER JOIN detalle_pedido AS d
				ON pr.prod_id = d.det_prod_id
			INNER JOIN pedido AS p
				ON d.det_ped_id = p.ped_id
			GROUP BY
				c.cat_nombre,
				YEAR(p.ped_fecha_hora),
				MONTH(p.ped_fecha_hora)
	) AS q1
	INNER JOIN (
		# obtener el maximo nivel de ventas logrado en cada mes y ano
		SELECT
			q_in.ped_anio,
			q_in.ped_mes,
			MAX(q_in.det_total_ventas) AS det_max_ventas
			FROM (
				# subconsulta de agrupacion por id de categoria
				SELECT
					YEAR(p_in.ped_fecha_hora) AS ped_anio,
					MONTH(p_in.ped_fecha_hora) AS ped_mes,
					SUM(d_in.det_subtotal) AS det_total_ventas
					FROM producto AS pr_in
					INNER JOIN detalle_pedido AS d_in
						ON pr_in.prod_id = d_in.det_prod_id
					INNER JOIN pedido AS p_in
						ON d_in.det_ped_id = p_in.ped_id
					GROUP BY
						pr_in.prod_cat_id,
						YEAR(p_in.ped_fecha_hora),
						MONTH(p_in.ped_fecha_hora)
			) AS q_in
			GROUP BY
				q_in.ped_anio,
				q_in.ped_mes
	) AS q2
		ON q1.ped_anio = q2.ped_anio AND q1.ped_mes = q2.ped_mes AND q1.det_total_ventas = q2.det_max_ventas
	ORDER BY
		q1.ped_anio ASC,
		q1.ped_mes ASC;

# 13. Recupera el nombre del cliente que ha realizado más de 3 pedidos y que en el 100% de ellos ha utilizado el métod0 de pago 'Transferencia'.
#
# 14. Recupera el nombre del cliente de la tabla cliente; cuyo pedido más reciente tuvo un total superior al total de su primer pedido registrado
#
# 15. Recupera el métod0 de pago más utilizado en los pedidos realizados por los 10 clientes que más compras han efectuado en la historia de la tienda.
#
# 16. Recupera el nombre del cliente y su teléfono; para aquellos que han realizado compras en al menos tres categorías distintas de productos.
#
#



