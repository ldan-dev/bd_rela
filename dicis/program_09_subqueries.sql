-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 5/7/26
-- DESCRIPCIÓN: subconsultas

# ----- Orden en la sintaxis de las secciones del SELECT
-- SELECT [DISTINCT]
--     #
-- FROM
--     # JOINs - Uniones
--     #
-- WHERE
--     #
-- GROUP BY
--     #
-- HAVING
--     #
-- ORDER BY
--     # LIMIT

USE catalogo_peliculas;

# Un subconsulta es una instrucción SELECT dentro de otra
# instrucción SQL (SELECT, UPDATE, DELETE, ...)
# --> De momento, SELECT dentro de otro SELECT
# --> Ciclo anidados

# Una consulta puede regresar:
#	1. Un escalar (un único)
SELECT MAX(ele_salario) AS maximo
	FROM elenco;

#	2. Un registro. Un único renglón, tupla (val1, val2, val3, ...)
SELECT *
	FROM actor
    WHERE act_id = 1;

#	3. Una tabla, una colección de registros/tuplas (t1, t2, t3, ...)
SELECT *
	FROM actor
    WHERE act_id IN (1, 10, 15);

# El resultado de la consulta se almacena en la memoria de manera
# temporal y puede usarse de manera interina.

## Ejercicio 1: Recuperar todas las columnas de las películas
## con la duración más larga de todas (duración máxima).

# Intento 1:
SELECT *
	FROM pelicula
    ORDER BY pel_duracion DESC
    LIMIT 1;

# Ordena el resultado por la duración de forma descendente
# y devuelve el primer registro.
# Sin embargo, no sé de antemano cuántas películas puedan
# tener la duración máxima, por lo que no sé qué número
# deba poner en el LIMIT

# Intento 2:
SELECT *,
		MAX(pel_duracion) AS maximo
	FROM pelicula;
# Al usar más columnas con MAX, se espera que esas
# columnas (todas, en este caso) sirvan como criterio
# de agrupamiento

SELECT *,
		MAX(pel_duracion) AS maximo
	FROM pelicula
	GROUP BY *;
# Error, * no se puede usar para agrupar.

SELECT pel_titulo AS titulo,
		MAX(pel_duracion) AS maximo
	FROM pelicula
	GROUP BY titulo;
# No funciona, me da todas las películas


# Intento 3: subconsulta
# Paso 1: Obtener la duración máxima de las películas
SELECT pel_duracion AS duracion
	FROM pelicula
    ORDER BY duracion DESC
    LIMIT 1;

SELECT MAX(pel_duracion) AS maximo
	FROM pelicula;
# Paso 2: Usar el resultado de la consulta previa
# en una consulta externa
SELECT *
	FROM pelicula
    WHERE pel_duracion = (SELECT MAX(pel_duracion) AS maximo
							FROM pelicula);
# Orden de ejecución:
# 1. Subconsulta --> Duración máxima (escalar)
# 2. FROM - pelicula
# 3. WHERE

SELECT *
    FROM pelicula;


# ## Ejercicio 2: Recuperar los nombres de los actores con el salario
# ## más alto en todas las películas
# # Paso 1: Obtener el salario máximo de la tabla elenco
#
SELECT MAX(ele_salario) AS maximo
	FROM elenco;

SELECT *
    FROM elenco;

#
# # Paso 2: Obtener el id de los actores con el salario máximo
#
SELECT ele_act_id AS act_id,
		ele_salario AS salario
	FROM elenco
    WHERE ele_salario = (SELECT MAX(ele_salario) AS maximo
							FROM elenco);


# Paso 3: Unir las subconsulta anterior con la tabla actor
# para obtener los nombres
#
SELECT elenco.ele_act_id AS act_id,
		actor.act_nombre AS nombre,
        elenco.ele_salario AS salario
	FROM elenco # Tabla izquierda
    INNER JOIN actor # Tabla derecha
		ON actor.act_id = elenco.ele_act_id
	WHERE elenco.ele_salario = (SELECT MAX(elenco.ele_salario) AS maximo
							FROM elenco);
