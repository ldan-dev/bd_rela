-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 1/26/26
-- DESCRIPCIÓN: Crear una BD para control de la info de una agenda con contactos e índices

# Nota: todos los cambios y operaciones en una BD SON PERMANENTES!

# 1. Crear el edificio donde pondremos las tablas
# NO SE PUEDE CREAR UNA BD MÁS DE UNA VEZ

CREATE DATABASE IF NOT EXISTS agenda; # IF NOT EXISTS -> evita crear si ya existe
# CREATE DATABASE agenda; # 1007] Can't create database 'agenda'; database exists

USE agenda; # "abrir" la bd

# poner tablas en la bd
# Tablas:
#  Independientes: No tienen FK
#  Dependientes: SÍ tienen FK

# las primeras tablas que se crean son las independientes

CREATE TABLE IF NOT EXISTS contacto(
    con_id INT NOT NULL AUTO_INCREMENT,
    con_nombre VARCHAR(50) NOT NULL ,
    con_telefono CHAR(10) NOT NULL ,
    con_direccion VARCHAR(60),
    con_correo VARCHAR(25) NOT NULL ,
    PRIMARY KEY (con_id), #definicion de PK
    INDEX idx_nombre (con_nombre), # crear el index para indexar el atributo con_nombre
    UNIQUE uni_telefono (con_telefono), # crear el index y restringuir el atrinuto con_telefono
    UNIQUE uni_correo(con_correo)
);

# crear tablas dependientes

CREATE TABLE IF NOT EXISTS cita(
    ci_id INT NOT NULL AUTO_INCREMENT ,
    ci_lugar VARCHAR(60) NOT NULL ,
    ci_fecha DATE NOT NULL ,
    ci_hora TIME NOT NULL,
    ci_con_id INT,

    PRIMARY KEY (ci_id),
    INDEX idx_fecha(ci_fecha), # indice simple (1 columna)
    INDEX idx_fechahora(ci_fecha, ci_hora), # índice compuesto (2 o más columnas)

    CONSTRAINT fk_con_ci # generar una restriccion
        FOREIGN KEY (ci_con_id) # llave foranea en la tabla local
        REFERENCES contacto(con_id) # llave primaria en tabla referenciada
);

# ALTER TABLE contacto

INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo) VALUES
                     ('','','','');

######

# PK artificial: la crea el sistema (INT AUTO_INCREMENT)
# PK natural: hacer que el PK sea el correo o asi

# ------------
# - NOT NULL -
# ------------
# No permite valores nulos (vacíos) en el atributo.
# Al insertar registros en la tabla, SE TIENE QUE DAR UN VALOR
# en esa columna, si no, marca error.

# NULL no es cero ni cadena vacía, significa "no hay valor" o "desconocido".

# Si no se especifica, las columnas permiten NULL por defecto

# ------------------
# - AUTO_INCREMENT -
# ------------------
# Indica que el atributo es un contador que
# se incrementa en 1 de forma automática cuando se inserta un
# registro/fila en la tabla.

# con_id		con_nombre
# ----------------------------
# 1				Juan		<- El 1 se genera automáticamente
# 2				Ana			<- El 2 se genera automáticamente

# No es necesario ingresar el valor para la columna AUTO_INCREMENT

# NOTA IMPORTANTE: En una tabla, SOLO puede haber UN atributo
# que tenga la propiedad AUTO_INCREMENT, y ese atributo DEBE SER
# la llave primaria.

# El valor de un atributo AUTO_INCREMENT nunca decrementa

# con_id
# --------
# 1
# 			Se elimina el registro 2
# 3
# 4
# 5			El siguiente registro insertado toma el valor de 5

# También es posible insertar un valor dado para un atributo
# AUTO_INCREMENT. Cuando se hace esto, la columna toma el valor
# dado y la secuencia de incremento se ajusta automáticamente
# al siguiente valor generado después del valor más
# grande de la columna

# con_id
# -------
# 1		Valor generado
# 2		Valor generado
# 3		Valor generado
# 100	Valor dado por el usuario
# 101	Valor generado <-- Ajustado con el valor máximo de la columna

# ------------------
# - Tipos de datos -
# ------------------
# INT tipo entero (con signo) dentro de un cierto rango

# VARCHAR(50) tipo string (cadena de caracteres) con longitud variable
# y con un máximo de caracteres permitdos (50 es el máximo).

# DATE: Es un tipo de dato particular de SQL para el manejo de fechas:
#		Formato: 'YYYY-MM-DD' --> '2026-01-29'

