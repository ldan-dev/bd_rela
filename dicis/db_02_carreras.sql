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
# INSERT INTO carrera (car_nombre, car_abrv, car_division, car_sede)
# 	VALUES ('Licenciatura en Ingeniería en Sistemas Computacionales',
# 			'LISC', 'DICIS', 'Salamanca');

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
# INSERT INTO estudiante(est_nombre, est_ap_pat, est_ap_mat, est_correo,
# 							est_anio_ingreso, est_car_id)
# 	VALUES ('Juan', 'Hernández', 'Camarena', 'jhc@gmail.com', 2026, 1);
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
# INSERT INTO estudiante(est_nombre, est_ap_pat, est_ap_mat, est_correo, est_semestre,
# 							est_anio_ingreso, est_promedio_gral, est_car_id)
# 	VALUES ('Ana', 'Hidalgo', 'Medina', 'aim@ugto.mx', 20, 2024, 8.50, 1);
# --> El semestre es > 18

# chk_prom  obliga a que el valor dado para el promedio esté
# entre 0 y 10
# [3819] Check constraint 'chk_prom' is violated.
# p. ej.:
# INSERT INTO estudiante(est_nombre, est_ap_pat, est_ap_mat, est_correo, est_semestre,
# 							est_anio_ingreso, est_promedio_gral, est_car_id)
# 	VALUES ('Ana', 'Hidalgo', 'Medina', 'aim@ugto.mx', 5, 2024, 18.50, 1);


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

SELECT * FROM estudiante;
SELECT COUNT(*) FROM carrera;
SELECT COUNT(*) FROM estudiante;
SELECT * FROM carrera;

# DROP DATABASE carreras;

