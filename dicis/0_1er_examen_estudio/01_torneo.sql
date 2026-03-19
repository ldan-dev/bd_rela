-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 19/03/2026
-- DESCRIPCIÓN: Ejercicio 1:
-- Base de datos torneo_retro Tablas y atributos a deducir:
-- jugador: nombre completo, alias (gamertag), correo electrónico, fecha de nacimiento.
-- juego: título del juego, consola original, año de lanzamiento.
-- torneo: nombre del torneo, fecha de inicio, premio en efectivo (en MXN), juego en el que se competirá.
-- inscripción: registro de qué jugador entra a qué torneo, y la fecha en la que se inscribió.
-- (Ojo aquí con la regla de evitar relaciones N:M y la creación de PKs).

-- Requisitos obligatorios para este ejercicio (distribuidos como consideres mejor entre todas las tablas):
-- 4 INDEX  4 UNIQUE  3 CONSTRAINT CHECK
# Aplicar el encabezado completo de tu carrera.
# Respetar los prefijos, el snake_case, y los comentarios (COMMENT) en las columnas importantes.
# Escribe el script DDL y pégalo aquí cuando estés listo.

CREATE DATABASE IF NOT EXISTS torneo_retro;
USE torneo_retro;

-- jugador: nombre completo, alias (gamertag), correo electrónico, fecha de nacimiento.
CREATE TABLE IF NOT EXISTS jugador(
    jug_id INT AUTO_INCREMENT NOT NULL ,
    jug_nombre VARCHAR(20) COMMENT 'Nombre(s)' NOT NULL ,
    jug_ap_pat VARCHAR(20) COMMENT 'Apellido paterno' NOT NULL ,
    jug_ap_mat VARCHAR(20) COMMENT 'Apellido materno',
    jug_alias VARCHAR(40) COMMENT 'gamertag' NOT NULL ,
    jug_correo VARCHAR(30) COMMENT 'correo electronico' NOT NULL ,
    jug_fecha_nac DATE COMMENT 'Fecha de nacimiento'
                  CONSTRAINT chk_jug_fecha_nac CHECK (jug_fecha_nac <= '2008-01-01') NOT NULL , # validar que los jugadores sean mayores de edad (18 años)

    PRIMARY KEY (jug_id),
    INDEX idx_nombre_completo(jug_nombre,jug_ap_pat, jug_ap_mat),
    INDEX idx_alias(jug_alias),
    INDEX idx_correo(jug_correo),

    UNIQUE uni_nombre_completo(jug_nombre,jug_ap_pat, jug_ap_mat),
    UNIQUE uni_correo(jug_correo),
    UNIQUE uni_alias(jug_alias)
);

-- juego: título del juego, consola original, año de lanzamiento.
CREATE TABLE IF NOT EXISTS juego(
    jue_id INT AUTO_INCREMENT NOT NULL ,
    jue_titulo VARCHAR(30) COMMENT 'título del juego' NOT NULL,
    jue_consola VARCHAR(20) COMMENT 'consola original' NOT NULL, # tambien podria ser un SET por si salió en varias consolas desde el inicio,
    # pero sería tardado agregar un set con varias consolas
    jue_anio YEAR COMMENT 'Año de lanzamiento'
         CONSTRAINT chk_jue_anio CHECK ( jue_anio >= 1958 ) NOT NULL, # verificar que es lanzado en 1958 o despues (1er videojuego de la historia)

    PRIMARY KEY (jue_id),
    INDEX idx_titulo(jue_titulo),
    INDEX idx_consola(jue_consola),
    INDEX idx_anio(jue_anio),

    UNIQUE uni_tit_anio(jue_titulo,jue_anio)
);

-- torneo: nombre del torneo, fecha de inicio, premio en efectivo (en MXN), juego en el que se competirá.
CREATE TABLE IF NOT EXISTS torneo(
    tor_id INT AUTO_INCREMENT NOT NULL ,
    tor_nombre VARCHAR(40) COMMENT 'nombre del torneo' NOT NULL ,
    tor_fech_in DATE COMMENT 'fecha de inicio' NOT NULL ,
    tor_premio DECIMAL(10, 2) COMMENT 'premio en efectivo (en MXN)'
               CONSTRAINT chk_tor_premio CHECK ( tor_premio >= 1000 ), # por ejem. decir que lo mínimo de premio son 1000 pesos
    tor_jue_id INT COMMENT 'juego en el que se competirá', # se quita el NOT NULL porque al borrar le pusimos el set null

    PRIMARY KEY (tor_id),
    INDEX idx_nombre(tor_nombre),

    CONSTRAINT fk_tor_jue
        FOREIGN KEY (tor_jue_id)
            REFERENCES juego(jue_id)
                ON UPDATE CASCADE
                ON DELETE SET NULL
);

-- inscripción: registro de qué jugador entra a qué torneo, y la fecha en la que se inscribió.
CREATE TABLE IF NOT EXISTS inscripcion(
    ins_tor_id INT COMMENT 'id del torneo donde se incribió' NOT NULL ,
    ins_jug_id INT COMMENT 'id del jugador que se inscribe' NOT NULL ,
    ins_fecha DATE COMMENT 'fecha en la que se inscribió' NOT NULL,

    PRIMARY KEY (ins_tor_id, ins_jug_id), # PK porque es combinacion unica, un jugador no puede estar inscrito 2 veces al mismo torneo

    CONSTRAINT fk_ins_tor
        FOREIGN KEY (ins_tor_id)
            REFERENCES torneo(tor_id)
                ON UPDATE CASCADE
                ON DELETE RESTRICT ,
    CONSTRAINT fk_jug_tor
        FOREIGN KEY (ins_jug_id)
            REFERENCES jugador(jug_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);