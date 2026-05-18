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

-- --------------------------------------------------------
-- 1. INSERTS PARA LA TABLA: carrera
-- --------------------------------------------------------
-- Incluye carreras de distintas sedes, abreviaturas de 4 letras (para la Q5),
-- nombres largos mayores a 25 caracteres (para la Q10) y división 'DCIS' (para la Q1).
INSERT INTO carrera (car_nombre, car_abrv, car_division, car_sede) VALUES
('Licenciatura en Sistemas Computacionales', 'LISC', 'DCIS', 'Guanajuato'),
('Ingeniería en Mecatrónica', 'IME', 'DICIS', 'Irapuato-Salamanca'),
('Licenciatura en Gestión Empresarial', 'LIGE', 'DCEA', 'Guanajuato'),
('Licenciatura en Enfermería y Obstetricia', 'LEO', 'DCS', 'León');

-- --------------------------------------------------------
-- 2. INSERTS PARA LA TABLA: estudiante
-- --------------------------------------------------------
-- Incluye estudiantes con y sin apellido materno (para la Q4),
-- nombres que inician con A, E, I (para la Q9), y correos sin '.com' (para la Q1).
INSERT INTO estudiante (est_nombre, est_ap_pat, est_ap_mat, est_correo, est_car_id) VALUES
('Ana', 'Lopez', NULL, 'alopez@ugto.mx', 1),          -- Cumple Q1, Q4, Q8, Q9, Q10
('Eduardo', 'Ramirez', 'Perez', 'edu@ugto.edu.mx', 1),-- Cumple Q1, Q2, Q9
('Ivan', 'Torres', 'Martinez', 'ivan.t@gmail.com', 2),-- Cumple Q6, Q9
('Maria', 'Gomez', 'Ruiz', 'mgomez@ugto.mx', 3),      -- Cumple Q5
('Carlos', 'Sanchez', NULL, 'csanchez@ugto.mx', 1);   -- Cumple Q4

-- --------------------------------------------------------
-- 3. INSERTS PARA LA TABLA: conferencia
-- --------------------------------------------------------
-- Incluye conferencias en 2025 y mes de octubre (Q2 y Q10), eventos pasados en 'Aula 101' (Q7),
-- duraciones mayores a 2 horas (Q4), día lunes del año actual (Q6) y ponentes Dr./Mtro. (Q3).
-- Nota: La fecha '2026-05-18' cae exactamente en lunes (Monday) para cumplir la Q6.
INSERT INTO conferencia (con_nombre, con_fecha, con_hora, con_lugar, con_duracion, con_ponente) VALUES
('Inteligencia Artificial 101', '2025-10-15', '10:00:00', 'Aula 101', '03:00:00', 'Dr. Alan Turing'),
('Futuro de la Mecatrónica', '2026-05-18', '08:00:00', 'Auditorio Principal', '01:30:00', 'Mtro. Juan Perez'),
('Gestión de Proyectos Agiles', '2025-11-20', '12:00:00', 'Aula 202', '02:00:00', 'Ing. Carlos Slim'),
('Avances en Medicina Moderna', '2024-05-10', '09:00:00', 'Aula 101', '01:00:00', 'Dr. Gregory House');

-- --------------------------------------------------------
-- 4. INSERTS PARA LA TABLA: asistencia
-- --------------------------------------------------------
-- Horas de llegada calculadas para ser antes de las 9 AM (Q8) o después de las 11 AM (Q2).
INSERT INTO asistencia (asi_est_id, asi_con_id, asi_hora_llegada) VALUES
(1, 1, '09:50:00'), -- Ana asiste a IA 101 (Para Q4, Q9, Q10)
(1, 2, '07:45:00'), -- Ana asiste a Mecatrónica (Llega antes de 09:00 para Q8)
(2, 1, '11:15:00'), -- Eduardo asiste a IA 101 (Llega después de las 11:00 AM para Q2)
(3, 2, '07:55:00'), -- Ivan asiste a Mecatrónica (Lunes de año actual para Q6)
(4, 3, '12:05:00'), -- Maria asiste a Gestión (Llega después de las 11:00 AM para Q2)
(5, 1, '10:00:00'), -- Carlos asiste a IA 101 (Estudiante sin ap_mat, duración > 2h para Q4)
(2, 4, '08:50:00'); -- Eduardo asiste a Medicina (Evento pasado en Aula 101 para Q7)