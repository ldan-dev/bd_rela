-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 5/14/26
-- DESCRIPCIÓN: 

# ----- Orden en la sintaxis de las secciones del SELECT
#
# SELECT [DISTINCT]
#     #
# FROM
#     # JOINs - Uniones
#     #
# WHERE
#     #
# GROUP BY
#     #
# HAVING
#     #
# ORDER BY
#     # LIMIT


# ++++++++++++++++++
# +++++ UPDATE +++++
# ++++++++++++++++++
# Actualizar datos en una tabla

# --- Actualizar datos de la tabla contacto
USE agenda;

SELECT * FROM contacto WHERE con_id = 3;

# 1. Actualizar el teléfono de un contacto con id específico
UPDATE contacto
	SET con_telefono = '2225874596'
    WHERE con_id = 3;
# Actualiza el teléfono para el contacto con id = 3


# 2. Actualizar el teléfono de un contacto con un nombre específico
UPDATE contacto
	SET con_telefono = '4421234567'
	WHERE con_nombre = 'Jéssica Luna';
# Actualiza el teléfono para el contacto con nombre 'Jéssica Luna'

# --- Actualizar datos de la tabla cita
# 1. Recorrer todas las citas 2 días hacia adelante
UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 2);
# Agrega 2 días al atributo cit_fecha EN TODOS LOS REGISTROS
# (no hay una sección WHERE que restrinja la actualización)
# No se puede realizar por el modo seguro que está activado.


UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 2)
    WHERE cit_fecha = '2026-03-18';
# Agrega 2 días al atributo cit_fecha cuando la fecha sea '2026-03-18'

SELECT * FROM cita
    WHERE cit_fecha = '2026-03-20'; # agregarle 2 días

UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 2)
    WHERE cit_id BETWEEN 3 AND 6;
# Agrega 2 días al atributo cit_fecha cuando el id esté entre 3 y 6 (inclusivo)

# Sin la sección WHERE se actualizan todos los registros de la tabla.
# Hay que tener cuidado con los atributos que se quieren actualizar,
# utilizar las condiciones adecuadas.
# antes de hacer la actualizacion/delete es mejor primero hacer un select de los datos para verlos

# Además, considerar las condiciones/restricciones de unicidad.
UPDATE contacto
	SET con_telefono = '4642233445'
    WHERE con_id = 1;
# Intenta actualizar el teléfono para el contacto con id = 1
# Error! Tenemos definido el teléfono como UNIQUE, no puede haber
# 2 contactos con el mismo teléfono.

UPDATE cita
	SET cit_hora = '16:00:00'
    WHERE cit_id = 1;
# Intenta actualizar la hora para la cita con id = 7
# Error! ya tenemos una cita con esa misma fecha y hora.

# ************** Operadores lógicos **************
# AND y
# OR o
# NOT no

SELECT * FROM cita
    WHERE (cit_fecha = '2026-03-12') AND (cit_hora = '15:20:00'); # 11,"Plaza Jacarandas, Irapuato",2026-03-12,15:20:00,7

SELECT * FROM cita WHERE cit_id = 11; # 11,"Plaza Jacarandas, Irapuato",2026-03-13,15:20:00,7 --> al aplicar el cambio

UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE (cit_fecha = '2026-03-12') AND (cit_hora = '15:20:00');
# Agrega 1 día a la fecha para los registros que cumplan ambas condiciones.

UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE (cit_fecha = '2026-03-10') OR (cit_fecha = '2026-03-23');
# Agrega 1 día a la fecha para los registros de cualquiera de las
# dos fechas.

UPDATE cita
	SET cit_hora = ADDTIME(cit_hora, '1:00:00')
    WHERE (cit_fecha = '2026-03-11') OR (cit_fecha = '2026-03-24');
# Agrega 1 hora a las citas de cualquiera de las dos fechas
# ADDTIME agrega una cantidad de tiempo a un atributo TIME/DATETIME
# utiliza el formato 'hh:mm:ss'

UPDATE cita
	SET cit_hora = ADDTIME(cit_hora, '-2:00:00')
    WHERE ((cit_fecha = '2026-03-15') AND (cit_hora = '18:00:00'))
		OR ((cit_fecha = '2026-03-13') AND (cit_hora = '15:20:00'));
# Quita 2 horas de las citas con las fechas y horas indicadas.

