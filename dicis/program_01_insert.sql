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

INSERT INTO contacto(con_nombre, con_telefono, con_direccion, con_correo) VALUES
                    ('Raúl Uriel','4771234567','Yeso 224, estrella','ru.s@ugto.mx');

# Data truncation: Data too long for column 'con_telefono' at row ERROR AL INSERTAR
INSERT INTO contacto(con_nombre, con_telefono, con_direccion, con_correo) VALUES
                    ('Maria','462 111 8790','Avenida siempre viva','mary.an@ugto.mx');


SELECT *
FROM contacto;