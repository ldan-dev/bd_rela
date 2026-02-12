-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/12/26
-- DESCRIPCIÓN: tipos de datos
# ++++++++++++++++++++++++++++++++++++++++++++++
# +                TIPO DE DATOS			   +
# +                  EN MYSQL                  +
# ++++++++++++++++++++++++++++++++++++++++++++++

# +++++++++++++++++++++++++
# +    DATOS NUMÉRICOS    +
# +++++++++++++++++++++++++
# MySQL admite dos clases de datos numéricos: exactos y aproximados
# 1. Hay dos subtipos de datos exactos:
#		INT, DECIMAL
#	La palabra INTEGER = INT
#	Las palabras DEC = FIXED = DECIMAL

# 2. Hay dos subtipos de datos aproximados
#		FLOAT, DOUBLE
#	La palabra REAL = DOUBLE PRECISION = DOUBLE

# El tipo INT se divide en subtipos

# ---- TIPOS ENTEROS ----

# MySQL puede manejar los siguienes subtipos de enteros:

/*

Tipos     | Bytes | Valor mínimo con signo | Valor mínimo sin signo | Máximo valor con signo | Máximo valor sin signo |

---------------------------------------------------------------------------------------------------------------------

TINYINT   |   1   |          -128          |             0          |           127          |            255         |

SMALLINT  |   2   |          -32768        |             0          |           32767        |            65535       |

MEDIUMINT |   3   |          -8388608      |             0          |           8388607      |            16777215    |

INT       |   4   |          -2147483648   |             0          |           2147483647   |            4294967295  |

BIGINT    |   5   |          -2^63         |             0          |           (2^63)-1     |            (2^64)-1    |

*/

# Para indicar un entero sin signo se usa el modificador USIGNED

# Este modificador SOLO funciona con los enteros.

# Si no se indica el modificador, por default el tipo siempre

# tendrá signo

CREATE DATABASE IF NOT EXISTS demo;

USE demo;

CREATE TABLE IF NOT EXISTS producto(
	pro_id INT,
    pro_cantidad MEDIUMINT UNSIGNED

);

INSERT INTO producto (pro_id, pro_cantidad)
	VALUES (1, 20);

INSERT INTO producto (pro_id, pro_cantidad)
	VALUES (2, 4294967295);

# Error Code: 1264. Out of range value for column 'pro_cantidad' at row 1
# El valor dado está fuera de rango para el tipo definido.

DROP TABLE producto;



# ---- TIPO DECIMAL ----

# El tipo DECIMAL almacena valores de datos numéricos exactos con
# punto decimal.

# Este tipo se utiliza cuando es importante preservar la precisión
# exacta, por ejemplo con datos monetarios.
# Cuando se declara un atributo DECIMAL, se indica la precisión
# y la escala

CREATE TABLE IF NOT EXISTS puesto_trabajo(
	pue_id INT,
    pue_salario DECIMAL(5, 2)
);

# 5 es la precisión
# 2 es la escala
# La precisión indica el número total de dígitos (significativos)
# que se almacenan (incluyendo los decimales).
# 3 enteros + 2 decimales

# La escala representa el número de dígitos después del
# punto decimal que se almacenan

# En el ejemplo se pueden almacenar valores entre:
# -999.99 a 999.99
# 5 dígitos en total
# 2 de los cuales son decimales

INSERT INTO puesto_trabajo (pue_id, pue_salario)
	VALUES (1, 900.25);

INSERT INTO puesto_trabajo (pue_id, pue_salario)
	VALUES (2, 1500.85);

# Error Code: 1264. Out of range value for column 'pue_salario' at row 1

DROP TABLE puesto_trabajo;


# ---- TIPOS FLOTANTES (APROXIMADOS) ----
# Los tipos FLOAT y DOUBLE representan valores de datos numéricos
# aproximados con punto decimal.
# FLOAT es un número de punto flotante de precisión sencilla.

# MySQL usa 4 bytes para almacenarlos (32 bits).
# DOUBLE es un número de punto flotante de precisión doble.
# MySQL usa 8 bytes para almacenarlos (64 bits).

CREATE TABLE IF NOT EXISTS producto(
	pro_id INT,
    pro_cantidad MEDIUMINT UNSIGNED,
    pro_peso FLOAT, # Valor de punto flotante sencillo
    pro_ancho DOUBLE # Valor de punto flotante doble
);

INSERT INTO producto (pro_id, pro_cantidad, pro_peso, pro_ancho)
	VALUES (1, 20, 100.20, 2002.25567);

DROP TABLE producto;

# Notas sobre tipos flotantes:

# 1. Debido a que los valores de punto flotante son aproximados y no
# almacenados como valores exactos, si se intenta tratarlos como
# exactos en comparaciones, puede haber problemas de inconsistencia.

# IF pro_peso = 100.25 THEN

#	...

# --> Como pro_peso es aproximado, puede que la condición se cumpla
# sin que realmente sea el valor deseado.

# 2. Adicionalmente, estos tipos están sujetos a dependencias de
# implementación o de plataforma.

#### Con respecto a los tipos con punto decimal (DECIMAL, FLOAT/DOUBLE)

