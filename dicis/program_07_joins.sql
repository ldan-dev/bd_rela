-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 4/27/26
-- DESCRIPCIÓN: joins

USE catalogo_peliculas;

# ----------------------
# ----- INNER JOIN -----
# ----------------------
# --> Intersección de conjuntos
# Une dos tablas basado en una condición de unión.
# Devuelve los registros de ambas tablas que cumplan
# con la condición.

# Ejercicio 1: Recuperar el id y el título de cada película
# y los ids de los actores que participaron en ella
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS actor_id
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;
        # Condición de unión --> Intersección de conjuntos
# Es como un FOR anidado:
#	1. FOR externo: Tabla con la menor cantidad de registros
#	2. Para cada registro de la tabla externa
#		3. FOR interno: Tabla con la mayor cantidad de registros
#		4. Para cada registro de la tabla interna aplica la condición
#		de unión con el registro de la tabla externa

# Nota: El orden de recuperación y recorrido no está garantizado

# Nota sobre la condición de unión:
# Tabla padre: pelicula (llave primaria)
# Tabla hijo: elenco (llave foránea - que toma la llave primaria de la
#	tabla padre)

# Primera condición entre tablas:
#	llave primaria de la tabla padre = llave foránea de la tabla hijo

# Nota: el orden de las tablas en la consulta (izquierda, derecha)
# es relevante en los tipos de uniones descritos más adelante.

# En el caso de INNER JOIN ese orden no es relevante.
# INNER JOIN itera siempre primero sobre la tabla que tenga
# menos registros.

# Invirtiendo el orden de las tablas
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS actor_id
	FROM elenco # Tabla izquierda
    INNER JOIN pelicula # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;
# Agregando un WHERE
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS actor_id
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE pelicula.pel_genero = 'Terror';
# Orden de ejecución
# 1. FROM
# 2. INNER JOIN
# 3. WHERE
# 4. SELECT

# Nota: al hacer un join se crea una nueva tabla temporal con las columnas de todas las tablas unidas

# Agregando el salario y un ORDER BY
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS actor_id,
# 		elenco.ele_personaje AS personaje,
        elenco.ele_salario AS salario
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE pelicula.pel_genero = 'Terror'
    ORDER BY pel_id ASC, salario DESC;
# Orden de ejecución
# 1. FROM
# 2. INNER JOIN
# 3. WHERE
# 4. SELECT
# 5. ORDER BY

# Agregando un LIMIT
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS actor_id,
        elenco.ele_salario AS salario
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE pelicula.pel_genero = 'Terror'
    ORDER BY pel_id ASC, salario DESC
    LIMIT 3, 5;
# Orden de ejecución
# 1. FROM
# 2. INNER JOIN
# 3. WHERE
# 4. SELECT
# 5. ORDER BY
# 6. LIMIT

# Agregando una función
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS actor_id,
        FORMAT(elenco.ele_salario, 0) AS salario
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE pelicula.pel_genero = 'Terror'
    ORDER BY pel_id ASC, salario DESC
    LIMIT 3, 5;
# Orden de ejecución
# 1. FROM
# 2. INNER JOIN
# 3. WHERE
# 4. Funciones
# 5. SELECT
# 6. ORDER BY
# 7. LIMIT

# Ejercicio 2: Recuperar también el nombre y el país de los
# actores, y el personaje y su categoría en las películas
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
		elenco.ele_act_id AS actor_id,
        actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        FORMAT(elenco.ele_salario, 0) AS salario
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Primera tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
        # Tabla padre: pelicula (llave primaria)
        # Tabla hijo: elenco (llave foránea)
        # Esta primera unión produce una tabla temporal que es el resultado
        # de la unión de las dos tablas previas: pelicula y elenco
        # Esta tabla se vuelve la tabla izquierda
	INNER JOIN actor # Segunda tabla derecha
		ON actor.act_id = elenco.ele_act_id
        # Tabla padre: actor (llave primaria)
        # Tabla hijo: elenco (llave foránea)
        # Condición: llave primaria (actor) = llave foránea (elenco)
	WHERE pelicula.pel_genero = 'Terror'
    ORDER BY pel_id ASC, salario DESC;
# Orden de ejecución
# 1. FROM
# 2. Primer INNER JOIN - pelicula - elenco
# 3. Segundo INNER JOIN - lo anterior - actor
# 4. WHERE
# 5. Funciones
# 6. SELECT
# 7. ORDER BY

# Quitando los ids para que se vea más limpio
SELECT pelicula.pel_titulo AS titulo,
        actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        FORMAT(elenco.ele_salario, 0) AS salario
	FROM pelicula # Tabla izquierda
    INNER JOIN elenco # Primera tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	INNER JOIN actor # Segunda tabla derecha
		ON actor.act_id = elenco.ele_act_id
	#WHERE pelicula.pel_genero = 'Terror'
    ORDER BY pel_id ASC, salario DESC;
