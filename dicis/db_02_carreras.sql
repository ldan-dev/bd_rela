-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/9/26
-- DESCRIPCIÓN: bd de carreras y alumnos

CREATE DATABASE IF NOT EXISTS carreras;

USE carreras;

CREATE TABLE IF NOT EXISTS carrera(
    car_id INT AUTO_INCREMENT NOT NULL ,
    car_nombre VARCHAR(60) NOT NULL ,
    car_abrv VARCHAR(7) NOT NULL COMMENT 'Iniciales',
    car_division VARCHAR(7) NOT NULL COMMENT 'Iniciales',
    car_sede VARCHAR(30) NOT NULL,

    PRIMARY KEY (car_id),

    INDEX idx_nombre(car_nombre),
    INDEX idx_division(car_division),
    UNIQUE uni_nomdiv(car_nombre, car_division)
);

CREATE TABLE IF NOT EXISTS estudiante(
    est_id INT AUTO_INCREMENT NOT NULL ,
    est_nombre VARCHAR(60) NOT NULL ,
    est_ap_pat VARCHAR(35) NOT NULL ,
    est_ap_mat VARCHAR(35),
    est_correo VARCHAR(50) NOT NULL ,
#     est_semestre TINYINT UNSIGNED NOT NULL DEFAULT 1
#                 COMMENT '',
 est_semestre TINYINT UNSIGNED NOT NULL DEFAULT 1
        COMMENT 'Semestre Actual'  CHECK(est_semestre BETWEEN 1 AND 18),
    est_anio_ingreso YEAR NOT NULL ,
    est_promedio_gral DECIMAL(4,2) NOT NULL DEFAULT 0.00
                      COMMENT 'Promedio general del estudiante'
                      CONSTRAINT chk_prom CHECK(est_promedio_gral BETWEEN 0.00 AND 10.00),

    est_car_id INT,

    PRIMARY KEY (est_id),
    INDEX idx_nomcomp(est_ap_pat, est_ap_mat, est_nombre),
    INDEX idx_anio(est_anio_ingreso),
    UNIQUE uni_correo(est_correo),

    CONSTRAINT fk_car_id
        FOREIGN KEY (est_car_id)
        REFERENCES carrera(car_id)
        ON DELETE CASCADE # si se borra el registro de carrera(car_id) se eliminan nuestros registros de estudiante con esa carrera
        ON UPDATE RESTRICT # no deja actualizar el id (PK) del carrera(car_id)
);

# Ejemplo de inserción:
INSERT INTO carrera (car_nombre, car_abrv, car_division, car_sede)
	VALUES ('Licenciatura en Ingeniería en Sistemas Computacionales',
			'LISC', 'DICIS', 'Salamanca');

# -----------
# - COMMENT -
# -----------
# Es una palabra reservada de SQL para indicar un comentario
# que se almacena como una propiedad del atributo (o tabla)
# Se guarda junto con la tabla.
# Los comentarios COMMENT son útiles para comunicar información
# sobre las restricciones asociadas con la tabla o los atributos.
# Principalmente a aplicaciones externas.

# Esto es un comentario en el código

SELECT *
FROM carrera;

SELECT * FROM estudiante;

# -----------
# - DEFAULT -
# -----------
# Asigna un valor por default para el atributo, en caso de que no
# se le de un valor al momento de hacer INSERT.

# p. ej.
INSERT INTO estudiante(est_nombre, est_ap_pat, est_ap_mat, est_correo,
							est_anio_ingreso, est_car_id)
	VALUES ('Juan', 'Hernández', 'Camarena', 'jhc@gmail.com', 2026, 1);
# No se está dando el semestre, ni el promedio general, por tanto se
# asignan los valores por default (1 para semestre, 0.00 para promedio)
#
# Si el atributo no tiene la propiedad NOT NULL y no se define un
# DEFAULT, por default se asigna NULL

# ------------------
# - Tipos de datos -
# ------------------
# TINYINT es una versión de INT para enteros más pequeños
#
# UNSIGNED es una propiedad de INT para indicar un entero sin signo
#
# YEAR almacena años, pueden darse en formato string '1978'
# o como un número entero 1985. Es un derivado de DATE

# DECIMAL(p, e) almacena datos numéricos exactos con punto decimal.
# Considera una precisión (cantidad total de digitos a almacenar),
# y una escala (cantidad de decimales).



