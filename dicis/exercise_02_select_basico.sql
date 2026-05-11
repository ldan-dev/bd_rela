# Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
# CURSO: Bases de datos relacionales
# SEMESTRE: 2026 Enero-Junio
# PROFESOR: DR. Juan Carlos Gómez Carranza
# AUTOR: Aviña Neri Leonardo Daniel
# FECHA: 13/04/2026
# DESCRIPCIÓN: DB DE a 


# +++++++++++ SELECT sencillo +++++++++++
#     --------------------------------------------------------------------

USE carreras;

#         02 - En la base de las carreras:
# 1. Recupera todos los atributos de las carreras de las divisiones DICIS, DICIVA y DECEA.
SELECT *
    FROM carrera
    WHERE (car_division in ('DICIS', 'DICIVA', 'DECEA'));


# 2. Recupera todos los atributos de las carreras de la división DICIS con sede 'Salamanca'.
SELECT *
    FROM carrera
    WHERE (car_division = 'DICIS' AND car_sede = 'Salamanca');

# 3. Recupera todos los atributos de las carreras que contengan la palabra 'Sistemas' en su nombre, solo para las divisiones que inicien con DI.
SELECT *
    FROM carrera
    WHERE (car_nombre LIKE '%Sistemas%' AND car_division LIKE 'DI%');


# 4. Recupera todos los atributos de las carreras que NO lleven en su nombre la palabra 'Ingeniería' de las divisiones DICIS y DICIVA.
SELECT *
    FROM carrera
    WHERE (car_nombre NOT LIKE '%Ingeniería%' AND car_division IN ('DICIS', 'DICIVA') );


# 5. Recupera el nombre, abreviatura y división de las carreras que inicien su abreviatura con 'LI' y tengan sede en Guanajuato.
SELECT car_nombre, car_abrv, car_division
    FROM carrera
    WHERE (car_abrv LIKE 'LI%' AND car_sede = 'Guanajuato');

# 6. Recupera los nombres de las distintas divisiones de la universidad.
SELECT DISTINCT car_division
    FROM carrera;

# 7. Recupera los nombres de las distintas divisiones y sedes de la universidad.
SELECT DISTINCT car_division, car_sede
    FROM carrera;

# 8. Recupera la concatenación de (nombre, apellido paterno, apellido materno) y el correo de los estudiantes de la carrera con id 3 que tengan correo con terminación 'ugto.mx'.
SELECT CONCAT(est_nombre, ' ', est_ap_pat, ' ', est_ap_mat ) AS full_name, est_correo
    FROM estudiante
    WHERE (est_car_id = 3 AND est_correo LIKE '%ugto.mx');

# 9. Recupera la concatenación de (nombre, apellido paterno, apellido materno) y el correo de los estudiantes de las carreras de 1 a 5, que tengan correo que NO termine en 'ugto.mx'.
SELECT CONCAT(est_nombre, ' ', est_ap_pat, ' ', est_ap_mat ) AS full_name, est_correo
    FROM estudiante
    WHERE ((est_car_id BETWEEN 1 AND 5) AND (est_correo NOT LIKE '%ugto.mx'));

# 10. Recupera la concatenación de (nombre, apellido paterno, apellido materno), el semestre y el id de la carrera de los estudiantes de semestres 3, 5 y 9 de las carreras con id 2 y 4.
SELECT CONCAT(est_nombre, ' ', est_ap_pat, ' ', est_ap_mat ) AS full_name, est_semestre, est_car_id
    FROM estudiante
    WHERE (est_semestre IN (3,5,9) AND est_car_id IN (2,4) );

# 11. Recupera todos los atributos de los estudiantes con apellido paterno 'Pérez' de las carreras con id 1, 3 y 5, de semestres 2, 4 y 6.
SELECT *
    FROM estudiante
    WHERE (est_ap_pat = 'Pérez' AND est_car_id IN (1,3,5) AND est_semestre IN (2,4,6) );

# 12. Recupera los distintos años de ingreso de los estudiantes.
SELECT DISTINCT est_anio_ingreso FROM estudiante;

# 13. Recupera los distintos nombres de los estudiantes que tengan apellido paterno o materno que terminen en 'ez'.
SELECT DISTINCT est_nombre #, est_ap_pat, est_ap_mat
    FROM estudiante
    WHERE (est_ap_pat LIKE '%ez' OR est_ap_mat LIKE '%ez');

