# Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
# CURSO: Bases de datos relacionales
# SEMESTRE: 2026 Enero-Junio
# PROFESOR: DR. Juan Carlos Gómez Carranza
# Examen práctico 1
# AUTOR: Aviña Neri Leonardo Daniel
# FECHA:  2026-03-23
# DESCRIPCIÓN: Base de datos encargada del control simplificado del registro
# de dietas para pacientes en una consulta nutricional.

# ------------------------
# Rubrica     | Puntos | Descripcion  
# Arch (-3)   | (0) | Archivos con nombres y extensiones correctos (case sensitive
# Cabs (-3)   | (0) | Cabeceras con los datos solicitados completos en los 3 archivos
# Estilo (-6) | (0) | El código sigue el estilo definido en clase de forma adecuada
# BD (-10 )   | (0)| El códgido ejecuta de forma correcta con nombre y tablas solicitadas
# mwd 1       |  (1) | archivo del modelo de MySQL Workbench con diseño correcto y completo
# pdf 1       |  (1)  | pdf con el diseo de la BD (diagrama ER)
# index (-4)  | (0)  | están los índices solicitados y son concistentes
# unique (-4) | (0) | están las condiciones de unicidad solicitadas y son consistentes
# comment (-4)| (0) | están los comments. solicitados sobre los atributos/tablas y son consistentes
# default (-4)| (0) | están definidos los valores por default solicitados  y son consistentes
# check (-4)  | (0) | están las verificaciones solicitadas sobre atributos/tablas y son consistentes
# NN  0.8     | (0.8)| atributos not null que sean consistentes en todas las tablss
# pk  2       | (2)  | hay una PK definida de forma correcta en todas las tablas (considerar tablas dependientes como posible PK compuesta)
# fk  9        | (9)   | hay FK definidas de forma correcta en todo el diseño, incluye opciones de ON DELETE y ON Update
# --------------------------------------
# TABLA 1:
# Atts  1.2   |  (1.2)  | atributos completos con sus nombres correctos
# Tipo  1.5   | (1.5)   | tipos adecuados para los atributos, consistentes con lo solicitado en el diseño
# TABLA 2:
# Atts  1.2   |  (1.2)  | ...
# Tipo  1.5   | (1.5)   | ...
# TABLA 3:
# Atts  1.2   |  (1.2)  | ...
# Tipo  1.5   | (1.5)   | ...
# TABLA 4:
# Atts  1.2   |  (1.2)  | ...
# Tipo  1.5   | (1.5)   | ...
# TABLA 5:
# Atts  1.2   |  (1.2)  | ...
# Tipo  1.5   | (1.5)   | ...
# TABLA 6:
# Atts  1.2   |  (1.2)  | ...
# Tipo  1.5   | (1.5)   | ...
# ------------------------
# TOTAL 30 / 30 (MAXIMO POSIBLE)
# NOTA: Buenos días doctor, la tabla anterior la puse para que yo checara antes de 
# entregarlo y saber un estimado si estaba completo y correcto mi implementación.

# fk_(tabla_actual)_(tabla_apuntada)

# PK's:
# Regla 1: Combinación de INT's si es posible
# Regla 2: Agregar otro atributo si es necesario
# Regla 3: Si incluye datos no numéricos, mejor crear columna id

# - Al menos 8 índices (INDEX) - SI
# - Al menos 4 condiciones de unicidad (UNIQUE) - SI
# - Al menos 5 COMMENT - SI
# - Al menos 4 DEFAULT - SI
# - Al menos 5 CHECK - SI

# NOTAS:
# - En un mismo tipo de comida puede haber varios alimentos -> YA
# - También se debe poder generar el consumo real del paciente durante las fechas
# establecidas.  -> YA
# - También se debe poder generar una lista de las restricciones alimentarias  -> YA

CREATE DATABASE IF NOT EXISTS practico_01;
USE practico_01;

 # paciente: ...
 CREATE TABLE IF NOT EXISTS paciente(
     pac_id INT AUTO_INCREMENT NOT NULL,
     pac_nombre VARCHAR(40) NOT NULL COMMENT 'Nombre(s)',
     pac_ap_pat VARCHAR(30) NOT NULL COMMENT 'Apellido paterno',
     pac_ap_mat VARCHAR(30) COMMENT 'Apellido materno (opcional)' ,
     pac_fech_nac DATE NOT NULL COMMENT 'fecha de nacimiento',
     pac_genero ENUM('M','H','Otro') NOT NULL,
     pac_direccion VARCHAR(50) NOT NULL COMMENT 'ej., Juárez 25, Col. Centro, Salamanca',
     pac_telefono CHAR(10) NOT NULL COMMENT 'con 10 numeros (p. ej., 4641234567)',
     pac_correo VARCHAR(30) NOT NULL ,
     
 
     PRIMARY KEY (pac_id),
     INDEX idx_pac_genero(pac_genero), # puede que para estadisticas me convenga hacer busquedas segun el genro
     UNIQUE uni_pac_nombre_completo(pac_nombre, pac_ap_pat,pac_ap_mat), # unique es por definicion ya un index
     UNIQUE uni_pac_correo(pac_correo),
     UNIQUE uni_pac_telefono(pac_telefono),
     UNIQUE uni_pac_direccion(pac_direccion)

 );

