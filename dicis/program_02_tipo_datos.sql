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


# ---- TIME ----
# MySQL recupera y muestra lo valores de TIME en formato:
#	'HHH:MM:SS'
# Los valores de TIME están entre:
#	'-838:59:59' a '838:59:59'

# La parte de las horas puede ser más grande de 24, porque este
# tipo se puede usar tanto para las horas del día (que son
# inferiores a 24), como para medir un tiempo transcurrido
# (o un intervalor de tiempo) entre dos eventos (que puede
# ser mayor de 24H o incluso negativo).

CREATE TABLE IF NOT EXISTS examen(
	exa_id INT,
    exa_curso VARCHAR(40),
    exa_fecha DATE,
    exa_hora_inicio TIME
);

INSERT INTO examen (exa_id, exa_curso, exa_fecha, exa_hora_inicio)
	VALUES (1, 'Sistemas de Administración de Datos', '2025-09-15', '12:00:00');

INSERT INTO examen (exa_id, exa_curso, exa_fecha, exa_hora_inicio)
	VALUES (1, 'Sistemas de Administración de Datos', '2025-10-20', '900:00:00');
# Error Code: 1292. Incorrect time value: '900:00:00' for
# column 'exa_hora_inicio' at row 1

SELECT * FROM examen;

DROP TABLE examen;

# --------------------------------------------------------------------

# +++++++++++++++++++++++++++++++++++++++
# +    DATOS DE TIPO CADENA (STRING)    +
# +++++++++++++++++++++++++++++++++++++++
# En MySQL los tipos de datos cadena (string) son:
#	- CHAR, VARCHAR, TEXT --> caracteres
#   - BINARY, VARBINARY, BLOB --> bytes

#	- ENUM y SET

# Notas generales:
# 1. Cuando se definen atributos como cadenas de caracteres con CHAR,
# VARCHAR y TEXT, la longitud se interpreta en caracteres.

# 2. Cuando se definen atributos como cadenas binarias con BINARY,
# VARBINARY y BLOB, la longitud se interpreta en bytes.

# 3. Los tipos de cadenas de caracteres se intepretan utilizando
# una tabla de codificación. Un caracter puede necesitar más de 1
# byte para ser representado dependiendo de la tabla utilizada.

# 4. Los tipos binarios son secuencias de bits, no se interprentan
# utilizando una tabla de codificación.

# ---- CHAR y VARCHAR ----
# 1. La longitud de un valor CHAR es FIJA a la longitud definida
# en el atributo.
# La longitud puede estar entre 0 y 255
# Cuando se almacena un valor CHAR, se ajusta hacia la izquierda
# con espacios blancos (o NULL).

# Por ejemplo:
#	tes_atributo CHAR(30)
# Puede contener hasta 30 caracteres.
# Si se ingresan menos caracteres, MySQL rellena la columna con
# espacios en blanco (NULL) a la derecha hasta  completar los
# 30 caracteres.
# Si se ingresan más del límite, MySQL marca error.

# 2. Los valoes de los atributos VARCHAR son cadenas de longitud
# variable. Se almacenan solo los caracteres que se ingresan.
# Las columnas VARCHAR no se ajustan
# La longitud puede estar entre 0 y 65535

/*
Value		| CHAR(4) | Storage Required | VARCHAR(4) | Storage Required
--------------------------------------------------------------------------------
''			| '    '  | 4 bytes			 | ''		  | 1 byte
'ab'		| 'ab  '  | 4 bytes			 | 'ab'		  | 3 bytes
'abcd'		| 'abcd'  | 4 bytes			 | 'abcd'	  | 5 bytes
'abcdefgh'	| ¡Error! | No se almacena	 | ¡Error!    | No se almacena
*/

DROP TABLE coche;

CREATE TABLE IF NOT EXISTS coche(
	coc_id INT,
    coc_marca VARCHAR(10),
    coc_modelo VARCHAR(40),
    coc_color CHAR(10)
);

SELECT *
FROM coche;

INSERT INTO coche (coc_id, coc_marca, coc_modelo, coc_color)
	VALUES (1, 'Volkswagen', 'Passat', 'Negro');

INSERT INTO coche (coc_id, coc_marca, coc_modelo, coc_color)
	VALUES (2, 'General Motors', 'Voyager', 'Azul Marino');
# Error Code: 1406. Data too long for column 'coc_marca' at row 1
# Error Code: 1406. Data too long for column 'coc_color' at row 1