# --------------------------------------------------------------------
# 03 - En la base del catálogo de libreria:
USE libreria;

# 1. Recupera todos los atributos de los autores de nacionalidades mexicana, chilena y argentina.
SELECT *
    FROM autor
    WHERE (aut_nacionalidad IN ('México', 'Chile', 'Argentina') );


# 2. Recupera todos los atributos de los autores de nacionalidad mexicana cuyo nombre inicie con 'j' y termine con 'ez'
SELECT *
    FROM autor
    WHERE (aut_nacionalidad = 'México' AND aut_nombre LIKE 'J%' AND aut_nombre LIKE '%ez');


# 3. Recupera todos los atributos de los autores cuya nacionalidad termine con 'ana' y cuyo nombre termine con 'ez'
SELECT *
    FROM autor
    WHERE aut_nacionalidad LIKE '%ana' AND aut_nombre LIKE '%ez';


# 4. Recupera las distintas nacionalidades de los autores.
SELECT DISTINCT aut_nacionalidad
    FROM autor;


# 5. Recupera las distintas nacionalidades de los autores, excepto la mexicana.
SELECT DISTINCT aut_nacionalidad
    FROM autor
    WHERE aut_nacionalidad != 'México';


# 6. Recupera las distintas subcadenas de 5 caracteres de los nombres de los autores.
SELECT DISTINCT SUBSTR(aut_nacionalidad, 1, 5)
    FROM autor;


# 7. Recupera nombre, país y teléfono de las editoriales que sean de España, México y Argentina.
SELECT ed_nombre, ed_pais, ed_telefono
    FROM editorial
    WHERE (ed_pais IN ('España', 'México', 'Argentina'));


# 8. Recupera nombre, país y teléfono de las editoriales que no sean de México ni de España.
SELECT ed_nombre, ed_pais, ed_telefono
    FROM editorial
    WHERE (ed_pais NOT IN ('España', 'México'));


# 9. Recupera nombre, país y teléfono de las editoriales cuyo nombre contenga la cadena 'Editores' o la cadena 'Grupo'.
SELECT ed_nombre, ed_pais, ed_telefono
    FROM editorial
    WHERE (ed_nombre LIKE '%Editores%' OR ed_nombre LIKE '%Grupo%');


# 10. Recupera los distintos países de las editoriales.
SELECT DISTINCT ed_pais
    FROM editorial;

# 11. Recupera las distintas ladas (6 primeros caracteres) de los teléfonos de las editoriales, excepto para los países México y Argentina.
SELECT DISTINCT SUBSTR(ed_telefono, 1, 6)
    FROM editorial
    WHERE (ed_pais NOT IN ('México', 'Argentina'));


# 12. Recuera el título y año de publicación de los libros de los autores 1, 5 y 10.
SELECT li_titulo, li_anio_publicacion
    FROM libro
    WHERE (li_id IN (1,5,10));


# 13. Recupera el título y año de publicación de los libros de las editorials 1 y 3, que tengan en su título la palabra 'los'.
SELECT li_titulo, li_anio_publicacion
    FROM libro
    WHERE (li_editorial_id IN (1,3) AND li_titulo LIKE '%los%');


# 14. Recuera el título y año de publicación de los libros de los autores 1, 2 y 6 que estén publicados entre los años 1980 y 2010.
SELECT li_titulo, li_anio_publicacion
    FROM libro
    WHERE (li_id IN (1,2,6) AND li_anio_publicacion BETWEEN 1980 AND 2010);


# 15. Recupera el título y año de publicación de los libros que sean anteriores al año 2000 y no tengan editorial.
SELECT li_titulo, li_anio_publicacion
    FROM libro
    WHERE (li_anio_publicacion < 2000 AND li_editorial_id IS NULL );


# 16. Recupera las distintas décadas (3 primeros caracteres del año) de publicación de los libros.
SELECT DISTINCT SUBSTR(li_anio_publicacion, 1, 3) AS decadas
    FROM libro;


# --------------------------------------------------------------------
# 04 - En la base del prestamos:
USE prestamos;

# 1. Recupera el nombre, correo, teléfono y dirección de los clientes que tengan un teléfono.
SELECT cli_nombre, cli_correo, cli_telefono, cli_direccion
    FROM cliente
    WHERE (cli_telefono IS NOT NULL );


