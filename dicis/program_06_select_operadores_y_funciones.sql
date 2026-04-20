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