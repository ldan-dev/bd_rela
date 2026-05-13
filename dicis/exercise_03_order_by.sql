-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/20/26
-- DESCRIPCIÓN: ejercicios order by y limit

# +++++++++++ ORDER BY/LIMIT +++++++++++
# --------------------------------------------------------------------
# 02 - En la base de las carreras:
USE carreras;

# 1. Recupera nombre completo (concatenado) y promedio de los 5 estudiantes con mejor desempeño académico.
SELECT CONCAT(est_nombre, ' ', est_ap_pat, ' ', est_ap_pat) full_name, est_promedio_gral
    FROM estudiante
    ORDER BY est_promedio_gral DESC
    LIMIT 5;


# 2. Recupera nombre completo (concatenado), correo y año de ingreso de 10 estudiantes, ordenados por año (reciente a antiguo) y luego por apellido paterno, saltando los primeros 3 registros.
SELECT CONCAT(est_nombre, ' ', est_ap_pat, ' ', est_ap_pat) full_name, est_correo, est_anio_ingreso
       FROM estudiante
       ORDER BY est_anio_ingreso DESC, est_ap_pat
       LIMIT 3, 10;


# 3. Recupera el nombre, división y sede de las carreras, ordenadas por división académica y nombre de la carrera de forma ascendente (primeros 15 registros).
SELECT car_nombre AS nombre,
     car_division AS division,
     car_sede AS sede
    FROM carrera
    ORDER BY division, nombre
    LIMIT 15;

# 4. Recupera nombre completo (concatenado) y semestre de 8 estudiantes de niveles avanzados (de los semestres más altos), ordenados por semestre y promedio.
SELECT CONCAT(est_nombre, ' ', est_ap_pat, ' ', est_ap_pat) full_name, est_semestre #, est_promedio_gral
       FROM estudiante
       ORDER BY est_semestre DESC, est_promedio_gral DESC
       LIMIT 8;


# 5. Recupera todos los datos de 5 carreras de una sede específica (selecciónala tú), ordenadas por su abreviatura de forma descendente, iniciando desde la posición 2.
SELECT *
    FROM carrera
    WHERE (car_sede='Irapuato-Salamanca')
    ORDER BY car_abrv DESC
    LIMIT 2, 5;


# 6. Recupera todos los datos de los 12 estudiantes con los promedios más bajos, considerando los ingresos más antiguos.
SELECT *
    FROM estudiante
    ORDER BY est_anio_ingreso, est_promedio_gral
    LIMIT 12;


# 7. Recupera todos los datos de 15 estudiantes que ingresaron en el año 2022, organizados por apellido paterno, materno y nombre
# de forma ascendente.
SELECT *
    FROM estudiante
    WHERE (est_anio_ingreso = 2022)
    ORDER BY est_ap_pat, est_ap_mat, est_nombre
    LIMIT 15;


# --------------------------------------------------------------------
# 03 - En la base del catálogo de libreria:
USE libreria;

# 1. Recupera los nombres y nacionalidades de los 10 primeros autores que no sean mexicanos y cuyo nombre comience con la letra 'J',
# ordenados alfabéticamente por nacionalidad y luego por nombre.
SELECT aut_nombre, aut_nacionalidad
    FROM autor
    WHERE (aut_nacionalidad != 'México' AND aut_nombre LIKE '%J')
    ORDER BY aut_nacionalidad, aut_nombre
    LIMIT 10;

SELECT * FROM autor;

# 2. Recupera el nombre y país de 5 editoriales localizadas en 'España' o 'Argentina' con números de teléfono que inicien con '+',
# ordenadas por país de forma descendente, saltando los primeros 3 registros.
SELECT ed_nombre,
       ed_pais
    FROM editorial
    WHERE (ed_pais IN ('España', 'Argentina') AND ed_telefono LIKE '+%' )
    ORDER BY ed_pais DESC
    LIMIT 3, 5;