# TIME: Es un tipo de dato particular de SQL para el manejo de horas/tiempos:
#		Formato: 'HHH:MM:SS' --> '12:57:00'.
#		Mide las horas del día (24H), pero también cantidades de tiempo
#		(¿Cuánto tiempo dura una película?)

# Los tipo DATE y TIME se ingresan y se pueden manejar como si
# fueran strings, pero internamente MySQL los maneja como
# fechas y horas.

# La ventaja de estos tipos, es que SQL permite manejarlos como
# un tod0 y hacer operaciones con ellos.

# p. ej.
# 1. Calcular la diferencia en días entre dos fechas
# 2. Calcular el tiempo transcurrido entre dos horas
# 3. Sumar una cantidad de días a una fecha

# SQL hace los ajustes automáticos de acuerdo con las fechas
# del calendario.
# p. ej.
# 1. Si sumo días a una fecha, y hay un cambio de año/mes,
# SQL hace el cambio de forma automática
# 2026-01-29 + 15 días = 2026-02-12

# ---------

# - INDEX -

# ---------

# Crea un índice con los atributos indicados.

# Como el índice de un libro.

# 1. Crea una nueva tabla que se almacena al inicio de la BD.

# 2. La tabla tiene el nombre que le damos (p. ej. idx_nombre).

# 3. La tabla contiene los valores de los atributos ordenados, y

# la liga a la PK en la tabla principal.

# --- Ejemplo 1:

# Tabla: contacto

# con_id 	con_nombre		con_telefono	con_correo

# ------------------------------------------------------------

# 1			Raúl Uriel		4771234567		ru.s@ugto.mx

# 2			María			4649876543		mrh@ugto.mx

# 3			Helio González	4641457896		hr@gmail.com

# 4			Zair Pedro		4648759635		zp@ugto.mx

# 5			Emilio Martínez	4795876935		emy@gmail.com

# 6			Paola Melendez	4641287846		pam@ugto.mx

# 7			Helio González	4648759789		hgy@gmail.com

# 8			Raúl Uriel		4428756985		raul.a@gmail.com

# INDEX idx_nombre (con_nombre)

# Tabla: idx_nombre

# con_nombre			[pk]

# ------------------------------

# Emilio Martínez		5

# Helio González		[3, 7]

# María					2

# Paola Melendez		6

# Raúl Uriel			[1, 8]

# Zair Pedro			4

# La tabla está ordenada alfabéticamente por el atributo con_nombre

# 1. Los índices sirven para acelerar las búsquedas (consultas) sobre

# una tabla.

# 2. Hay que tener cuidado con cuáles atributos se seleccionan como índices,

# porque cada índice ocupa espacio adicional en la base de datos.

# 3. No es conveniente indexar cada uno de los atributos.

# Es mejor decidir cuáles son los atributos más útiles para buscar.

# (p. ej. de forma más frecuente buscamos un contacto por su nombre

# y no por su dirección).

# --- Ejemplo 2:

# Tabla: cita

# cit_id	cit_lugar	cit_fecha	cit_hora	cit_con_id

# ---------------------------------------------------------

# 1			Altacia		2026-01-29	10:00:00	1

# 2			Galerías	2026-01-25	15:00:00	NULL

# 3			Altacia		2026-03-03	10:00:00	2

# 4			Altacia		2026-03-03	11:00:00	1

# 5			Centro		2026-02-24	10:00:00	2

# 6			Vía Alta	2026-01-29	12:00:00	3

# 7			Centro		2026-02-17	16:00:00	5

# 8			Centro		2026-02-17	10:00:00	8

# 9			Altacia		2026-03-03	12:00:00	6

# INDEX idx_fecha (cit_fecha)

# Tabla: idx_fecha

# cit_fecha			[pk]

# ------------------------------

# 2026-01-25		2

# 2026-01-29		[1, 6]

# 2026-02-17		[7, 8]

# 2026-02-24		5

# 2026-03-03		[3, 4, 9]

# La tabla está ordenada cronológicamente por cit_fecha


# ----------

# - UNIQUE -

# ----------

CREATE TABLE aña(
    id INT AUTO_INCREMENT NOT NULL PRIMARY KEY ,
    email VARCHAR(40) UNIQUE
);

# Crea un índice único con los atributos indicados.

# Esto ayuda a que no haya valores repetidos en los atributos

# indicados.

# 1. Crea una nueva tabla que se almacena al inicio de la BD.

# 2. La tabla tiene el nombre que le damos (p. ej. uni_correo).

# 3. La tabla contiene los valores de los atributos ordenados, y

# la liga a la PK en la tabla principal. Cada valor solo apunta

