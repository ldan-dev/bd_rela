# Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
# CURSO: Bases de datos relacionales
# SEMESTRE: 2026 Enero-Junio
# PROFESOR: DR. Juan Carlos Gómez Carranza
# AUTOR: Aviña Neri Leonardo Daniel
# FECHA: 26/03/2026
# DESCRIPCIÓN: select basico

# Read --> Leer, consultar, recuperar (retrieval) datos
# de una (o más) tabla(s) de una BD
# Cuando se construye una instrucción con SELECT se le
# llama query (consulta).

# Nota: La instrucción SELECT recupera datos de una (o más)
# tabla(s) y puede producir como resultado 3 cosas:
#	1. Un único valor (escalar)
#				--> 4641234567
#				--> 5
#				--> Juan
#	2. Un registro (una colección de valores para columnas)
#	--> ('1', 'Raúl Uriel', '4771234567', 'Yeso 224, Col. Estrella', 'ru.s@ugto.mx')
#	3. Una tabla (una colección de registros)
#	--> (('1', 'Raúl Uriel', '4771234567', 'Yeso 224, Col. Estrella', 'ru.s@ugto.mx'),
#		 ('2', 'María', '4649876543', 'Antares 53, Col. Estrella', 'mrh@ugto.mx'),
#		...
# 		)

USE agenda;

# SELECT *
# FROM banco.cliente;

# ----- Leer datos de la tabla contacto
SELECT *
FROM contacto;
# * --> Es un comodín que indica todas las columnas
# Devuelve: Tabla (todas las columnas, todos los registros)

SELECT con_nombre
FROM contacto;
# Recupera la columna con_nombre de todos los registros
# Devuelve: Tabla (1 columna, todos los registros)

SELECT con_nombre, con_telefono
FROM contacto;
# Recupera las columnas con_nombre y con_telefono de
# todos los registros
# Devuelve: Tabla (2 columnas, todos los registros)

SELECT con_nombre, con_direccion, con_telefono
FROM contacto;
# Recupera las columnas indicadas en el orden indicado
# de todos los registros
# Devuelve: Tabla (3 columnas, todos los registros)
# El orden indicado para las columnas en SELECT es
# el orden en el que se recuperan tiene menú contextual

# ----- Leer datos de la tabla cita
SELECT *
FROM cita;
# Recupera todas las columnas (*) de todos los registros
# de cita
# Devuelve: Tabla (todas las columnas, todos los registros)

SELECT cit_fecha, cit_lugar
    FROM cita;
# Recupera las columnas cit_fecha, cit_lugar de
# todos los registros de cita
# Devuelve: Tabla (2 columnas, todos los registros)

SELECT cit_hora, cit_fecha, cit_lugar
    FROM cita;
# Cambiando el orden de las columnas al recuperarlas
# Devuelve: Tabla (3 columnas, todos los registros)

# -----------------
# ----- WHERE -----
# -----------------
# En los ejemplos previos estamos indicando qué columnas
# queremos recuperar (y el orden)

# También podemos indicar qué registros queremos recuperar,
# utilizando la sección WHERE

# WHERE [condición]
# [condición] es una expresión lógica que se debe evaluar
# como verdadera para cada registro que se quiera recuperar

# El uso de SELECT con WHERE es similar a utilizar un ciclo
# FOR, donde se itera sobre cada registro y éste se evalúa
# con la condición definida.
# 	- Si el registro cumple con la condición, se devuelven su
#		columnas solicitadas
#	- Si el registro NO cumple con la condición, se ignora

SELECT *
    FROM contacto
    WHERE con_nombre = 'Jéssica Luna';
# Recupera todas las columnas (*) para los
# registros que tengan 'Jéssica Luna' en con_nombre
# Devuelve: Registro (todas las columnas)

SELECT con_nombre, con_telefono, con_correo
    FROM contacto
    WHERE con_nombre = 'Jéssica Luna';
# Recupera las columnas indicadas para los
# registros que tengan 'Jéssica Luna' en con_nombre
# Devuelve: Registro (3 columnas)