# 2. Recupera el nombre, correo, teléfono y dirección de los clientes cuyo correo termine en 'outlook.com' o en 'gmail.com'.
SELECT cli_nombre, cli_correo, cli_telefono, cli_direccion
    FROM cliente
    WHERE (cli_correo LIKE '%outlook.com' OR cli_correo LIKE '%gmail.com');


# 3. Recupera las distintas ladas (3 primeros caracteres) de los teléfonos de los clientes, excepto para aquellos que su correo termine en 'gmail.com'
SELECT DISTINCT SUBSTR(cli_telefono, 1, 3) AS lada
    FROM cliente
    WHERE (cli_correo NOT LIKE '%@gmail.com');

# 4. Recupera todos los atributos de los préstamos con un monto mayor o igual a 50,000 MXN y una tasa de interés menor al 10%, concatenando el símbolo de pesos al monto.
SELECT pre_id AS id,
       CONCAT('$ ',pre_monto) AS monto,
       pre_tasa_interes AS tasa,
       pre_fecha_inicio AS fecha_inicio,
       pre_fecha_vencimiento AS fecha_vencimiento,
       pre_cli_id AS cliente_id
    FROM prestamo
    WHERE (pre_monto >= 50000 AND pre_tasa_interes < 10);

# 5. Recupera todos los atributos de los préstamos que vencen en el año 2026 y que hayan iniciado en el 2024.
SELECT *
    FROM prestamo
    WHERE ( pre_fecha_inicio LIKE '2024%' AND pre_fecha_vencimiento LIKE '2026%');
#     WHERE ( YEAR(pre_fecha_inicio) = 2024 AND YEAR(pre_fecha_vencimiento) = 2026);

# 6. Recupera el id del cliente, el monto y la tasa de interés para los préstamos hechos en el 2025 con tasa de interés entre el 7% y el 10%.
SELECT pre_cli_id,
       pre_monto,
       pre_tasa_interes
    FROM prestamo
WHERE (YEAR(pre_fecha_inicio) = 2025 AND pre_tasa_interes BETWEEN 7.00 AND 10.00);


# 7. Recupera el año y mes, el monto y la tasa de interés de los préstamos con monto < 10000, con fecha de inicio entre 2024 y 2026.
# SELECT YEAR(pre_fecha_inicio) AS año,
#        MONTH(pre_fecha_inicio) AS mes,
#        pre_tasa_interes AS tasa
#     FROM prestamo
#     WHERE (pre_monto < 10000 AND YEAR(pre_fecha_inicio) BETWEEN 2024 AND 2026);

SELECT SUBSTR(pre_fecha_inicio, 1, 4) AS año,
       SUBSTR(pre_fecha_inicio, 6, 2) AS mes,
       pre_tasa_interes AS tasa
    FROM prestamo
    WHERE (pre_monto < 10000 AND SUBSTR(pre_fecha_inicio,1,4) BETWEEN 2024 AND 2026);

# 8. Recupera la fecha, monto e id del préstamo de los pagos hechos en efectivo en el 2026. Al monto concaténale el símbolo de $ al inicio y la cadena 'MXN' al final.
SELECT pag_fecha AS fecha,
       CONCAT('$ ', pag_monto, ' MXN') AS monto,
       pag_pre_id AS prestamo_id
    FROM pago
    WHERE (pag_metodo = 'Efectivo' AND pag_fecha LIKE '2026%');


# 9. Recupera la fecha, monto y métod0 de los pagos hechos en los préstamos con ids 1, 3, 5, 6 entre enero y marzo del 2026. Al monto concaténale el símbolo de $ al inicio y la cadena 'MXN' al final.
SELECT pag_fecha,
       CONCAT('$ ', pag_monto, ' MXN') AS monto,
       pag_metodo
    FROM pago
    WHERE (pag_pre_id IN (1,3,5,6) AND pag_fecha BETWEEN '2026-01-1' AND '2026-03-31' );


# 10. Recupera el año y mes, el monto y el métod0 de los pagos entre 100 y 1000, excepto para los hechos en el año 2026.
# Al monto concaténale el símbolo de $ al inicio y la cadena 'MXN' al final
SELECT SUBSTR(pag_fecha, 1, 4) AS año,
       SUBSTR(pag_fecha, 6, 2) AS mes,
       CONCAT('$ ', pag_monto, ' MXN') AS monto,
       pag_metodo
    FROM pago
    WHERE (pag_monto BETWEEN 100 AND 1000 AND pag_fecha NOT LIKE '2026%');