# 3. Recupera el título y el año de publicación de los primeros 12 libros publicados entre 1990 y 2010 que contengan la palabra 'Don' en su título, ordenados del más reciente al más antiguo.
SELECT li_titulo,
       li_anio_publicacion
    FROM libro
    WHERE ( (li_anio_publicacion BETWEEN 1990 AND 2010) AND li_titulo LIKE '%Don%')
    ORDER BY li_anio_publicacion DESC
    LIMIT 12;

#SELECT * FROM libro;

# 4. Recupera los títulos de 10 libros del siglo XXI (posteriores al año 2000) que no incluyan la palabra 'Historia',
# ordenados por año de forma ascendente y luego por título de forma descendente, iniciando desde la posición 5.
SELECT li_titulo
    FROM libro
    WHERE (li_anio_publicacion > 2000 AND li_titulo NOT LIKE '%Historia%')
    ORDER BY li_anio_publicacion, li_titulo DESC
    LIMIT 5, 10;


# 5. Recupera los títulos y años de publicación de los primeros 15 libros de las décadas de los 80s y 90s cuyo título no comience con los artículos "El" o "La".
SELECT li_titulo, li_anio_publicacion
    FROM libro
    WHERE ((li_anio_publicacion BETWEEN 1980 AND 1990) AND (li_titulo NOT LIKE 'El%' OR li_titulo NOT LIKE 'La%'))
    LIMIT 15;


# 6. Recupera el nombre, teléfono y país de 10 editoriales de "México" o "Colombia" cuyo teléfono termine con '0', ordenadas por país y luego por nombre, saltando los primeros 5 registros.
SELECT ed_nombre,
       ed_telefono,
       ed_pais
    FROM editorial
    WHERE (ed_pais IN ('México', 'Colombia') AND ed_telefono LIKE '%0')
    ORDER BY ed_pais, ed_nombre
    LIMIT 5, 10;


# 7. Recupera el nombre y nacionalidad de los primeros 18 autores de origen "Chileno", "Argentino" o "Peruano" cuyos nombres contenga la cadena 'ez',
# ordenados por nacionalidad de forma descendente y luego por nombre.
SELECT aut_nombre, aut_nacionalidad
    FROM autor
    WHERE (aut_nacionalidad IN ('Chile', 'Argentina', 'Perú') AND aut_nombre LIKE '%ez%')
    ORDER BY aut_nacionalidad DESC , aut_nombre
    LIMIT 18;


# 8. Recupera los títulos y años de publicación de 12 libros publicados después de 2015 (excluyendo el año 2020) que contengan las palabras "Mundo" o "Vida" en su título,
# ordenados del más reciente al más antiguo y luego por título.
SELECT li_titulo,
       li_anio_publicacion
    FROM libro
    WHERE ( (li_anio_publicacion > 2015 AND li_anio_publicacion != 2020) AND (li_titulo LIKE '%Mundo%' OR li_titulo LIKE '%Vida%') )
    ORDER BY li_anio_publicacion DESC , li_titulo
    LIMIT 12;


# 9. Recupera el nombre, país y teléfono de 15 editoriales de "USA" o "UK" que contengan el término "Press" en su nombre, ordenadas de forma ascendente por país,
# nombre y teléfono, iniciando desde la posición 4.
SELECT ed_nombre,
       ed_pais,
       ed_telefono
    FROM editorial
    WHERE (ed_pais IN ('Estados Unidos', 'Reino Unido') AND ed_nombre LIKE '%Press%')
    ORDER BY ed_pais
    LIMIT 15;


# --------------------------------------------------------------------
# 04 - En la base del prestamos:
USE prestamos;

# 1. Recupera el nombre y el correo de los primeros 15 clientes cuyo correo sea de dominio '@gmail.com' y su dirección incluya la palabra 'Sur', ordenados alfabéticamente por nombre.
SELECT cli_nombre,
       cli_correo
    FROM cliente
    WHERE (cli_correo LIKE '%@gmail.com' AND cli_direccion LIKE '%Sur%')
    ORDER BY cli_nombre
    LIMIT 15;


