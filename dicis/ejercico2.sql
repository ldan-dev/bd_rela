-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/19/26
-- DESCRIPCIÓN: BD
# BD: libreria
# BD sobre libros, autores y editoriales
# autor:
#     nombre
#     nacionalidad
# editorial:
# 	nombre
#     pais
#     telefono
#
# libro:
# 	titulo
#     anio_publicacion
#     autor_id
#     editorial_id
# Implementar la BD anterior.
# 	Incluir:
# 		Llave primaria
# 		Tipos de datos
# 		Índices
# 		Llaves foráneas
#
# 	Incluir si es necesario:
# 		COMMENT
# 		DEFAULT
# 		CHECK

CREATE DATABASE IF NOT EXISTS libreria;
USE libreria;

# tablas "catalogo"

CREATE TABLE IF NOT EXISTS pays(
    pa_id INT AUTO_INCREMENT NOT NULL ,
    pa_name VARCHAR(30) NOT NULL,

    PRIMARY KEY (pa_id)
);

CREATE TABLE IF NOT EXISTS nationality(
    na_id INT AUTO_INCREMENT NOT NULL ,
    na_name VARCHAR(30) COMMENT 'Nacionalidad, como Mexicana, Americana, Chilena' NOT NULL,
    na_id_pays INT ,

    PRIMARY KEY (na_id),
    CONSTRAINT fk_na_id_pays
        FOREIGN KEY (na_id_pays)
        REFERENCES pays(pa_id)
);

# -------------

CREATE TABLE IF NOT EXISTS autor(
    au_id INT AUTO_INCREMENT NOT NULL ,
    au_name VARCHAR(90) NOT NULL ,
    au_na_id INT COMMENT 'id de la nacionalidad del autor',

    PRIMARY KEY (au_id),
    INDEX idx_au_name(au_id),
    CONSTRAINT fk_au_na
        FOREIGN KEY (au_na_id)
        REFERENCES nationality(na_id)
);


CREATE TABLE IF NOT EXISTS editorial(
    ed_id INT AUTO_INCREMENT NOT NULL,
    ed_name VARCHAR(60) NOT NULL ,
    ed_pa_id INT COMMENT 'id del pays de la editorial',
    ed_phone CHAR(10) NOT NULL ,

    PRIMARY KEY (ed_id),
    INDEX idx_ed_name(ed_name),
    CONSTRAINT fk_pa_id
        FOREIGN KEY (ed_pa_id)
        REFERENCES pays(pa_id)
);

CREATE TABLE IF NOT EXISTS libro(
    li_id INT AUTO_INCREMENT NOT NULL ,
    li_name VARCHAR(60) NOT NULL ,
    li_anio_publicacion YEAR,
    li_autor_id INT,
    li_editorial_id INT,

    PRIMARY KEY (li_id),
    INDEX idx_lib_name(li_name),
    CONSTRAINT fk_lib_aut
        FOREIGN KEY (li_autor_id)
        REFERENCES autor(au_id)
        ON DELETE CASCADE ,
    CONSTRAINT fk_lib_edit
        FOREIGN KEY (li_editorial_id)
        REFERENCES editorial(ed_id)
);

# CREATE INDEX idx_au_name ON autor(au_id);

SELECT *
FROM pays;

INSERT INTO pays( pa_name) VALUES
                ('Mexico'),
                ('Brasil'),
                ('Estados Unidos'),
                ('España');

SELECT * FROM nationality;

INSERT INTO nationality(na_name, na_id_pays) VALUES
     ('Mexicana', 1),
     ('Brasileña',2),
     ('Americana',3),
     ('Española',4);

SELECT * FROM autor;

INSERT INTO autor(au_name, au_na_id) VALUES
             ('Julio Verne', 1),
             ('Ivan Ivannovich',4);

SELECT *
FROM editorial;

INSERT INTO editorial(ed_name, ed_pa_id, ed_phone) VALUES
                      ('Larousse', 3, '123456780'),
                      ('Rosen', 4, '0987654321');

SELECT *
FROM libro;

INSERT INTO libro(li_name, li_anio_publicacion, li_autor_id, li_editorial_id) VALUES
                  ('Principito', 1978, 1, 2);