# --------------------------------------------------------------------
# 05 - En la base del catálogo de películas:
USE catalogo_peliculas;

# 1. Recupera los distintos géneros de las películas.
SELECT DISTINCT pel_genero
    FROM pelicula;

SELECT * FROM pelicula;

# 2. Recupera el título y el género de las películas con duración entre 90 y 120 minutos, con clasificación 'AA', 'A', o 'C'.
SELECT pel_titulo,
       pel_genero
    FROM pelicula
    WHERE ((pel_duracion BETWEEN '01:30:00' AND '02:00:00') AND pel_clasificacion IN ('AA','A','C'));

# 3. Recupera el título, la fecha de estreno, el género y la clasificación de las películas que tengan la palabra 'amor' en su título con fechas de estreno anteriores a 2020.
SELECT pel_titulo,
       pel_fecha_estreno,
       pel_genero,
       pel_clasificacion
    FROM pelicula
    WHERE (pel_titulo LIKE '%amor%' AND YEAR(pel_fecha_estreno) < 2020);
#     WHERE (pel_titulo LIKE '%amor%' AND pel_fecha_estreno < '2020:01:01');


# 4. Recupera el título, género, duración, clasificación y la fecha de estreno para las películas de 'Acción' o 'Aventura' estrenadas en junio o
# julio de cualquier año, con clasificaciones distintas a 'AA' y 'A'.
SELECT pel_titulo,
       pel_genero,
       pel_duracion,
       pel_clasificacion,
       pel_fecha_estreno
    FROM pelicula
    WHERE ( pel_genero IN ('Acción', 'Aventura') AND ( MONTH(pel_fecha_estreno) IN (6,7) ) AND pel_clasificacion NOT IN ('AA','A') );
#     WHERE ( pel_genero IN ('Acción', 'Aventura') AND (pel_fecha_estreno LIKE '____-06-__' OR pel_fecha_estreno LIKE '____-07-__' ) AND pel_clasificacion NOT IN ('AA','A') );


# 5. Recupera el título, género, duración, clasificación y el director de las películas cuya duración supere las 2 horas,
# dirigidas por personas cuyo nombre empiece con 'J' o termine con 's', excluyendo el género 'Documental'.
SELECT pel_titulo,
       pel_genero,
       pel_duracion,
       pel_clasificacion,
       pel_director
    FROM pelicula
#     WHERE (pel_duracion > '02:00:00' AND (pel_director LIKE 'J%' OR pel_director LIKE '%s') AND pel_genero !='Documental' ); #### correcta
    WHERE (pel_duracion > '02:00:00' AND pel_director LIKE 'J%' OR pel_director LIKE '%s' AND pel_genero !='Documental' );
# cual de las 2 es correcta?


# 6. Recupera el título, género, duración, clasificación de películas 'B15' que duren entre 90 y 120 minutos, pero que no pertenezcan a los géneros 'Comedia' ni 'Musical'.
SELECT pel_titulo,
       pel_genero,
       pel_duracion,
       pel_clasificacion
    FROM pelicula
    WHERE (pel_clasificacion='B15' AND (pel_duracion BETWEEN '01:30:00' AND '02:00:00') AND pel_genero NOT IN ('Comedia', 'Musical') );


# 7. Recupera el nombre y el nombre real de los actores nacidos en México o Estados Unidos entre 1970 y 1990 y cuyo nombre real contenga el string 'Pérez'.
SELECT act_nombre,
       act_nombre_real
    FROM actor
    WHERE (act_pais='México' OR act_pais='Estados Unidos' AND (YEAR(act_fecha_nacimiento) BETWEEN 1970 AND 1990) AND act_nombre_real LIKE '%Pérez%');


# 8. Recupera el nombre, el nombre real y el país de los actores de 'Reino Unido' o 'Francia' nacidos antes de 1970 que usen un nombre artístico (nombre real distinto al nombre de actor).
SELECT act_nombre,
       act_nombre_real,
       act_pais
    FROM actor
    WHERE (act_pais IN ('Reino Unido', 'Francia') AND YEAR(act_fecha_nacimiento) < 1970 AND act_nombre!=act_nombre_real );


# 9. Recupera el nombre y país de actrices (género 'M') cuyo nombre contenga al menos un espacio y no sean de Estados Unidos.
SELECT act_nombre,
       act_pais
    FROM actor
    WHERE (act_genero='M' AND act_nombre LIKE '% %' AND act_pais!='Estados Unidos');


