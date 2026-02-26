-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 26/02/2026
-- DESCRIPCIÓN: Base de datos de catalogo de peliculas
# Nombre de la base: catalo_peliculas +
# Tipos de dato para cada atributo +
# Atributos con AUTO_INCREMENT +
# Atributos que sean NOT NULL +
# Atributos con COMMENT +
# Atributos con DEFAULT +
# Atributos con CHECK +
#     Definición de llave primaria +
# Definición de INDEX +
# Definición de UNIQUE +
# Definición de CHECK para la tabla +
# Definición de llaves foráneas +
# Definición de opciones en ON DELETE y ON UPDATE en las llaves foráneas
#
#     1. Implementación
#     2. Hacer el modelo/diagrama
#     3. Insertar datos
#     1. Inserta películas de cada uno de los siguientes géneros: acción, fantasía, drama, terror y ciencia ficción, considera las clasificaciones A, B y C de manera diversa.
#     2. Inserta 3 actores en cada película, de preferencia que sean de distintos países.
#     3. Inserta los registros correspondientes en la tabla elenco para ligar los actores con sus películas

CREATE DATABASE IF NOT EXISTS catalo_peliculas;
USE catalo_peliculas;

CREATE TABLE IF NOT EXISTS pelicula (
    pel_id INT AUTO_INCREMENT NOT NULL ,
    pel_titulo VARCHAR(60) NOT NULL,
    pel_fecha_estreno DATE NOT NULL ,
    pel_genero VARCHAR(10) COMMENT 'Por ej. Terror, accion' NOT NULL ,
    pel_clasificacion ENUM('AAA','A','B','B15','R','M','C')
        DEFAULT 'AAA'
        COMMENT 'por ejemplo AA, A, B, B15' NOT NULL ,
    pel_duracion TIME
        CONSTRAINT chk_duracion CHECK ( pel_duracion>=0 )
        COMMENT 'duración en formato HH:MM:SS' NOT NULL ,
    pel_director VARCHAR(30) NOT NULL ,
    pel_sinopsis TEXT NOT NULL ,

    PRIMARY KEY (pel_id),
    INDEX idx_titulo(pel_titulo),
    INDEX idx_genero(pel_genero),

    UNIQUE uni_tit_dir(pel_titulo, pel_director)

);

# un arctor puede interpretar a varios personajes en la misma pelicula
CREATE TABLE IF NOT EXISTS elenco(
    ele_id INT AUTO_INCREMENT NOT NULL ,
    ele_act_id INT COMMENT 'id del actor',
    ele_pel_id INT COMMENT 'id de la pelicula',
    ele_personaje VARCHAR(30) COMMENT 'Qué personaje hizo el actor: por ej. Spiderman' NOT NULL ,
    ele_categoria ENUM('Protagónico','Soporte','Secundario','Antagonista', 'Extra', 'Otro')
        DEFAULT 'Protagónico'
        COMMENT 'Qué rol tuvo su personaje'
        NOT NULL ,
    ele_salario DECIMAL(8, 2) NOT NULL ,

    PRIMARY KEY (ele_id),
    INDEX idx_personaje(ele_personaje),

    CONSTRAINT fk_ele_act_id
        FOREIGN KEY (ele_act_id)
            REFERENCES actor(act_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE ,

    CONSTRAINT fk_ele_pel_id
         FOREIGN KEY (ele_pel_id)
             REFERENCES pelicula(pel_id)
             ON UPDATE CASCADE
             ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS actor(
    act_id INT AUTO_INCREMENT NOT NULL ,
    act_nombre VARCHAR(50) NOT NULL ,
    act_fecha_nacimiento DATE NOT NULL ,
    act_nombre_real VARCHAR(50) NOT NULL ,
    act_genero ENUM('Masculino', 'Femenino', 'Otro') NOT NULL ,
    act_pais VARCHAR(12) NOT NULL,

    PRIMARY KEY (act_id),
    INDEX idx_nombre(act_nombre),
    INDEX idx_nombre_real(act_nombre_real)

);