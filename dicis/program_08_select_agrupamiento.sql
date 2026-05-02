-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/30/26
-- DESCRIPCIÓN: group by y having

USE catalogo_peliculas;

SELECT pel_genero,
    AVG(pel_duracion) promedio
    FROM pelicula
    GROUP BY pel_genero;

# GROUP BY se suele utilizar para agrupar datos por grupos.
# Generalmente se utiliza con funciones que agreguen los
# valores de las columnas de los registros en cada grupo.

### COUNT(): Cuenta el número de valores en cada grupo
# Funciona con cualquier tipo de dato.

SELECT pel_genero AS genero,
		COUNT(pel_genero) AS cuenta
	FROM pelicula
    GROUP BY genero;

# Orden de ejecución:
# 1. FROM - pelicula
# 2. GROUP BY - agrupa los registros por pel_genero. Coloca cada
#			registro dentro de su grupo
# 3. Funciones de agregación: COUNT - Cuenta el número de registros
#			en cada grupo
# 4. SELECT - Devuelve las columnas solicitadas
#		- género de cada grupo de películas
#		- cuenta del número de registro por grupo

# Generalmente se pone al inicio de la consulta, la(s) columna(s)
# que se usan dentro del GROUP BY para agrupar.
# Después de esas columnas, generalmente vienen las funciones
# de agregación.

# Si pongo una columna en el SELECT que no está
# en el GROUP BY, me marca error:
# Error Code: 1055. Expression #2 of SELECT list is not in GROUP BY
# clause and contains nonaggregated column
# 'catalogo_peliculas.pelicula.pel_titulo' which is not
# functionally dependent on columns in GROUP BY clause; this
# is incompatible with sql_mode=only_full_group_by


# Ejercicio: Contar cuántas películas hay de cada clasificación.
SELECT pel_clasificacion AS clasificacion,
		COUNT(pel_clasificacion) AS cuenta
	FROM pelicula
    GROUP BY clasificacion;

# Agregando un segundo criterio de agrupamiento
SELECT pel_genero AS genero,
		pel_clasificacion AS clasificacion,
		COUNT(*) AS cuenta
	FROM pelicula
    GROUP BY genero, clasificacion;
# Orden de ejecución:
# 1. FROM - pelicula
# 2. GROUP BY
#		primero - agrupa los registros por pel_genero
#		segundo - subagrupa los registros por pel_clasificacion
# 3. Funciones de agregación: COUNT - Cuenta el número de registros
#			en cada grupo
# 4. SELECT - Devuelve las columnas solicitadas
#		- género de cada grupo de películas
#		- clasificación de cada grupo de películas
#		- cuenta del número de registro por grupo

# Nota 1: En el COUNT() puedo colocar cualquiera de las dos
# columnas que agrupan, o el * (comodín).

# Nota 2: El agrupamiento (igual que el ORDER BY) funciona
# de manera jerárquica, va creando grupos y subgrupos de
# acuerdo con las columnas que se den.

### SUM(): Suma los valores de cada grupo en una columna
# definida. Funciona para datos numéricos y de tiempo.
SELECT pel_genero AS genero,
		COUNT(pel_genero) AS cuenta,
        SUM(pel_duracion) AS duracion_total
	FROM pelicula
    GROUP BY genero;

# 1. FROM - pelicula
# 2. GROUP BY
#		primero - agrupa los registros por pel_genero
# 3. Funciones de agregación:
#		COUNT - Cuenta el número de registros en cada grupo
#		SUM - Suma los valores de la columna pel_duracion
#			en cada grupo
# 4. SELECT - Devuelve las columnas solicitadas
#		- género de cada grupo de películas
#		- cuenta del número de registro por grupo
#		- suma de la duración de las películas en cada grupo

# Ejercicio: Sumar la duración de las películas de cada
# clasificación.
SELECT pel_clasificacion AS clasificacion,
		COUNT(pel_clasificacion) AS cuenta,
        SUM(pel_duracion) AS duracion_total # regresa como entero la suma de horas, minutos y segundos, es como tener HHMMSS, no tiene significado como tal, se debe de convertir a hora
	FROM pelicula
    GROUP BY clasificacion;

# Agregando un segundo criterio de agrupamiento
SELECT pel_genero AS genero,
		pel_clasificacion AS clasificacion,
		COUNT(*) AS cuenta,
        SUM(pel_duracion) AS duracion_total
	FROM pelicula
    GROUP BY genero, clasificacion;


