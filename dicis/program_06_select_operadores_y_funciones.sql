-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/20/26
-- DESCRIPCIÓN: SELECT operadores y funciones

# ----------------------------------
# ----- Operadores aritméticos -----
# ----------------------------------
# Operador		| Descripción
# ------------------------------------
# %, MOD		| Módulo (residuo)
# *				| Multiplicación
# +				| Suma
# -				| Resta
# -				| Cambio de signo (resta uitaria)
# /				| División
# DIV			| División entera (cociente)
USE catalogo_peliculas;

# Suma
SELECT (ele_salario + 100000) AS total
	FROM elenco;
# A cada registro en su columna ele_salario le suma el valor dado

# Resta
SELECT (ele_salario - 100000) AS total
	FROM elenco;

# Cambio de signo (resta unitaria)
SELECT -ele_salario AS negativo
	FROM elenco;

# Multiplicación
SELECT (ele_salario * 0.16) AS iva
	FROM elenco;

# División
SELECT (ele_salario / 1.16) AS neto
	FROM elenco;

# División entera
SELECT (ele_salario DIV 1.16) AS neto
	FROM elenco;

# Módulo
SELECT (ele_salario % 1.16) AS residuo_1,
		(ele_salario MOD 1.16) AS residuo_2
	FROM elenco;

# Agregando un WHERE
SELECT (ele_salario * 0.16) AS iva
	FROM elenco
    WHERE ele_categoria = 'Soporte';
# Nota: Las operaciones se aplican sobre cada registros
# de la consulta (como en un FOR).



# ---------------------------------
# ----- Funciones matemáticas -----
# ---------------------------------
# ROUND(x, d) --> Redondea x a d decimales, si d no se indica, el default es 0
SELECT ROUND(ele_salario / 1.16) AS neto, # Redondea a 0 decimales (si > 0.5 hacer al sig. entero)
		ROUND(ele_salario / 1.16, 2) AS neto_2 # Redondea a 2 decimales
	FROM elenco;

# SQRT(x) --> Raíz cuadrada x
SELECT SQRT(ele_salario) AS raiz
	FROM elenco;

# Combinando funciones
SELECT ROUND(SQRT(ele_salario), 2) AS raiz
	FROM elenco;
# Redondea la raíz cuadrada a 2 decimales

# Agregando un WHERE
SELECT ROUND(SQRT(ele_salario), 2) AS raiz
	FROM elenco
    WHERE ele_categoria = 'Protagónico';

SELECT SQRT(-ele_salario) AS raiz
	FROM elenco;
# Nota: Cuando la función queda indeterminada
# sobre el argumento, devuelve NULL

SELECT SQRT(ele_personaje) AS raiz
	FROM elenco;
# Nota: Cuando se le pasa un tipo de dato diferente
# a la función, devuelve 0




###########
# --------------------------------

# ----- Funciones agregación -----

# --------------------------------

# Se aplican sobre un conjunto/grupo de valores

# Comúnmente se utilizan en conjunto con GROUP BY

# para trabajar con grupos de datos.

# Este tipo de funciones devuelve un escalar (un valor

# numérico sencillo) para cada grupo de datos.

SELECT *
	FROM actor;

## COUNT(columna) --> Cuenta el número de registros en la consulta
#					Funciona con cualquier tipo de dato
#					Cuenta cuando el valor de las columnas indicadas
#					NO SEA NULL

SELECT COUNT(*) AS cuenta
	FROM actor;

# Devuelve un escalar

SELECT COUNT(act_pais) AS cuenta
	FROM actor;

# *  Todas las columnas
# COUNT(*) - Si hay un valor no NULL en cualquier columna, lo cuenta
# COUNT(act_pais) - Debe tener un valor en la columna act_pais para
#		que lo cuente

# Agregando un WHERE

SELECT COUNT(act_pais) AS cuenta
	FROM actor
    WHERE act_pais = 'Reino Unido';

# Devuelve un escalar
# 1. FROM --> actor
# 2. WHERE --> Filtra a los actores por el país dado
# 3. COUNT() --> Cuenta sobre el resultado del filtrado
# 4. SELECT --> Devuelve el resultado de la función

# Agregando un DISTINCT

SELECT COUNT(DISTINCT act_pais) AS cuenta
	FROM actor;

# 1. FROM
# 2. DISTINCT --> Seleccina los registros distintos en act_pais
# 3. COUNT --> Cuenta los valores resultantes del DISTINCT
# 4. SELECT --> Devuelve el resultado de la función

# Agregando un WHERE

SELECT COUNT(DISTINCT act_pais) AS cuenta
	FROM actor
    WHERE act_genero = 'M';