# 10. Recupera todos los atributos de los actores que no tienen registrado su nombre real o su fecha de nacimiento, pero que sí tienen país asignado.
SELECT *
    FROM actor
    WHERE ( (act_nombre_real IS NULL OR act_fecha_nacimiento IS NULL) AND act_pais IS NOT NULL );


# 11. Recupera todos los atributos de los actores nacidos después del año 2000 que pertenezcan al género 'Otro' o 'H', siempre que no sean de Canadá ni de Estados Unidos.
SELECT *
    FROM actor
    WHERE (YEAR(act_fecha_nacimiento) > 2000 AND act_genero IN ('Otro','H') AND act_pais NOT IN ('Canadá', 'Estados Unidos'));


# 12. Recupera los nombres de los distintos países de nacimiento de los actores.
SELECT DISTINCT act_pais
    FROM actor;

# 13. Recupera los distintos años de nacimiento de los actores.
# SELECT DISTINCT SUBSTR(act_fecha_nacimiento, 1, 4)
SELECT DISTINCT YEAR(act_fecha_nacimiento)
    FROM actor;

# 14. Recupera todos los personajes y salarios de la categoría 'Soporte' con salarios superiores a 1,000,000 USD.
SELECT *
    FROM elenco
    WHERE (ele_categoria='Soporte' AND ele_salario > 1000000 );

# 15. Recupera el id del actor, la categoría y el salario de los personajes que tengan 'Spiderman' o 'Superman' en su nombre.
SELECT ele_act_id,
       ele_categoria,
       ele_salario
    FROM elenco
    WHERE ( ele_personaje LIKE '%Spiderman%' OR ele_personaje LIKE '%Superman%');

# 16. Recupera el personaje y la categoria de los personajes cuyo nombre inicia con una vocal.
SELECT ele_personaje,
       ele_categoria
    FROM elenco
    WHERE ( LOWER(SUBSTR(ele_personaje, 1,1)) IN ('a','e','i','o','u') );


# ---------------------------------------------------------------------------------------------------
# 06 - En la base de la gestión de empleados:
USE gestion_empleados;

# 1. Recupera el id, el nombre y el piso de los departamentos en los pisos 1 y 3, que no tengan en su nombre la palabra 'ventas'.
SELECT dep_id,
       dep_nombre,
       dep_ubicacion
    FROM departamento
    WHERE (dep_ubicacion IN ('Piso 1', 'Piso 3') AND dep_nombre NOT LIKE '%ventas%' );


# 2. Recupera el nombre, la descripción y la ubicación de los departamentos que tengan en su nombre la palabra 'finanzas'.
SELECT dep_nombre,
       dep_descripcion,
       dep_ubicacion
    FROM departamento
    WHERE (dep_nombre LIKE '%finanzas%');


# 3. Recupera el nombre, la descripción y la ubicación de los en los pisos 2 o 3 cuya descripción contengan la palabra 'logística' o 'mantenimiento'.
SELECT dep_nombre,
       dep_descripcion,
       dep_ubicacion
    FROM departamento
    WHERE (dep_ubicacion IN ('Piso 1', 'Piso 2') AND (dep_descripcion LIKE '%logística%' OR dep_descripcion LIKE '%mantenimiento%') );


# 4. Recupera la concatenación de (nombre, apellido paterno, apellido materno), la dirección y el teléfono de los empleados con teléfono que inicie en '464'.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       emp_direccion,
       emp_telefono
    FROM empleado
    WHERE (emp_telefono LIKE '464%');


# 5. Recupera las distintas ladas (3 primeros caracteres del teléfono) que tienen los empleados.
SELECT DISTINCT SUBSTR(emp_telefono, 1, 3) AS lada
    FROM empleado;


# 6. Recupera la concatenación de (nombre, apellido paterno, apellido materno), la dirección y el teléfono de los empleados cuyo
# apellido paterno empiece con 'G' o 'P', que tengan apellido materno registrado y cuyo teléfono empiece con '55' (CDMX).
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       emp_direccion,
       emp_telefono
    FROM empleado
    WHERE ( (emp_ap_pat LIKE 'G%' OR emp_ap_pat LIKE 'P%') AND emp_ap_mat IS NOT NULL AND emp_telefono LIKE '55%');