# alimento: ...
CREATE TABLE IF NOT EXISTS alimento(
   ali_id INT AUTO_INCREMENT NOT NULL,
   ali_nombre VARCHAR(40) NOT NULL COMMENT 'ej. pollo cocido',
   ali_medida_porcion TINYTEXT NOT NULL COMMENT '(p. ej. 1 taza, 1 pieza, 100 gramos)',
   ali_tipo ENUM('frutas', 'verduras', 'carnes y proteínas', 'lácteos', 'granos y cereales','aceites y grasas') NOT NULL DEFAULT 'frutas', # puede que fruta sea el alimento más comun
   ali_calorias_por_porcion DECIMAL(7, 2) NOT NULL COMMENT ' en kilocalorías con 2 decimales (p. ej. 150.25 kcal)',
   ali_grasa DECIMAL(7, 2)  NOT NULL COMMENT 'cantidad en gramos con 2 decimales (p. ej. 10.25g, 25.36g)',
   ali_proteina DECIMAL(7, 2)  NOT NULL COMMENT '(p. ej. 10.25g, 25.36g)',
   ali_carbos DECIMAL(7, 2)  NOT NULL COMMENT '(p. ej. 10.25g, 25.36g)',


   PRIMARY KEY (ali_id),
   UNIQUE uni_ali_nombre(ali_nombre),
   INDEX idx_ali_tipo(ali_tipo),
   INDEX idx_ali_calorias_por_porcion(ali_calorias_por_porcion) # talvez le gustaría a alguien hacer busquedas por calorias
);


# restriccion_alimentaria: También se debe poder generar una lista de las restricciones alimentarias del
# paciente
CREATE TABLE IF NOT EXISTS restriccion_alimentaria(
      res_pac_id INT NOT NULL COMMENT 'id del paciente',
      res_ali_id INT NOT NULL COMMENT 'id del alimento',
      res_tipo ENUM('alergia','intolerancia', 'preferencia', 'médica') NOT NULL COMMENT 'restricción que tiene el paciente con algún alimento',
      res_descripcion MEDIUMTEXT NOT NULL COMMENT 'texto libre explicando la restricción que tiene el paciente con algún alimento',

      PRIMARY KEY (res_pac_id, res_ali_id), # Combinacion unica: un paciente puede tener alergia solo 1 vez al mismo alimento
      INDEX idx_res_tipo(res_tipo) ,

      CONSTRAINT fk_res_pac
          FOREIGN KEY (res_pac_id)
              REFERENCES paciente(pac_id)
              ON UPDATE CASCADE
              ON DELETE RESTRICT,

      CONSTRAINT fk_res_ali
          FOREIGN KEY (res_ali_id)
              REFERENCES alimento(ali_id)
              ON UPDATE CASCADE
              ON DELETE RESTRICT
);


 # consulta: ...
 CREATE TABLE IF NOT EXISTS consulta(
     con_id INT AUTO_INCREMENT NOT NULL,
     con_pac_id INT NOT NULL COMMENT 'id del paciente',
     con_fecha DATE NOT NULL COMMENT ' fecha en que se realiza la consulta, y la fecha de inicio de la dieta',
     con_peso DECIMAL(4,2) NOT NULL COMMENT ' se dan en kilogramos con 2 decimales'
              CONSTRAINT chk_con_peso CHECK (con_peso > 20), # min de peso
     con_estatura DECIMAL (3, 2) NOT NULL COMMENT 'se dan en metros con 2 decimales (p. ej. 1.73 m)'
                  DEFAULT 1.75 CONSTRAINT chk_con_estatura CHECK (con_estatura > 0.4), # estatura promedio por default, y debe ser mayor a 40 cm
     con_imc DECIMAL(4,2) UNSIGNED NOT NULL COMMENT 'en kilogramos sobre metros cuadrados con 2 decimales (p.ej. 24.12 kg/m2)'
             CONSTRAINT chk_con_imc CHECK (con_imc > 0), # o puede ser negativo
     con_grasa DECIMAL(4,2) NOT NULL COMMENT ' porcentaje con 2 decimales de agua en el cuerpo del paciente'
               DEFAULT 20.5 CONSTRAINT chk_con_grasa CHECK (con_grasa >= 0), # %grasa promedio por default, y validar que sea mayor o igual a cero
     con_agua DECIMAL(4,2) NOT NULL COMMENT ' porcentaje con 2 decimales de agua en el cuerpo del paciente'
              DEFAULT 45.65 CONSTRAINT chk_con_agua CHECK (con_agua >=0), #agua promedio
     con_fecha_fin_dieta DATE NOT NULL,
     con_objetivo TINYTEXT NOT NULL
                  COMMENT 'texto libre que indica el objetivo que tiene el paciente con esa consulta',
     con_observaciones TINYTEXT NOT NULL COMMENT ' texto libro sobre las observaciones que tenga el nutriólogo sobre el paciente ',
     
 
     PRIMARY KEY (con_id),
     INDEX idx_con_fecha(con_fecha),

     CONSTRAINT chk_fecha_valida CHECK (con_fecha < con_fecha_fin_dieta), # fecha valida,
     CONSTRAINT fk_con_pac # consulta-paciente
         FOREIGN KEY (con_pac_id)
             REFERENCES paciente(pac_id)
                 ON UPDATE CASCADE
                 ON DELETE RESTRICT
 );