#
# ## Ejercicio 3: Agregar el título de la película y el personaje
#
# ## que hizo cada actor de la consulta previa.
#
# SELECT elenco.ele_act_id AS act_id,
#
# 		actor.act_nombre AS nombre,
#
#         elenco.ele_personaje AS personaje,
#
#         pelicula.pel_titulo AS titulo,
#
#         elenco.ele_salario AS salario
#
# 	FROM elenco # Tabla izquierda
#
#     INNER JOIN actor # Tabla derecha --> Nueva tabla izquierda
#
# 		ON actor.act_id = elenco.ele_act_id
#
# 	INNER JOIN pelicula # Nueva tabla derecha
#
# 		ON pelicula.pel_id = elenco.ele_pel_id
#
# 	WHERE elenco.ele_salario = (SELECT MAX(elenco.ele_salario) AS maximo
#
# 							FROM elenco);
#


## Ejercicio 4: Recuperar el título de las películas que hayan
## pagado el salario más alto de todas.
# Paso 1: Encontrar el salario máximo
SELECT MAX(ele_salario) AS maximo
	FROM elenco;

# Paso 2: Encontrar el id de las películas con los
# salarios máximos
SELECT ele_pel_id AS pel_id,
		ele_salario AS salario
	FROM elenco
    WHERe ele_salario = (SELECT MAX(ele_salario) AS maximo
							FROM elenco);

# Paso 3: Agregar el título de las películas
SELECT elenco.ele_pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_salario AS salario
	FROM elenco
    INNER JOIN pelicula
		ON pelicula.pel_id = elenco.ele_pel_id
    WHERE elenco.ele_salario = (SELECT MAX(elenco.ele_salario) AS maximo
							FROM elenco);
# El resultado me da registros duplicados, porque el salario
# máximo se pagó en la misma película dos veces para dos
# actores diferentes.

# si solo me interesa recuperar el título una vez
SELECT DISTINCT ele_pel_id AS pel_id,
	pelicula.pel_titulo AS titulo,
		ele_salario AS salario
	FROM elenco
    INNER JOIN pelicula
		ON pelicula.pel_id = elenco.ele_pel_id
    WHERE ele_salario = (SELECT MAX(ele_salario) AS maximo
							FROM elenco);
# DISTINCT elimina registros duplicados


## Ejercicio 5: Recuperar el nombre de los actores que participaron
## en las películas con el título más largo de todas (en caracteres)
# Paso 1: Obtener el título y la longitud del título en caracteres
SELECT pelicula.pel_titulo AS titulo,
		CHAR_LENGTH(pelicula.pel_titulo) AS longitud
	FROM pelicula;

# Paso 2: Obtener la longitud más larga (máxima) de los títulos
SELECT MAX(CHAR_LENGTH(pelicula.pel_titulo)) AS mas_largo
	FROM pelicula;

# Paso 3: Recupera los títulos que tienen la longitud más larga
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		CHAR_LENGTH(pelicula.pel_titulo) AS longitud
	FROM pelicula
    WHERE CHAR_LENGTH(pelicula.pel_titulo) = (SELECT MAX(CHAR_LENGTH(pelicula.pel_titulo)) AS mas_largo
												FROM pelicula);

# Paso 4: Unir con la tabla elenco para obtener los
# ids de los actores que participaron en las películas
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		CHAR_LENGTH(pelicula.pel_titulo) AS longitud,
        elenco.ele_act_id AS act_id
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
    WHERE CHAR_LENGTH(pelicula.pel_titulo) = (SELECT MAX(CHAR_LENGTH(pelicula.pel_titulo)) AS mas_largo
												FROM pelicula);

# Paso 5: Unir con la tabla actor para obtener los nombres
# de los actores
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		CHAR_LENGTH(pelicula.pel_titulo) AS longitud,
        elenco.ele_act_id AS act_id,
        actor.act_nombre AS nombre
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id
    WHERE CHAR_LENGTH(pelicula.pel_titulo) = (SELECT MAX(CHAR_LENGTH(pelicula.pel_titulo)) AS mas_largo
												FROM pelicula);
# Orden de ejecución:
# 1. Subconsulta
# 2. FROM
# 3. JOINs
# 4. WHERE


