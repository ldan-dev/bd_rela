-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- Fecha: 2026-02-05
# Descripción: Notas sobre el estilo de código a seguir en clase

# Darle formato a las instrucciones de SQL es importante por varias razones.
# Mejora la legibilidad, haciendo que las consultas complejas
# sean más fáciles de entender y DEPURAR. Un código bien formateado
# es más amigable para nuevos miembros del equipo y ayuda en las revisiones.
# Un formato consistente, asegura que todos siguen el mismo estilo, lo
# cual es particularmente importante en ambientes colaborativos.

# Algunos tips para formatear el código SQL:

# Tabulación: Usar una tabulación consistente para consultas anidadas.
# Esto ayuda a separar visualmente los diferentes niveles de la lógica.

# Keywords (palabras reservadas): Escribir las palabras reservadas de SQL
# en MAYÚSCULAS para distinguirlas de los nombres de columnas y tablas.

# Saltos de línea (line breaks): Colocar cada parte (clausula) de una
# instrucción SQL en una nueva línea (e.g. SELECT, FROM, WHERE, JOIN, etc.)
# Esto ayuda a mejorar la claridad.

# Alias: Usar alias en las instrucciones SQL ayuda a que el código
# sea más legible y fácil de entender.

# Comentarios: Incluir comentarios para explicar una lógica compleja
# o decisiones no obvias ayuda a otros (y a ti mismo en el futuro)
# a entender la razón/justificación detrás del código.

# Al adoptar estas prácticas, te aseguras que tu código SQL permanezca
# limpio, mantenible y entendible para cualquiera que interactue
# con él.

# ------------------------------------------------------------
# - Notas sobre el estilo de codificación a evaluar en clase -
# ------------------------------------------------------------

# SQL no es case sensitive. Es decir, no distingue mayúsculas
# de minúsculas

# 	con_nombre VARCHAR(50) = CON_NOMBRE varChaR(50)

# 1. Las instrucciones de SQL van en mayúsculas.

# 2. Las variables (nombres de bases, tablas, atributos, etc.)
#		van en minúsculas.

# 3. Los atributos en la definición de una tabla, se pondrán
# uno por cada línea con sus propiedades (tipo de dato, NOT NULL,
# AUTO_INCREMENT, DEFAULT, etc.) y TABULADOS A LA DERECHA
# de la definición de la tabla. Si una definición es muy larga
# para una línea, se puede romper en varias, siempre tabulando
# de manera consistente.

# 4. En el caso de la llave foránea y otras restricciones (CHECK),
# se debe colocar cada propiedad una por línea, y TABULADA a la
# derecha de la definición de la restricción.

# 5. Lo anterior también aplica sobre instrucciones complejas (SELECT)
# cada clausula (o sección) debe ir una por cada línea y TABULADA
# a la derecha.

# 6. En general: los atributos, parámetros, propiedades que pertenezcan
# a una misma instrucción/clausula, se deben tabular a la derecha de la
# misma.

# 7. Los nombres de las tablas siempre estarán en singular:
#		contacto, cita, profesor, estudiante, sala, cancion, pelicula, ...

# 8. Para nombrar los atributos de una tabla, se usará como prefijo
# los 3 primeros caracteres del nombre de la tabla, un guión bajo _
# y el nombre del atributo.
#	Tabla contacto:
#		con_nombre, con_direccion, con_telefono, ...
#	Tabla cita:
#		cit_lugar, cit_fecha, cit_hora, ...

# Si hay dos tablas con el mismo prefijo: contacto, contraseña
#	seleccionar el siguiente caracter para formar el prefijo:
#		con, cot

# 9. Para nombrar los índices o restricciones, se usará el prefijo
# correspondiente seguido de guión bajo _ y luego del nombre
# 	Prefijo:
#	INDEX: idx_
#	UNIQUE: uni_
#	CONSTRAING FOREIGN KEY: fk_
#	CHECK: chk_

# 9. Para nombrar las tablas/variables/atributos cuando llevan
# espacios en su nombre, usaremos la convención de nombres
# snake case:

# 	atibuto: nombre real
#	snake case: nombre_real
#	atributo: pais de nacimiento
#	snake case: pais_de_nacimiento

# Es importante mantener el estilo definido arriba, porque se
# va a evaluar en sus códigos (exámenes, proyectos).