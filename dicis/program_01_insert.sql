-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 1/29/26
-- DESCRIPCIÓN: DML --> Intrucción INSERT

# ----
# -------------------
# -- DML ---
# -------------------
# DATA MANIPULATION LANGUAGE

# Este sublenguaje lo usamos para crear y manipular (gestionar) los DATOS
# dentro de la estructura de una BD que ya creamos.

# - La estructura de la BD se crea (casi siempre) SOLO UNA VEZ y se
# modifica algunas (pocas) veces.

# - La manipulación (gestión) de los datos ocurre tod0 el tiempo.

# En DML hay cuatro operaciones:
# Create, Read, Update y Delete --> CRUD
# Create --> INSERT
# Read --> SELECT
# Update --> UPDATE
# Delete --> DELETE

# ------------------
# INSERT INTO
# ------------------
# Insertar, crear datos a una tabla de una BD

# Cuando se tienen tablas ligadas a través de una llave
# foránea, se genera una jerarquía.
#	La tabla que tiene la PK --> Tabla padre
# 	La tabla que tiene la FK --> Tabla hija

# Una tabla padre, puede ser tabla hija de otra tabla

# Nivel de dependencia
#    -														  +
#    0					1				   2 				  3
# tabla_1 --padre--> tabla_2 --padre--> tabla_3 --padre--> tabla_4

# NOTA IMPORTANTE: Debemos insertar primero los datos en las tablas que
# tengan menor nivel de dependencia. Ya que las tablas más dependientes,
# necesitan información de las tablas menos dependientes (a través
# de las llaves foráneas).

# insertar datos en conctacto
USE agenda;

INSERT INTO contacto(con_nombre, con_telefono, con_direccion, con_correo) VALUES
                    ('Raúl Uriel','4771234567','Yeso 224, estrella','ru.s@ugto.mx');

# Data truncation: Data too long for column 'con_telefono' at row ERROR AL INSERTAR
INSERT INTO contacto(con_nombre, con_telefono, con_direccion, con_correo) VALUES
                    ('Maria','462 111 8790','Avenida siempre viva','mary.an@ugto.mx');

INSERT INTO contacto(con_nombre, con_telefono, con_direccion, con_correo) VALUES
                    ('Maria','4621118790','Avenida siempre viva','mary.an@ugto.mx');

-- Insertar varios registros al mismo tiempo con la misma instrucción
INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
	VALUES ('Zair Pedro', '4648759635', 'Zapata 23, Col. Centro', 'zp@ugto.mx'),
			('Emilio Martínez', '4795876935', 'Brisas 123, Col. Mares', 'emy@gmail.com'),
            ('Helio González', '4641457896', 'Hidalgo 34, Col. Centro', 'hr@gmail.com'),
            ('Paola Melendez', '4641287846', 'Cazadora 56, Col. Bella Vista', 'pam@ugto.mx'),
            ('Pedro Hernández', '4778541234', 'Estrella 78, Col. Misiones', 'phk@gmail.com'),
            ('Claudia Huerta', '4425879635', 'F. Quino 45, Col. Cimatario', 'cmh@ugto.mx');

# Nota (orden de columnas): Los valores que se insertan, deben estar
# en orden (correspondencia) con respecto a las columnas indicadas en el INSERT
INSERT INTO contacto (con_nombre, con_telefono, con_correo, con_direccion)
	VALUES ('Susana Díaz', '4648755635', 'Juárez 23, Col. Centro', 'sd@ugto.mx');
# Hay una falta de correspondencia conceptual en el orden de los valores y las
# columnas. Aquí se pudo ejecutar porque ambas columnas son VARCHAR y los
# valores son menores a la longitud permitida.
# Cuando el orden de las columnas y valores no coincide, puede provocar errores:
#	- Pueden ser tipos incompatibles
#	- Por los límites (rangos) en la definición del tipo

# Nota (tipos de datos): En principio no se pueden insertar valores de un tipo
# en una columna de otro tipo (p. ej. INT --> VARCHAR).
# PERO, MySQL intenta hacer la conversión de tipos de manera automática.
INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
	VALUES ('Armando Gutiérrez', 8574269215, 'Allende 25, Col. Centro', 'ag@ugto.mx');