# ----------------------------------
# - Sobre tipos de datos numéricos -
# ----------------------------------
# Cuando se trabajen con medidas, cantidades físicas o monetarias, o
# propiedades físicas, es importante usar tipos numéricos (INT,
# DECIMAL, FLOAT) y definir las unidades de medida en los atributos
# numéricos. Esto para evitar confusiones con el usuario y otro
# desarrolladores

# peso: (kg, lb, oz, ...), medidas: (m, ft, in, cm, ...)
# distancia: (km, ml, ...),
# monedas: MXN, USD, CND, EUR, BTC, etc.

# Si no se definen las unidades puede suceder:
#	- Errores al capturar la información
#	- Errores de cálculos

# Para indicar las unidades hay usar COMMENT para guardarlos
# como propiedad del atributo/tabla



# --------------------
# - CONSTRAINT CHECK -
# --------------------
# Impone una restricción de dominio sobre el atributo (o sobre la tabla)
# El dominio --> Es el conjunto de valores válidos que puede tomar
# el atributo.

# Nota: Toda restricción debe usar la palabra CONSTRAINT y debe llevar
# un nombre (chk_semestre).

# Obliga a que el valor ingresado cumpla con ciertas condiciones.

# Se puede poner a dos niveles:
#	1. Si se pone directamente sobre el atributo, solo puede considerar
#		a ese atributo (ningún otro de la tabla).
#	2. Si se pone como propiedad de la tabla, puede considerar uno
#		o más atributos de esa tabla.

# chk_semestre obliga a que el valor dado para el semestre esté
# entre 1 y 18 --> Si no se cumple ¡error! # [3819] Check constraint 'estudiante_chk_1' is violated.
# p. ej.:
INSERT INTO estudiante(est_nombre, est_ap_pat, est_ap_mat, est_correo, est_semestre,
							est_anio_ingreso, est_promedio_gral, est_car_id)
	VALUES ('Ana', 'Hidalgo', 'Medina', 'aim@ugto.mx', 20, 2024, 8.50, 1);
# --> El semestre es > 18

# chk_prom  obliga a que el valor dado para el promedio esté
# entre 0 y 10
# [3819] Check constraint 'chk_prom' is violated.
# p. ej.:
INSERT INTO estudiante(est_nombre, est_ap_pat, est_ap_mat, est_correo, est_semestre,
							est_anio_ingreso, est_promedio_gral, est_car_id)
	VALUES ('Ana', 'Hidalgo', 'Medina', 'aim@ugto.mx', 5, 2024, 18.50, 1);


# -----------------
# - Llave foránea -
# -----------------
# Tabla padre: carrera (aporta la PK)
# Tabla hijo: estudiante (tiene la FK)

# En la tabla hijo:
# - Llave primaria (est_id)
# - Llave foránea que conecta con la tabla padre (est_car_id)

# En la tabla hijo:
# - ¿La llave foránea es la misma que la llave primaria?
# 	SÍ ---> se genera una liga uno a uno.
#   NO --->  se genera una liga uno a muchos. *

# Lado uno: Tabla padre (carrera)
# Lado muchos: Tabla hijo (estudiante)
# --> De manera coloquial: Una carrera tiene muchos estudiantes
#						& un estudiante solo tiene una carrera



# -------------
# - ON DELETE -
# -------------
# Esta sección tiene tres posibilidades:
#	ON DELETE CASCADE:
#		Esta opción permite borrar un registro de la tabla padre
#		(carrera) y borra automáticamente todos los registros
#		asociados en la tabla hijo (estudiante).

# --- Ejemplo:
# Tabla: carrera (inicial)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 1			LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# Tabla: estudiante (inicial)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				1
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				1
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				1
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2

# Se borra la carrera de LIMEC (car_id = 1)
# Tabla: carrera (modificada)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# En la tabla estudiante, se eliminan automáticamente
# los registros asociados a esa carrera
# Tabla: estudiante (modificada)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2

# *************************************************************************
# *************************************************************************
#	ON DELETE RESTRICT:
#		Esta opción NO DEJA borrar el registro de la tabla padre
#		(carrera) mientras haya registros asociados en la tabla
#		hijo (estudiante).

# --- Ejemplo:
# Tabla: carrera (inicial)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 1			LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# Tabla: estudiante (inicial)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				1
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				1
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				1
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2

# Se intenta borrar la carrera de LIMEC (car_id = 1)
# --> ¡ERROR! En la tabla estudiante hay registros asociados
# con esa carrera

