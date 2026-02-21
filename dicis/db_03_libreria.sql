-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/19/26
-- DESCRIPCIÓN: bd basica de la informacion de una libreria


CREATE DATABASE IF NOT EXISTS libreria;
USE libreria;

CREATE TABLE IF NOT EXISTS autor(
    aut_id INT AUTO_INCREMENT NOT NULL ,
    aut_nombre VARCHAR(30) NOT NULL ,
    aut_nacionalidad VARCHAR(30),

    PRIMARY KEY (aut_id),
    INDEX idx_nombre(aut_nombre),
    INDEX idx_nacionalidad(aut_nacionalidad)
);

CREATE TABLE IF NOT EXISTS editorial(
    ed_id INT AUTO_INCREMENT NOT NULL ,
    ed_nombre VARCHAR(50) NOT NULL ,
    ed_pais VARCHAR(50) NOT NULL ,
    ed_telefono CHAR(13),

    PRIMARY KEY (ed_id),
    INDEX idx_ed_nombre(ed_nombre),
    INDEX idx_ed_pais(ed_pais),

    UNIQUE uni_telefono(ed_telefono)
);

CREATE TABLE IF NOT EXISTS libro(
    li_id INT AUTO_INCREMENT NOT NULL ,
    li_titulo VARCHAR(150) NOT NULL ,
    li_anio_publicacion YEAR,
    li_autor_id INT,
    li_editorial_id INT,

    PRIMARY KEY (li_id),
    INDEX idx_lib_titulo(li_titulo),

    CONSTRAINT fk_lib_aut
        FOREIGN KEY (li_autor_id)
        REFERENCES autor(aut_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT , # no dejar borrar

    CONSTRAINT fk_lib_edit
        FOREIGN KEY (li_editorial_id)
        REFERENCES editorial(ed_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

# 1. insertar 3 editoriales

# Insertar 3 editoriales de ejemplo
INSERT INTO editorial (ed_nombre, ed_pais, ed_telefono) VALUES
('Editorial Norte','España','0034922000010'),
('Editorial Sur','Argentina','0054987000021'),
('Editorial Este','México','0052011000032');

# 2. insertar 5 autores de diferente nacionalidad

INSERT INTO autor (aut_nombre, aut_nacionalidad) VALUES
('Juan Pérez','España'),
('María López','México'),
('John Smith','Estados Unidos'),
('Akira Tanaka','Japón'),
('Fatima Zahra','Marruecos');

# 3. insertar 2 libros por cada autor con editoriales elegidas al azar

INSERT INTO libro (li_titulo, li_anio_publicacion, li_autor_id, li_editorial_id) VALUES
('Datos y Realidad', 2020, 1, 1),
('Inteligencia Artificial Básica', 2021, 1, 2),
('Aprendiendo SQL', 2019, 2, 2),
('Bases de Datos Modernas', 2022, 2, 3),
('Machine Learning 101', 2018, 3, 1),
('Redes Neuronales', 2020, 3, 3),
('Algoritmos Japoneses', 2021, 4, 2),
('Robótica y Futuro', 2023, 4, 1),
('Códigos del Desierto', 2017, 5, 3),
('Big Data en África', 2022, 5, 2);

SELECT *
FROM libro;