# En el teléfono estamos dando un entero (valor numérico)
# Ese atributo está definido como CHAR --> MySQL intenta hacer la
# conversión automática INT --> CHAR

# Recomendación: Aunque MySQL pueda realizar la conversión entre tipos, siempre
# es mejor asegurarse de dar el tipo correspondiente.


# Nota (valores DEFAULT):

# 1. Si no se indica el nombre de una columna para insertar en la definición
# del INSERT, cuando se inserte el registro se pondrá el valor por DEFAULT
# a esa columna

INSERT INTO contacto (con_nombre, con_telefono, con_correo)
	VALUES ('Juan Escutia', '4428579635', 'je@gmail.com');

# No estamos dando la columna con_direccion
# Esa columna en la defición de la tabla, acepta valores NULL
# Por tanto, ese valor NULL se asigna de manera automática
# 2. Si no se indica el nombre de una columna, pero esa columna
# no tiene un valor por DEFAULT definido y además tiene la propiedad
# NOT NULL

# --> Se produce un error

INSERT INTO contacto (con_nombre, con_telefono, con_direccion)
	VALUES ('Ana Godínez', '4648596325', 'Morelos 27, Col. Centro');

# No se da la columna con_correo
# Error Code: 1364. Field 'con_correo' doesn't have a default value
# --> Esa columna no tiene un valor DEFAULT definido y no acepta
# valores NULL


# Nota (valores adicionales): Si no se indica el nombre de una columna
# pero se intenta insertar valores adicionales en el registro.
# --> Se produce un error, porque no sabe dónde colocar ese valor adicional
INSERT INTO contacto (con_nombre, con_telefono, con_direccion)
	VALUES ('Ana Godínez', '4648596325', 'Morelos 27, Col. Centro', 'ag@outlook.com');
# Se intenta insertar un valor en la columna con_correo, pero
# esa columna no se indicó en la definición del INSERT.
# Error Code: 1136. Column count doesn't match value count at row 1
# El número de columnas (3) no coincide con el número de valores (4)

# Nota (AUTO_INCREMENT): Insertando un valor para con_id
# No es necesario dar un valor para una columna AUTO_INCREMENT,
# pero se puede proporcionar.
INSERT INTO contacto (con_id, con_nombre, con_telefono, con_direccion, con_correo)
	VALUES (50, 'Ana Godínez', '4648596325', 'Morelos 27, Col. Centro', 'ag@outlook.com');

# Insertando otro contacto sin dar con_id
INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
	VALUES ('Patricia López', '2227854125', 'Piedra 25, Col. Montaña', 'pl@gmail.com');
# Al darle un valor a la columna con_id (AUTO_INCREMENT) se actualiza
# el contador al valor máximo de esa columna.
# El siguiente generado seá valos_máximo + 1

# Dando un nuevo valor a con_id
INSERT INTO contacto (con_id, con_nombre, con_telefono, con_direccion, con_correo)
	VALUES (15, 'Rosario Pedroza', '8548759631', 'Lirio 45, Col. Las Flores', 'rp@ugto.mx');

# Insertando otro contacto sin dar con_id
INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
	VALUES ('Ricardo Mendoza', '4425789612', 'Hidalgo 54, Col. Centro', 'rmt@gmail.com');
# No se da con_id, se usa el valor máximo de la columna + 1


# Nota (UNIQUE):
# 1. Hay una restricción UNIQUE sobre con_telefono
# --> No puede haber dos contactos con el mismo teléfono

# Comprobar esa restricción
INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
	VALUES ('Julián Mendieta', '4648759635', 'Corregidora 75, Col. Lomas', 'jmy@gmail.com');
# Error Code: 1062. Duplicate entry '4648759635' for key 'contacto.uni_telefono'
# Hay una entrada duplicada para el UNIQUE definido sobre con_telefono

# 2. Hay una restricción UNIQUE sobre con_correo
# --> No puede haber dos contactos con el mismo correo

# Comprobar esa restricción
INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
	VALUES ('Julián Mendieta', '4648759789', 'Corregidora 75, Col. Lomas', 'emy@gmail.com');
# Error Code: 1062. Duplicate entry 'emy@gmail.com' for key 'contacto.uni_correo'