## Ejercicio 6: Recuperar el id de las peliculas, el salario más
## alto por película y el id de los actores que obtuvieron ese
## salario en cada película.

# Paso 1: Recuperar el salario más alto (máximo) por película
SELECT elenco.ele_pel_id AS pel_id,
		MAX(elenco.ele_salario) AS sal_max
	FROM elenco
    GROUP BY pel_id;
#     ORDER BY sal_max DESC ;

# Esto me devuelve un registro para cada grupo
# registro = tupla (val1, val2, val3, ...)
# --> Tabla --> Colección de tuplas (t1, t2, t3, ...)

# Paso 2: Recuperar los ids de los actores con el salario más
# alto por película
SELECT elenco.ele_pel_id AS pel_id,
		elenco.ele_act_id AS act_id,
        elenco.ele_salario AS salario
	FROM elenco
    WHERE (elenco.ele_pel_id, elenco.ele_salario) IN
									(SELECT elenco.ele_pel_id AS pel_id,
										MAX(elenco.ele_salario) AS sal_max
									FROM elenco
									GROUP BY pel_id);
# La subconsulta me devuelve una tabla que se entiende
# como una colección de tuplas (registros).
# cada tupla contiene una película (id) y su salario más alto
# En la condición WHERE busco que la combinación
# de película y salario se encuentre en la colección

# nota: debe de tener el mismo numero de columnas las tuplas del operador IN, lo que va a buscarse y el de entrada

# Paso 3: Agregar el título de la película, el nombre del actor
# y el personaje que hizo
SELECT elenco.ele_pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS act_id,
        actor.act_nombre AS nombre,
        elenco.ele_personaje AS personaje,
        elenco.ele_salario AS salario
	FROM elenco
    INNER JOIN pelicula
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id
    WHERE (elenco.ele_pel_id, elenco.ele_salario) IN
									(SELECT elenco.ele_pel_id AS pel_id,
										MAX(elenco.ele_salario) AS sal_max
									FROM elenco
									GROUP BY pel_id);


## Ejercicio 7: Recuperar los actores que nunca han participado
## en alguna película

# Paso 1: Actores en películas
SELECT DISTINCT ele_act_id AS act_id
	FROM elenco;

# Paso 2: Actores totales
SELECT act_id AS act_id
	FROM actor;

# Paso 3: Unir las dos consultas previas
SELECT act_id AS act_id,
		act_nombre AS nombre
	FROM actor
    WHERE act_id NOT IN (
		SELECT DISTINCT ele_act_id AS act_id
			FROM elenco
    );


## Ejercicio 8: Recuperar las películas donde participa un
## actor con nombre específico

# Paso 1: Recuperar el id del actor con nombre específico
SELECT act_id AS act_id
	FROM actor
    WHERE act_nombre = 'Keanu Reeves';

# Paso 2: Recuperar los ids de las películas para ese actor (id)
SELECT ele_pel_id
	FROM elenco
    WHERE ele_act_id = (
		SELECT act_id AS act_id
		FROM actor
		WHERE act_nombre = 'Keanu Reeves'
    );


# Orden de ejecución:
# 1. Subconsulta: id del actor
# 2. FROM
# 3. WHERE

# Paso 3: Agregar la información de las películas
SELECT pel_id AS pel_id,
		pel_titulo AS titulo,
        pel_director AS director,
        pel_genero AS genero
	FROM pelicula
    WHERE pel_id IN (
		SELECT ele_pel_id
			FROM elenco
			WHERE ele_act_id = (
				SELECT act_id AS act_id
					FROM actor
					WHERE act_nombre = 'Keanu Reeves'
			)
    );




## Ejercicio 9: Recuperar el promedio de duración de las películas
## y las películas cuya duración es mayor al promedio.

# Paso 1: Calcular el promedio de la duración de las películas
SELECT AVG(pel_duracion) AS promedio
	FROM pelicula;

# Paso 2: películas que duran más que el promedio
SELECT pel_id AS pel_id,
		pel_titulo AS titulo,
        pel_duracion AS duracion
	FROM pelicula
    WHERE pel_duracion > (
		SELECT AVG(pel_duracion) AS promedio
			FROM pelicula
    );