# 1. FROM
# 2. WHERE --> Filtrar los registros por el género 'H'
# 3. DISTINCT --> Selecciona los registros distintos del resultado del filtrado act_pais
# 4. COUNT --> Cuenta los valores resultantes del DISTINCT
# 5. SELECT --> Devuelve el resultado de la función

## MAX() --> Devuelve el valor máximo de un grupo (números y fechas/horas)
## MIN() --> Devuelve el valor mínimo de un grupo (números y fechas/horas)

SELECT MAX(ele_salario) AS maximo,
		MIN(ele_salario) AS minimo
	FROM elenco;

# 1. FROM
# 2. MAX, MIN - Calcula los valores máximo (escalar) y mínimo (escalar)
# 3. SELECT - Devuelve el resultado de la función
# Agregando un WHERE

SELECT MAX(ele_salario) AS maximo,
		MIN(ele_salario) AS minimo
	FROM elenco
    WHERE ele_categoria = 'Soporte';

# 1. FROM
# 2. WHERE - Filtra los registro por la categoría Soporte
# 3. MAX, MIN - Calcula los valores máximo (escalar) y mínimo (escalar)
#			sobre el resultado del filtrado
# 4. SELECT - Devuelve el resultado de la función

# Con fechas

SELECT MAX(pel_fecha_estreno) AS fecha_maxima,
		MIN(pel_fecha_estreno) AS fecha_minima
	FROM pelicula;

# Agregando un WHERE

SELECT MAX(pel_fecha_estreno) AS fecha_maxima,
		MIN(pel_fecha_estreno) AS fecha_minima
	FROM pelicula
    WHERE pel_genero = 'Terror';

## SUM() --> Devuelve la suma de los valores de un grupo (numéricos)

SELECT SUM(ele_salario) AS suma
	FROM elenco;

# 1. FROM
# 2. SUM - Suma los valores de la columna
# 3. SELECT - Devuelve el resultado de la función

# Agregando un WHERE

SELECT SUM(ele_salario) AS suma
	FROM elenco
    WHERE ele_categoria = 'Protagónico';

# 1. FROM
# 2. WHERE - Filtra los registros por la categoría protagónico
# 3. SUM - Suma los valores de la columna después del filtrado
# 4. SELECT - Devuelve el resultado de la función

## AVG() --> Devuelve el promedio de los valores de un grupo (numéricos)
## STD() --> Devuelve la desviación estándar de los valores de un

#			grupo (numéricos)
SELECT AVG(ele_salario) AS promedio,
		STD(ele_salario) AS desviacion
	FROM elenco;

# 1. FROM
# 2. AVG, STD - Calcula el promedio (escalar) y la std (escalar)
# 3. SELECT - Devuelve el resultado de la función

# Combinando con ROUND

SELECT ROUND(AVG(ele_salario), 2) AS promedio,
		ROUND(STD(ele_salario), 2) AS desviacion
	FROM elenco;

# Redondea el resultado de las funciones a 2 decimales
# Agregando un WHERE

SELECT ROUND(AVG(ele_salario), 2) AS promedio,
		ROUND(STD(ele_salario), 2) AS desviacion
	FROM elenco
    WHERE ele_categoria = 'Soporte';

# 1. FROM
# 2. WHERE - Filtra los registros por la categoría Soporte
# 3. AVG, STD - Calcula el promedio (escalar) y la std (escalar)
#			sobre el resultado del filtrado
# 3. SELECT - Devuelve el resultado de las funciones


#####################

# ------------------------------------------------
# ----- Funciones para cadenas de caracteres -----
# ------------------------------------------------
# CHAR_LENGTH(s) --> Devuelve la longitud de la cadena s
#					en caracteres
SELECT act_nombre AS nombre,
		CHAR_LENGTH(act_nombre) AS longitud
	FROM actor;

# Agregando un WHERE
SELECT act_nombre AS nombre,
		CHAR_LENGTH(act_nombre) AS longitud
	FROM actor
    WHERE act_pais = 'Reino Unido';

# LENGTH(s) --> Devuelve la longitud de la cadena s
#				en bytes
SELECT act_nombre AS nombre,
		LENGTH(act_nombre) AS longitud_bytes
	FROM actor;

SELECT CHAR_LENGTH('hola');
SELECT LENGTH('😀😀😀😀');

# Agregando un WHERE
SELECT act_nombre AS nombre,
		LENGTH(act_nombre) AS longitud_bytes
	FROM actor
    WHERE act_pais = 'Australia';

# Diferencia:
# La longitud en caracteres es independiente de la tabla de codificación
# que se utilice (UTF-8)
# La logintud en bytes depende de la tabla de codificación que se use
# Un caracter, puede usar más de 1 byte