### AVG(): Calcula el promedio de los valores de una columna

# para cada grupo. Funciona para datos numéricos y de tiempo.

SELECT pel_genero AS genero,
		COUNT(pel_genero) AS cuenta,
        SUM(pel_duracion) AS duracion_total,
        AVG(pel_duracion) AS promedio
	FROM pelicula
    GROUP BY genero;

# 1. FROM - pelicula
# 2. GROUP BY
#		primero - agrupa los registros por pel_genero
# 3. Funciones de agregación:
#		COUNT - Cuenta el número de registros en cada grupo
#		SUM - Suma los valores de la columna pel_duracion
#			en cada grupo
#		AVG - Calcula el promedio de la columna pel_duracion
#			en cada grupo

# 4. SELECT - Devuelve las columnas solicitadas
#		- género de cada grupo de películas
#		- cuenta del número de registro por grupo
#		- suma de la duración de las películas en cada grupo
#		- duración promedio de las películas en cada grupo

# Ejercicio: Calcular la duración promedio de las películas
# de cada clasificación.

SELECT pel_clasificacion AS clasificacion,
		COUNT(pel_clasificacion) AS cuenta,
        SUM(pel_duracion) AS duracion_total,
        AVG(pel_duracion) AS promedio
	FROM pelicula
    GROUP BY clasificacion;

### MIN(): Devuelve el valor mínimo en una columna definida
# para cada grupo. Funciona para cualquier tipo de dato.
### MAX(): Devuelve el valor mínimo en una columna definida
# para cada grupo. Funciona para cualquier tipo de dato.

SELECT pel_genero AS genero,
		COUNT(pel_genero) AS cuenta,
        SUM(pel_duracion) AS duracion_total,
        AVG(pel_duracion) AS promedio,
        MIN(pel_duracion) AS minimo,
        MAX(pel_duracion) AS maximo
	FROM pelicula
    GROUP BY genero;

# 1. FROM - pelicula
# 2. GROUP BY
#		primero - agrupa los registros por pel_genero
# 3. Funciones de agregación:
#		COUNT - Cuenta el número de registros en cada grupo
#		SUM - Suma los valores de la columna pel_duracion
#			en cada grupo
#		AVG - Calcula el promedio de la columna pel_duracion
#			en cada grupo
#		MIN - Calcula el mínimo de la columna pel_duracion
#			en cada grupo
#		MAX - Calcula el máximo de la columna pel_duracion
#			en cada grupo

# 4. SELECT - Devuelve las columnas solicitadas
#		- género de cada grupo de películas
#		- cuenta del número de registro por grupo
#		- suma de la duración de las películas en cada grupo
#		- duración promedio de las películas en cada grupo
#		- la duración mínima de las películas en cada grupo
#		- la duración máxima de las películas en cada grupo
# Ejercicio: Devolver las duraciones mínima y máxima de las
# películas por clasificación.

SELECT pel_clasificacion AS clasificacion,
		COUNT(pel_clasificacion) AS cuenta,
        SUM(pel_duracion) AS duracion_total,
        AVG(pel_duracion) AS promedio,
        MIN(pel_duracion) AS minimo,
        MAX(pel_duracion) AS maximo
	FROM pelicula
    GROUP BY clasificacion;


### Uso de funciones adicionales (no agregación)
# YEAR() - Obtiene el año de una fecha
# MONTH() - Obtiene el mes de una fecha
# DAY() - Obtiene el día de una fecha
# MONTHNAME() - Obtiene el nombre del mes de una fecha
SELECT pel_titulo AS titulo,
		YEAR(pel_fecha_estreno) AS anio,
        MONTH(pel_fecha_estreno) AS mes,
        MONTHNAME(pel_fecha_estreno) AS mes,
        DAY(pel_fecha_estreno) AS dia
	FROM pelicula;

SELECT MONTH(pel_fecha_estreno) AS mes_estreno, # Criterio de agrupamiento
		COUNT(pel_fecha_estreno) As pelis_mes
	FROM pelicula
    GROUP BY mes_estreno;
# Orden de ejecución:
# 1. FROM - pelicula
# 2. Funciones no de agregación:
#		MONTH - Extrae el mes de pel_fecha_estreno
# 3. GROUP BY - agrupa los registro por mes de pel_fecha_estreno
# 4. Funciones de agregación:
#		COUNT - Cuenta el número de registros en cada grupo
# 5. SELECT - Devuelve las columnas solicitadas
#		- mes de la fecha de estreno
#		- el número de películas en cada mes