# En el caso de las llaves foráneas, tenemos la restricción de
# integridad referencial. El valor que se da para una llave foránea
# debe existir en la llave primaria de la tabla a que se hace referencia
# (tabla padre).
UPDATE cita
	SET cit_con_id = 55
    WHERE (cit_con_id = 2)
		AND (cit_fecha = '2026-03-25')
        AND (cit_hora = '11:00:00');
# con_id = 55 no existe en la tabla contacto
# Error!: Se rompe la restricción de integridad referencial.

UPDATE cita
	SET cit_con_id = 9
    WHERE (cit_con_id = 2)
		AND (cit_fecha = '2026-03-25')
        AND (cit_hora = '11:00:00');
# con_id = 9 sí existe en la tabla contacto
# Esto si se puede actualizar

# ************** Operadores de comparación **************
# = 		Igual (funciona con practicamente cualquier tipo de dato)
# <> o !=	Diferente de (funciona con practicamente cualquier tipo de dato)
# <			Menor que (funciona con tipos numéricos y fechas)
# >			Mayor que (funciona con tipos numéricos y fechas)
# <=		Menor o igual que (funciona con tipos numéricos y fechas)
# >=		Mayor o igual que (funciona con tipos numéricos y fechas)
UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE cit_fecha > '2026-05-20';
# Agrega 1 día a las citas con fechas posteriores a la fecha de referencia

UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE cit_fecha <= '2026-03-11';
# Agrega 1 día a las citas con fechas anteriores a la fecha de referencia

UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE cit_fecha != '2026-03-25';
# Agrega 1 día a las citas con fechas diferentes a la fecha de referencia

UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE NOT cit_fecha = '2026-03-25';
# Agrega 1 día a las citas con fechas que no sean iguales a la fecha de referencia

# ************** Operadores de pertenencia **************
# BETWEEN
# IN
UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE cit_fecha BETWEEN '2026-03-01' AND '2026-03-15';
# Agrega 1 día a las citas si su fecha se encuentra entre
# el rango de fechas indicado.

UPDATE cita
	SET cit_fecha = ADDDATE(cit_fecha, 1)
    WHERE cit_fecha IN ('2026-03-12', '2026-04-13', '2026-05-13');
# Agrega 1 día a las citas si su fecha se encuentra dentro de una
# lista de valores posibles.
# Esto es equivalente a:
# (cit_fecha = '2026-03-12') OR (cit_fecha = '2026-04-13') OR (cit_fecha = '2026-05-13')

# ************** Operadores string: LIKE **************
UPDATE cita
	SET cit_lugar = 'Hospital'
    WHERE cit_lugar = 'Plaza Boulevares, Qro';
# Actualiza el lugar de las citas que tengan el lugar 'Plaza Boulevares, Qro'
# Error! La columna cit_lugar no está indexada, no se puede usar para
# la actualización.

UPDATE cita
	SET cit_lugar = 'Hospital'
    WHERE (cit_lugar LIKE 'Plaza%')
		AND (cit_fecha BETWEEN '2026-03-01' AND '2026-04-30');
# En este caso, el comodín '%' considera cualquier string, y el
# patrón busca si el string a evaluar inicia en 'Plaza'

### ----- Actualizar datos de una tabla, usando datos de otra tabla
UPDATE cita
	INNER JOIN contacto
		ON contacto.con_id = cita.cit_con_id
    SET cita.cit_fecha = ADDDATE(cit_fecha, 5)
    WHERE contacto.con_telefono = '5556778899';

UPDATE cita
    SET cita.cit_fecha = ADDDATE(cit_fecha, 10)
    WHERE cit_id IN (SELECT cit_id WHERE cit_fecha > '2026-11-01');

UPDATE cita
    SET cit_id = 100
    WHERE cit_id = 2;

UPDATE cita
    SET cit_id = 2
    WHERE cit_id = 100;


# no sirve porq ya sirve esa PK ya existe
UPDATE cita
    SET cit_id = 1
    WHERE cit_id = 2;



# ++++++++++++++++++
# +++++ DELETE +++++
# ++++++++++++++++++
# Borrar/eliminar datos en una tabla

# --- Eliminar datos de la tabla contacto
# 1. Eliminar el contacto con id = 1
DELETE FROM contacto
	WHERE con_id = 1;
# No puedo eliminar el contacto, porque tiene citas
# asociadas.