# 3. En las otras columnas no hay restricción UNIQUE, por lo que puede
# haber valores repetidos.

# p.ej. dando un contacto con un nombre repetido
INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
	VALUE ('Helio González', '4648759789', 'Corregidora 75, Col. Lomas', 'hgy@gmail.com');
# El nombre está repetido, pero no su teléfono, ni su correo.
# Se llaman igual, pero son personsa diferentes --> Homonimia


INSERT INTO cita (cit_lugar, cit_fecha, cit_hora, cit_con_id)
	VALUES ('Altacia', '2025-08-29', '10:00:00', 1);
# Las fechas y las horas se pasan como si fueran cadenas (strings)
# con formato:
# DATE: 'YYYY-MM-DD'
# TIME: 'HHH:MM:SS' --> Formato de 24H

# Nota (integridad referencial): para poder insertar un valor en un atributo
# que es la llave foránea, ese valor debe existir en la tabla de referencia
# (llave primaria)
# Dando un valor que no existe en la tabla de refencia

INSERT INTO cita (cit_lugar, cit_fecha, cit_hora, cit_con_id)
	VALUES ('Vía Alta', '2025-08-29', '18:00:00', 13);

# Error Code: 1452. Cannot add or update a child row: a foreign key
# constraint fails (`agenda`.`cita`, CONSTRAINT `fk_con_cit`
# FOREIGN KEY (`cit_con_id`) REFERENCES `contacto` (`con_id`))
# --> Falla de integridad referencial

# El valor dado para cit_con_id (tabla hija/llave foránea) NO EXISTE
# en la tabla contacto en con_id (tabla padre/llave primaria).


# Nota (valor NULL en la llave foránea): Por definición, en la llave
# foránea también podría insertar un valor NULL.
# --> Esto no siempre aplica, si el atributo que forma la llave foránea
# tiene la propieda NOT NULL
INSERT INTO cita (cit_lugar, cit_fecha, cit_hora)
	VALUES ('Galerías', '2025-08-25', '15:00:00');
# No se da la columna cit_con_id
# Como esa columna tiene por DEFAULT el valor NULL, ese valor
# se asigna automáticamente.


# Insertando varios registros al mismo tiempo
INSERT INTO cita (cit_lugar, cit_fecha, cit_hora, cit_con_id)
	VALUES ('Altacia', '2025-08-17', '10:00:00', 2),
			('Altacia', '2025-08-17', '11:00:00', 1),
            ('Centro', '2025-08-24', '10:00:00', 2),
            ('Vía Alta', '2025-09-01', '12:00:00', 3),
            ('Centro', '2025-09-03', '16:00:00', 5),
            ('Centro', '2025-09-03', '10:00:00', 8),
            ('Vía Alta', '2025-09-10', '19:00:00', 9),
            ('Centro', '2025-09-23', '12:00:00', 3),
            ('Centro', '2025-09-23', '17:00:00', 4),
            ('Vía Alta', '2025-10-25', '16:30:00', 5),
            ('Vía Alta', '2025-10-30', '14:45:00', 5),
            ('Centro', '2025-10-02', '10:15:00', 1),
            ('Plazoleta', '2025-10-15', '18:45:00', 4),
            ('Cima Alta', '2025-10-15', '16:00:00', 7),
            ('Cima Alta', '2025-10-26', '17:15:00', 7);


# Nota (UNIQUE): Tenemos una restricción UNIQUE sobre
# cit_fecha y cit_hora
# --> La combinación (cit_fecha, cit_hora) es única.
# --> No puedo tener dos citas en la misma fecha a la misma hora

# Comprobar esa restricción
INSERT INTO cita (cit_lugar, cit_fecha, cit_hora, cit_con_id)
	VALUES ('Asta bandera', '2025-08-17', '10:00:00', 10);
# Error Code: 1062. Duplicate entry '2025-08-17-10:00:00' for key 'cita.uni_fecha_hora'
# Hay una entrada duplicada para el UNIQUE (cit_fecha, cit_hora).

SELECT *
FROM contacto;

SELECT *
FROM cita
WHERE cit_fecha = '2025-08-17' AND cit_hora = '10:00:00';