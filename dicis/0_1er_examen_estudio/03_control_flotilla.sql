# Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
# CURSO: Bases de datos relacionales
# SEMESTRE: 2026 Enero-Junio
# PROFESOR: DR. Juan Carlos Gómez Carranza
# AUTOR: Aviña Neri Leonardo Daniel
# FECHA: 23/03/2026
# DESCRIPCIÓN: Primer examen parcial, control_flotilla

# ------------------------
# Rubrica     | Puntos | Descripcion  
# Arch (-3)   | (-3, 0) | Archivos con nombres y extensiones correctos (case sensitive  
# Cabs (-3)   | (-3, 0) | Cabeceras con los datos solicitados completos en los 3 archivos
# Estilo (-6) | (-6, 0) | El código sigue el estilo definido en clase de forma adecuada
# BD (-10 )   | (-10, 0)| El códgido ejecuta de forma correcta con nombre y tablas solicitadas
# mwd 1       |  (0, 1) | archivo del modelo de MySQL Workbench con diseño correcto y completo
# pdf 1       |  (0,1)  | pdf con el diseo de la BD (diagrama ER)
# index (-4)  | (-4,0)  | están los índices solicitados y son concistentes
# unique (-4) | (-4, 0) | están las condiciones de unicidad solicitadas y son consistentes
# comment (-4)| (-4, 0) | están los comments. solicitados sobre los atributos/tablas y son consistentes
# default (-4)| (-4, 0) | están definidos los valores por default solicitados  y son consistentes
# check (-4)  | (-4, 0) | están las verificaciones solicitadas sobre atributos/tablas y son consistentes
# NN  0.8     | (0, 0.8)| atributos not null que sean consistentes en todas las tablss
# pk  2       | (0, 2)  | hay una PK definida de forma correcta en todas las tablas (considerar tablas dependientes como posible PK compuesta)
# fk  9        | (0 , 9)   | hay FK definidas de forma correcta en todo el diseño, incluye opciones de ON DELETE y ON Update
# --------------------------------------
# TABLA 1:
# Atts  1.2   |  (0 , 1.2)  | atributos completos con sus nombres correctos
# Tipo  1.5   | (0 , 1.5)   | tipos adecuados para los atributos, consistentes con lo solicitado en el diseño   
# TABLA 2:
# Atts  1.2   |  (0 , 1.2)  | ...
# Tipo  1.5   | (0 , 1.5)   | ...
# TABLA 3:
# Atts  1.2   |  (0 , 1.2)  | ...
# Tipo  1.5   | (0 , 1.5)   | ...
# TABLA 4:
# Atts  1.2   |  (0 , 1.2)  | ...
# Tipo  1.5   | (0 , 1.5)   | ...
# TABLA 5:
# Atts  1.2   |  (0 , 1.2)  | ...
# Tipo  1.5   | (0 , 1.5)   | ...
# TABLA 6:
# Atts  1.2   |  (0 , 1.2)  | ...
# Tipo  1.5   | (0 , 1.5)   | ...
# ------------------------
# TOTAL _ / 30 (MAXIMO POSIBLE)
# NOTA: Buenos días doctor, la tabla anterior la puse para que yo checara antes de 
# entregarlo y saber un estimado si estaba completo y correcto mi implementación.

# fk_(tabla_actual)_(tabla_apuntada)
# CONSTRAINT chk_ CHECK ()

# PK's:
# Regla 1: Combinación de INT's si es posible
# Regla 2: Agregar otro atributo si es necesario
# Regla 3: Si incluye datos no numéricos, mejor crear columna id

# 5 index
# 5 unique
# 3 constraint check


CREATE DATABASE IF NOT EXISTS control_flotilla;
USE control_flotilla;

# CREATE TABLE IF NOT EXIST ();
 # vehiculo: ...
 CREATE TABLE IF NOT EXISTS vehiculo(
     veh_id INT AUTO_INCREMENT NOT NULL,
     veh_placas VARCHAR(20) NOT NULL COMMENT 'placas del vehiculo',
     veh_modelo VARCHAR(30) NOT NULL DEFAULT 'Basico',
     veh_año YEAR NOT NULL COMMENT 'Año del modelo',
     veh_ NOT NULL COMMENT '',
     veh_ NOT NULL COMMENT '',
     veh_ NOT NULL COMMENT '',
 
     
 
     PRIMARY KEY (veh_id),
     INDEX idx_veh_placas(veh_placas),
 
     # UNIQUE uni_veh_col(veh_col),
 
 
#      CONSTRAINT fk_veh_foranea_id
#          FOREIGN KEY (veh_otr)
#              REFERENCES otra_tabla(foranea_id_id)
#                  ON UPDATE CASCADE
#                  ON DELETE RESTRICT
 );