# a una PK.

# 4. Cuando se van insertar más datos, los valores se

# buscan en la tabla del índice UNIQUE para ver si ya existen.

# --> Si ya existen --> ¡Error!

# --- Ejemplo 1:

# Tabla: contacto

# con_id 	con_nombre		con_telefono	con_correo

# ------------------------------------------------------------

# 1			Raúl Uriel		4771234567		ru.s@ugto.mx

# 2			María			4649876543		mrh@ugto.mx

# 3			Helio González	4641457896		hr@gmail.com

# 4			Zair Pedro		4648759635		zp@ugto.mx

# 5			Emilio Martínez	4795876935		emy@gmail.com

# 6			Paola Melendez	4641287846		pam@ugto.mx

# 7			Helio González	4648759789		hgy@gmail.com

# 8			Raúl Uriel		4428756985		raul.a@gmail.com

# UNIQUE uni_correo (con_correo)

# Tabla: uni_correo

# con_correo		[pk]

# ------------------------------

# emy@gmail.com		5

# hgy@gmail.com		7

# hr@gmail.com		3

# mrh@ugto.mx		2

# pam@ugto.mx		6

# raul.a@gmail.com	8

# ru.s@ugto.mx		1

# zp@ugto.mx		4

# La tabla está ordenada alfabéticamente por el atributo con_correo

# Si quiero insertar un nuevo contacto:

# ('Pamela Gutierrez', '2225874589', 'pam@ugto.mx')

# 1. Busca el valor del correo ('pam@ugto.mx') en la tabla

# del índice uni_correo.

# 2. Si el valor existe --> ¡Error de duplicado! y los datos no se insertan

# --- Ejemplo 2:

# Tabla: cita

# cit_id	cit_lugar	cit_fecha	cit_hora	cit_con_id

# ---------------------------------------------------------

# 1			Altacia		2026-01-29	10:00:00	1

# 2			Galerías	2026-01-25	15:00:00	NULL

# 3			Altacia		2026-03-03	12:00:00	2

# 4			Altacia		2026-03-03	11:00:00	1

# 5			Centro		2026-02-24	10:00:00	2

# 6			Vía Alta	2026-01-29	12:00:00	3

# 7			Centro		2026-02-17	16:00:00	5

# 8			Centro		2026-02-17	10:00:00	8

# 9			Altacia		2026-03-03	10:00:00	6

# UNIQUE uni_fecha_hora (cit_fecha, cit_hora)

# Tabla: uni_fecha_hora

# cit_fecha			cit_hora		[pk]

# ----------------------------------------

# 2026-01-25		15:00:00		2

# 2026-01-29		10:00:00		1

# 2026-01-29		12:00:00		6

# 2026-02-17		10:00:00		8

# 2026-02-17		16:00:00		7

# 2026-02-24		10:00:00		5

# 2026-03-03		10:00:00		9

# 2026-03-03		11:00:00		4

# 2026-03-03		12:00:00		3

# La tabla está ordenada cronológicamente: primero

# por fecha, después por hora.

# Si quiero insertar una nueva cita

# ('Galerías', '2026-01-25', '12:00:00', 6)

# 1. Busca los valores conjuntos de fecha y hora ('2026-01-25', '12:00:00')

# en la tabla del índice uni_fecha. Ambos, no solo uno.

# 2. En este caso, solo la fecha está repetida, pero la combinación

# de (fecha, hora) no existe. --> Se insertan los datos

# Si quiero insertar una nueva cita

# ('Centro', '2026-02-24', '10:00:00', 1)

# 1. Busca los valores conjuntos de fecha y hora ('2026-02-24', '10:00:00')

# en la tabla del índice uni_fecha. Ambos, no solo uno.

# 2. En este caso, la combinación fecha y hora ya existe

#	--> ¡Error de duplicado! y los datos no se insertan

# ------------------

# - Llave primaria -

# ------------------

# La funcionalidad de una llave primaria - PRIMARY KEY (PK) -

# es identificar de manera única a cada registro de la tabla.

# p. ej. El NUA de los estudiantes podría ser una PK, ya que

# identifica de forma única a cada estudiante de la universidad.

# NOTA IMPORTANTE: TODA tabla DEBE tener una llave primaria definida.

# --> Integridad de entidades

# La PK tiene dos propiedades:

#	1. Debe ser única: NO puede haber dos valores repetidos en esa columna

#	2. NO acepta valores NULL: En la definición del(os) atributo(s) que

#		forman la PK, debe aparecer la propiedad NOT NULL

# Cuando se define la PK, se deben indicar los atributos (1 o más) que la