# 2. Recupera el monto y la fecha de pago de 12 registros de pagos realizados por 'Transferencia' con montos superiores a $2,000 MXN, ordenados de
# forma descendente por monto y de forma ascendente por fecha, saltando los primeros 5 resultados.
SELECT pag_monto,
       pag_fecha
    FROM pago
    WHERE (pag_metodo = 'Transferencia' AND pag_monto > 2000)
    ORDER BY pag_monto DESC , pag_fecha
    LIMIT 5, 12;


# 3. Recupera el monto del préstamo y la tasa de interés de los 10 préstamos con intereses entre el 5% y el 12% que venzan antes de diciembre de 2026,
# ordenados por la tasa de interés más alta y luego por el monto de menor a mayor.
SELECT pre_monto,
       pre_tasa_interes
    FROM prestamo
    WHERE ((pre_tasa_interes BETWEEN 5.0 AND 12.00) AND pre_fecha_vencimiento < '2026-12-01' )
    LIMIT 10;


# 4. Recupera una cadena concatenada (nombre y teléfono) de los 8 clientes que tengan un código de área '442' (usando los primeros 3 dígitos del teléfono)
# y vivan en un 'Fraccionamiento', ordenados por nombre de forma descendente.
SELECT CONCAT(cli_nombre, ' ', cli_telefono) AS datos
    FROM cliente
    WHERE ( SUBSTR(cli_telefono, 1, 3) AND cli_direccion LIKE '%Fraccionamiento%')
    ORDER BY cli_nombre DESC
    LIMIT 8;


# 5. Recupera el monto y la fecha de inicio de 10 préstamos de al menos $20,000 MXN que hayan iniciado específicamente en el mes de marzo (usando la posición del mes en la fecha),
# ordenados de la fecha más reciente a la más antigua, omitiendo los primeros 2 registros.