SELECT con_telefono
    FROM contacto
    WHERE con_nombre = 'Jéssica Luna';
# Recupera la columna con_telefono para los
# registros que tengan 'Jéssica Luna' en con_nombre
# Devuelve: Escalar (1 columna, 1 registro)

SELECT *
    FROM cita
    WHERE cit_fecha = '2026-03-11';
# Recupera todas las columnas (*) para los
# registros que tengan '2026-03-11' en cit_fecha
# Devuelve: Registro (todas las columnas)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha = '2026-03-11';
# Recupera la columnas indicadas para los
# registros que tengan '2026-03-11' en cit_fecha
# Devuelve: Registro (3 columnas)

#### Nota:
# [condición] - la expresión lógica de la condición
# se construye utilizando operadores y operandos.
# Los operadores pueden ser de dos tipos:
#	1. Binarios: usan 2 operandos
#	2. Unarios: usan 1 operando


# -----------------------------------------------

# ----- OPERADORES PARA EXPRESIONES LÓGICAS -----

# -----------------------------------------------

# ----- Operadores de comparación -----

# Comparan dos operandos de acuerdo con su valor

# =			Igual (funciona con prácticamente cualquier tipo de dato)

# <> o !=	Diferente de (funciona con prácticamente cualquier tipo de dato)
# <			Menor que (funciona con tipos numéricos y fechas)
# >			Mayor que (funciona con tipos numéricos y fechas)
# <=		Menor o igual que (funciona con tipos numéricos y fechas)
# >=		Mayor o igual que (funciona con tipos numéricos y fechas)

SELECT con_nombre, con_telefono, con_correo
    FROM contacto
    WHERE con_nombre != 'Jéssica Luna';

# Recupera las columnas indicadas para los
# registros que NO tengan 'Jéssica Luna' en con_nombre
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha != '2026-03-11';

# Recupera las columnas indicadas para los
# registros que NO tengan la fecha '2026-03-11' en cit_fecha
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha < '2026-03-11'; # fechas anteriores

# Recupera las columnas indicadas para los
# registros que tengan una fecha anterior a '2026-03-11'
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha <= '2026-03-11';
# Recupera las columnas indicadas para los
# registros que tengan una fecha anterior o igual a '2026-03-11'
# Devuelve: Tabla (3 columnas, varios registros)


SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha > '2026-03-11';
# Recupera las columnas indicadas para los
# registros que tengan una fecha posterior a '2026-03-11'
# Devuelve: Tabla (3 columnas, varios registros)


SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha >= '2026-03-11';
# Recupera las columnas indicadas para los
# registros que tengan una fecha posterior o igual a '2026-03-11'
# Devuelve: Tabla (3 columnas, varios registros)


# --------------------------------------

# ----- Operadores de pertenecia -----

# Evalúan si un operando está dentro de una lista de valores o
# de un rango de valores.

# BETWEEN 	Funciona con tipos numéricos y fechas y horas ( INCLUSIVO)
# IN		Funciona con prácticamente cualquier tipo de dato

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha BETWEEN '2026-03-01' AND '2026-03-31';

# Recupera las columnas indicadas para los
# registros que tengan una fecha entre los límites dados
# Nota: Este operador es INCLUSIVO, incluye los límites indicados
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha IN ('2026-03-15', '2026-05-02', '2026-04-10');

# Recupera las columnas indicadas para los
# registros que tengan una fecha que sea igual a alguno de los valores
# indicados en el conjunto
# Devuelve: Tabla (3 columnas, varios registros)

SELECT con_nombre, con_telefono, con_correo
    FROM contacto
    WHERE con_nombre IN ('Eduardo Peña', 'Sofía Lara', 'Úrsula Domínguez');

# Recupera las columnas indicadas para los
# registros que tengan un nombre que sea igual a alguno de los valores
# indicados en el conjunto
# Devuelve: Tabla (3 columnas, varios registros)