# 1. Si se está construyendo una BD para alguna aplicación de
# ingeniería o científica (p. ej. control de vuelos, central nuclear,
# simulación de dispositivos, etc.) y es necesario realizar un
# gran número de operaciones complicadas (p. ej. cálculo de matrices,
# operaciones trigonométricas, análisis de datos, etc.), los datos
# de tipo flotante (aproximados) suelen ser más adecuados, ya que
# son más rápidos de procesar y ocupan menos espacio que los datos
# exactos (DECIMAL).

# 2. Si se está construyeno una BD para alguna aplicación de
# finanzas, bancos, negocios, administración, comercio, escuelas,
# hospitales, etc. el tipo DECIMAL suele ser más adecuado.

# ==== COMENTARIOS SOBRE TIPOS NUMÉRICOS ====

# 1. Los tipos numéricos se utilizan para guardar atributos que
# se pueden medir (peso, altura, masa, ancho, etc.) o
# contar (dinero, semestres, número de páginas, registros, etc.).

# 2. Es importante determinar la escala de las medidas o las
# cuentas para utilizar el tipo numéricos adecuado. Usar un
# tipo adecuado ayuda en la eficiencia de gestión y cálculo de
# los datos. También ayuda con el manejo eficiente del espacio
# de almacenamiento.

# 3. Los datos numéricos deben tener siempre una unidad de medida
# (kg, m, páginas, semestres, años, dólares, registros, etc.)
# Siempre debemos ser explícitos con la unidad utilizada
# (emplear COMMENT para indicar la unidad).

# 4. Las columnas AUTO_INCREMENT siempre deben ser de tipo entero
# (cuentan registros).

# --------------------------------------------------------------------

# +++++++++++++++++++++++++++++++++
# +    DATOS DE FECHA Y TIEMPO    +
# +++++++++++++++++++++++++++++++++
# Los tipos de datos de fecha y tiempo son:
#	DATE, DATETIME, TIMESTAMP, YEAR y TIME

# Cada tipo temporal tiene un rango de valores válidos

# --- DATE, DATETIME y TIMESTAMP ----
# Tipos que trabajan con fechas
# Se manejan como strings cuando se gestionan, pero
# internamente MySQL los trata como fechas.

# DATE es un tipo que se utiliza para valores con una
# parte de fecha, pero sin una parte de tiempo.
# MySQL recupera y muestra los valores DATE en formato:
#	'YYYY-MM-DD'
# El rango admitido para DATE es
#	'1000-01-01' a '9999-12-31'

# DATETIME es un tipo que se utiliza para valores que
# tienen partes de fecha y tiempo.
# MySQL recupera y muestra los valores DATETIME en formato:
#	'YYYY-MM-DD HH:MM:SS'
# El rango admitido para DATETIME es:
#	'1000-01-01 00:00:00' a '9999-12-31 23:59:59'

# TIMESTAMP (sello temporal) es un tipo que se utiliza para
# valores que contienen partes de fecha y tiempo.
# TIMESTAMP tiene un rango de:
#	'1970-01-01 00:00:01' UTC a '2038-01-19 03:14:07' UTC
CREATE TABLE IF NOT EXISTS producto(
	pro_id INT,
    pro_cantidad MEDIUMINT UNSIGNED,
    pro_fecha_ultima_compra DATE, # Cuándo se adquirió por última vez
    pro_fecha_no_inventario DATETIME, # Cuando nos quedamos sin inventario
    pro_fecha_modificacion TIMESTAMP # Fecha de modificación del registro en la BD
);

INSERT INTO producto (pro_id, pro_cantidad, pro_fecha_ultima_compra,
						pro_fecha_no_inventario, pro_fecha_modificacion)
	VALUES (1, 0, '2025-05-21', '2025-08-31 14:14:45',
				'2025-08-31 14:14:45');
DROP TABLE producto;

### Notas sobre tipos fecha:
# 1. El tipo TIMESTAMP es afectado por las configuraciones/ajustes
# de la zona horaria (p. ej. CDMX, New York, London, etc.)
# 2. DATE y DATETIME son constantes.
# 3. TIMESTAMP utiza 4 bytes para almacenarse,
# DATETIME utiliza 8 bytes, por lo tanto TIMESTAMP se puede indexar
# más rápido.

# ==== Sugerencias ====
# 1. Si se desea almacenar el valor de una fecha específica,
# utilizar DATE o DATETIME.
# 2. Si se desea almacenar una fecha/hora para realziar seguimientos
# de posibles cambios en la BD, utilizar TIMESTAMP.

# TIMESTAMP representa un punto específico en el tiempo
# para la ubicación del usuario.

# ---- YEAR ----
# Es un tipo de 1 byte que se utiliza para representar valores anuales.
# Se puede declarar de dos formas:
#	1. Como un string de 4 caracteres numéricos en un rango de:
#			'1901' a '2155'
# 	2. Como un entero positivo con valores entre:
#			1901 a 2155

CREATE TABLE IF NOT EXISTS coche(
	coc_id INT,
    coc_marca VARCHAR(50),
    coc_modelo VARCHAR(40),
    coc_anio YEAR
);

INSERT INTO coche (coc_id, coc_marca, coc_modelo, coc_anio)
	VALUES (1, 'Volkswagen', 'Passat', '2025'),
			(2, 'Mazda', 'Mazda 3', 2025);

INSERT INTO coche (coc_id, coc_marca, coc_modelo, coc_anio)
	VALUES (3, 'Nissan', 'Versa', 2225);
# Error Code: 1264. Out of range value for column 'coc_anio' at row 1

SELECT *
FROM coche;

DROP TABLE coche;