# 6. Recupera el nombre y el correo de los 12 primeros clientes cuyo nombre comience con 'R' y su teléfono pertenezca a la lada '33' (usando los primeros dos dígitos), ordenados por correo de forma ascendente.
#
# 7. Recupera el monto y la tasa de interés de 7 préstamos con una tasa superior al 10% y un monto menor a $15,000 MXN, ordenados por monto de forma descendente y por tasa de forma ascendente, saltando los primeros 4 registros.
#
# 8. Recupera la fecha y el monto de los 18 pagos más recientes realizados en 'Efectivo' que superen los $500 MXN y se hayan efectuado en el año 2025 (extrayendo el año de la fecha con SUBSTR), ordenados por fecha de forma descendente.
#
# 9. Recupera la concatenación del nombre y la dirección, y a parte el teléfono de 9 clientes que vivan en una 'Calle' y cuyo correo no sea de 'yahoo.com', ordenados por dirección de forma ascendente y nombre de forma descendente, iniciando desde la posición 3.
#
# 10. Recupera el monto y el métod0 de pago de los primeros 14 pagos superiores a $5,000 MXN realizados por 'Transferencia' o 'Tarjeta', ordenados jerárquicamente por método, monto y fecha, todos de forma ascendente.
#
# --------------------------------------------------------------------
# 05 - En la base del catálogo de películas:
# 1. Recupera el título y el director de las primeras 12 películas de 'Terror' o 'Suspenso' con clasificación 'B15' o 'C', ordenadas alfabéticamente por director y por fecha de estreno de la más reciente a la más antigua.
#
# 2. Recupera el nombre y el país de 8 actores de 'México' o 'España' nacidos en la década de los 80 (extrayendo el año de la fecha con SUBSTR), ordenados por país de forma ascendente y por nombre de forma descendente.
#
# 3. Recupera el personaje y el salario de los primeros 10 papeles 'Protagónicos' con un salario superior a los $500,000 USD, ordenados del salario más alto al más bajo, iniciando la lista desde la posición 3.
#
# 4. Recupera la concatenación de (Director y Título) de 15 películas de 'Ciencia Ficción' estrenadas a partir de 2020 con una duración superior a las 2 horas, ordenadas por duración de forma descendente y título de forma ascendente.
#
# 5. Recupera el nombre real y la fecha de nacimiento de los primeros 5 actores masculinos ('H') cuyo nombre artístico comience con 'A' y tengan su nombre real registrado, ordenados de forma ascendente por su fecha de nacimiento.
#
# 6. Recupera el título y el género de las primeras 10 películas de 'Animación' o 'Fantasía' estrenadas entre el año 2010 y 2020, ordenadas por duración de forma descendente.
#
# 7. Recupera el nombre y la fecha de nacimiento de 12 actores de 'España' que hayan nacido en el mes de diciembre (posición 6 de la fecha), ordenados por fecha de nacimiento de forma ascendente, saltando los primeros 2 registros.
#
# 8. Recupera el personaje y el salario de los primeros 5 registros de la categoría 'Protagónico' con salarios superiores a $1,000,000 USD, ordenados jerárquicamente por salario de forma descendente y por personaje de forma ascendente.
#
# 9. Recupera el director y el título de 15 películas de 'Drama' cuyo título comience con la palabra 'El', ordenadas por director de forma ascendente y por fecha de estreno de forma descendente.
#
# ---------------------------------------------------------------------------------------------------
# 06 - En la base de la gestión de empleados:
# 1. Recupera el nombre completo (concatenado) y el correo de los primeros 12 empleados cuyo correo sea de dominio '@gmail.com' y su teléfono empiece con el área '55' (primeros dos caracteres), ordenados alfabéticamente por apellido paterno.
#
# 2. Recupera el nombre del puesto y el salario de 8 registros de puestos con ingresos superiores a $30,000 MXN que hayan iniciado actividades después de enero de 2024, ordenados por salario de forma descendente y por nombre de puesto de forma ascendente.
#
# 3. Recupera el nombre y la ubicación de los primeros 5 departamentos que contengan los términos 'Sistemas' o 'Finanzas' en su nombre y se localicen en los pisos '2' o '3', ordenados por ubicación de piso de forma descendente.
#
# 4. Recupera la fecha y la hora de entrada de 10 registros de asistencia efectuados en el año 2025 (extrayendo el año de la fecha) con ingresos previos a las 08:00:00, ordenados por fecha de forma descendente y por hora de forma ascendente, omitiendo los primeros 5 registros.
#
# 5. Recupera la concatenación de el nombre y el teléfono de los primeros 15 empleados que vivan en una 'Avenida' y cuyo apellido paterno comience con las letras 'G' o 'M', ordenados por apellido paterno y materno de forma ascendente.
#
# 6. Recupera el nombre del puesto y el salario de 5 puestos que terminaron en el año 2026 (usando la posición del año en la fecha) con salarios menores a $20,000 MXN, ordenados por salario de forma ascendente, saltando los primeros 3 registros.
#
# 7. Recupera la fecha y la hora de salida de los primeros 14 registros de asistencia donde la salida haya sido posterior a las 18:00:00 y la fecha pertenezca al mes de junio, ordenados jerárquicamente por fecha y hora de salida de forma descendente.
#
# 8. Recupera la concatenación de (Nombre de Puesto y Estatus) de 10 puestos vigentes que no tengan definida una fecha de término y que posean salarios entre $15,000 y $25,000 MXN, ordenados por salario de forma descendente, iniciando desde la posición 2.
#
# 9. Recupera el nombre y la descripción de los primeras 4 departamentos asignados a Planta Baja ('PB') o al primer piso ('1') que incluyan el término 'Dirección' en su descripción, ordenadas por nombre de departamento de forma ascendente.
#
# ---------------------------------------------------------------------------------------------------
# 07 - En la base de conferencias:
#
# 1. Recupera el nombre de la conferencia y el ponente de los primeros 15 eventos del año 2026 (usando el año de la fecha) con duración de 2 horas o más, ordenados por fecha y hora de inicio de forma ascendente.
#
# 2. Recupera el nombre completo (concatenado) y el correo de los primeros 10 estudiantes con dominio '@outlook.com' cuyo apellido paterno inicie con 'S', ordenados por apellido materno de forma descendente.
#
# 3. Recupera el nombre y lugar de 10 conferencias que inicien antes del mediodía en el 'Auditorio Central' o 'Sala B', ordenadas por hora ascendentemente y saltando los primeros 3 registros.
#
# 4. Recupera la hora de llegada de los primeros 18 registros de asistencia que ocurrieron antes de las 09:00:00 en conferencias programadas para el mes de mayo de 2025, ordenados por hora de forma descendente.
#
# 5. Recupera el ponente y la duración de los primeros 14 registros de conferencias dadas por 'Dres.' o 'PhDs' fuera del 'Aula 101' y 'Aula 102', ordenadas jerárquicamente por duración (desc), ponente (asc) y fecha (desc).
#
# 6. Recupera el completo (concatenado) de 10 estudiantes cuyo apellido paterno y materno inicien con la misma letra (usando subcadenas), ordenados por apellido paterno, iniciando desde la posición 2.
#
# 7. Recupera el nombre y la fecha de las primeras 16 conferencias entre las 14:00 y 16:00 horas con duración de 1 hora, ordenadas por fecha de forma descendente y lugar de forma ascendente.
#
# ---------------------------------------------------------------------------------------------------
# 08 - En la base de la clínica:
# 1. Recupera el nombre completo (concatenado) y la fecha de nacimiento de los primeros 12 pacientes masculinos ('H') nacidos en la década de los 70s, ordenados por apellido paterno de forma ascendente.
#
# 2. Recupera el nombre, la especialidad y los honorarios de los primeros 10 médicos que no pertenezcan a la especialidad 'General' y cuyos honorarios superen los $800 MXN, ordenados por especialidad (asc) y por honorarios (desc).
#
# 3. Recupera el nombre y las sustancias activas de los primeros 15 medicamentos que contengan 'Sodio' en sus sustancias y cuya presentación sea en 'Tabletas', ordenados alfabéticamente por nombre de forma ascendente.
#
# 4. Recupera el diagnóstico y la fecha de 8 citas realizadas en el mes de marzo de 2026 que incluyan la palabra 'Dolor', ordenadas por fecha y hora de forma descendente, saltando los primeros 4 registros.
#
# 5. Recupera la concatenación de la dosis y la frecuencia de los primeros 14 registros de recetas donde las indicaciones mencionen 'Ayunas' y la dosis sea de '1 tableta', ordenados por frecuencia de forma ascendente.
#
# 6. Recupera el nombre completo (concatenado) y el teléfono de los primeros 9 médicos cuyo apellido paterno inicie con 'R' y su teléfono tenga la lada '442', ordenados por apellido materno de forma ascendente.
#
# 7. Recupera la fecha y el resumen de 12 citas que hayan ocurrido después de las 15:00:00 con un diagnóstico que no sea 'COVID', ordenadas por fecha de forma ascendente e iniciando desde la posición 5.
#
# 8. Recupera el nombre y la presentación de los primeros 10 medicamentos que no contengan 'Paracetamol' en sus sustancias y cuya presentación incluya la palabra 'Cápsulas', ordenados por nombre (desc) y presentación (asc).
#
# 9. Recupera el correo y el género de los primeros 18 pacientes cuyo correo sea de dominio '@icloud.com' y su apellido paterno termine con el sufijo 'ez', ordenados por fecha de nacimiento de forma ascendente.
#
# 10. Recupera la dosis y las indicaciones de 7 registros de recetas cuya frecuencia sea '24 horas' y mencionen 'vía oral', ordenados por dosis de forma ascendente y saltando los primeros 2 registros.
# ---------------------------------------------------------------------------------------------------
# 09 - En la base de banco:
# 1. Recupera el nombre completo (concatenado) y el RFC de los primeros 12 clientes nacidos en la decada de los 80s cuyo correo sea de dominio '@gmail.com', ordenados por apellido paterno de forma ascendente.
#
# 2. Recupera el número de cuenta y el saldo de las primeras 10 cuentas de tipo 'Empresarial' con un saldo superior a $100,000 MXN, ordenadas por saldo de forma descendente y por fecha de apertura de forma ascendente.
#
# 3. Recupera el concepto y el monto de las primeras 15 transferencias 'Exitosas' realizadas por 'App' o 'Web' con un monto mayor a $5,000 MXN, ordenadas por fecha y hora de forma descendente.
#
# 4. Recupera el número de tarjeta y el estado de 8 tarjetas cuya fecha de expiración sea en el año 2028 y que no estén en estado 'Vencida', ordenadas por estado (asc) y número de tarjeta (desc), saltando los primeros 5 registros.
#
# 5. Recupera la concatenación de el nombre y el teléfono de las primeras 5 sucursales cuya dirección contenga la palabra 'Centro' y su teléfono inicie con '4', ordenadas alfabéticamente por nombre.
#
# 6. Recupera el tipo de movimiento y el monto de 10 movimientos de tipo 'Retiro' cuyo concepto contenga la palabra 'Cajero' y se hayan realizado en el mes de diciembre de cualquier año, ordenados por monto de forma descendente e iniciando desde la posición 3.
#
# 7. Recupera la CLABE y la fecha de apertura de las primeras 14 cuentas 'Personales' abiertas a partir de enero de 2025 que tengan un saldo menor a $1,000 MXN, ordenadas por fecha de apertura de forma ascendente.
#
# 8. Recupera el concepto y la referencia de los primeros 12 registros de transferencia que hayan sido 'Rechazadas' y cuya referencia comience con '12', ordenados por monto de forma ascendente.
#
# 9. Recupera el nombre y la dirección de 7 clientes que vivan en una 'Calle' y cuyo apellido paterno termine con 'ez', ordenados por apellido materno (desc) y nombre (asc), saltando los primeros 2 registros.
#
# 10. Recupera el monto y el concepto de las primeras 16 transferencias realizadas por 'Caja' con montos entre $10,000 y $50,000 MXN en un horario vespertino (después de las 14:00), ordenadas por fecha y hora de forma descendente.
# ---------------------------------------------------------------------------------------------------
# 10 - En la base de tienda:
# 1. Recupera el nombre y el precio de los primeros 12 productos cuyo precio sea superior a $500 MXN y cuenten con un stock menor a 50 unidades, ordenados por precio de forma descendente.
#
# 2. Recupera el nombre y el correo de los primeros 15 clientes registrados en el año 2025 con correos de dominio '@outlook.com', ordenados alfabéticamente por nombre.
#
# 3. Recupera el nombre y la descripción de las primeras 8 categorías cuya descripción contenga la palabra 'electrónica' y su nombre empiece con la letra 'G', ordenadas por nombre de forma ascendente.
#
# 4. Recupera la fecha y hora y el total de 10 pedidos realizados en el mes de diciembre de cualquier año con un total superior a $2,000 MXN, ordenados por total (desc) y fecha (asc), saltando los primeros 5 registros.
#
# 5. Recupera la concatenación de el nombre del producto y su stock de los primeros 18 productos cuya descripción mencione 'premium' y el stock sea mayor a 100, ordenados por stock de forma ascendente.
#
# 6. Recupera el monto y el método de pago de 12 pagos realizados mediante 'Tarjeta' o 'Transferencia' con montos entre $1,000 y $5,000 MXN, ordenados por monto de forma descendente e iniciando desde la posición 3.
#
# 7. Recupera la cantidad y el subtotal de los primeros 14 detalles de pedido donde la cantidad de piezas sea mayor a 5 y el subtotal supere los $800 MXN, ordenados jerárquicamente por cantidad (desc) y subtotal (asc).
#
# 8. Recupera el total y la fecha de 9 pedidos realizados en un horario matutino (entre las 08:00 y 11:59, usando subcadena), ordenados por fecha de forma descendente, saltando los primeros 4 registros.
#
# 9. Recupera la concatenación de  fecha y método de los primeros 16 pagos realizados en efectivo cuyo monto sea menor a $500 MXN, ordenados por fecha de forma ascendente y por monto de forma descendente.