# Nota:
# BETWEEN evalúa sobre un rango de valores
# IN evalúa que el valor sea igual a alguno del conjunto


####

# ----- Operadores lógicos -----

# Unir dos o más expresiones lógicas (que devuelven VERDADERO/FALSO)
# AND	y
# OR	o
# NOT 	no
# IS NULL
# IS NOT NULL

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE (cit_fecha >= '2026-05-02')
      AND (cit_hora > '12:00:00');

# Recupera las columnas indicadas para los
# registros que tengan una fecha posterior o igual a '2026-05-02'
# y que además tengan una hora posterior a '12:00:00'
# Devuelve: Tabla (3 columnas, varios registros)


SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE (cit_fecha = '2026-04-18')
       OR (cit_fecha > '2026-05-20');

# Recupera las columnas indicadas para los
# registros que tengan una fecha igual a '2026-04-18'
# O que tengan una fecha posterior a '2026-05-20'
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE NOT (cit_fecha >= '2026-04-18');

# Recupera las columnas indicadas para los
# registros que tengan NO tengan una fecha posterior a '2026-04-18'
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_con_id IS NULL;

# Recupera las columnas indicadas para los
# registros que NO tengan un contacto
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_con_id IS NOT NULL;

# Recupera las columnas indicadas para los
# registros que tengan un contacto
# Devuelve: Tabla (3 columnas, varios registros)

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE ((cit_fecha < '2026-04-18') AND (cit_hora > '10:00:00'))
       OR ((cit_fecha > '2026-05-01') AND (cit_hora > '12:00:00'));

# Recupera las columnas indicadas para los

# registros que cumplan con las condiciones

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE (cit_fecha BETWEEN '2026-04-18' AND '2026-05-20')
        AND (cit_hora > '10:00:00');

# Nota:
# Tener cuidado cuando se construyen las expresiones lógicas (condiciones)
# con los operadores lógicos.
# Los operadores AND y OR son binarios - Usan dos operandos

# El operador NOT es unario - Usa un operando
# Los operadores IS NULL y IS NOT NULL son unarios - Usan un operando
# Los operadores lógicos utilizan como operandos valores lógicos

# VERDADERO/FALSO
# V/F AND V/F
# V/F OR V/F
# NOT V/F

# cit_fecha = '2025-09-23' OR '2025-05-17' OR '2025-10-17';

# ¡ERROR!

# Una condición se debe construir con 3 elementos

# [operando] [operador] [operando]

# (cit_fecha = '2025-09-23') OR (cit_fecha = '2025-05-17')

#			V/F								V/F

#							V/F

#	OR (cit_fecha = '2025-10-17')

#			V/F


###### LIKE

# ----- Operador string: LIKE -----

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_lugar = 'Plaza Vía Alta, Salamanca';

# Recupera las columnas para las citas
# que tengan lugar en 'Plaza Vía Alta, Salamanca'

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_lugar LIKE 'Plaza%';

# Evalúa cit_lugar (debe ser una cadena - VARCHAR, CHAR, TEXT, DATE, TIME,
# DATETIME) por un patrón.

# Si el patrón se evalúa como verdadero, regresa el registro.
# El patrón en LIKE debe estar compuesto por caracteres y
# comodines (%, _)
# En este caso, el comodín '%' considera cualquier string,
# y el patrón busca si el string a evaluar inicia con 'Plaza'

# El resultado del operador LIKE es boolean (True/False)
# Nota sobre los comodines:
# - El comodín '%' considera cualquier string (cualquier cantidad
# de caracteres), incluido el caracter nulo.
# - El comodín '_' considera cualquier caracter (solo 1 caracter)
# No considera el caracter nulo.

### Ejemplo de patrones:

