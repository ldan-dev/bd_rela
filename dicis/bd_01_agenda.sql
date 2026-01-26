-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 1/26/26
-- DESCRIPCIÓN: Crear una BD para control de la info de una agenda con contactos e índices

# Nota: todos los cambios y operaciones en una BD SON PERMANENTES!

# 1. Crear el edificio donde pondremos las tablas
# NO SE PUEDE CREAR UNA BD MÁS DE UNA VEZ

CREATE DATABASE IF NOT EXISTS agenda; # IF NOT EXISTS -> evita crear si ya existe
# CREATE DATABASE agenda; # 1007] Can't create database 'agenda'; database exists

USE agenda; # "abrir" la bd

# poner tablas en la bd
# Tablas:
#  Independientes: No tienen FK
#  Dependientes: SÍ tienen FK

# las primeras tablas que se crean son las independientes

CREATE TABLE IF NOT EXISTS contacto(
    con_id INT NOT NULL AUTO_INCREMENT,
    con_nombre VARCHAR(50) NOT NULL ,
    con_telefono CHAR(10) NOT NULL ,
    con_direccion VARCHAR(60),
    con_correo VARCHAR(25) NOT NULL ,
    PRIMARY KEY (con_id), #definicion de PK
    INDEX idx_nombre (con_nombre), # crear el index para indexar el atributo con_nombre
    UNIQUE uni_telefono (con_telefono), # crear el index y restringuir el atrinuto con_telefono
    UNIQUE uni_correo(con_correo)
);

# crear tablas dependientes

CREATE TABLE IF NOT EXISTS cita(
    ci_id INT NOT NULL AUTO_INCREMENT ,
    ci_lugar VARCHAR(60) NOT NULL ,
    ci_fecha DATE NOT NULL ,
    ci_hora TIME NOT NULL,
    ci_con_id INT,

    PRIMARY KEY (ci_id),
    INDEX idx_fecha(ci_fecha), # indice simple (1 columna)
    INDEX idx_fechahora(ci_fecha, ci_hora), # índice compuesto (2 o más columnas)

    CONSTRAINT fk_con_ci # generar una restriccion
        FOREIGN KEY (ci_con_id) # llave foranea en la tabla local
        REFERENCES contacto(con_id) # llave primaria en tabla referenciada
);

# ALTER TABLE contactox

INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo) VALUES
                     ('','','','');