SELECT MONTHNAME(pel_fecha_estreno) AS mes_estreno, # Criterio de agrupamiento
		COUNT(pel_fecha_estreno) As pelis_mes
	FROM pelicula
    GROUP BY mes_estreno;

# Agregando un segundo criterio de agrupamiento
SELECT YEAR(pel_fecha_estreno) AS anio_estreno,
		MONTHNAME(pel_fecha_estreno) AS mes_estreno,
		COUNT(pel_fecha_estreno) As pelis_mes
	FROM pelicula
    GROUP BY anio_estreno, mes_estreno;
# Orden de ejecución:
# 1. FROM - pelicula
# 2. Funciones no de agregación:
#		YEAR - Extrae el anio de pel_fecha_estreno
#		MONTH - Extrae el mes de pel_fecha_estreno
# 3. GROUP BY - agrupa
#		Primero por el año de pel_fecha_estreno
#		Segundo por el mes de pel_fecha_estreno
# 4. Funciones de agregación:
#		COUNT - Cuenta el número de registros en cada grupo
# 5. SELECT - Devuelve las columnas solicitadas
#		- año de la fecha de estreno
#		- mes de la fecha de estreno
#		- el número de películas en cada mes de cada año

# Ejercicio: Contar cuántos actores nacieron en cada mes
# del año.
SELECT MONTHNAME(act_fecha_nacimiento) AS mes_nacimiento, # Criterio de agrupamiento
		COUNT(act_fecha_nacimiento) As actores_mes
	FROM actor
    GROUP BY mes_nacimiento;

# Ejercicio: Contar cuántos actores nacieron en cada mes
# de cada año.
SELECT YEAR(act_fecha_nacimiento) AS anio_nacimiento,
		MONTHNAME(act_fecha_nacimiento) AS mes_nacimiento,
		COUNT(act_fecha_nacimiento) As actores_mes
	FROM actor
    GROUP BY anio_nacimiento, mes_nacimiento;
    #ORDER BY anio_nacimiento DESC ;

### Uso de ORDER BY
SELECT MONTHNAME(act_fecha_nacimiento) AS mes_nacimiento, # Criterio de agrupamiento
		COUNT(act_fecha_nacimiento) As actores_mes
	FROM actor
    GROUP BY mes_nacimiento
    ORDER BY actores_mes DESC;
    # Ordena de forma descendente el resultado de la consulta
    # por el número de actores que nacieron en cada mes


SELECT YEAR(act_fecha_nacimiento) AS anio_nacimiento,
		MONTHNAME(act_fecha_nacimiento) AS mes_nacimiento,
		COUNT(act_fecha_nacimiento) As actores_mes
	FROM actor
    GROUP BY anio_nacimiento, mes_nacimiento
    ORDER BY anio_nacimiento, mes_nacimiento DESC;
# Ejercicio: Contar cuántos actores nacieron en cada mes del
# año, pero devolver solo los meses que tengan 10 o más
# actores que hayan nacido en él.
SELECT MONTHNAME(act_fecha_nacimiento) AS mes_nacimiento, # Criterio de agrupamiento
		COUNT(act_fecha_nacimiento) AS actores_mes
	FROM actor
    WHERE actores_mes >= 10
    GROUP BY mes_nacimiento
    ORDER BY actores_mes DESC;
# Error Code: 1054. Unknown column 'actores_mes' in 'where clause'
# La columna actores_mes se calcula a partir del agrupamiento
# El agrupamiento se ejecuta después del WHERE
# No se puede usar WHERE para filtrar el resultado de un
# agrupamiento.


# ------------------
# ----- HAVING -----
# ------------------
# La sección WHERE no funciona sobre el resultado del agrupamiento.
# Solo funciona a nivel de registros individuales y se debe
# escribir antes del GROUP BY.
# Si quiero hacer un filtrado de los registros resultantes de
# un agrupamiento, voy a utilizar la sección HAVING.

# HAVING es como el WHERE pero aplicado sobre el resultado
# de GROUP BY

# Rehaciendo el ejercicio previo con HAVING
SELECT MONTHNAME(act_fecha_nacimiento) AS mes_nacimiento, # Criterio de agrupamiento
		COUNT(act_fecha_nacimiento) AS actores_mes
	FROM actor
    GROUP BY mes_nacimiento
        HAVING actores_mes >= 10
    ORDER BY actores_mes DESC;