# 'Plaza%'		--> Palabra 'Plaza', cualquier cosa
# '_Plaza'		--> Un caracter, palabra 'Plaza'
# '%Plaza%'		--> Cualquier cosa, palabra 'Plaza', cualquier cosa (incluido el caracter nulo)
# '_Plaza_'		--> Un caracter, palabra 'Plaza', un caracter (no incluye el caracter nulo)
# '__Plaza__' 	--> Dos caracteres, palabra 'Plaza', dos caracteres
# '___Plaza___'	--> Tres caracteres, palabra 'Plaza', tres caracteres
# '___Plaza_'	--> Tres caracteres, palabra 'Plaza', un caracter
# '___Plaza%'	--> Tres caracteres, palabra 'Plaza', cualquier cosa (inluyendo el caracter nulo)

#------------------------------------------------------------------------------------------

# cit_lugar			'%Alta'		'_Alta'		'%Alta%'	'_Alta_'	'__Alta__' 	'___Alta_'
# ------------------------------------------------------------------------------------------
# 'Vía Alta'			T			F			T			F			F			F
# 'aAlta'				T			T			T			F			F			F
# 'Vía Alta Zaragoza'	F			F			T			F			F			F
# 'bbAltabb'			F			F			T			F			T			F

SELECT con_nombre, con_telefono, con_correo
    FROM contacto
    WHERE con_nombre LIKE '%ez';
# Recupera las columnas para los contactos
# que tengan un nombre que termine en 'ez'

SELECT con_nombre, con_telefono, con_correo
FROM contacto
WHERE con_nombre LIKE '%ana%';

# Recupera las columnas para los contactos
# que tengan un nombre que contenga el string 'ana'
# Negación de LIKE

SELECT con_nombre, con_telefono, con_correo
FROM contacto
WHERE con_nombre NOT LIKE '%ana%';

# Recupera las columnas para los contactos
# que tengan un nombre que NO contenga el string 'ana'


# Nota: El operador LIKE no es case sensitive

# No distingue mayúsculas de minúsculas

SELECT con_nombre, con_telefono, con_correo
    FROM contacto
    WHERE con_nombre LIKE '%ANA%';

# Funciona igual que arriba
SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha BETWEEN '2026-03-01' AND '2026-03-31';

# Recupera las columnas para las citas
# que tengan una fecha en el rango dado.
## También podemos comparar como strings

SELECT cit_fecha, cit_hora, cit_lugar
    FROM cita
    WHERE cit_fecha LIKE '____-03-__';

# Recupera las columnas para las citas
# que tengan una fecha que contengan un 03 en
# el mes (citas en marzo, sin importar el año)

SELECT cit_fecha, cit_hora, cit_lugar
FROM cita
WHERE cit_fecha LIKE '2026-03-__';

# Recupera las columnas para las citas
# que tengan una fecha que contengan un '2026-03-'
# (citas en marzo de 2026)

SELECT cit_fecha, cit_hora, cit_lugar
FROM cita
WHERE cit_fecha LIKE '%03%';

# Recupera las columnas para las citas
# que tengan una fecha que contengan un '03'
# en cualquier posición: año, mes, día

# Nota: También se puede utilizar sobre
# tipos TIME, DATETIME, TIMESTAMP, que se
# ingresan como cadenas.


##### DISTINCT

# ------------------------------------------------------
# ----- Recuperar registros diferentes (distintos) -----
# ------------------------------------------------------

# Eliminar registros repetidos del resultado de la consulta
SELECT cit_hora
FROM cita;

# Recupera la hora de todas las citas
# Recuperar las horas únicas de las citas

SELECT DISTINCT cit_hora
FROM cita;

# Recupera la hora de las citas
# pero solo los valores únicos (distintos)

## Nota: DISTINCT funciona a nivel de registro

# TOD0 el registro debe ser diferente

SELECT cit_hora, cit_lugar
FROM cita;

# Recupera la hora y lugar de todas las citas
SELECT DISTINCT cit_hora, cit_lugar
FROM cita;

# Recupera la hora y lugar de todas las citas
# pero solo los registros únicos (distintos)

####

# ----------------------------------------------------------
# ----- Uso de 2 funciones básicas (string) con SELECT -----
# ----------------------------------------------------------

SELECT con_nombre, con_correo, con_direccion, con_telefono

FROM contacto;

#### CONCAT