# SELECT '2026-03-23' < '2027-01-01'; # ejemplo de validacion de fecha

 # dieta: En un mismo tipo de comida puede haber varios alimentos
 CREATE TABLE IF NOT EXISTS dieta(
#      die_id INT AUTO_INCREMENT NOT NULL,
     die_con_id INT NOT NULL COMMENT 'id de la consulta',
     die_ali_id INT NOT NULL COMMENT 'id del alimento',
     die_tipo_comida ENUM('desayuno','comida', 'cena', 'colación') NOT NULL COMMENT 'el momento del día en que se consume el alimento',
     die_num_porciones TINYINT NOT NULL COMMENT 'la cantidad de porciones de un alimento que se deben consumir (p. ej. 2, 1, 3, etc.)',

     # combinacion unica que rompe la relacion n:m -> en una consulta solo se repite una vez el alimento (al ver la 1er tabla pag. 3)
     PRIMARY KEY (die_con_id, die_ali_id),
     INDEX idx_die_tipo_comida(die_tipo_comida),
     INDEX idx_die_num_porciones(die_num_porciones),

     CONSTRAINT fk_die_con
         FOREIGN KEY (die_con_id)
             REFERENCES consulta(con_id)
             ON UPDATE CASCADE
             ON DELETE CASCADE,

     CONSTRAINT fk_die_ali # dieta-alimento
         FOREIGN KEY (die_ali_id)
             REFERENCES alimento(ali_id)
             ON UPDATE CASCADE
             ON DELETE RESTRICT
 );

 # consumo_real: el consumo real del paciente durante las fechas establecidas: ocupamos saber:
 # paciente y que alimento fue
 # NOTA: en el pdf no viene explicitamente si se ocupa el id de la cosulta
 CREATE TABLE IF NOT EXISTS consumo_real(
     con_id INT AUTO_INCREMENT NOT NULL,
     con_pac_id INT NOT NULL COMMENT 'id del paciente',
     con_ali_id INT NOT NULL COMMENT 'id del alimento',
     con_fecha DATE NOT NULL COMMENT ' fecha de registro por parte del paciente de cuando consumió el alimento',
     con_tipo_comida ENUM('desayuno','comida', 'cena', 'colación') NOT NULL COMMENT 'el momento del día en que se consume el alimento',
     con_num_porciones TINYINT NOT NULL COMMENT 'la cantidad de porciones de un alimento que se deben consumir (p. ej. 2, 1, 3, etc.)',

     # puede que coma el mismo alimento en el desayuno todos los días, por lo q con_pac_id y con_ali_id no pueden ser PK
     PRIMARY KEY (con_id),
     INDEX idx_con_fecha(con_fecha),
     INDEX idx_con_tipo_comida(con_tipo_comida),

     CONSTRAINT fk_con_ali # consumo-alimento
         FOREIGN KEY (con_ali_id)
             REFERENCES alimento(ali_id)
                 ON UPDATE CASCADE
                 ON DELETE RESTRICT,

     CONSTRAINT fk_consumo_pac # consumo-paciente
         FOREIGN KEY (con_pac_id)
             REFERENCES paciente(pac_id)
             ON UPDATE CASCADE
             ON DELETE RESTRICT
 );