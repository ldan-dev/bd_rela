# Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
# CURSO: Bases de datos relacionales
# SEMESTRE: 2026 Enero-Junio
# PROFESOR: DR. Juan Carlos Gómez Carranza
# AUTOR: Aviña Neri Leonardo Daniel
# FECHA: 20/03/2026
# DESCRIPCIÓN: 1er examen de la uda: BD de la gestión de una biblioteca

# fk_(tabla_actual)_(tabla_apuntada)
# CONSTRAINT chk_ CHECK ()



CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

CREATE TABLE IF NOT EXISTS autor(
    aut_id INT AUTO_INCREMENT NOT NULL ,
    aut_nombre VARCHAR(30) COMMENT 'Nombre(s)' DEFAULT 'Anonimo' NOT NULL ,
    aut_apellido VARCHAR(30) COMMENT 'Apellido(s)', # puede ser NULL porque solo tenga un nombre, o que tenga un alias
    aut_nacionalidad VARCHAR(20) COMMENT 'Nacionalidad' DEFAULT 'Desconocido' NOT NULL,

    PRIMARY KEY (aut_id),
    INDEX idx_aut_nombre(aut_nombre),
    INDEX idx_aut_nombre_completo(aut_nombre,aut_apellido),
    INDEX idx_aut_nacionalidad(aut_nacionalidad),

    UNIQUE uni_aut_nombre_completo(aut_nombre,aut_apellido)
);

CREATE TABLE IF NOT EXISTS libro(
    lib_id INT AUTO_INCREMENT NOT NULL ,
    lib_titulo VARCHAR(40) COMMENT 'Titulo del libro' NOT NULL ,
    lib_aut_id INT COMMENT 'id del autor del libro' NOT NULL ,
    lib_anio_publicacion YEAR COMMENT 'Año de la publicacion'
                         CONSTRAINT chk_lib_anio_publicacion CHECK ( lib_anio_publicacion < 2026 ) NOT NULL , # checar que el año sea antes del 2026
    lib_area SET('Academico','historia','ciencia ficción','romance')
             COMMENT 'Área del libro, ej. Academico, historia, ciencia ficción, romance, ...' DEFAULT 'Academico' NOT NULL ,
    lib_existencias SMALLINT UNSIGNED COMMENT 'Numero de ejemplares en existencia' NOT NULL ,
    lib_prestados SMALLINT UNSIGNED COMMENT 'Numero de ejemplares prestados' NOT NULL ,

    PRIMARY KEY (lib_id),
    INDEX idx_lib_titulo(lib_titulo),
    INDEX idx_lib_area(lib_area),
    INDEX idx_lib_anio_publicacion(lib_anio_publicacion),

    CONSTRAINT fk_lib_aut
        FOREIGN KEY (lib_aut_id)
            REFERENCES autor(aut_id)
                ON UPDATE CASCADE
                ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS usuario(
    usu_id INT AUTO_INCREMENT NOT NULL ,
    usu_nombre VARCHAR(30) COMMENT 'Nombre(s)' NOT NULL ,
    usu_ap_pat VARCHAR(25) COMMENT 'Apellido paterno' NOT NULL ,
    usu_ap_mat VARCHAR(25) COMMENT 'Apellido materno', # puede no tener apellido materno
    usu_correo VARCHAR(30) COMMENT 'correo' NOT NULL ,

    PRIMARY KEY (usu_id),
    INDEX idx_usu_nombre_completo(usu_nombre, usu_ap_pat,usu_ap_mat),
    INDEX idx_usu_correo(usu_correo),

    UNIQUE uni_usu_nombre_completo(usu_nombre, usu_ap_pat,usu_ap_mat),
    UNIQUE uni_usu_correo(usu_correo)
);

# un usuario puede pedir prestado varias veces el mismo libro, por lo tanto, la combinacion usuario-libro no puede ser la PK
CREATE TABLE IF NOT EXISTS prestamo(
    pre_id INT AUTO_INCREMENT NOT NULL ,
    pre_fecha DATE COMMENT 'Fecha donde ocurrió el prestamo' NOT NULL ,
    pre_lib_id INT COMMENT 'id del libro' NOT NULL,
    pre_usu_id INT COMMENT 'id del usuario' NOT NULL,

    PRIMARY KEY (pre_id),
    INDEX idx_fecha(pre_fecha),

    CONSTRAINT fk_pres_lib # prestamo-libro
        FOREIGN KEY (pre_lib_id)
           REFERENCES libro(lib_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE,

    CONSTRAINT fk_pres_usu # prestamo-usuario
        FOREIGN KEY (pre_usu_id)
            REFERENCES usuario(usu_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);
