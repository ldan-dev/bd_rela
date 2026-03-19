-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 19/03/2026
-- DESCRIPCIÓN: ALTER TABLE y DROP TABLE

# ++++++++++++++++++++++++++++++++++++++++++
# +++++ DDL (Data Definition Language) +++++
# ++++++++++++++++++++++++++++++++++++++++++

# Las instrucciones previas para crear los esquemas de BDs son
# parte del DDL.

# -----------------------------------------------------------------
# -- Instrucciones para modificar el esquema de una BD ya creada --
# -----------------------------------------------------------------

#### ALTER TABLE

USE agenda;

ALTER TABLE contacto RENAME amigo;
# Cambia el nombre de la tabla contacto por amigo

ALTER TABLE amigo RENAME contacto;
# Regresa el nombre original

ALTER TABLE contacto DROP COLUMN con_direccion;
# Elimina la columna con_direccion

# IMPORTANTE: Tod0 cambio en la BD es persistente (permanente)
ALTER TABLE contacto DROP COLUMN con_telefono,
                     DROP COLUMN con_correo;
# Hace 2 operaciones para eliminar 2 columnas

ALTER TABLE contacto ADD con_correo VARCHAR(25) NOT NULL;
# Agrega la columna indicada, al final de la tabla

ALTER TABLE contacto ADD con_telefono CHAR(10) NOT NULL AFTER con_nombre;
# Agrega la columna con_telefono después de con_nombre

ALTER TABLE contacto ADD con_direccion VARCHAR(60) FIRST;
# Agrega la columna  con_direccion al inicio de la tabla

ALTER TABLE contacto DROP COLUMN con_nombre;
# Elimina la columna con_nombre

# Cuando elimino una columna de la cual depende un índice,
# el índice también se elimina.

ALTER TABLE contacto ADD con_nombre VARCHAR(50) NOT NULL;
# Agrega con_nombre al final de la tabla

# El índice que existía previamente ya no existe, ni se agrega
# de forma automática --> Se tiene que agregar manualmente.
ALTER TABLE contacto ADD INDEX idx_nombre (con_nombre);
# Agrega el índice (idx_nombre) para la columna con_nombre

ALTER TABLE contacto ADD INDEX idx_correo (con_correo);
# Agrega el índice (idx_correo) para la columna con_correo

ALTER TABLE contacto DROP INDEX idx_correo;
# Elimina el índice idx_correo --> asociado a con_correo
# Cuando elimino un índice, las columnas asociadas a éste,
# no se eliminan.

ALTER TABLE contacto ADD UNIQUE uni_telefono (con_telefono);
# Agrega el índice UNIQUE para con_telefono
# Error Code: 1062. Duplicate entry '' for key 'contacto.uni_telefono'
# Como todos los registros tienen el mismo valor (vacío) para esta columna,
# no se puede poner la propiedad UNIQUE
# Se deben llenar los registros para esta columna con valores diferentes

# Luego agregar el UNIQUE
ALTER TABLE contacto ADD UNIQUE uni_correo (con_correo);
# Agrega el índice UNIQUE para con_correo

ALTER TABLE contacto DROP INDEX uni_telefono;
# Elimina el índice UNIQUE sobre uni_telefono
# Por definición UNIQUE es un índice


ALTER TABLE contacto RENAME COLUMN con_telefono TO con_tel;

# Cambia el nombre de con_telefono a con_tel
# Al cambiar el nombre de la columna, los índices asociados
# a ésta se actualizan

ALTER TABLE contacto MODIFY con_correo VARCHAR(40) NOT NULL;
# Cambia el tipo de dato para con_correo

ALTER TABLE contacto CHANGE con_correo con_correo_elect VARCHAR(30) NOT NULL;
# Cambia el nombre y el tipo de dato para con_correo


# Nota:
# RENAME COLUMN: Cambia el nombre de la columna
# MODIFY: Cambia el tipo de dato de la columna
# CHANGE: Cambia el nombre y el tipo de dato de la columna

ALTER TABLE cita DROP PRIMARY KEY;
# Elimina la definición de la llave primaria

# Error Code: 1075. Incorrect table definition;
# there can be only one auto column and it must
# be defined as a key
# Antes de poder borrar la definición de la PK, hay
# que asegurarse que el atributo asociado a la PK
# no tenga AUTO_INCREMENT y que no sirva de referencia
# para una llave foránea en otra tabla.

# En este caso tenemos que cambiar primero el tipo
# de dato del atributo que forma la PK y sus
# propiedades.

ALTER TABLE cita MODIFY cit_id VARCHAR(2);

# Si hay datos en la columna, los datos se ajustan
# al nuevo tipo de dato SI ES POSIBLE.
# Ahora ya podemos eliminar la definición de la PK

ALTER TABLE cita DROP PRIMARY KEY;

# --> Ya no hay una PL en la tabla cita
# Regresando la PK a cita

ALTER TABLE cita ADD PRIMARY KEY (cit_id);
# Agrega la definición de la PK

ALTER TABLE cita MODIFY cit_id INT NOT NULL AUTO_INCREMENT;
# Se cambia el tipo de dato (y las propiedades)
# de cit_id que forma la PK
# Los datos se ajustan al nuevo tipo (SI ES POSIBLE)

ALTER TABLE cita ADD PRIMARY KEY (cit_id),
                 MODIFY cit_id INT NOT NULL AUTO_INCREMENT;

# Se pueden hacer varias operaciones sobre la tabla con
# ALTER TABLE, las cuales se ejecutan de manera secuencial
# (izquierda a derecha).

#### DROP TABLE: Eliminar tablas
DROP TABLE contacto;

# Intenta eliminar la tabla contacto
# Error Code: 3730. Cannot drop table 'contacto'
# referenced by a foreign key constraint
# 'fk_con_cit' on table 'cita'.

# No se puede borrar contacto directamente, porque
# hay una referencia entre tablas a través de una
# llave foránea dentro de la tabla cita

# Primero eliminar la definición de la llave foránea
# en la tabla cita

ALTER TABLE cita DROP FOREIGN KEY fk_con_ci;

# Los atributos asociados a la FK no se eliminan
# Ahora sí puedo eliminar la tabla contacto

DROP TABLE contacto;

DROP TABLE IF EXISTS contacto, cita;

# Elimina ambas tablas si existen

# NOTA IMPORTANTE:
# ALTER TABLE modifica las tablas con tod0 y datos
# DROP TABLE elimina las tablas completas con t0do y datos

# TENER MUCHO CUIDADO cuando se apliquen