INSERT INTO coche (coc_id, coc_marca, coc_modelo, coc_color)
	VALUES (2, 'General M', 'Voyager', 'Azul');
DROP TABLE coche;

### Notas sobre CHAR y VARCHAR
# 1. Cuando se leen los datos, a CHAR siempre se le quitan los espacios
# (NULL) agregados, pero en disco siempre utilizará el espacio definido.
# 2. CHAR es más rápido de leer/procesar porque ya se sabe la longitud
# de todos los datos de antemano. Mientras que VARCHAR tiene que leer
# la longitud de cada valor guardado.
# 3. CHAR puede ocupar más espacio, si no se almacenan siempre la
# misma cantidad de caracteres en cada valor. Es útil cuando
# los valores del atributo siempre tienen la misma longitud
# (p. ej. RFC, CLABE, C.P., teléfono, etc.)
# 4. VARCHAR utiliza al menos 1 byte extra para indicar la longitud
# real en bytres almacenados: Logitud de la cadena + bytes extra.

# Nota: Si sé cuántos caracteres va a tener mi atributo y siempre
# es la misma longitud, uso CHAR. En otro caso, uso VARCHAR.

# ---- BINARY y VARBINARY ----

# Los tipos BINARY y VARBINARY son similares a CHAR y VARCHAR,
# excepto que almacenan cadenas binarias (secuencias de bits) en
# lugar de cadenas de caracteres.
# La longitud máxima permitida par BINARY y VARBINARY es la misma
# que para CHAR y VACHAR, excepto que la longitud en tipos
# binarios se mide en bytes.

CREATE TABLE IF NOT EXISTS coche(
	coc_id INT,
    coc_marca VARCHAR(10),
    coc_modelo VARCHAR(40),
    coc_color BINARY(10)
);

SELECT * FROM coche;

INSERT INTO coche (coc_id, coc_marca, coc_modelo, coc_color)
	VALUES (1, 'Volkswagen', 'Passat', 'Negro');

# En la tabla de consulta, se observa un BLOB en el color,
# indicando que es una cadena de bits. No está usando la
# tabla de codificación para interpretar la secuencia de bits.

DROP TABLE coche;

# Generalmente los tipos binarios son utilizados para almacenar
# información que no son caracteres entendibles, como por ejemplo:
# imágenes, archivos PDF, documentos DOCX, archivos multimedia, etc.

# aqui poner los archivos q vamos a poner en el blob
SELECT @@global.secure_file_priv # /var/lib/mysql-files/

# ---- TEXT y BLOB ----
# Un atributo TEXT es similar a un VARCHAR en que almacena una
# secuencia variable de caracteres, pero permite una mayor
# cantidad de caracteres.
# Hay 4 subtipos de TEXT:
#	TINYTEXT, TEXT, MEDIUMTEXT y LONGTEXT
# Los valores de TEXT se tratan como cadenas de caracteres usando
# una tabla de codificación (UTF-8)

# Un BLOB es similar a VARBINARY en que almacena una secuencia
# variable de bytes, pero permite una mayor cantidad de bytes.
# Hay 4 subtipos de BLOB:
#	TINYBLOB, BLOB, MEDIUMBLOB, LONGBLOB
# Los valores BLOB se tratan como cadenas binarias (secuencias
# de bits), no se interpretan

/*
Data type				| Storage required
-------------------------------------------
TINYTEXT, TINYBLOB		| L + 1 bytes, where L < 2^8
TEXT, BLOB				| L + 2 bytes, where L < 2^16
MEDIUMTEXT, MEDIUMBLOB	| L + 3 bytes, where L < 2^24
LONGTEXT, LONGBLOB		| L + 4 bytes, where L < 2^32
*/
# Para los tipos TEXT, recordar que un caracter puede ocupar
# más de 1 byte.

CREATE TABLE IF NOT EXISTS coche(
	coc_id INT,
    coc_marca VARCHAR(10),
    coc_modelo VARCHAR(40),
    coc_anio YEAR,
    coc_descripcion MEDIUMTEXT,
    coc_foto LONGBLOB
);

INSERT INTO coche (coc_id, coc_marca, coc_modelo, coc_anio,
					coc_descripcion, coc_foto)
	VALUES (1, 'Volkswagen', 'Passat', 2026,
			'Auto de la nueva línea de sedanes eléctricos de VW',
			LOAD_FILE('C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/vw_passat_2026.jpeg'));

DROP TABLE coche;