-- Inserción de 50 carreras
INSERT INTO carrera (car_nombre, car_abrv, car_division, car_sede) VALUES
('Ingeniería de Datos e IA', 'LIDIA', 'DICIS', 'Salamanca'),
('Ingeniería Mecatrónica', 'IMT', 'DICIS', 'Salamanca'),
('Ingeniería Eléctrica', 'IE', 'DICIS', 'Salamanca'),
('Ingeniería en Comunicaciones y Electrónica', 'ICE', 'DICIS', 'Salamanca'),
('Ingeniería Mecánica', 'IM', 'DICIS', 'Salamanca'),
('Ingeniería de Software', 'IS', 'DICIS', 'Salamanca'),
('Licenciatura en Administración', 'LA', 'DCEA', 'Guanajuato'),
('Licenciatura en Contador Público', 'LC', 'DCEA', 'Guanajuato'),
('Licenciatura en Economía', 'LE', 'DCEA', 'Guanajuato'),
('Licenciatura en Calidad y Productividad', 'LCYP', 'DCEA', 'Guanajuato'),
('Licenciatura en Derecho', 'LD', 'DDPG', 'Guanajuato'),
('Licenciatura en Administración Pública', 'LAP', 'DDPG', 'Guanajuato'),
('Licenciatura en Ciencia Política', 'LCP', 'DDPG', 'Guanajuato'),
('Arquitectura', 'ARQ', 'DAAD', 'Guanajuato'),
('Licenciatura en Diseño Gráfico', 'LDG', 'DAAD', 'Guanajuato'),
('Licenciatura en Artes Visuales', 'LAV', 'DAAD', 'Guanajuato'),
('Licenciatura en Música', 'LM', 'DAAD', 'Guanajuato'),
('Licenciatura en Artes Escénicas', 'LAE', 'DAAD', 'Guanajuato'),
('Ingeniería Civil', 'IC', 'DCI', 'Guanajuato'),
('Ingeniería en Minas, Metalurgia y Geología', 'IMMG', 'DCI', 'Guanajuato'),
('Ingeniería Química', 'IQ', 'DCI', 'Guanajuato'),
('Ingeniería Ambiental', 'IA', 'DCI', 'Guanajuato'),
('Licenciatura en Química', 'LQ', 'DCNE', 'Guanajuato'),
('Licenciatura en Biología Experimental', 'LBE', 'DCNE', 'Guanajuato'),
('Licenciatura en Matemáticas', 'LM', 'DCNE', 'Guanajuato'),
('Licenciatura en Física', 'LF', 'DCNE', 'Guanajuato'),
('Licenciatura en Enfermería y Obstetricia', 'LEO', 'DCS', 'León'),
('Licenciatura en Médico Cirujano', 'LMC', 'DCS', 'León'),
('Licenciatura en Nutrición', 'LN', 'DCS', 'León'),
('Licenciatura en Psicología', 'LP', 'DCS', 'León'),
('Licenciatura en Terapia Física y Rehabilitación', 'LTFR', 'DCS', 'León'),
('Ingeniería Física', 'IF', 'DCI-L', 'León'),
('Ingeniería Biomédica', 'IB', 'DCI-L', 'León'),
('Ingeniería Química Sustentable', 'IQS', 'DCI-L', 'León'),
('Licenciatura en Administración Financiera', 'LAF', 'DCEA-L', 'León'),
('Licenciatura en Agronegocios', 'LA', 'DICIVA', 'Irapuato'),
('Ingeniería en Alimentos', 'IAL', 'DICIVA', 'Irapuato'),
('Medicina Veterinaria y Zootecnia', 'MVZ', 'DICIVA', 'Irapuato'),
('Ingeniería Agronómica', 'IAG', 'DICIVA', 'Irapuato'),
('Ingeniería en Energías Renovables', 'IER', 'DICIS', 'Salamanca'),
('Ingeniería en Gestión Empresarial', 'IGE', 'DCEA-L', 'León'),
('Licenciatura en Cultura y Arte', 'LCA', 'DCSH', 'León'),
('Licenciatura en Desarrollo y Gestión del Territorio', 'LDGT', 'DCSH', 'León'),
('Licenciatura en Educación', 'LEDU', 'DCSH', 'León'),
('Ingeniería en Biotecnología', 'IBT', 'DICIVA', 'Irapuato'),
('Ingeniería Hidrológica', 'IH', 'DCI', 'Guanajuato'),
('Licenciatura en Filosofía', 'LFIL', 'DCSH', 'Guanajuato'),
('Licenciatura en Historia', 'LHIS', 'DCSH', 'Guanajuato'),
('Licenciatura en Letras Españolas', 'LLE', 'DCSH', 'Guanajuato'),
('Licenciatura en Turismo', 'LTUR', 'DCEA', 'Guanajuato');

# SELECT DISTINCT car_id FROM carrera ORDER BY car_id;