# Para poder borrar un registro en la tabla padre (carrera)
# primero debemos borrar todos los registros
# de la tabla hijo (estudiante) que estén asociados.

# Tabla: estudiante (modificada)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2


# Ahora sí se puede borrar la carrera LIMEC (car_id = 1)
# Tabla: carrera (modificada)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato


# *************************************************************************
# *************************************************************************
#	ON DELETE SET NULL:
#		Esta opción pone en NULL todos los valores de la llave
#		foránea en la tabla hijo (estudiante) que estén asociados
#		con el valor eliminado de la tabla padre.

#		Esto solo puede hacerse, si el atributo que es llave
#		foránea (est_car_id) NO TIENE la propiedad NOT NULL.
#		De otra forma, marca error.

# --- Ejemplo:
# Tabla: carrera (inicial)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 1			LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# Tabla: estudiante (inicial)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				1
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				1
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				1
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2

# Se borra la carrera de LIMEC (car_id = 1)
# Tabla: carrera (modificada)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# En la tabla estudiante, se ponen en NULL los valores en est_car_id
# para todos los registros asociados a la carrera eliminada
# Tabla: estudiante (modificada)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				NULL
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				NULL
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				NULL
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2


# -------------
# - ON UPDATE -
# -------------
# Esta sección tiene los mismos modificadores que ON DELETE,
# si actualizo un valor de la llave primaria en la tabla padre
# (carrera), qué pasa con los valores asociados en la llave
# foránea en la tabla hijo (estudiante).

#	ON UPDATE CASCADE:

# Ejemplo:
# Tabla: carrera (inicial)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 1			LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# Tabla: estudiante (inicial)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				1
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				1
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				1
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2

# Se actualiza el valor de la PK car_id de la carrera de LIMEC
# y pasa de car_id = 1 a car_id = 45
# Tabla: carrera (modificada)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 45		LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				45
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				45
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				45
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2


# *************************************************************************
# *************************************************************************
#	ON UPDATE RESTRICT:

# Ejemplo:
# Tabla: carrera (inicial)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 1			LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# Tabla: estudiante (inicial)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				1
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				1
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				1
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2

# Se intenta actualizar el valor de la PK car_id de la carrera de LIMEC (car_id = 1)
# a car_id = 45
# --> ¡ERROR! En la tabla estudiante hay registros asociados
# con esa carrera
# Nota: Se pueden actualizar los demás valores de la carrera, pero
# no su car_id (PK).

# *************************************************************************
# *************************************************************************
#	ON UPDATE SET NULL:

# Ejemplo:
# Tabla: carrera (inicial)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 1			LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# Tabla: estudiante (inicial)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				1
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				1
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				1
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2


# Se actualiza el valor de la PK car_id de la carrera de LIMEC
# y pasa de car_id = 1 a car_id = 45
# Tabla: carrera (modificada)
# car_id	car_abrv	car_division	car_sede
# -------------------------------------------------
# 45		LIMEC		DICIS			Salamanca
# 2			LIE			DICIS			Salamanca
# 3			LISC		DICIS			Salamanca
# 4			LMVZ		DICIVA			Irapuato
# 5			LIAG		DICIVA			Irapuato

# En la tabla estudiante, se ponen en NULL los valores en est_car_id
# para todos los registros asociados a la carrera actualizada
# Tabla: estudiante (modificada)
# est_id	est_nombre	est_correo			est_semestre	est_anio_ingreso	est_promedio_gral	est_car_id
# -------------------------------------------------------------------------------------------------------------
# 1			Luis		lhernandez@ugto.mx	3				2023				8.75				NULL
# 2			Mariana		mperez@ugto.mx		2				2024				9.10				NULL
# 3			Jorge		jcastillo@ugto.mx	5				2022				8.20				NULL
# 4			Carlos		cramirez@ugto.mx	4				2022				8.40				2
# 5			Andrea		amorales@ugto.mx	3				2023				9.00				2
# 6			Diego		dflores@ugto.mx		1				2025				8.60				2


#### Notas generales para ON DELETE y ON UPDATE:
# 1. El valor por default para estas secciones es RESTRICT
# 2. Siempre que haya una llave foránea, debemos definir de
#	forma explícita los ON DELETE y ON UPDATE.
# 3. Nosotros somos los responsables de definir qué acción se
# 	debería aplicar en ON DELETE y ON UPDATE. Siempre de acuerdo
#	con los requerimientos (usuario/cliente). Tener cuidado
#	de cómo se definen.