# Nota:
# Con INNER JOIN solo se recuperan registros de ambas tablas que tengan
# coincidencia. Si hay registros de alguna de las dos tablas que no
# coincidan con ningún registro de la otra tabla, no se recuperan.
# P. ej. Hay películas que no tiene actores asociados, o actores
# que no estén asociados a alguna película, por lo que los títulos
# de las películas o los nombres de los actores, no se recuperan.


# ---------------------
# ----- LEFT JOIN -----
# ---------------------
# Une dos tablas basado en una condición de unión. Devuelve todos
# los registros de la tabla izquierda, incluso si no hay registros
# en la tabla derecha que cumplan con la condición. Ademas, recupera
# los registros de la tabla derecha que cumplan condición.
# En caso de que no haya registros en la tabla derecha que cumplan
# con la condición, se devuelve un registro lleno de NULL para
# empatar con los registros de la tabla izquierda.

# Ejercicio 1: Recuperar el id, el título y el género de cada
# película, y los ids de los actores que participaron en ella
# Mantener las películas aunque no tengan actores que hayan
# participado en ellas
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero,
        elenco.ele_act_id AS actor_id
	FROM pelicula # Tabla izquierda
    LEFT JOIN elenco # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;
        # Tabla padre: pelicula (llave primaria)
        # Tabla hijo: elenco (llave foránea)
# Devuelve todos los registros de la tabla pelicula (izquierda)
# más los registros de elenco (derecha) que cumplan con la condición.

# IMPORTANTE: El orden de las tablas SÍ importa en LEFT JOIN

# Invirtiendo el orden de las tablas
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero,
        elenco.ele_act_id AS actor_id
	FROM elenco # Tabla izquierda
    LEFT JOIN pelicula # Tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;
# Devuelve todos los registros de la tabla elenco (izquierda)
# más los registros de pelicula (derecha) que cumplan con la condición.

# Como los ids de las películas agregadas al final no aparecene
# en la tabla elenco, no se recuperan.

# Ejercicio 2: Agregar el nombre del actor, su país, el personaje
# que hizo, su categoría y el salario que cobró en cada película
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero,
        elenco.ele_act_id AS actor_id,
        actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        elenco.ele_salario AS salario
	FROM pelicula # Tabla izquierda
    LEFT JOIN elenco # Primera tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
		# Tabla padre: pelicula (llave primaria)
        # Tabla hijo: elenco (llave foránea)
        # --> Primera tabla temporal, se vuelve la tabla izquierda
	LEFT JOIN actor # Segunda tabla derecha
		ON actor.act_id = elenco.ele_act_id;
        # Tabla padre: actor (llave primaria)
        # Tabla hijo: elenco (llave foránea)
        # --> Segunda tabla temporal

# Qué sucede si uso INNER JOIN en la segunda unión
SELECT pelicula.pel_id AS pel_id,
		pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero,
        elenco.ele_act_id AS actor_id,
        actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        elenco.ele_salario AS salario
	FROM pelicula # Tabla izquierda
    LEFT JOIN elenco # Primera tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
		# Tabla padre: pelicula (llave primaria)
        # Tabla hijo: elenco (llave foránea)
        # --> Primera tabla temporal, se vuelve la tabla izquierda
	INNER JOIN actor # Segunda tabla derecha
		ON actor.act_id = elenco.ele_act_id;
        # Tabla padre: actor (llave primaria)
        # Tabla hijo: elenco (llave foránea)
        # --> Segunda tabla temporal
# Las películas que no tienen actores asociados YA NO SE DEVUELVEN.
# porque no hay coincidencias en el atributo act_id en la tabla
# actor con ele_act_id que devuelve la primera unión, el cual
# tiene un valor NULL en la primer tabla temporal.

# Quitar los ids, darle formato al salario y usar ORDER BY
SELECT pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero,
        actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        FORMAT(elenco.ele_salario, 0) AS salario
	FROM pelicula # Tabla izquierda
    LEFT JOIN elenco # Primera tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	LEFT JOIN actor # Segunda tabla derecha
		ON actor.act_id = elenco.ele_act_id
	ORDER BY titulo;


# ----------------------
# ----- RIGHT JOIN -----
# ----------------------

# Une dos tablas basado en una condición de unión. Similar a LEFT
# JOIN, pero ahora devuelve todos los registros de la tabla derecha,
# incluso si no hay registros en la tabla izquierda que cumplan
# con la condición. Además, devuelve los registros de la tabla
# izquierda que coincidan.

# Ejercicio 1: Recuperar el id, el nombre y el país de los actores,
# y los ids de las películas en las que han participado. Incluir
# a los actores aunque no tengan películas asociadas.