## CONCAT(s1, s2, s3, ...)
# Devuelve la concatenación de s1, s2, s3, ...
SELECT CONCAT(act_nombre, '----', act_nombre_real,
				'++++', act_pais) AS concatenacion
	FROM actor;
# 1. FROM
# 2. CONCAT - Concatena las cadenas dadas
# 3. SELECT - Devuelve el resultado

# Agregando un WHERE
SELECT CONCAT(act_nombre, '----', act_nombre_real,
				'++++', act_pais) AS concatenacion
	FROM actor
    WHERE act_pais = 'Canadá';
# 1. FROM
# 2. WHERE
# 3. CONCAT
# 4. SELECT

## CONCAT_WS(separator, s1, s2, s3, ...)
# Devuelve la concatenación de s1, s2, s3, ...
# utilizando un separador definido entre cadenas
SELECT CONCAT_WS('---', act_nombre, act_nombre_real, act_pais) AS concatenacion
	FROM actor
    WHERE act_pais = 'Canadá';
# 1. FROM
# 2. WHERE
# 3. CONCAT_WS
# 4. SELECT

## FORMAT(x, d)
# Devuelve el número x en formato ##,###,###.##
# redondeado a d decimales
SELECT ele_personaje AS personaje,
		FORMAT(ele_salario, 2) AS salario
	FROM elenco;
# FORMAT --> transforma el número a string

## LOWER(s) --> Devuelve s convertido a minúsculas
## UPPER(s) --> Devuelve s convertido a mayúsculas
SELECT act_nombre AS original,
		LOWER(act_nombre) AS minusculas,
        UPPER(act_nombre) AS mayusculas
	FROM actor;
# Agregando un WHERE
SELECT act_nombre AS original,
		LOWER(act_nombre) AS minusculas,
        UPPER(act_nombre) AS mayusculas
	FROM actor
    WHERE act_genero = 'M';

## REVERSE(s) --> Devuelve la cadena s invertida
SELECT act_nombre AS original,
		REVERSE(act_nombre) AS invertido
	FROM actor
    WHERE act_genero = 'M';

## REPLACE(s, f, t)
# Reemplaza en s las ocurrencias de f por t
SELECT act_nombre AS original,
		REPLACE(act_nombre, 'er', '----- Hola -----') AS modificado
	FROM actor;

## SUBSTR(s, p, n)
# Devuelve el substring de la cadena s, iniciando en p
# (inicia en 1) y extrayendo n caracteres.
SELECT act_nombre AS original,
		SUBSTR(act_nombre, 5, 3) AS pedacito,
        # Extrae 3 caracteres a partir de la posición 5
        SUBSTR(act_nombre, 5) AS pedacito_2,
        # Extrae desde la posición 5 hasta el final
        SUBSTR(act_nombre, 1, 5) AS pedacito_3
        # Extrae 5 caracteres a partir de la posición 1
        # (los primeros 5 caracteres)
	FROM actor;

# Combinando funciones
SELECT SUBSTR(act_nombre, 5) AS pedacito,
		CHAR_LENGTH(SUBSTR(act_nombre, 5)) AS longitud
	FROM actor;

SELECT MAX(CHAR_LENGTH(SUBSTR(act_nombre, 5))) AS maximo
	FROM actor;
# 1. FROM
# 2. SUBSTR - Extra la subcadenas
# 3. CHAR_LENGTH - Longitud de las subcadenas
# 4. MAX  - Máxima longitud de las subcadenas



#############

# --------------------------
# ----- Función casteo -----
# --------------------------

# CAST(exp AS type) Convierte exp a un tipo de dato definido

SELECT ele_salario AS salario,
		CAST(ele_salario AS CHAR(12)) AS conversion
	FROM elenco;

SELECT ele_salario AS salario,
		CAST(ele_salario AS CHAR(5)) AS conversion
	FROM elenco;

SELECT act_nombre AS nombre,
		CAST(act_nombre AS DECIMAL(10,2)) AS conversion
	FROM actor;

# Nota:
# El resultado de una función cuando no se puede aplicar
# me puede dar:
#	0 - Si le paso un tipo de dato inválido
#	NULL - Si la función queda indeterminada

# -----------------------------------
# ----- Funciones de fecha/hora -----
# -----------------------------------

# Estas funciones trabajan con las fechas del calendario y las
# horas del día (cuando corresponda - DATETIME)

# ADDDATE(f, d) Agrega d días a la fecha f

SELECT act_fecha_nacimiento AS original,
		ADDDATE(act_fecha_nacimiento, 7) AS final
	FROM actor;