# Paso 3: Agregar al resultado el promedio de duración
# de todas las películas
SELECT pel_id AS pel_id,
		pel_titulo AS titulo,
        pel_duracion AS duracion,
        (SELECT AVG(pel_duracion) AS promedio
			FROM pelicula) AS duracion_promedio
	FROM pelicula
    WHERE pel_duracion > (
		SELECT AVG(pel_duracion) AS promedio
			FROM pelicula
    );


## Ejercicio 10: Recuperar las películas cuyo director dirige
## más de una película

# Paso 1: Contar cuántas películas tiene cada director
SELECT pel_director AS director,
		COUNT(pel_director) AS cuenta
	FROM pelicula
    GROUP BY director;

# Paso 2: Solo aquellos que tengan más de 1 películas
SELECT pel_director AS director,
		COUNT(pel_director) AS cuenta
	FROM pelicula
    GROUP BY director
    HAVING cuenta > 1;

# Paso 3: Recuperar los datos de las películas de esos
# directores
SELECT pel_id AS pel_id,
		pel_titulo AS titulo,
        pel_genero AS genero,
        pel_duracion AS duracion,
        pel_director AS director
	FROM pelicula
    WHERE pel_director IN (
			SELECT pel_director AS director
				FROM pelicula
				GROUP BY director
				HAVING COUNT(pel_director) > 1
    );



## Ejercicio 11: Recuperar las películas donde al menos
## un actor sea de Reino Unido.

# Paso 1: Recuperar los ids de películas con actores de
# Reino Unido
SELECT elenco.ele_pel_id AS pel_id,
		elenco.ele_act_id AS act_id,
        actor.act_pais AS pais
	FROM elenco # tabla izquierda
    INNER JOIN actor # tabla derecha
		ON actor.act_id = elenco.ele_act_id
	WHERE actor.act_pais = 'Reino Unido';



# Paso 2: Agregar la información de las películas
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero,
        pelicula.pel_director AS director
	FROM pelicula
    WHERE pelicula.pel_id IN (
			SELECT elenco.ele_pel_id AS pel_id
				FROM elenco # tabla izquierda
				INNER JOIN actor # tabla derecha
					ON actor.act_id = elenco.ele_act_id
				WHERE actor.act_pais = 'Reino Unido'
    );

# Paso 3: Agregar el nombre y el país de los actores
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero,
        pelicula.pel_director AS director,
        actor.act_nombre AS nombre,
        actor.act_pais AS pais
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id
    WHERE pelicula.pel_id IN (
			SELECT elenco.ele_pel_id AS pel_id
				FROM elenco # tabla izquierda
				INNER JOIN actor # tabla derecha
					ON actor.act_id = elenco.ele_act_id
				WHERE actor.act_pais = 'Reino Unido'
    );


## Ejercicio 12: Recuperar los actores que tienen un salario
## mayor al promedio de su misma categoría (protagónico, soporte, extra).
# Subconsulta correlacionadas
# Hace referencia al registro actual de la consulta externa
SELECT actor.act_nombre AS nombre,
		e1.ele_salario AS salario,
        e1.ele_categoria AS categoria,
        (
        SELECT AVG(e2.ele_salario) AS promedio
			FROM elenco AS e2
            WHERE e1.ele_categoria = e2.ele_categoria
       ) AS prom
	FROM actor
    INNER JOIN elenco AS e1
		ON actor.act_id = e1.ele_act_id
	WHERE e1.ele_salario > (
		SELECT AVG(e2.ele_salario) AS promedio
			FROM elenco AS e2
            WHERE e1.ele_categoria = e2.ele_categoria
    );

## Ejercicio 13: Recuperar los actores cuyo salario es mayor
## al promedio de esa misma película
SELECT actor.act_nombre AS nombre,
		pelicula.pel_titulo AS titulo,
        e1.ele_salario AS salario
	FROM actor
    INNER JOIN elenco AS e1
		ON actor.act_id = e1.ele_act_id
	INNER JOIN pelicula
		ON pelicula.pel_id = e1.ele_pel_id
	WHERE e1.ele_salario > (
		SELECT AVG(e2.ele_salario) AS promedio
			FROM elenco AS e2
            WHERE e2.ele_pel_id = e1.ele_pel_id
    );