SELECT actor.act_id AS actor_id,
		actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_pel_id AS pel_id
	FROM elenco # Tabla izquierda
    RIGHT JOIN actor # Tabla derecha
		ON actor.act_id = elenco.ele_act_id;

        # Tabla padre: actor

        # Tabla hijo: elenco

# IMPORTANTE: El orden de las tablas SÍ importa en RIGHT JOIN

# Invirtiendo el orden de las tablas

SELECT actor.act_id AS actor_id,
		actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_pel_id AS pel_id
	FROM actor # Tabla izquierda
    RIGHT JOIN elenco # Tabla derecha
		ON actor.act_id = elenco.ele_act_id;

        # Tabla padre: actor

        # Tabla hijo: elenco

# Devuelve todos los registros de elenco, y los registros

# actor que coincidan.

# No devuelve todos los actores, porque no hay registros en

# elenco que coincidan con los actores agregados al final.

# Ejercicio 2: Incluir, el personaje, la categoría y el

# salario de cada actor en cada película

SELECT actor.act_id AS actor_id,
		actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        elenco.ele_salario AS salario,
        elenco.ele_pel_id AS pel_id
	FROM elenco # Tabla izquierda

    RIGHT JOIN actor # Tabla derecha

		ON actor.act_id = elenco.ele_act_id;

# Ejercicio 3: Agregar el título y el género de cada película,
# manteniendo los actores que no tengan películas asociadas

SELECT actor.act_id AS actor_id,
		actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        elenco.ele_salario AS salario,
        elenco.ele_pel_id AS pel_id,
        pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero
	FROM elenco # Tabla izquierda
    RIGHT JOIN actor # Primer tabla derecha
		ON actor.act_id = elenco.ele_act_id

        # Tabla tempora, se vuelve la tabla izquierda
	RIGHT JOIN pelicula # Segunda tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;

		# Tabla padre: pelicula

        # Tabla hijo: elenco

# Quita los actores que no tienen películas

# y agrega las películas que no tiene actores

# En la segunda unión, devuelve todas las películas aunque no tengan

# actores.

# Forma correcta

SELECT actor.act_id AS actor_id,
		actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        elenco.ele_salario AS salario,
        elenco.ele_pel_id AS pel_id,
        pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero
	FROM elenco # Tabla izquierda

    RIGHT JOIN actor # Primer tabla derecha
		ON actor.act_id = elenco.ele_act_id

        # Tabla tempora, se vuelve la tabla izquierda
	LEFT JOIN pelicula # Segunda tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;

# Orden de ejecución
# 1. FROM
# 2. Primera unión RIGHT JOIN: elenco - actor
# 3. Segunda unión LEFT JOIN: lo anterior - pelicula
# 4. SELECT
# Quitando los ids y dando formato al salario

SELECT actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        FORMAT(elenco.ele_salario, 0) AS salario,
        pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero
	FROM elenco # Tabla izquierda

    RIGHT JOIN actor # Primer tabla derecha
		ON actor.act_id = elenco.ele_act_id
        # Tabla tempora, se vuelve la tabla izquierda
	LEFT JOIN pelicula # Segunda tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id;

# Orden de ejecución

# 1. FROM
# 2. Primera unión RIGHT JOIN: elenco - actor
# 3. Segunda unión LEFT JOIN: lo anterior - pelicula
# 4. Función - FORMAT
# 5. SELECT

# Nota:
# Cada que se unan dos tablas, el resultado de esa unión
# es una tabla temporal que se vuelve la tabla izquierda.
# Cuando esta tabla se una con otra, la nueva tabla
# es siempre la tabla derecha.
# Agregando un WHERE y un ORDER BY

SELECT actor.act_nombre AS nombre,
        actor.act_pais AS pais,
        elenco.ele_personaje AS personaje,
        elenco.ele_categoria AS categoria,
        FORMAT(elenco.ele_salario, 0) AS salario,
        pelicula.pel_titulo AS titulo,
        pelicula.pel_genero AS genero
	FROM elenco # Tabla izquierda
    RIGHT JOIN actor # Primer tabla derecha
		ON actor.act_id = elenco.ele_act_id
        # Tabla tempora, se vuelve la tabla izquierda
	LEFT JOIN pelicula # Segunda tabla derecha
		ON pelicula.pel_id = elenco.ele_pel_id
	WHERE actor.act_genero = 'M'
    ORDER BY titulo ASC, nombre DESC;

# Orden de ejecución
# 1. FROM
# 2. Primera unión RIGHT JOIN: elenco - actor
# 3. Segunda unión LEFT JOIN: lo anterior - pelicula
# 4. WHERE
# 5. Función - FORMAT
# 6. SELECT
# 7. ORDER BY
