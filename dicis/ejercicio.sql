-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/5/26
-- DESCRIPCIÓN: bd de las carreras y estudiantes de las carreras de la ug

CREATE DATABASE  IF NOT EXISTS ug_carreras;

USE ug_carreras;

CREATE TABLE IF NOT EXISTS carrera(
    car_id INT AUTO_INCREMENT NOT NULL ,
    car_nombre VARCHAR(60) NOT NULL ,
    car_abr VARCHAR(7) NOT NULL COMMENT 'Iniciales',
    car_division VARCHAR(7) NOT NULL COMMENT 'Iniciales',
    car_sede VARCHAR(30) NOT NULL,

    PRIMARY KEY (car_id), #definicion de PK
    INDEX idx_nombre (car_nombre), # crear el index para indexar el atributo con_nombre
    UNIQUE idx_nomdiv(car_nombre, car_division) # crear el index y restringuir el atrinuto con_telefono
);

CREATE TABLE IF NOT EXISTS estudiante(
    est_id INT AUTO_INCREMENT NOT NULL ,
    est_nombre VARCHAR(50) NOT NULL ,
    est_ap_pat VARCHAR(35) NOT NULL ,
    est_ap_mat VARCHAR(35) ,
    est_correo VARCHAR(35),
    est_semestre TINYINT UNSIGNED NOT NULL DEFAULT 1
        COMMENT 'Semestre Actual'  CHECK(est_semestre BETWEEN 1 AND 18),
    est_anio_ingreso YEAR NOT NULL ,
    est_promedio_gral DECIMAL(4,2) NOT NULL DEFAULT 0.00
                      COMMENT 'Promedio general del estudiante',
                      CONSTRAINT chk_prom CHECK(est_promedio_gral BETWEEN 0.00 AND 10.00),

    est_car_id INT,
    CONSTRAINT fk_car_id
        FOREIGN KEY (est_car_id)
        REFERENCES carrera(car_id)
        ON DELETE CASCADE ,

    PRIMARY KEY (est_id),

    INDEX idx_nomcomp(est_ap_pat, est_ap_mat, est_nombre),
    INDEX idx_anio(est_anio_ingreso),
    UNIQUE uni_correo(est_correo)

#         CONSTRAINT chk_sem CHECK(est_semestre BETWEEN 1 AND 18)
);