# Concatenación de columnas

SELECT CONCAT(con_nombre, '-----', con_correo),

       CONCAT(con_direccion, '+++++', con_telefono)

FROM contacto;

# Se concatenan 2 pares de atributos de tipo VARCHAR/CHAR/DATE/TIME/DATETIME

# Se forma una tabla temporal con 2 columnas generadas a partir

# de las funciones. Estas columnas llevan por nombre el mismo

# de la función

# 1. CONCAT(con_nombre, '-----', con_correo)

# 2. CONCAT(con_direccion, '+++++', con_telefono)

### Usar un alias para cambiar el nombre de las columnas

# El alias se puede aplicar a columnas resultantes de una función

# o a columnas directas de las tablas.

# El alias cambia el nombre de forma temporal, solamente

# durante la ejecución de la consulta.

SELECT CONCAT(con_nombre, '-----', con_correo) AS nombre_correo,

       CONCAT(con_direccion, '+++++', con_telefono) AS dir_tel

FROM contacto;

#### SUBSTR

# Extrae un substring (pedacito) de un string

SELECT con_telefono

FROM contacto;

SELECT SUBSTR(con_telefono, 1, 3)

FROM contacto;

# Extrae un substring de 3 caracteres
# a partir de la posición 1 de con_telefono

# Sintaxis: SUBSTR(str, pos, n)
#	str: El string original (con_telefono)
#	pos: La posición a partir de la cual extraer el substring
#		(empieza a contar en 1)
#	n: El número de caracteres a extraer para el substring

## Usando un alias para cambiar el nombre de la columna

SELECT SUBSTR(con_telefono, 1, 3) AS lada
    FROM contacto;

# Recupera las distintas ladas de los teléfonos

SELECT DISTINCT SUBSTR(con_telefono, 1, 3) AS lada
    FROM contacto;

# Nota: Las funciones anteriores se aplican sobre cada

# registro de la tabla como en un ciclo FOR

# Agregando la sección WHERE

SELECT DISTINCT SUBSTR(con_telefono, 1, 3) AS lada,
        con_nombre AS nombre
    FROM contacto
    WHERE con_nombre LIKE '%ez';

# Recupera las ladas de los teléfonos de los contactos

# cuyo nombre termine en 'ez'

# Cambia los nombres de las columnas usando alias

# Nota: Los alias NO SE PUEDEN usar en la sección WHERE

SELECT DISTINCT SUBSTR(con_telefono, 1, 3) AS lada,
                con_nombre AS nombre
FROM contacto
WHERE nombre LIKE '%ez'; # ¡ERROR!

# Con fechas
SELECT SUBSTR(cit_fecha, 1, 4) AS anio,
		SUBSTR(cit_fecha, 6, 2) AS mes,
		SUBSTR(cit_fecha, 9, 2) AS dia
	FROM cita;
# Extrae los componentes de las fechas de forma separada
# Usando WHERE
SELECT SUBSTR(cit_fecha, 1, 4) AS anio,
		SUBSTR(cit_fecha, 6, 2) AS mes,
		SUBSTR(cit_fecha, 9, 2) AS dia
	FROM cita
    WHERE SUBSTR(cit_fecha, 6, 2) = '03';
# Citas para el mes de marzo de cualquier año

SELECT SUBSTR(cit_fecha, 1, 4) AS anio,
		SUBSTR(cit_fecha, 6, 2) AS mes,
		SUBSTR(cit_fecha, 9, 2) AS dia
	FROM cita
    WHERE SUBSTR(cit_fecha, 1, 4) = '2026'
		AND SUBSTR(cit_fecha, 6, 2) = '03';
# Citas para el mes de marzo de 2026


SELECT SUBSTR(cit_fecha, 1, 4) AS anio,
		SUBSTR(cit_fecha, 6, 2) AS mes,
		SUBSTR(cit_fecha, 9, 2) AS dia
	FROM cita
    WHERE SUBSTR(cit_fecha, 6, 2) > '03';
# Citas posteriores a marzo de cualquier año