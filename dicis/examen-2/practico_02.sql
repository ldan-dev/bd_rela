# Carrera: Licenciatura en Ingenieria de Datos e Inteligencia Artificial
# CURSO: Bases de datos relacionales
# SEMESTRE: 2026 Enero-Junio
# PROFESOR: DR. Juan Carlos Gomez Carranza
# AUTOR: Avina Neri Leonardo Daniel
# FECHA: 17/05/2026
# DESCRIPCION: 2do examen practico

USE tienda_retro;

# ---------------------------------------------------------------
# consulta 1: clientes con total de pedidos, ordenados de mayor a menor
# ---------------------------------------------------------------
SELECT
	c.cli_nombre,
	COUNT(p.ped_id) AS total_pedidos
FROM cliente AS c
INNER JOIN pedido AS p ON p.ped_cli_id = c.cli_id
GROUP BY c.cli_id, c.cli_nombre
ORDER BY total_pedidos DESC;

# ---------------------------------------------------------------
# consulta 2: juegos con precio mayor al promedio de su mismo genero
# ---------------------------------------------------------------
SELECT
	jue_titulo,
	jue_genero,
	jue_precio
FROM juego
WHERE jue_precio > (
	SELECT AVG(j2.jue_precio)
	FROM juego AS j2
	WHERE j2.jue_genero = juego.jue_genero
);

# ---------------------------------------------------------------
# consulta 3: clientes que gastaron mas de $3000 en 2025
# ---------------------------------------------------------------
SELECT
	c.cli_nombre,
	SUM(d.det_cantidad * d.det_precio_uni) AS total_gastado
FROM cliente AS c
INNER JOIN pedido AS p ON p.ped_cli_id = c.cli_id
INNER JOIN detalle AS d ON d.det_ped_id = p.ped_id
WHERE YEAR(p.ped_fecha) = 2025
GROUP BY c.cli_id, c.cli_nombre
HAVING SUM(d.det_cantidad * d.det_precio_uni) > 3000;

# ---------------------------------------------------------------
# consulta 4: top 2 compradores de 2025 que no compraron en 2026
# ---------------------------------------------------------------
SELECT
	c.cli_nombre,
	c.cli_telefono
FROM cliente AS c
INNER JOIN pedido AS p ON p.ped_cli_id = c.cli_id
INNER JOIN detalle AS d ON d.det_ped_id = p.ped_id
WHERE YEAR(p.ped_fecha) = 2025
	AND c.cli_id NOT IN (
		SELECT ped_cli_id
		FROM pedido
		WHERE YEAR(ped_fecha) = 2026
	)
GROUP BY c.cli_id, c.cli_nombre, c.cli_telefono
ORDER BY SUM(d.det_cantidad * d.det_precio_uni) DESC
LIMIT 2;

# ---------------------------------------------------------------
# consulta 5: genero con mas copias vendidas en cada mes de 2025
# ---------------------------------------------------------------
SELECT
	MONTHNAME(p.ped_fecha) AS mes,
	j.jue_genero
FROM pedido AS p
INNER JOIN detalle AS d ON d.det_ped_id = p.ped_id
INNER JOIN juego AS j ON j.jue_id = d.det_jue_id
WHERE YEAR(p.ped_fecha) = 2025
GROUP BY MONTH(p.ped_fecha), j.jue_genero
HAVING SUM(d.det_cantidad) = (
	SELECT MAX(total_cant)
	FROM (
		SELECT SUM(d2.det_cantidad) AS total_cant
		FROM pedido AS p2
		INNER JOIN detalle AS d2 ON d2.det_ped_id = p2.ped_id
		INNER JOIN juego AS j2 ON j2.jue_id = d2.det_jue_id
		WHERE YEAR(p2.ped_fecha) = 2025
			AND MONTH(p2.ped_fecha) = MONTH(p.ped_fecha)
		GROUP BY j2.jue_genero
	) AS gen_totals
)
ORDER BY MONTH(p.ped_fecha);

# ---------------------------------------------------------------
# consulta 6: juego con mayores ingresos por cada consola
# ---------------------------------------------------------------
SELECT
	j1.jue_consola,
	j1.jue_titulo,
	SUM(d1.det_cantidad * d1.det_precio_uni) AS total_ingresos
FROM juego AS j1
INNER JOIN detalle AS d1 ON d1.det_jue_id = j1.jue_id
INNER JOIN pedido AS p1 ON p1.ped_id = d1.det_ped_id
GROUP BY j1.jue_consola, j1.jue_titulo
HAVING SUM(d1.det_cantidad * d1.det_precio_uni) = (
	SELECT MAX(ingresos)
	FROM (
		SELECT SUM(d2.det_cantidad * d2.det_precio_uni) AS ingresos
		FROM juego AS j2
		INNER JOIN detalle AS d2 ON d2.det_jue_id = j2.jue_id
		INNER JOIN pedido AS p2 ON p2.ped_id = d2.det_ped_id
		WHERE j2.jue_consola = j1.jue_consola
		GROUP BY j2.jue_titulo
	) AS subq
)
ORDER BY j1.jue_consola;