# conforman. La PK también es un índice con la propiedad de unicidad:

# no hay valores repetidos en esa columna.

# UNIQUE y PRIMARY KEY son parecidos, la diferencia es que UNIQUE

# si permite valores NULL.

# En la definición de la tabla solo puede haber un PRIMARY KEY,

# pero puedo tener muchos UNIQUE.

# Cuando el atributo que forma la PK es de tipo INT y tiene la propiedad

# AUTO_INCREMENT, se llama 'Llave primaria artificial'

# --> Es una llave cuyos valores son generados de forma automática por

# el sistema.

# Cuando la PK se forma con un solo atributo --> Llave primaria simple

# Cuando la PK se forma con dos o más atributos --> Llave primaria compuesta
 # -----------------
# - Llave foránea -
# -----------------
# La llave foránea (FK) es una restricción (CONSTRAINT) de referencia,
# para mantener la INTEGRIDAD REFERENCIAL.
# Esto significa que para poder insertar un valor en un atributo
# que es la FK, ese valor debe existir en la tabla
# de referencia.

# En este caso, para poder insertar un valor en cita en
# cit_con_id, ese valor debe existir en la tabla contacto
# en con_id, o puede ser NULL, si así se define el atributo
# cit_con_id.

# --- Ejemplo:
# Tabla: contacto
# con_id 	con_nombre		con_telefono	con_correo
# ------------------------------------------------------------
# 1			Raúl Uriel		4771234567		ru.s@ugto.mx
# 2			María			4649876543		mrh@ugto.mx
# 3			Helio González	4641457896		hr@gmail.com
# 4			Zair Pedro		4648759635		zp@ugto.mx
# 5			Emilio Martínez	4795876935		emy@gmail.com
# 6			Paola Melendez	4641287846		pam@ugto.mx
# 7			Helio González	4648759789		hgy@gmail.com
# 8			Raúl Uriel		4428756985		raul.a@gmail.com

# Tabla: cita
# cit_id	cit_lugar	cit_fecha	cit_hora	cit_con_id
# ---------------------------------------------------------
# 1			Altacia		2026-01-29	10:00:00	1
# 2			Galerías	2026-01-25	15:00:00	NULL
# 3			Altacia		2026-03-03	12:00:00	2
# 4			Altacia		2026-03-03	11:00:00	1
# 5			Centro		2026-02-24	10:00:00	2
# 6			Vía Alta	2026-01-29	12:00:00	3
# 7			Centro		2026-02-17	16:00:00	5
# 8			Centro		2026-02-17	10:00:00	8
# 9			Altacia		2026-03-03	10:00:00	6

# Todos los valores en cit_con_id en la tabla cita existen
# en con_id en la tabla contacto (o son NULL). En este caso,
# el valor NULL en cit_con_id indica que tenemos una cita
# sin un contacto asignado.

# Si intento insertar:
# ('Centro', '2026-04-03', '10:00:00', 13)
# --> ¡Error! El valor 13 no existe en la columna con_id en contacto

# Cuando tenemos dos tablas unidas por una FK:
# 1. Tabla que contiene la FK: Tabla dependiente/hijo (child)
# 2. Tabla que contiene la PK: Tabla padre (parent)

# Nota: El tipo de dato de la FK en la tabla hijo
# debe ser el mismo que el de la PK en la tabla padre

# --- Determinar el tipo de liga/relación entre las tablas
# Tabla padre: contacto (aporta la PK)
# Tabla hijo: cita (tiene la FK)

# En la tabla hijo:
# - Llave primaria (cit_id)
# - Llave foránea que conecta con la tabla padre (cit_con_id)

# En la tabla hijo:
# - ¿La llave foránea es la misma que la llave primaria?
# ---> se genera una liga uno a uno.
# - ¿La llave foránea NO es la misma que la llave primaria?
# ---> se genera una liga uno a muchos.

# --> Tengo una liga uno a muchos

# Lado uno: Tabla padre (contacto)
# Lado muchos: Tabla hijo (cita)
# --> De manera coloquial: Un contacto tiene muchas citas,
#					una cita, está asociada a solo un contacto.


# La FK por definición también forma un índice, con
# el nombre que le hayamos puesto a la restricción (fk_con_cit).

# El índice de la FK, no es UNIQUE: permite valores
# repetidos. En este caso, el mismo contacto aparece en varias
# citas.

# --- Tipos de índices
# INDEX, UNIQUE, PK, FK:
# 1. Los índices formados por un solo atributo --> Sencillos (simples)
# 2. Los índices formados por dos o más atributos --> Compuestos