# Eliminar (borrar) datos: registros completos de una tabla.
# Dependiendo de la propiedad ON DELETE definida en las tablas que tienen
# una llave foránea, normalmente primero debemos eliminar los registros
# de las tablas dependientes (con llave foránea).

# En este caso, como tenemos un ON DELETE RESTRICT (valor por default)
# en la tabla cita, no podría borrar un contacto si el contacto tiene
# citas asociadas.


# Primero eliminar datos de la tabla cita
DELETE FROM cita
	WHERE cit_con_id = 1;

# Ahora sí podemos eliminar el contacto deseado
DELETE FROM contacto
	WHERE con_id = 1;

# Si hubieramos usado la opción ON DELETE CASCADE en la definición
# de la tabla cita, al borrar el contacto, se hubieran borrado
# todas sus citas asociadas.

# 2. Eliminar un contacto con un teléfono específico (1234567890)
DELETE FROM contacto
	WHERE con_telefono = '1234567890';

# El contacto no tiene citas asociadas, por lo tanto
# se borra de manera directa.

# --- Eliminar datos de la tabla cita

# 1. Eliminar citas con una fecha específica '2026-03-10'
DELETE FROM cita
	WHERE cit_fecha = '2026-03-17';

# 2. Eliminar una cita con una fecha y hora específicas:
# '2026-03-22' y '11:00:00', comparando esos atributos.
DELETE FROM cita
	WHERE (cit_fecha = '2026-03-22') AND (cit_hora = '11:00:00');

# 3. Eliminar las citas de dos fechas en específico
# '2026-03-08' '2024-10-19'.
DELETE FROM cita
	WHERE (cit_fecha = '2026-03-09') OR (cit_fecha = '2026-04-14');

# 4. Eliminar las citas de varias fechas continuas
DELETE FROM cita
	WHERE (cit_fecha = '2026-05-04')
		OR (cit_fecha = '2026-05-06')
        OR (cit_fecha = '2026-05-07')
        OR (cit_fecha = '2026-05-09');

DELETE FROM cita
	WHERE (cit_fecha >= '2026-05-14') AND (cit_fecha <= '2026-05-22');
# Elimina las citas en un rango de fechas

DELETE FROM cita
	WHERE cit_fecha BETWEEN '2026-03-01' AND '2026-03-15';
# Elimina las citas en un rango de fechas
# Similar a (cit_fecha >= '2024-11-01') AND (cit_fecha <= '2024-12-15')

DELETE FROM cita
	WHERE cit_hora >= '15:00:00'
		AND cit_fecha >= '2026-04-24';
# Elimina las citas con horas a partir de las 15:00
# posteriores a la fecha '2026-04-24'


### ----- Borrar datos de una tabla, usando datos de otra tabla

# Eliminar datos de la tabla cita, usando información de la tabla contacto

DELETE contacto, cita # Estas son las tablas que voy a usar en total
	FROM cita # Esta es la tabla en donde quiero borrar
    INNER JOIN contacto
		ON contacto.con_id = cita.cit_con_id
    WHERE (contacto.con_nombre LIKE '%ez')
		AND (cita.cit_id > 30);
# El modo seguro requiere el uso de una llave dentro del WHERE


# Sin la restricción del WHERE se borran todos los registros de la tabla
# ¡¡¡ PRECAUCIÓN !!! --> No ejecutar un DELETE sin WHERE
DELETE FROM cita;
DELETE FROM contacto;
# El modo seguro impide que esto se ejecute

# Notas:
# El DELETE (igual que el UPDATE y SELECT) funciona de manera similar a un for en un
# lenguaje de programación imperativa.
# Va iterando sobre cada registro y evalúa la condición sobre los valores de ese
# registro, si la condición se cumple, se ejecuta la instrucción (DELETE, UPDATE, SELECT).

# Notas importantes:
# 1. UPDATE y DELETE pueden usar los mismos operadores en la sección WHERE que SELECT.

# 2. Las operaciones UPDATE y DELETE afectan de manera PERMANENTE a los datos.

# Una vez borrados o actualizados los datos, no se pueden recuperar
# o volver a un estado previo.

# Formas de mitigar ese impacto:
# a. Preguntar al usuario si está seguro de las operaciones
# (se hace a nivel de la construcción del sistema).
# b. Crear un respaldo de los datos en un momento determinado
# (programado).
# c. Guardar los datos en un caché (memoria temporal) para poder
# recuperarlos en caso de que se requiera (papelera de reciclaje