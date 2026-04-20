-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/20/26
-- DESCRIPCIÓN: Order by y Limit

USE agenda;

# --------------------
# ----- ORDER BY -----
# --------------------

SELECT *
	FROM contacto;

SELECT SUBSTR(con_telefono, 1, 3) AS lada
	FROM contacto;

# El orden en el que SELECT recupera los datos, no
# siempre es consistente. Generalmente, devuelve
# los resultados de acuerdo con el orden de
# inserción u ordenados de forma ascendente
# por la primera columna.

# No hay una garantía de que el orden vaya a ser
# siempre el mismo. Esto depende de cómo MySQL está
# recuperando los datos, de acuerdo a lo que considere
# más eficiente.

# ORDER BY cambia el orden de recuperación de los datos
# Sintaxis
# ORDER BY [columna_1] [ASC|DESC],
#			[columna_2] [ASC|DESC]
#			...
# Ordena el resultado de la consulta de acuerdo con
# una o más columnas
# Por default el ordenamiento es ASC (ascendente)
# (menor a mayor)
# Alternativa: DESC (descendente) (mayor a menor)

SELECT cit_fecha, cit_hora, cit_lugar
	FROM cita
    ORDER BY cit_fecha;
# Ordena el resultado de la consulta por cit_fecha
# Si no se indica el tipo de ordanamiento (ASC|DESC)
# siempre será ASC

SELECT cit_fecha, cit_hora, cit_lugar
	FROM cita
    ORDER BY cit_fecha DESC;
# Cambia el orden a DESC

SELECT cit_fecha, cit_hora, cit_lugar
	FROM cita
    ORDER BY cit_fecha, cit_hora DESC;
# Ordena el resultado de la consulta:
#	- Primero por cit_fecha (ASC)
# 	- Segundo por cit_hora (DESC)
# Aplica una jerarquía de ordenamiento

# ----- Incluyendo el WHERE
# ORDER BY va después del WHERE

# Además agregamos alias para las columnas
SELECT cit_fecha AS fecha, cit_hora AS hora, cit_lugar AS lugar
	FROM cita
    WHERE cit_lugar = 'Antea Lifestyle Center, Qro'
    ORDER BY fecha DESC, hora ASC;
# 1. Recupera las columnas indicadas de cita
# 2. Filtrar aquellas citas que sean del lugar 'Centro'
# 3. Ordenar el resultado primero por fecha (DESC)
# y luego por hora (ASC)

# Nota: El alias de las columnas se puede utilizar en varias
# secciones del SELECT, pero no en todas. P. ej. WHERE
# NO PERMITE UTILIZAR ALIAS.

# Agregando más condiciones al WHERE
SELECT cit_fecha AS fecha, cit_hora AS hora, cit_lugar AS lugar
	FROM cita
    WHERE (cit_lugar = 'Antea Lifestyle Center, Qro')
		AND (cit_hora BETWEEN '10:00:00' AND '15:00:00')
    ORDER BY fecha DESC, hora ASC;

# Usando una función
SELECT con_nombre AS nombre,
		SUBSTR(con_telefono, 1, 3) AS lada
	FROM contacto
    WHERE con_nombre LIKE '%ez'
    ORDER BY lada DESC;

# Usando el DISTINCT
SELECT SUBSTR(con_telefono, 1, 3) AS lada
	FROM contacto
    WHERE con_nombre LIKE '%ez'
    ORDER BY lada DESC;

SELECT DISTINCT SUBSTR(con_telefono, 1, 3) AS lada
	FROM contacto
    WHERE con_nombre LIKE '%ez'
    ORDER BY lada DESC;
# Recupera las ladas únicas (distintas) de los
# contactos cuyo nombre termina en 'ez' y el resultado
# lo ordena por la lada de forma DESC


# -----------------
# ----- LIMIT -----
# -----------------
# Limitar el número de registros a recuperar en una consulta

# Sintaxis:
# LIMIT [n_1, [n_2]]
# Con solo n_1, recupera los primeros n_1 registros
# a partir del registro 0
# Si se dan n_1 y n_2, el primero número indica la posición
# del primer registros a recuperar (iniciando en 0)
# y el segundo número indica el máximo número de registros
# a recuperar (pueden ser menos, si ya no hay más por
# recuperar)

SELECT *
	FROM cita
    LIMIT 3;
# Recupera los 3 primeros registros de la consulta

SELECT *
	FROM cita
    LIMIT 2, 5;
# Recupera 5 registros (n_2) de la consulta, a partir
# de la posición 2 (n_1) (iniciando en 0)

# Nota: CUIDADO, no hay una garantía de que siempre se vayan
# a recuperar los mismos registros. Esto depende de cómo
# es que MySQL esté recuperando/ordenando internamente
# los datos.

SELECT *
	FROM contacto
    LIMIT 2, 5;

SELECT SUBSTR(con_telefono, 1, 3) AS lada
	FROM contacto
    LIMIT 2, 5;

# Si se quiere tener un orden garantizado para limitar
# los registros a recuperar, es mejor utilizar primero
# un ORDER BY

SELECT *
	FROM contacto
    ORDER BY con_nombre
    LIMIT 2, 5;

SELECT SUBSTR(con_telefono, 1, 3) AS lada
	FROM contacto
    ORDER BY con_nombre
    LIMIT 2, 5;
# 1. Recupera las columnas de contacto
# 2. Ordena el resultado por con_nombre (ascendente)
# 3. Limita el resultado a 5 registros a partir de la
#	posición 2

# ----- Orden en la sintaxis de las secciones del SELECT
# SELECT [DISTINCT]
# FROM
# JOINs - Uniones
# WHERE
# GROUP BY
# HAVING
# ORDER BY
# LIMIT

SELECT con_nombre, con_telefono, con_correo
	FROM contacto
    WHERE con_correo LIKE '%ugto.mx'
    ORDER BY con_nombre DESC
    LIMIT 2, 3;

# SQL es un lenguaje declarativo. Especifica lo que quiero
# pero no se indica como hacerlo.
# A diferencia de los lenguajes imperativos (Python, C, C++, R,
# Java, JS, etc.) que indican la secuencia exacta de instrucciones
# de cómo realizar algo.

# ----- Orden de ejecución de SELECT

# 1. FROM
# 2. [JOINs - Uniones]
# 3. WHERE
# 4. GROUP BY
# 5. HAVING
# 6. DISTINCT
# 7. SELECT
# 8. ORDER BY
# 9. LIMIT