# Orden de ejecución:
# 1. FROM - actor
# 2. Funciones no de agregación:
#		- MONTHNAME - Extrae el nombre del mes de act_fecha_nacimiento
# 3. GROUP BY
#		- Por el nombre del mes de act_fecha_nacimiento
# 4. Funciones de agregación:
#		- COUNT - Cuenta el número de registros en cada grupo (mes)
# 5. HAVING
#		- Filtra de acuerdo con la condición mes tenga >= 10 (registros)
# 6. SELECT - Devuelve las columnas solicitada
#		- Nombre del mes de act_fecha_nacimiento
#		- Cantidad de registros (actores) en cada mes
# 7. ORDER BY - Ordena por el criterio de actores_mes

# Ejercicio: Contar cuántos actores hay por país de nacimiento.
# Devolver solo cuando el país tenga 3 actores o más.
SELECT act_pais AS pais,
		COUNT(act_pais) AS actores_pais
	FROM actor
    GROUP BY pais
		HAVING actores_pais >= 3
    ORDER BY actores_pais DESC;

## Nota: La sección HAVING utiliza todos los operadores que
## aplican para la sección WHERE
SELECT act_pais AS pais,
		COUNT(act_pais) AS actores_pais
	FROM actor
    GROUP BY pais
		HAVING actores_pais BETWEEN 3 AND 6
    ORDER BY actores_pais DESC;

# Otro operador
SELECT act_pais AS pais,
		COUNT(act_pais) AS actores_pais
	FROM actor
    GROUP BY pais
		HAVING actores_pais IN (3, 6, 23)
    ORDER BY actores_pais DESC;
# ----- Orden de ejecución de SELECT

# 1. FROM
# 2. JOINs - Uniones
# 3. WHERE
# 4. Funciones de no agrupamiento
# 5. GROUP BY
# 6. Funciones de agrupamiento
# 7. HAVING
# 8. DISTINCT
# 9. SELECT
# 10. ORDER BY
# 11. LIMIT

SELECT pel_clasificacion AS clasificacion,
		COUNT(pel_clasificacion) AS cuenta,
        SUM(pel_duracion) AS suma,
        AVG(pel_duracion) AS promedio,
        MIN(pel_duracion) AS minimo,
        MAX(pel_duracion) AS maximo
	FROM pelicula
    WHERE pel_fecha_estreno >= '2011-01-01'
    GROUP BY clasificacion
		HAVING minimo >= '01:00:00'
	ORDER BY maximo DESC;
# Orden de ejecución:
# 1. FROM - pelicula
# 2. WHERE - Filtra registros individuales
#		- Que la fecha de estreno >= '2011-01-01'
# 3. Funciones no de agregación:
#		- Ninguna
# 4. GROUP BY
#		- Por la clasificación de las películas
# 5. Funciones de agregación:
#		- COUNT - Cuenta el número de registros en cada grupo (clasificacion)
#		- SUM
#		- AVG
#		- MIN
#		- MAX
# 6. HAVING
#		- Filtra de acuerdo con la condición que duración mínima
#		de una película en la clasificación >= '01:00:00'
# 7. SELECT - Devuelve las columnas solicitada
#		- La clasificación de las películas
#		- Las estadísticas de cada clasificación
# 8. ORDER BY - Ordena por el criterio de máxima duración en el grupo


# -------------------------------------------------------
# ----- Agrupamiento a partir de la unión de tablas -----
# -------------------------------------------------------
# Paso 1: Devolver el título y el género de las películas
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_genero AS genero
	FROM pelicula;

# Paso 2: Agregar el id de los actores que participaron en
# cada película
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_genero AS genero,
        elenco.ele_act_id AS act_id
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;

# Paso 3: Filtrar las películas para dejar solo aquellas
# que sean de género Terror o Acción.
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_genero AS genero,
        elenco.ele_act_id AS act_id
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE pelicula.pel_genero IN ('Terror', 'Acción');

# Paso 4: Agrupar por el género de películas
# y contar cuántos actores hay por género.
SELECT pelicula.pel_genero AS genero,
        COUNT(*) AS actores_genero
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE pelicula.pel_genero IN ('Terror', 'Acción')
    GROUP BY genero;

# En el ejercicio previo, se cuentan todos los registros,
# aunque el mismo actor haya participado en varias
# películas del mismo género. Es decir, se cuentan
# las participaciones totales de los actores en
# películas de cada género.