### Notas sobre TEXT y BLOB
# 1. El tipo TEXT es útil para almacenar texto largo. Generalmente
# utilizado para almacenar cuadros de descripción (productos),
# notas médicas, cuerpo de artículos (noticias, correos).
# 2. El tipo BLOB es útil para almacenar secuencias largas de bytes.
# p. ej. imágenes grandes, audio, video, etc.

### Notas sobre la carga de archivos.
# 1. Los archivos para cargar con LOAD_FILE deben estar ubicados en el
# servidor (de momento: localhost) y el usuario actual (de momento root)
# debe tener permisos para leerlos (FILE privilege). La carpeta
# de datos está asociada con el servidor.
# C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/
# El servidor no tiene permisos para ver el resto de archivos del S.O.

# 2. Los privilegios se pueden ver desde WorkBench en:
# Server/Users and Privileges/root/Administrative roles --> FILE privilege

# 3. En el localhost, los datos se suelen almacenar en la ruta indicada
# por la variable de entorno de MySQL: secure-file-privilege

# 4. Para saber la ruta definida actualmente en esta variable:
SELECT @@global.secure_file_priv;

# 5. También se puede revisar en WorkBench:
# Server/Status and System variables/System variables --> secure-file-priv



# ---------------------------
# ---- ENUM ----
# ENUM es un objeto de cadena de caracteres con un valor elegido de
# una lista de valores permitidos que se definen de forma explícita
# al crear la tabla.

CREATE TABLE IF NOT EXISTS camisa(
	cam_id INT,
    cam_tipo VARCHAR(30),
    cam_color VARCHAR(15),
    cam_talla ENUM('xch', 'ch', 'm', 'g', 'xg', 'xxg')
);

INSERT INTO camisa (cam_id, cam_tipo, cam_color, cam_talla)
	VALUES (1, 'Polo', 'Azul Marino', 'm');

INSERT INTO camisa (cam_id, cam_tipo, cam_color, cam_talla)
	VALUES (2, 'Cuello V', 'Blanco', 'xl');
# Error Code: 1265. Data truncated for column 'cam_talla' at row 1
# El valor ingresado no existe en la definición del atributo

DROP TABLE camisa;

CREATE TABLE IF NOT EXISTS camisa(
	cam_id INT,
    cam_tipo VARCHAR(30),
    cam_color VARCHAR(15),
    cam_talla ENUM('xch', 'ch', 'm', 'g', 'xg', 'xxg') DEFAULT 'ch'
);

INSERT INTO camisa (cam_id, cam_tipo, cam_color)
	VALUES (1, 'Polo', 'Azul Marino');
# No se da la talla, se toma el valor por DEFAULT

SELECT *
FROM camisa;

DROP TABLE camisa;


# --------------------
# ---- SET ----
# SET es un objeto de cadena de caracteres que puede tener cero o
# más valores, cada uno de los cuales puede elegirse de una lista
# de valores permitidos, la cual se define al crear la tabla.

# Los valores de la columna SET que constan de varios miembros del
# conjunto se especifican separados por coma (,); por lo tanto
# los miembros del conjunto NO PUEDEN CONTENER COMAS en su definición.

CREATE TABLE IF NOT EXISTS noticia(
	not_id INT,
    not_titulo VARCHAR(140),
    not_cuerpo TEXT,
    not_categoria SET('Deportes', 'Espectáculos', 'Policial', 'Finanzas')
);

INSERT INTO noticia (not_id, not_titulo, not_cuerpo, not_categoria)
	VALUES (1, 'La cena de despedida de Lionel Messi en Barcelona',
			'Los jugadores del Barca se dieron cita el domingo por la noche
        en el famoso restaurante Can Pineda de Barcelona. Estuvieron
        acompañados de varias celebridades y se tomaron fotos con
        sus fans que asistieron a la puerta del lugar',
        'Deportes,Espectáculos');

INSERT INTO noticia (not_id, not_titulo, not_cuerpo, not_categoria)
	VALUES (2, 'La cena de despedida de Lionel Messi en Barcelona',
			'Los jugadores del Barca se dieron cita el domingo por la noche
        en el famoso restaurante Can Pineda de Barcelona. Estuvieron
        acompañados de varias celebridades y se tomaron fotos con
        sus fans que asistieron a la puerta del lugar',
        'Deportes,Sociales');
# Error Code: 1265. Data truncated for column 'not_categoria' at row 1
# La categoría 'Sociales' no forma parte de los valores válidos
# definidos en el conjunto.

SELECT *
FROM noticia;

DROP TABLE noticia;

