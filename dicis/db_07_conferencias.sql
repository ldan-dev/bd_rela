-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 05/03/2026
-- DESCRIPCIÓN: BD de conferencias de la ug

# Tipos de dato para cada atributo
# Atributos con AUTO_INCREMENT
# Atributos que sean NOT NULL
# Atributos con COMMENT
# Atributos con DEFAULT
# Atributos con CHECK
#     Definición de llave primaria
# Definición de INDEX
# Definición de UNIQUE
# Definición de CHECK para la tabla
# Definición de llaves foráneas
# Definición de opciones en ON DELETE y ON UPDATE en las llaves foráneas
#     1. Implementación
#     2. Hacer el modelo/diagrama
#     3. Insertar datos

CREATE DATABASE IF NOT EXISTS conferencias;
USE conferencias;

CREATE TABLE IF NOT EXISTS carrera(
    car_id INT AUTO_INCREMENT NOT NULL ,
    car_nombre VARCHAR(50) COMMENT 'Nombre de la carrera' NOT NULL ,
    car_abrv VARCHAR(10) COMMENT 'Abreviacion de la carrera' NOT NULL ,
    car_division VARCHAR(20) COMMENT 'Ej. De ingenierías, de ciencias de la vida' NOT NULL ,
    car_sede ENUM('Guanajuato', 'León', 'Irapuato-Salamanca', 'Celaya-Salvatierra') NOT NULL ,

    PRIMARY KEY (car_id),

    INDEX idx_abrv(car_abrv),
    UNIQUE uni_abrv(car_abrv),
    UNIQUE uni_nombre_sede_division(car_nombre, car_sede, car_division)
);


CREATE TABLE IF NOT EXISTS estudiante(
    est_id INT AUTO_INCREMENT NOT NULL ,
    est_nombre VARCHAR(50) COMMENT 'Nombre(s)' NOT NULL,
    est_ap_pat VARCHAR(20) COMMENT 'Apellido paterno' NOT NULL ,
    est_ap_mat VARCHAR(20) COMMENT 'Apellido materno',
    est_correo VARCHAR(20) NOT NULL ,
    est_car_id INT COMMENT 'id de la carrera que cursa' NOT NULL ,

    PRIMARY KEY (est_id),

    INDEX idx_nombre_completo(est_nombre, est_ap_pat, est_ap_mat),
    INDEX idx_correo(est_correo),

    UNIQUE uni_correo(est_correo),
    UNIQUE uni_nombre_completo(est_nombre, est_ap_pat, est_ap_mat),

    CONSTRAINT fk_est_car
         FOREIGN KEY (est_car_id)
         REFERENCES carrera(car_id)
             ON UPDATE CASCADE
             ON DELETE RESTRICT
);


CREATE TABLE IF NOT EXISTS conferencia(
      con_id INT AUTO_INCREMENT NOT NULL ,
      con_nombre VARCHAR(50) COMMENT 'nombre de la conferencia' NOT NULL ,
      con_fecha DATE NOT NULL ,
      con_hora TIME NOT NULL ,
      con_lugar VARCHAR(30) COMMENT 'Ej. Auditorio 101' NOT NULL ,
      con_duracion TIME CONSTRAINT chk_duracion CHECK (con_duracion > 0)
                        COMMENT 'duracion en horas: HH:MM:SS' NOT NULL ,
      con_ponente VARCHAR(40) COMMENT 'Quién da la conferencia' NOT NULL ,

      PRIMARY KEY (con_id)
);

CREATE TABLE IF NOT EXISTS asistencia(
    # asi_id INT AUTO_INCREMENT NOT NULL ,
    asi_est_id INT COMMENT 'id del estudiante' NOT NULL,
    asi_con_id INT COMMENT 'id de la conferencia' NOT NULL,
    asi_hora_llegada TIME COMMENT 'Hora de llegada de la persona' NOT NULL,

    PRIMARY KEY (asi_est_id, asi_con_id),

    CONSTRAINT fk_asi_est
        FOREIGN KEY(asi_est_id)
            REFERENCES estudiante(est_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE,

    CONSTRAINT fk_asi_con
            FOREIGN KEY(asi_con_id)
            REFERENCES conferencia(con_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
 );

SELECT *
FROM asistencia;

# ----------------------
# - BD de conferencias -
# ----------------------
# 1. Inserta 10 carreras de diferentes divisiones y sedes.
# 2. Inserta entre 3 y 5 estudiantes para cada carrera.
# 3. Inserta 4 conferencias por cada uno de los siguientes meses: marzo,
# abril, mayo, junio de 2026
# 4. Inserta entre 1 y 3 asistencias de cada estudiante a las conferencias anteriores