# 7. Recupera la concatenación de (nombre, apellido paterno, apellido materno), la dirección y el teléfono de los empleados que vivan en 'Avenida' o 'Calzada' pero
# que no tengan el número '100' en su dirección.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       emp_direccion,
       emp_telefono
    FROM empleado
    WHERE ((emp_direccion LIKE '%Avenida%' OR emp_direccion LIKE '%Calzada%') AND emp_direccion NOT LIKE '%100%' );


# 8. Recupera la concatenación de (nombre, apellido paterno, apellido materno), la dirección y el teléfono de los  empleados cuyo nombre tenga exactamente 4 letras,
# su apellido paterno termine en 'ez' y tengan un apellido materno.
SELECT CONCAT_WS(' ', emp_nombre, emp_ap_pat, emp_ap_mat) AS full_name,
       emp_direccion,
       emp_telefono
    FROM empleado
    WHERE ( CHAR_LENGTH(emp_nombre) = 4 AND emp_ap_pat LIKE '%ez' AND emp_ap_mat IS NOT NULL );


# 9. Recupera todos los atributos de las asistencias de la primera quincena de marzo de 2026 donde la entrada fue después de las 09:15:00 pero antes de las 11:00:00.
SELECT *
    FROM asistencia
    WHERE ((asi_fecha BETWEEN '2026-03-01' AND '2026-03-15') AND asi_hora_entrada BETWEEN '09:15:00' AND '11:00:00');


# 10. Recupera todos los atributos de las asistencias donde la salida fue después de las 22:00:00 o antes de las 06:00:00, excluyendo el mes de enero de todos los años.
SELECT *
    FROM asistencia
    WHERE ((asi_hora_salida > '22:00:00' OR asi_hora_salida < '06:00:00') AND MONTH(asi_fecha) != 1 );


# 11. Recupera todos los atributos de las asistencias donde la salida ocurrió entre las 14:00:00 y las 16:00:00, en fechas que no sean del año 2025.
SELECT *
    FROM asistencia
    WHERE (asi_hora_salida BETWEEN '14:00:00' AND '16:00:00' AND YEAR(asi_fecha) != 2025 );


# 12. Recupera el id de empleado, el id del departamento, la fecha de inicio, el puesto y el salario de los empleados de los departamentos con id 1, 3 y 5.
SELECT pue_emp_id,
       pue_dep_id,
       pue_fecha_inicio,
       pue_nombre,
       pue_salario
    FROM puesto
    WHERE (pue_dep_id IN (1,3,5) );


# 13. Recupera el id de empleado, la fecha de inicio, el salario, y el id del departamento de los empleados que tengan el puesto de 'Vendedor'.
SELECT pue_emp_id,
       pue_fecha_inicio,
       pue_salario,
       pue_dep_id
    FROM puesto
    WHERE (pue_nombre = 'Vendedor');


# 14. Recupera todos los atributos de los puestos con salario entre 15,000 y 25,000 MXN que pertenezcan a los departamentos 1, 2 o 3 y que sigan vigentes (pue_fecha_fin es nulo).
SELECT *
    FROM puesto
    WHERE (pue_salario BETWEEN 15000 AND 25000 AND pue_dep_id IN (1, 2, 3) AND pue_fecha_fin IS NULL );


# 15. Recupera todos los atributos de los puestos que contengan 'Técnico' o 'Analista' en el nombre, iniciados antes de 2024 y que aún no terminen o terminen después de 2026.
SELECT *
    FROM puesto
    WHERE ( (pue_nombre LIKE '%Técnico%' OR pue_nombre LIKE '%Analista%') AND YEAR(pue_fecha_inicio) < 2024 AND (pue_fecha_fin IS NULL OR YEAR(pue_fecha_fin) = 2026) );

# 16. Recupera todos los atributos de los puestos con salarios mayores a 30,000 que terminaron en 2025, asegurando que la fecha de inicio no haya sido el mismo año.
SELECT *
    FROM puesto
    WHERE (pue_salario > 30000 AND YEAR(pue_fecha_fin) = 2025 AND YEAR(pue_fecha_inicio) != YEAR(pue_fecha_fin) );

# 17. Recupera los distintos salarios de los puestos. Concaténales el símbolo de $ al inicio y la cadena 'MXN' al final.
SELECT DISTINCT CONCAT('$ ', pue_salario, ' MXN')
    FROM puesto;