# Ejercicio: Contar a los actores únicos que han participado
# en cada género de películas. No se cuenta dos veces al
# mismo actor en el mismo género.

# COUNT(DISTINCT ...)
SELECT pelicula.pel_genero AS genero,
        COUNT(DISTINCT elenco.ele_act_id) AS actores_genero
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE pelicula.pel_genero IN ('Terror', 'Acción')
    GROUP BY genero;
# Orden de ejecución:
# 1. FROM - pelicula
# 2. JOINS
#		- INNER - pelicula y elenco
# 3. WHERE - Filtra el resultado de la unión
#		- pel_genero IN ('Terror', 'Acción')
# 4. Funciones no de agregación:
#		- Ninguna
# 4. GROUP BY
#		- Por el género de las películas
# 5. Funciones de agregación:
#		- Aplica DISTINCT
#			- Elimina duplicados en ele_act_id dentro de cada grupo
#		- COUNT - Cuenta el número de registros en cada grupo (género)
# 6. SELECT - Devuelve las columnas solicitada
#		- El género de las películas
#		- Cuenta de registros por género (actores únicos por género)

# Ejercicio: Contar cuántos actores únicos participaron en
# cada clasificación de películas, filtrar para dejar solo
# las clasificaciones con más de 10 actores y ordenar el
# resultado por el número de actores de forma descendente.
# Paso 1:
SELECT pelicula.pel_clasificacion AS clasificacion,
		elenco.ele_act_id AS act_id
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id;

# Paso 2: Agrupamiento
SELECT pelicula.pel_clasificacion AS clasificacion
		#elenco.ele_act_id AS act_id
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	GROUP BY clasificacion;
# Paso 3: Contar
SELECT pelicula.pel_clasificacion AS clasificacion,
        COUNT(*) AS actores_clasificacion
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	GROUP BY clasificacion;

# Paso 4: Quitar duplicados en act_id
SELECT pelicula.pel_clasificacion AS clasificacion,
        COUNT(DISTINCT elenco.ele_act_id) AS actores_clasificacion
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	GROUP BY clasificacion;
# Paso 5: Filtrar los grupos y ordenar
SELECT pelicula.pel_clasificacion AS clasificacion,
        COUNT(DISTINCT elenco.ele_act_id) AS actores_clasificacion
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	GROUP BY clasificacion
		HAVING actores_clasificacion >= 10
	ORDER BY actores_clasificacion DESC;
# Ejercicio: Contar cuántos actores único de cada género (H o M)
# participaron en cada género de películas. Ordenar el resultado
# por el número de actores de forma descendente.
# ¿Cuántas mujeres participaron en cada género de películas?
# ¿Cuántas hombres participaron en cada género de películas?
# Terror M 7
# Terror H 6
# Acción M 10
# Acción H 12
# Paso 1: Títulos y géneros de las películas
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_genero AS genero
	FROM pelicula;

# Paso 2: Qué actores participaron en cada película (ids)
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_genero AS genero,
        elenco.ele_act_id AS act_id
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id;

# Paso 3: Obtener el género de los actores
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_genero AS genero,
        elenco.ele_act_id AS act_id,
        actor.act_genero AS genero_actor
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id;

# Paso 4: Quitar los títulos de las películas y
# los ids de los actores
SELECT pelicula.pel_genero AS genero,
        actor.act_genero AS genero_actor
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id;

# Paso 5: Contar por el género de películas
SELECT pelicula.pel_genero AS genero,
        #actor.act_genero AS genero_actor,
        COUNT(*) AS actores_genero
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id
	GROUP BY genero;
# Paso 6: Contar por el género de los actores
SELECT #pelicula.pel_genero AS genero,
        actor.act_genero AS genero_actor,
        COUNT(*) AS actores_genero_actor
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id
	GROUP BY genero_actor;

# Paso 7: Contar por ambos criterios al mismo tiempo
SELECT pelicula.pel_genero AS genero,
        actor.act_genero AS genero_actor,
        COUNT(*) AS actores_genero_actor
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id
	GROUP BY genero, genero_actor;

# Paso 8: Eliminar duplicados de los grupos
SELECT pelicula.pel_genero AS genero,
        actor.act_genero AS genero_actor,
        COUNT(DISTINCT elenco.ele_act_id) AS actores_genero_actor
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id
	GROUP BY genero, genero_actor;