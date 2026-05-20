-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 5/18/26
-- DESCRIPCIÓN: TRIGGERS

# ----- Orden en la sintaxis de las secciones del SELECT
# SELECT [DISTINCT]
# FROM
#     # JOINs - Uniones
# WHERE
# GROUP BY
# HAVING
# ORDER BY
#     # LIMIT

##################
#    TRIGGERS    #
##################
# Un trigger es un objeto (programa) de base de datos con un nombre
# que está asociado a una tabla y se activa automáticamente cuando
# ocurre un evento particular en dicha tabla (i. e.: insert, delete, update).

# En MySQL, los triggers funcionan a nivel de registro.
# Por lo tanto, se activan por cada registro que se inserta,
# actualiza o elimina.
# Por ejemplo, si en una tabla se insertan, actualizan o
# eliminan 100 registros, el trigger se invoca automáticamente
# 100 veces para los 100 registros afectados.

# Ventajas de los triggers
# - Ayudan a verificar la integridad de los datos.
# - Gestionan errores desde la capa de la base de datos.
# - Ofrecen una forma de ejecutar tareas programadas.
# - Pueden ayudar en la auditoría de los cambios de datos en las tablas.

# Desventajas de los triggers
# - No pueden realizar todas las validaciones.
# - Pueden ser difíciles de depurar (troubleshoot) porque se
# ejecutan automáticamente y pueden no ser visibles para
# las aplicaciones cliente.
# - Pueden aumentar la carga de trabajo (overhead) del servidor MySQL.

#### CREATE TRIGGER
## Opciones:
##			BEFORE|AFTER : INSERT | UPDATE | DELETE

# BEFORE: Antes de que los datos se almacenen en la base de datos.
# AFTER: Después de que los datos se almacenen en la base de datos.

#################
USE tienda;

## BEFORE INSERT
## Se ejecuta antes de que el registro se almacene en la BD
DELIMITER $$
CREATE TRIGGER before_detalle_insert
	BEFORE INSERT # Momento de ejecución
    ON detalle_pedido # Tabla en la que se almacena el trigger
    FOR EACH ROW
    BEGIN
		SET NEW.det_subtotal = NEW.det_cantidad
								* (SELECT producto.prod_precio
										FROM producto
                                        WHERE producto.prod_id = NEW.det_prod_id);
    END$$
DELIMITER ;
# NEW hace referencia al registro que estoy insertando.

# - Dado que el punto y coma (;) se utiliza tanto para las sentencias SQL
# como para la definición del trigger, es necesario cambiar la
# definición del delimitador (delimiter) de forma temporal.

# - El valor de las columnas a insertar se pueden modificar ANTES
# de que se guarden permanentemente en la BD.
# - El valor de las columnas NO SE PUEDE cambiar después de que la información
# ya está almacenada en la BD (inserción o modificación).
# - Por tanto, SET NEW.columna solo puede usarse en un trigger de tipo BEFORE.

# - Antes de insertar el registro en la tabla detalle_pedido, se
# calcula y actualiza el subtotal utilizando la información de la tabla producto.

INSERT INTO detalle_pedido(det_ped_id,
				det_prod_id,
                det_cantidad)
	VALUES (1, 31, 5);

SELECT *
    FROM detalle_pedido;


#################
## AFTER INSERT
## Se ejecuta después de que el registro se almacene permanentemente en la BD
CREATE TRIGGER after_detalle_insert
	AFTER INSERT # Momento de ejecución
    ON detalle_pedido # Tabla en la que se almacena el trigger
    FOR EACH ROW
		UPDATE pedido
			SET pedido.ped_total = pedido.ped_total + NEW.det_subtotal
		WHERE pedido.ped_id = NEW.det_ped_id;
# BEGIN END solo son necesarios cuando se ejecuta
# más de una instrucción dentro del FOR EACH ROW

# El delimitador ; solo se cambia cuando
# se usa BEGIN END

# - Después de insertar el registro en la tabla detalle_pedido
# el registro correspondiente en la tabla pedido se
# actualiza sumando el subtotal

INSERT INTO detalle_pedido(det_ped_id,
				det_prod_id,
                det_cantidad)
	VALUES	(1, 49, 2),
			(1, 18, 4);

SELECT *
FROM detalle_pedido;

SELECT *
    FROM producto
    WHERE (prod_id IN (49, 18));


############

#################
## BEFORE UPDATE
CREATE TRIGGER before_detalle_update
	BEFORE UPDATE # Momento de ejecución
    ON detalle_pedido # Tabla en la que se almacena el trigger
    FOR EACH ROW
		SET NEW.det_subtotal = NEW.det_cantidad * (SELECT producto.prod_precio
															FROM producto
															WHERE producto.prod_id = NEW.det_prod_id);



# - Antes de actualizar el registro en la tabla detalle_pedido, se
# recalcula el subtotal utilizando la información de la tabla producto.

#################
## AFTER UPDATE
DELIMITER $$
CREATE TRIGGER after_detalle_update
	AFTER UPDATE
    ON detalle_pedido
    FOR EACH ROW
    BEGIN
		UPDATE pedido
			SET pedido.ped_total = pedido.ped_total - OLD.det_subtotal
			WHERE pedido.ped_id = NEW.det_ped_id;
		UPDATE pedido
			SET pedido.ped_total = pedido.ped_total + NEW.det_subtotal
            WHERE pedido.ped_id = NEW.det_ped_id;
    END$$
DELIMITER ;
# Después de actualizar un registro en la tabla detalle_pedido
# el registro correspondiente en pedido
# se actualiza en el total.

# NEW hace referencia a los valores actualizados.
# OLD hace referencia a los valores previo

UPDATE detalle_pedido
	SET det_cantidad = 8
    WHERE det_ped_id = 1
		AND det_prod_id = 18;
# Al actualizar el valor de la columna det_cantidad
# de un producto específico en un pedido específico
# se actualizan tanto la tabla detalle_pedido
# como la tabla pedido en sus columnas correspondientes
# det_subtotal y ped_total.

SELECT *
FROM producto
    WHERE prod_id = 18; # 18500.00

SELECT *
FROM detalle_pedido
    WHERE det_prod_id= 18 AND det_ped_id = 1; # 148000.00 / 4 =


#################
## AFTER DELETE
CREATE TRIGGER after_detalle_delete
	AFTER DELETE
    ON detalle_pedido
    FOR EACH ROW
		UPDATE pedido
			SET pedido.ped_total = pedido.ped_total - OLD.det_subtotal
			WHERE pedido.ped_id = OLD.det_ped_id;
# Cuando un registro de la tabla detalle_pedido se elimina
# la columna ped_total de la tabla pedido se actualiza.

# OLD hace referencia a los valores del registros que se
# está eliminando.

DELETE FROM detalle_pedido
	WHERE det_ped_id = 1
		AND det_pro_id = 18;
DROP TRIGGER after_detalle_delete; # Elimina un trigger