# Agrega 7 días a la fecha de nacimiento
# CURRENT_DATE() Devuelve la fecha actual en formato 'YYYY-MM-DD'
# Devuelve un escalar (un solo valor)
# Se toma la fecha del sistema

SELECT CURRENT_DATE() AS fecha_actual;

# NOW() Devuelve la fecha y la hora actuales en formato
# 'YYYY-MM-DD hh:mm:ss'
# Devuelve un escalar

SELECT NOW() AS ahora;

# DATE(exp) Extrae la fecha de exp DATETIME

SELECT NOW() AS actual,
		DATE(NOW()) AS fecha;

# YEAR(exp) Extrae el año de una expresión DATETIME/DATE

SELECT act_fecha_nacimiento AS fecha,
		YEAR(act_fecha_nacimiento) AS anio
	FROM actor;

# MONTH(exp) Extrae el mes de una expresión DATETIME/DATE

SELECT act_fecha_nacimiento AS fecha,
		YEAR(act_fecha_nacimiento) AS anio,
        MONTH(act_fecha_nacimiento) AS mes
	FROM actor;

# DAY(exp) Extrae el día de una expresión DATETIME/DATE

SELECT act_fecha_nacimiento AS fecha,
		YEAR(act_fecha_nacimiento) AS anio,
        MONTH(act_fecha_nacimiento) AS mes,
        DAY(act_fecha_nacimiento) AS dia
	FROM actor;

# TIME(exp) Extrae la parte de tiempo de una expresión DATETIME

SELECT NOW() AS actual,
		TIME(NOW()) AS tiempo;

# HOUR(time) Extrae la hora de TIME/DATETIME
# Para horas del día el rango es entre 0 y 23
# en formato de 24H
# Para valores de tiempo, el rango puede ser más grande

SELECT NOW() AS actual,
		TIME(NOW()) AS tiempo,
        HOUR(NOW()) AS hora;

# MINUTE(time) Extrae el minuto de TIME/DATETIME

SELECT NOW() AS actual,
		TIME(NOW()) AS tiempo,
        HOUR(NOW()) AS hora,
        MINUTE(NOW()) AS minuto;

# SECOND(time) Extrae el segundo de TIME/DATETIME

SELECT NOW() AS actual,
		TIME(NOW()) AS tiempo,
        HOUR(NOW()) AS hora,
        MINUTE(NOW()) AS minuto,
        SECOND(NOW()) AS segundo;

# DATEDIFF(exp1, exp2)

# Devuelve la diferencia en días entre exp1 y exp2

# saber cuantos dias lleva vividos
SELECT act_fecha_nacimiento AS fecha,
		CURRENT_DATE() AS hoy,
        DATEDIFF(CURRENT_DATE(), act_fecha_nacimiento) AS diferencia
	FROM actor;

# DAYNAME(date) Devuelve el nombre del día de la semana

# para date (inglés)

SELECT act_fecha_nacimiento AS fecha,
		DAYNAME(act_fecha_nacimiento) AS dia_semana
	FROM actor;

# DAYOFWEEK(date) Devuelve el índice del día de la semana

# para date, con el domingo como día 1

SELECT act_fecha_nacimiento AS fecha,
		DAYOFWEEK(act_fecha_nacimiento) AS num_dia_semana
	FROM actor;

# WEEK(date) Devuelve el número de la semana del año
# para date
SELECT act_fecha_nacimiento AS fecha,
		WEEK(act_fecha_nacimiento) AS num_semana
	FROM actor;

# MONTHNAME(date) Devuelve el nombre del mes para date (inglés)

SELECT act_fecha_nacimiento AS fecha,
		MONTHNAME(act_fecha_nacimiento) AS mes
	FROM actor;

# DAYOFYEAR(date) Devuelve el índice del día del año en
# un rango de 1 a 366

SELECT act_fecha_nacimiento AS fecha,
		DAYOFYEAR(act_fecha_nacimiento) AS dia_del_anio
	FROM actor;

# DATE_ADD(date, INTERVAL exp units)
# Agrega la cantidad exp de unidades de tiempo a date

# DATE_SUB(date, INTERVAL exp units)
# Resta la cantidad exp de unidades de tiempo a date

SELECT act_fecha_nacimiento AS fecha,
        # Agrega 1 año a la fecha
		DATE_ADD(act_fecha_nacimiento, INTERVAL 1 YEAR) AS nuevo_1,

        # Resta 3 semanas a la fecha
        DATE_SUB(act_fecha_nacimiento, INTERVAL 3 WEEK) AS nuevo_2,

        # Agrega 2 años y 4 meses a la fecha
        DATE_ADD(act_fecha_nacimiento, INTERVAL '2-4' YEAR_MONTH) AS nuevo_3

	FROM actor;