-- Inserción de 200 estudiantes
INSERT INTO estudiante (est_nombre, est_ap_pat, est_ap_mat, est_correo, est_semestre, est_anio_ingreso, est_promedio_gral, est_car_id) VALUES
('Carlos', 'Gonzalez', 'Perez', 'c.gonzalez@ugto.mx', 3, 2023, 8.5, 1),
('Ana', 'Martinez', 'Lopez', 'a.martinez@ugto.mx', 5, 2022, 9.1, 1),
('Luis', 'Hernandez', 'Garcia', 'l.hernandez@ugto.mx', 1, 2024, 8.8, 2),
('Maria', 'Rodriguez', 'Fernandez', 'm.rodriguez@ugto.mx', 7, 2021, 9.3, 2),
('Jose', 'Gomez', 'Diaz', 'j.gomez@ugto.mx', 2, 2023, 8.2, 3),
('Laura', 'Sanchez', 'Ruiz', 'l.sanchez@ugto.mx', 4, 2022, 8.9, 3),
('Javier', 'Perez', 'Alvarez', 'ja.perez@ugto.mx', 6, 2021, 9.0, 4),
('Sofia', 'Torres', 'Romero', 's.torres@ugto.mx', 8, 2020, 9.5, 4),
('David', 'Ramirez', 'Suarez', 'd.ramirez@ugto.mx', 1, 2024, 8.7, 5),
('Elena', 'Flores', 'Morales', 'e.flores@ugto.mx', 3, 2023, 9.2, 5),
('Miguel', 'Vazquez', 'Ortega', 'm.vazquez@ugto.mx', 5, 2022, 8.6, 6),
('Isabel', 'Jimenez', 'Castro', 'i.jimenez@ugto.mx', 7, 2021, 9.4, 6),
('Raul', 'Reyes', 'Guerrero', 'r.reyes@ugto.mx', 2, 2023, 8.3, 7),
('Carmen', 'Mendoza', 'Castillo', 'c.mendoza@ugto.mx', 4, 2022, 8.8, 7),
('Fernando', 'Ortiz', 'Cruz', 'f.ortiz@ugto.mx', 6, 2021, 9.1, 8),
('Patricia', 'Moreno', 'Ramos', 'p.moreno@ugto.mx', 8, 2020, 9.6, 8),
('Jorge', 'Nuñez', 'Herrera', 'j.nunez@ugto.mx', 1, 2024, 8.5, 9),
('Silvia', 'Medina', 'Vega', 's.medina@ugto.mx', 3, 2023, 9.0, 9),
('Ricardo', 'Leon', 'Soto', 'r.leon@ugto.mx', 5, 2022, 8.4, 10),
('Teresa', 'Serrano', 'Rojas', 't.serrano@ugto.mx', 7, 2021, 9.2, 10),
('Hector', 'Mendez', 'Ibarra', 'h.mendez@ugto.mx', 2, 2023, 8.7, 11),
('Rosa', 'Vargas', 'Guzman', 'r.vargas@ugto.mx', 4, 2022, 8.9, 11),
('Alejandro', 'Salazar', 'Paredes', 'a.salazar@ugto.mx', 6, 2021, 9.3, 12),
('Beatriz', 'Rios', 'Cabrera', 'b.rios@ugto.mx', 8, 2020, 9.7, 12),
('Manuel', 'Campos', 'Solis', 'm.campos@ugto.mx', 1, 2024, 8.6, 13),
('Adriana', 'Vega', 'Luna', 'a.vega@ugto.mx', 3, 2023, 9.1, 13),
('Francisco', 'Peña', 'Acosta', 'f.pena@ugto.mx', 5, 2022, 8.5, 14),
('Monica', 'Bravo', 'Rangel', 'm.bravo@ugto.mx', 7, 2021, 9.4, 14),
('Oscar', 'Juarez', 'Salas', 'o.juarez@ugto.mx', 2, 2023, 8.8, 15),
('Daniela', 'Calderon', 'Camacho', 'd.calderon@ugto.mx', 4, 2022, 9.0, 15),
('Eduardo', 'Rosas', 'Villanueva', 'e.rosas@ugto.mx', 6, 2021, 9.5, 16),
('Gabriela', 'Ponce', 'Escobar', 'g.ponce@ugto.mx', 8, 2020, 9.8, 16),
('Sergio', 'Aguilar', 'Montes', 's.aguilar@ugto.mx', 1, 2024, 8.7, 17),
('Natalia', 'Cortes', 'Rendon', 'n.cortes@ugto.mx', 3, 2023, 9.2, 17),
('Roberto', 'Zamora', 'Gallegos', 'r.zamora@ugto.mx', 5, 2022, 8.6, 18),
('Cristina', 'Navarro', 'Valdez', 'c.navarro@ugto.mx', 7, 2021, 9.3, 18),
('Mario', 'Lara', 'Mejia', 'm.lara@ugto.mx', 2, 2023, 8.9, 19),
('Veronica', 'Sosa', 'Benitez', 'v.sosa@ugto.mx', 4, 2022, 9.1, 19),
('Alfredo', 'Padilla', 'Ochoa', 'a.padilla@ugto.mx', 6, 2021, 9.6, 20),
('Lorena', 'Ayala', 'Cervantes', 'l.ayala@ugto.mx', 8, 2020, 9.9, 20),
('Juan', 'Bautista', 'Soria', 'j.bautista@ugto.mx', 1, 2024, 8.4, 21),
('Esther', 'Corona', 'Delgado', 'e.corona@ugto.mx', 3, 2023, 9.0, 21),
('Arturo', 'Esquivel', 'Frias', 'a.esquivel@ugto.mx', 5, 2022, 8.7, 22),
('Luz', 'Galindo', 'Hurtado', 'l.galindo@ugto.mx', 7, 2021, 9.5, 22),
('Gerardo', 'Ibarra', 'Lozano', 'g.ibarra@ugto.mx', 2, 2023, 8.8, 23),
('Marisol', 'Jasso', 'Mares', 'm.jasso@ugto.mx', 4, 2022, 9.2, 23),
('Victor', 'Lugo', 'Nava', 'v.lugo@ugto.mx', 6, 2021, 9.4, 24),
('Alicia', 'Marin', 'Pineda', 'a.marin@ugto.mx', 8, 2020, 9.7, 24),
('Ramon', 'Ocampo', 'Quintana', 'r.ocampo@ugto.mx', 1, 2024, 8.6, 25),
('Irene', 'Pardo', 'Robles', 'i.pardo@ugto.mx', 3, 2023, 9.1, 25),
('Cesar', 'Quezada', 'Sandoval', 'c.quezada@ugto.mx', 5, 2022, 8.5, 26),
('Diana', 'Roldan', 'Tellez', 'd.roldan@ugto.mx', 7, 2021, 9.3, 26),
('Gustavo', 'Trevino', 'Uribe', 'g.trevino@ugto.mx', 2, 2023, 8.9, 27),
('Elsa', 'Ugalde', 'Velez', 'e.ugalde@ugto.mx', 4, 2022, 9.0, 27),
('Jaime', 'Valle', 'Zarate', 'j.valle@ugto.mx', 6, 2021, 9.5, 28),
('Yolanda', 'Zavala', 'Avila', 'y.zavala@ugto.mx', 8, 2020, 9.8, 28),
('Abel', 'Barajas', 'Cisneros', 'a.barajas@ugto.mx', 1, 2024, 8.7, 29),
('Brenda', 'Duarte', 'Enriquez', 'b.duarte@ugto.mx', 3, 2023, 9.2, 29),
('Diego', 'Figueroa', 'Gaitan', 'd.figueroa@ugto.mx', 5, 2022, 8.6, 30),
('Fabiola', 'Godinez', 'Hinojosa', 'f.godinez@ugto.mx', 7, 2021, 9.4, 30),
('Hugo', 'Islas', 'Jaimes', 'h.islas@ugto.mx', 2, 2023, 8.8, 31),
('Karla', 'Larios', 'Macias', 'k.larios@ugto.mx', 4, 2022, 9.1, 31),
('Luis', 'Nieto', 'Orozco', 'l.nieto@ugto.mx', 6, 2021, 9.6, 32),
('Marcela', 'Palacios', 'Quintero', 'm.palacios@ugto.mx', 8, 2020, 9.9, 32),
('Nicolas', 'Ramirez', 'Sainz', 'n.ramirez@ugto.mx', 1, 2024, 8.5, 33),
('Olivia', 'Tamez', 'Urias', 'o.tamez@ugto.mx', 3, 2023, 9.0, 33),
('Pablo', 'Valdez', 'Villarreal', 'p.valdez@ugto.mx', 5, 2022, 8.4, 34),
('Quintin', 'Zamarripa', 'Abad', 'q.zamarripa@ugto.mx', 7, 2021, 9.2, 34),
('Raquel', 'Alonso', 'Barron', 'r.alonso@ugto.mx', 2, 2023, 8.7, 35),
('Samuel', 'Becerra', 'Coronado', 's.becerra@ugto.mx', 4, 2022, 8.9, 35),
('Tomas', 'Davila', 'Elorza', 't.davila@ugto.mx', 6, 2021, 9.3, 36),
('Ursula', 'Fajardo', 'Galvan', 'u.fajardo@ugto.mx', 8, 2020, 9.7, 36),
('Valentin', 'Haro', 'Iniguez', 'v.haro@ugto.mx', 1, 2024, 8.6, 37),
('Wendy', 'Jaramillo', 'Ledesma', 'w.jaramillo@ugto.mx', 3, 2023, 9.1, 37),
('Xavier', 'Maldonado', 'Noriega', 'x.maldonado@ugto.mx', 5, 2022, 8.5, 38),
('Zoe', 'Olvera', 'Patiño', 'z.olvera@ugto.mx', 7, 2021, 9.4, 38),
('Aaron', 'Quiroz', 'Rico', 'a.quiroz@ugto.mx', 2, 2023, 8.8, 39),
('Belen', 'Salinas', 'Toscano', 'b.salinas@ugto.mx', 4, 2022, 9.0, 39),
('Claudio', 'Urbina', 'Varela', 'c.urbina@ugto.mx', 6, 2021, 9.5, 40),
('Dora', 'Vazquez', 'Zuniga', 'd.vazquez@ugto.mx', 8, 2020, 9.8, 40),
('Elias', 'Yañez', 'Arroyo', 'e.yanez@ugto.mx', 1, 2024, 8.7, 41),
('Florencia', 'Briones', 'Carranza', 'f.briones@ugto.mx', 3, 2023, 9.2, 41),
('Gael', 'Dorantes', 'Espinoza', 'g.dorantes@ugto.mx', 5, 2022, 8.6, 42),
('Heidi', 'Franco', 'Guerra', 'h.franco@ugto.mx', 7, 2021, 9.3, 42),
('Ivan', 'Herrera', 'Juarez', 'i.herrera@ugto.mx', 2, 2023, 8.9, 43),
('Jimena', 'Lira', 'Mondragon', 'j.lira@ugto.mx', 4, 2022, 9.1, 43),
('Kevin', 'Navarrete', 'Osorio', 'k.navarrete@ugto.mx', 6, 2021, 9.6, 44),
('Lia', 'Peralta', 'Quiñones', 'l.peralta@ugto.mx', 8, 2020, 9.9, 44),
('Mateo', 'Rivas', 'Santillan', 'm.rivas@ugto.mx', 1, 2024, 8.4, 45),
('Noa', 'Tapia', 'Urrutia', 'n.tapia@ugto.mx', 3, 2023, 9.0, 45),
('Omar', 'Vences', 'Zamudio', 'o.vences@ugto.mx', 5, 2022, 8.7, 46),
('Pia', 'Zepeda', 'Arellano', 'p.zepeda@ugto.mx', 7, 2021, 9.5, 46),
('Rene', 'Blanco', 'Cota', 'r.blanco@ugto.mx', 2, 2023, 8.8, 47),
('Sara', 'Delgadillo', 'Fierro', 's.delgadillo@ugto.mx', 4, 2022, 9.2, 47),
('Teo', 'Gamez', 'Heredia', 't.gamez@ugto.mx', 6, 2021, 9.4, 48),
('Uriel', 'Islas', 'Jimenez', 'u.islas@ugto.mx', 8, 2020, 9.7, 48),
('Valeria', 'Lomeli', 'Mota', 'v.lomeli@ugto.mx', 1, 2024, 8.6, 49),
('William', 'Nájera', 'Oceguera', 'w.najera@ugto.mx', 3, 2023, 9.1, 49),
('Ximena', 'Paz', 'Reyes', 'x.paz@ugto.mx', 5, 2022, 8.5, 50),
('Yahir', 'Romo', 'Serna', 'y.romo@ugto.mx', 7, 2021, 9.3, 50),
('Zaid', 'Trujillo', 'Valadez', 'z.trujillo@ugto.mx', 2, 2023, 8.9, 1),
('Amelia', 'Viera', 'Zazueta', 'a.viera@ugto.mx', 4, 2022, 9.0, 2),
('Bruno', 'Arce', 'Bermudez', 'b.arce@ugto.mx', 6, 2021, 9.5, 3),
('Clara', 'Cano', 'Covarrubias', 'c.cano@ugto.mx', 8, 2020, 9.8, 4),
('Dante', 'Elizondo', 'Dueñas', 'd.elizondo@ugto.mx', 1, 2024, 8.7, 5),
('Eva', 'Frias', 'Esquivel', 'e.frias@ugto.mx', 3, 2023, 9.2, 6),
('Felix', 'Guzman', 'Gomez', 'f.guzman@ugto.mx', 5, 2022, 8.6, 7),
('Gala', 'Hidalgo', 'Holguin', 'g.hidalgo@ugto.mx', 7, 2021, 9.4, 8),
('Hernan', 'Lainez', 'Landa', 'h.lainez@ugto.mx', 2, 2023, 8.8, 9),
('Ines', 'Magaña', 'Macedo', 'i.magana@ugto.mx', 4, 2022, 9.1, 10),
('Joel', 'Nava', 'Negrete', 'j.nava@ugto.mx', 6, 2021, 9.6, 11),
('Kiara', 'Olguin', 'Ocampo', 'k.olguin@ugto.mx', 8, 2020, 9.9, 12),
('Leo', 'Pina', 'Pantoja', 'l.pina@ugto.mx', 1, 2024, 8.5, 13),
('Mia', 'Rangel', 'Renteria', 'm.rangel@ugto.mx', 3, 2023, 9.0, 14),
('Nora', 'Salgado', 'Saavedra', 'n.salgado@ugto.mx', 5, 2022, 8.4, 15),
('Polo', 'Tirado', 'Toro', 'p.tirado@ugto.mx', 7, 2021, 9.2, 16),
('Queta', 'Valdivia', 'Valero', 'q.valdivia@ugto.mx', 2, 2023, 8.7, 17),
('Rita', 'Zaragoza', 'Zacarias', 'r.zaragoza@ugto.mx', 4, 2022, 8.9, 18),
('Saul', 'Amador', 'Anaya', 's.amador@ugto.mx', 6, 2021, 9.3, 19),
('Tina', 'Barba', 'Barrios', 't.barba@ugto.mx', 8, 2020, 9.7, 20),
('Vito', 'Cardenas', 'Carrillo', 'v.cardenas@ugto.mx', 1, 2024, 8.6, 21),
('Alex', 'Dominguez', 'Duran', 'a.dominguez@ugto.mx', 3, 2023, 9.1, 22),
('Berta', 'Escamilla', 'Espinosa', 'b.escamilla@ugto.mx', 5, 2022, 8.5, 23),
('Camilo', 'Flores', 'Fajardo', 'c.flores@ugto.mx', 7, 2021, 9.4, 24),
('Dalia', 'Gallardo', 'García', 'd.gallardo@ugto.mx', 2, 2023, 8.8, 25),
('Erick', 'Haro', 'Hernandez', 'e.haro@ugto.mx', 4, 2022, 9.0, 26),
('Frida', 'Lara', 'Leal', 'f.lara@ugto.mx', 6, 2021, 9.5, 27),
('Gino', 'Mora', 'Mendoza', 'g.mora@ugto.mx', 8, 2020, 9.8, 28),
('Helga', 'Noriega', 'Nuñez', 'h.noriega@ugto.mx', 1, 2024, 8.7, 29),
('Iker', 'Ochoa', 'Olivares', 'i.ochoa@ugto.mx', 3, 2023, 9.2, 30),
('Jade', 'Perez', 'Ponce', 'j.perez@ugto.mx', 5, 2022, 8.6, 31),
('Kael', 'Ramos', 'Reyes', 'k.ramos@ugto.mx', 7, 2021, 9.3, 32),
('Lana', 'Salas', 'Sanchez', 'l.salas@ugto.mx', 2, 2023, 8.9, 33),
('Max', 'Soto', 'Serrano', 'm.soto@ugto.mx', 4, 2022, 9.1, 34),
('Nadia', 'Torres', 'Trevino', 'n.torres@ugto.mx', 6, 2021, 9.6, 35),
('Otto', 'Vargas', 'Vazquez', 'o.vargas@ugto.mx', 8, 2020, 9.9, 36),
('Paula', 'Zambrano', 'Zavala', 'p.zambrano@ugto.mx', 1, 2024, 8.4, 37),
('Quincy', 'Aguirre', 'Almanza', 'q.aguirre@ugto.mx', 3, 2023, 9.0, 38),
('Regina', 'Beltran', 'Bustos', 'r.beltran@ugto.mx', 5, 2022, 8.7, 39),
('Simon', 'Cervantes', 'Chavez', 's.cervantes@ugto.mx', 7, 2021, 9.5, 40),
('Tania', 'De la cruz', 'De la torre', 't.delacruz@ugto.mx', 2, 2023, 8.8, 41),
('Uises', 'Elias', 'Escobedo', 'u.elias@ugto.mx', 4, 2022, 9.2, 42),
('Violeta', 'Frias', 'Fuentes', 'v.frias@ugto.mx', 6, 2021, 9.4, 43),
('Walter', 'Gaitan', 'Galvan', 'w.gaitan@ugto.mx', 8, 2020, 9.7, 44),
('Amparo', 'Garza', 'Guevara', 'a.garza@ugto.mx', 1, 2024, 8.6, 45),
('Benito', 'Jauregui', 'Jasso', 'b.jauregui@ugto.mx', 3, 2023, 9.1, 46),
('Casandra', 'Lozano', 'Lugo', 'c.lozano@ugto.mx', 5, 2022, 8.5, 47),
('Dario', 'Mares', 'Marin', 'd.mares@ugto.mx', 7, 2021, 9.3, 48),
('Elvira', 'Nájera', 'Nava', 'e.najera@ugto.mx', 2, 2023, 8.9, 49),
('Fabian', 'Orozco', 'Ocampo', 'f.orozco@ugto.mx', 4, 2022, 9.0, 50),
('Gema', 'Pineda', 'Pardo', 'g.pineda@ugto.mx', 6, 2021, 9.5, 1),
('Homero', 'Quintana', 'Quezada', 'h.quintana@ugto.mx', 8, 2020, 9.8, 2),
('Imelda', 'Robles', 'Roldan', 'i.robles@ugto.mx', 1, 2024, 8.7, 3),
('Jacobo', 'Sandoval', 'Salazar', 'j.sandoval@ugto.mx', 3, 2023, 9.2, 4),
('Kenya', 'Tellez', 'Tamez', 'k.tellez@ugto.mx', 5, 2022, 8.6, 5),
('Leonel', 'Uribe', 'Ugalde', 'l.uribe@ugto.mx', 7, 2021, 9.4, 6),
('Miriam', 'Velez', 'Valle', 'm.velez@ugto.mx', 2, 2023, 8.8, 7),
('Nestor', 'Zarate', 'Zamarripa', 'n.zarate@ugto.mx', 4, 2022, 9.1, 8),
('Olga', 'Avila', 'Alonso', 'o.avila@ugto.mx', 6, 2021, 9.6, 9),
('Pedro', 'Barron', 'Becerra', 'p.barron@ugto.mx', 8, 2020, 9.9, 10),
('Rebeca', 'Coronado', 'Cardenas', 'r.coronado@ugto.mx', 1, 2024, 8.5, 11),
('Santiago', 'Elorza', 'Davila', 's.elorza@ugto.mx', 3, 2023, 9.0, 12),
('Tatiana', 'Galvan', 'Fajardo', 't.galvan@ugto.mx', 5, 2022, 8.4, 13),
('Ulises', 'Iniguez', 'Haro', 'u.iniguez@ugto.mx', 7, 2021, 9.2, 14),
('Vanessa', 'Ledesma', 'Jaramillo', 'v.ledesma@ugto.mx', 2, 2023, 8.7, 15),
('Zacarias', 'Noriega', 'Maldonado', 'z.noriega@ugto.mx', 4, 2022, 8.9, 16);
