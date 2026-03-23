# Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
# CURSO: Bases de datos relacionales
# SEMESTRE: 2026 Enero-Junio
# PROFESOR: DR. Juan Carlos Gómez Carranza
# AUTOR: Aviña Neri Leonardo Daniel
# FECHA: 22/03/2026
# DESCRIPCIÓN: Primer examen parcial, control_escolar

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
# TOTAL       |             | 30 (MAXIMO POSIBLE)

# fk_(tabla_actual)_(tabla_apuntada)
# CONSTRAINT chk_ CHECK ()
# PK's:
# Regla 1: Combinación de INT's si es posible
# Regla 2: Agregar otro atributo si es necesario
# Regla 3: Si incluye datos no numéricos, mejor crear columna id

# 5 index
# 5 unique
# 3 constraint check

CREATE DATABASE IF NOT EXISTS control_escolar;
USE control_escolar;

 # carrera: ...
 CREATE TABLE IF NOT EXISTS carrera(
     car_id INT AUTO_INCREMENT NOT NULL,
     car_nombre VARCHAR(50) COMMENT 'Nombre de la carrera, Ej. Lic en Ingeniería de Datos E IA' NOT NULL,
     car_duracion_semestres TINYINT UNSIGNED NOT NULL COMMENT 'Duracion de la carrera en semestres (max. 15)'
                            CONSTRAINT chk_duracion_semestres CHECK (car_duracion_semestres BETWEEN 1 AND 15) DEFAULT 9,
     car_facultad VARCHAR(50) NOT NULL
                  COMMENT 'Nombre de la facultad donde se puede encontrar la carrera' NOT NULL ,

     car_plan_estudios VARCHAR(30) NOT NULL
                       COMMENT 'enlace del pdf (alojado en el servidor)' DEFAULT '404.html', # default ir a pagina 404

     PRIMARY KEY (car_id),
     INDEX idx_car_nombre(car_nombre),
     INDEX idx_car_duracion_semestres(car_duracion_semestres), # puede que nos interese consultar las carreras según el numero de semestres, el estudiante interesado
                                                               # puede evaluar eso al escoger una carrera
     INDEX idx_car_facultad(car_facultad), # buscar por facultad las carreras disponibles

     UNIQUE uni_nom_fac(car_nombre, car_facultad) # que la misma carrera no se repita en la misma facultad
 );

 # materia: una materia puede pertenecer a varias carreras, es info innecesaria aqui, ej. Calc. Diferencial se comparte por todos
 CREATE TABLE IF NOT EXISTS materia(
     mat_id INT AUTO_INCREMENT NOT NULL,
     mat_nombre VARCHAR(50) NOT NULL COMMENT 'nombre de la materia, ej. Bases de datos no relacionales',
     mat_creditos TINYINT UNSIGNED NOT NULL COMMENT 'num. de creditos de la materia'
                  CONSTRAINT chk_creditos CHECK (mat_creditos BETWEEN 1 AND 12) , # minimo de 1 a 12 creditos posibles
     mat_horas_semanales TINYINT NOT NULL NOT NULL COMMENT 'num. de horas semanales a tomar la materia'
                         CONSTRAINT chk_horas CHECK (mat_horas_semanales BETWEEN 1 AND 5) DEFAULT 2, # poner minimo 1 y maximo 5
     mat_departamento ENUM('Matemáticas','Historia','Ciencias','Mecanica','Programación','Otro') NOT NULL COMMENT 'A qué departamento pertenece la materia',

     PRIMARY KEY (mat_id),
#      INDEX idx_mat_nombre(mat_nombre), # buscar por nombre
     INDEX idx_mat_departamento(mat_departamento), # para buscar por departamento
     UNIQUE uni_mat_nombre(mat_nombre) # unico el nombre de la materia, (ya crea un index automaticamente)
 );

 # profesor: ...
 CREATE TABLE IF NOT EXISTS profesor(
     prof_id INT AUTO_INCREMENT NOT NULL,
     prof_nombre VARCHAR(50) NOT NULL COMMENT 'Nombre completo del profesor',
     prof_grado_academico ENUM('Licenciatura','Maestría','Doctorado') NOT NULL COMMENT 'Maximo grado de estudios',
     prof_cubiculo CHAR(3) NOT NULL COMMENT 'Numero de cubiculo, conformado por 3 números',
     prof_fecha_ingreso DATE COMMENT '(Opcional) Fecha de ingreso a impartir clases',

     PRIMARY KEY (prof_id),
#      INDEX idx_pro_nombre(prof_nombre),
     UNIQUE uni_pro_nombre(prof_nombre),
     UNIQUE uni_prof_cubiculo(prof_cubiculo)
 );

 # alumno: ...
 CREATE TABLE IF NOT EXISTS alumno(
     alu_matricula INT AUTO_INCREMENT NOT NULL, # en la UG son 6 digitos (ej, 123456), aqui lo implementamos como una PK primitiva por simplicidad
     alu_nombre VARCHAR(30) NOT NULL COMMENT 'Nombre(s)',
     alu_apellido VARCHAR(30) NOT NULL COMMENT 'Apellido(s)',
     alu_semestre_actual TINYINT UNSIGNED NOT NULL COMMENT 'Semestre actual que cursa'
                         CONSTRAINT chk_semestre_actual CHECK (alu_semestre_actual BETWEEN 1 AND 18) DEFAULT 1 ,
     alu_promedio_general DECIMAL(4, 2) NOT NULL COMMENT 'Promedio general del 0 al 10 con 2 decimales',
     alu_car_id INT NOT NULL COMMENT 'id de la carrera que cursa',

     PRIMARY KEY (alu_matricula),
     UNIQUE uni_alu_nombre_completo(alu_nombre, alu_apellido), # ya es un index por definición

     CONSTRAINT fk_alu_car
         FOREIGN KEY (alu_car_id)
             REFERENCES carrera(car_id)
                 ON UPDATE CASCADE
                 ON DELETE RESTRICT
 );

 # grupo: ...
 CREATE TABLE IF NOT EXISTS grupo(
     gru_id INT AUTO_INCREMENT NOT NULL, # nuestra pk
     gru_prof_id INT NOT NULL COMMENT 'id del profesor que imparte',
     gru_mat_id INT NOT NULL COMMENT 'id de la materia impartida',
     gru_codigo VARCHAR(20) NOT NULL COMMENT 'codigo del grupo de teams', # un poco ambiguo en el diagrama
     gru_ciclo_escolar VARCHAR(20) NOT NULL COMMENT 'Ej. Ago-Dic2025',
     gru_cupo TINYINT UNSIGNED NOT NULL COMMENT 'num. max. de estudiantes a admitir'
              CONSTRAINT chk_gru_cupo CHECK (gru_cupo BETWEEN 3 AND 50) DEFAULT 50, # minimo 3, talvez poquitos por ser de maestria o doctorado...
     gru_aula CHAR(4) NOT NULL COMMENT 'Ej. B101, A113',


     PRIMARY KEY (gru_id),
     INDEX idx_gru_ciclo_escolar(gru_ciclo_escolar),
     INDEX idx_gru_aula(gru_aula),
     UNIQUE uni_codigo(gru_codigo),

     CONSTRAINT fk_gru_prof
         FOREIGN KEY (gru_prof_id)
             REFERENCES profesor(prof_id)
                 ON UPDATE CASCADE
                 ON DELETE CASCADE ,

     CONSTRAINT fk_gru_mat
         FOREIGN KEY (gru_mat_id)
             REFERENCES materia(mat_id)
             ON UPDATE CASCADE
             ON DELETE CASCADE
 );

 # calificacion: romper la relacion n:m de grupo y alumno
 CREATE TABLE IF NOT EXISTS calificacion(
    cal_alu_matricula INT NOT NULL COMMENT 'matricula del alumno que cursó la materia',
    cal_gru_id INT NOT NULL COMMENT 'id del grupo en que cursó la materia',
     cal_puntaje DECIMAL(3,1) NOT NULL COMMENT 'Puntaje final asignado, con 1 número para puntos decimales, Ej. 9.5',
     cal_periodo ENUM('Ordinario', 'Extraordinario','Titulo','NP', 'En espera de captura') NOT NULL
                 COMMENT 'Tipo de periodo' DEFAULT 'En espera de captura',
     cal_tipo_examen ENUM('Papel','Forms digital','Oral','Proyecto final','Otro') NOT NULL
                     DEFAULT 'Papel' COMMENT 'tipo de examen final aplicado', # en el diagrama es un poco ambiguo

     PRIMARY KEY (cal_alu_matricula, cal_gru_id), # combinacion unica alumno-grupo, puede tomar la misma materia, pero no en el mismo grupo
     INDEX idx_cal_periodo(cal_periodo),

     CONSTRAINT fk_cal_alu
         FOREIGN KEY (cal_alu_matricula)
             REFERENCES alumno(alu_matricula)
             ON UPDATE CASCADE
             ON DELETE RESTRICT,

     CONSTRAINT fk_cal_gru
         FOREIGN KEY (cal_gru_id)
             REFERENCES grupo(gru_id)
                 ON UPDATE CASCADE
                 ON DELETE RESTRICT
 );