# Agregar el salario promedio por película
# como una columna en la consulta externa
SELECT actor.act_nombre AS nombre,
		pelicula.pel_titulo AS titulo,
        e1.ele_salario AS salario,
        (SELECT AVG(e2.ele_salario) AS promedio
			FROM elenco AS e2
            WHERE e2.ele_pel_id = e1.ele_pel_id) AS promedio_pelicula
	FROM actor
    INNER JOIN elenco AS e1
		ON actor.act_id = e1.ele_act_id
	INNER JOIN pelicula
		ON pelicula.pel_id = e1.ele_pel_id
	WHERE e1.ele_salario > (
		SELECT AVG(e2.ele_salario) AS promedio
			FROM elenco AS e2
            WHERE e2.ele_pel_id = e1.ele_pel_id
    );



## Ejercicio 14: Recuperar los actores que participaron en
## las películas con mayor duración por año

# Paso 1: Duración máxima por año
SELECT YEAR(pel_fecha_estreno) AS anio,
		MAX(pel_duracion) AS maximo
	FROM pelicula
    GROUP BY anio;

# Paso 2: Unir información de las películas
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_duracion AS duracion,
        YEAR(pelicula.pel_fecha_estreno) AS anio
	FROM pelicula
    INNER JOIN (
			SELECT YEAR(pel_fecha_estreno) AS anio,
				MAX(pel_duracion) AS maximo
			FROM pelicula
			GROUP BY anio
        ) AS q1 # tabla a partir de
        ON YEAR(pelicula.pel_fecha_estreno)  = q1.anio
			AND pelicula.pel_duracion = q1.maximo;

# Paso 3: Agregar la información de los actores que participaron
# en cada película.
SELECT pelicula.pel_titulo AS titulo,
		pelicula.pel_duracion AS duracion,
        YEAR(pelicula.pel_fecha_estreno) AS anio,
        actor.act_nombre AS nombre,
        elenco.ele_personaje AS personaje
	FROM pelicula
    INNER JOIN (
			SELECT YEAR(pel_fecha_estreno) AS anio,
				MAX(pel_duracion) AS maximo
			FROM pelicula
			GROUP BY anio
        ) AS q1
        ON YEAR(pelicula.pel_fecha_estreno)  = q1.anio
			AND pelicula.pel_duracion = q1.maximo
	INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor
		ON actor.act_id = elenco.ele_act_id;



## Ejercicio 15: Recuperar los géneros que más pagaron
## a sus actores.

# Paso 1: Obtener los totales pagados por cada género
SELECT pelicula.pel_genero AS genero,
		SUM(elenco.ele_salario) AS total_genero
	FROM pelicula
    INNER JOIN elenco
		ON pelicula.pel_id = elenco.ele_pel_id
	GROUP BY genero;

# Paso 2: Encontrar el máximo de las sumas
SELECT MAX(q1.total_genero) AS maximo
	FROM
		(SELECT pelicula.pel_genero AS genero,
				SUM(elenco.ele_salario) AS total_genero
			FROM pelicula
			INNER JOIN elenco
				ON pelicula.pel_id = elenco.ele_pel_id
			GROUP BY genero) AS q1;

# Paso 3: Devolver el género con el máximo pagado
SELECT q2.genero AS genero,
		q2.total_genero AS total
	FROM
		(SELECT pelicula.pel_genero AS genero,
				SUM(elenco.ele_salario) AS total_genero
			FROM pelicula
			INNER JOIN elenco
				ON pelicula.pel_id = elenco.ele_pel_id
			GROUP BY genero) AS q2
	WHERE q2.total_genero = (
			SELECT MAX(q1.total_genero) AS maximo
				FROM
					(SELECT pelicula.pel_genero AS genero,
							SUM(elenco.ele_salario) AS total_genero
						FROM pelicula
						INNER JOIN elenco
							ON pelicula.pel_id = elenco.ele_pel_id
						GROUP BY genero) AS q1
					);