# ---------------------------------------------------------------------------------------------------
# 07 - En la base de conferencias:
# 1. Recupera todos los atributos de las carreras de la sede 'Salamanca' o 'Irapuato' o 'León' cuyo nombre contenga la palabra 'Ingeniería'.
# 2. Recupera todos los atributos de las conferencias que inicien antes de las 11:00:00 con una duración mayor o igual a 2 horas.
# 3. Recupera todos los atributos de las conferencias cuyo lugar tenga la palabra 'Auditorio' o 'Aula Magna' y el ponente no tenga el apellido 'García'.
# 4. Recupera el nombre, el mes y la hora de las conferencias programadas para el 2026 en el 'Aula 101'.
# 5. Recupera todos los atributos de las conferencias que mencionen 'IA', 'Web' o 'Redes' en su nombre y que duren menos de 90 minutos.
# 6. Recupera todos los atributos de las conferencias dadas por 'Ing.' o 'Lic.' que se lleven a cabo después de las 14:00:00.
# 7. Recupera la concatenación de (nombre, apellido paterno) y el id de la carrera para los estudiantes que tengan un espacio en su nombre y que no tengan apellido materno registrado.
# 8. Recupera todos los atributos de las asistencias donde la hora de llegada fue después de las 10:15:00 para las conferencias con id 1, 3, 5, 7.
# 9. Recupera todos los atributos de las asistencias de estudiantes que llegaron entre las 08:00:00 y las 08:30:00 a cualquier conferencia.
# ---------------------------------------------------------------------------------------------------
# 08 - En la base de la clínica:
# 1. Recupera la concatenación de (nombre, apellido paterno, apellido materno), el correo y el télefono de los pacientes cuyos teléfonos inicien con '464' o '462', cuyo apellido paterno termine en 'ez' y que tengan apellido materno.
# 2. Recupera los distintos apellidos paternos de los pacientes.
# 3. Recupera la concatenación de (nombre, apellido paterno, apellido materno), el teléfono y los honorarios de los médicos que tengan especialidad en 'Dermatología' que cobren menos de $1000.00.
# 4. Recupera la concatenación de (nombre, apellido paterno, apellido materno), el teléfono y los honorarios de los médicos que cobren menos o igual de $1000.00 y sean de especialidad 'Ginecología' o 'Urología' y tengan apellido paterno 'Lara'.
# 5. Recupera todos los atributos de los medicamentos que tengan paracetamol en sus sustancias activas y que tengan dosis de '500 mg'.
# 6. Recupera todos los atributos de los medicamentos cuyo nombre empiece con 'A', cuyas dosis no tengan '500 mg' o '1 g' y que en su presentación tengan 'tabletas'.
# 7. Recupera todos los atributos de las citas que tengan en su resumen la palabra 'Dolor de cabeza', en su diagnóstico 'Colitis' y que sean del año 2026.
# 8. Recupera todos los atributos de las citas que hayan ocurrido después de las 10.00h entre enero y marzo del 2026, cuyo diagnóstico incluya 'Covid'.
# 9. Recupera el id del paciente,el id del médio y la fecha y hora de las citas para el año 2025 para los médicos con id 3, 4, y 5.
# 10. Recupera el id del paciente, el id del médico y la fecha y hora de las citas para los años 2024 y 2025 para los pacientes con id 1, 3 y 5.
# 11. Recupera todos los atributos de las citas que tengan en su resumen la palabra 'dolor' o 'inflamaión', que no tengan en su diagnóstico 'preventivo', para el año 2025.
# 12. Recupera todos los atributos de las recetas que tengan en sus indicaciones la palabra 'ayunas' y en frecuencia 'c/24 h'.
# 13. Recupera la dosis y la frecuencia de las recetas asociadas a las citas 1, 3 y 5, siempre que la dosis contenga la palabra 'tableta' o 'cucharada'.
# 14. Recupera todos los atributos de las recetas que tengan en frecuencia la palabra 'semanal' y en dosis la palabra 'cápsula'.
# ---------------------------------------------------------------------------------------------------
# 09 - En la base de banco:
# 1. Recupera todos los atributos de las sucursales que tengan 'Juárez' o 'Reforma' en su dirección, cuyo teléfono no empiece con '55'.
# 2. Recupera todos los atributos de las sucursales cuyo nombre incluya 'Matriz', 'Principal' o 'Corporativo' y su dirección tenga más de 20 caracteres.
# 3. Recupera la concatenación de (nombre, apellido paterno, apellido materno), la fecha de nacimiento, el teléfono y el rfc de los clientes nacidos antes de 1970 que utilicen dominios de correo '.mx' y tengan registrado su apellido materno.
# 4. Recupera la concatenación de (nombre, apellido paterno, apellido materno), la fecha de nacimiento, el teléfono y el rfc de los clientes nacidos que no tienen RFC registrado o su teléfono empieza con '33', nacidos en la década de los 80s.
# 5. Recupera la concatenación de (nombre, apellido paterno, apellido materno), la fecha de nacimiento, el teléfono, la dirección y el rfc de los clientes, cuyo nombre que empiecen con 'Ro', cuya dirección tenga 'Avenida' y cuyo apellido paterno termine en 'ez'.
# 6. Recupera todos los atributos de las cuentas de tipo empresarial con saldo superior a $5,000,000.00 y fecha de apertura anterior a 2024.
# 7. Recupera todos los atributos de las cuentas de tipo personal con saldo menor a $100.00, excluyendo las abiertas en el 2026.
# 8. Recupera todos los atributos de las cuentas cuya clabe inicie con '123' con saldos entre $5,000.00 y $10,000.00 o entre $25,000.00 y $50,000.00, abiertas en los años 2023, 2024 o 2025.
# 9. Recupera todos los atributos de las tarjetas con estado activa que vencen entre septiembre y diciembre de 2026.
# 10. Recupera todos los atributos de las tarjetas que estén 'Bloqueada' o 'Apagada' cuyo número empiece con '4'  y tengan fecha de expiración posterior a mayo de 2026.
# 11. Recupera todos los atributos de las tarjetas activas cuyo CVV no empiece con '0' y que no tengan fecha de vencimiento en el mes de diciembre de cualquier año.
# 12. Recupera todos los atributos de las transferencias mayores a $50,000 realizadas por 'App' o 'Web' que hayan sido exitosas.
# 13. Recupera todos los atributos de las transferencias que tengan en su concepto 'Renta', 'Luz' o 'Agua' que fueron rechazadas.
# 14. Recupera todos los atributos de las transferencias menores a $500 realizadas en la última hora del día (23 a 24h).
# 15. Recupera todos los atributos de las transferencias en 'Caja' que no tengan una referencia asignada o cuyo concepto sea 'Venta'.
# 16. Recupera todos los atributos de los depósitos con conceptos que tengan la palabra 'Nómina', 'Sueldo' o 'Aguinaldo' realizados durante el año 2025.
# 17. Recupera todos los atributos de los movimientos de exactamente $500, $1,000 o $2,000  realizados antes de las 09:00:00 en el 2025.
# ---------------------------------------------------------------------------------------------------
# 10 - En la base de tienda:
# 1. Recupera todos los atributos de las categorías que inicien su nombre con 'Elect'tengan en su descripción la palabra 'hogar'.
# 2. Recupera todos los atributos de los clientes sin teléfono que se registraron antes de 2023 y cuyo nombre tenga el apellido 'García'
# 3. Recupera el nombre, el precio y el stock de los productos que cuesten entre $100 y $500, tengan menos de 10 unidades en stock y contengan la palabra "Kit" en su nombre.
# 4. Recupera el nombre, descripción, stock y el precio de los productos con un costo superior a $1,000, con existencias iguales o menores a 5 piezas, excluyendo aquellos que tengan en su descripción la palabra "Premium".
# 5. Recupera el nombre, descripción, stock y el precio de los productos cuya descripción mencione las palabras "vegano" o "natural" y que tengan un precio de venta inferior a $300.
# 7. Recupera el nombre, descripción, stock y el precio de los productos que incluyan la palabra "Pro" en su nombre, cuenten con más de 100 piezas en stock y superen un precio de $5,000
# 8. Recupera el id, la fecha/hora y el total de los pedidos que superen los $5,000 realizados durante marzo y abril de 2026.
# 9. Recupera el id del producto, la cantidad de producto y el subtotal de los registros en el detalle de pedido donde se hayan adquirido más de 50 unidades de un solo producto con un subtotal mayor a 10,000 MXN.
# 10. Recupera el id, el monto y la fecha/hora de los pagos realizados con el métod0 "Tarjeta" que superen los $1,000 y que no correspondan al año 2025.
# 11. Recupera el id, el monto y la fecha/hora de los pagos que no se realizaron con tarjeta y cuya fecha sea posterior al 1 de enero de 2026.
# 12. Recupera el id, el monto y el métod0 de pago de los pagos con un valor igual o menor a $100.00 realizadas durante el mes de diciembre de cualquier año.