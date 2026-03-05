-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 02/03/2026
-- DESCRIPCIÓN: bd para la gestion de empleados de una empresa
# Tipos de dato para cada atributo
# Atributos con AUTO_INCREMENT
# Atributos que sean NOT NULL
# Atributos con COMMENT
# Atributos con DEFAULT
# Atributos con
# CHECK
#     Definición de llave primaria
# Definición de INDEX
# Definición de UNIQUE
# Definición de
# CHECK para la tabla
# Definición de llaves foráneas
#
# Definición de opciones en ON
# DELETE y
# ON UPDATE en las llaves foráneas
#     1. Implementación
#     2. Hacer el modelo/diagrama

# 1. Inserta 2 departamentos para cada ubicación.
# 2. Inserta 5 empleados en cada departamento.
# 3. Inserta 2 puestos para cada empleado con fechas diversas.


CREATE DATABASE IF NOT EXISTS gestion_empleados;
USE gestion_empleados;

CREATE TABLE IF NOT EXISTS departamento(
    dep_id INT AUTO_INCREMENT NOT NULL ,
    dep_nombre VARCHAR(30) COMMENT 'nombre del departamento, ej. Recursos humanos' NOT NULL ,
    dep_descripcion TINYTEXT NOT NULL ,
    dep_ubicacion ENUM('Planta Baja', 'Piso 1', 'Asotea', 'Estacionamiento', 'Piso 2', 'Piso 3', 'otro') NOT NULL ,

    PRIMARY KEY (dep_id),
    INDEX idx_ubi(dep_ubicacion),
    #UNIQUE uni_nom_des(dep_nombre, dep_descripcion),
    UNIQUE uni_nombre(dep_nombre)
);


CREATE TABLE IF NOT EXISTS empleado(
    emp_id INT AUTO_INCREMENT NOT NULL ,
    emp_nombre VARCHAR(30) NOT NULL ,
    emp_ap_pat VARCHAR(30) COMMENT 'apellido paterno' NOT NULL ,
    emp_ap_mat VARCHAR(30) COMMENT 'apellido materno',
    emp_direccion VARCHAR(40) NOT NULL ,
    emp_telefono CHAR(10) NOT NULL COMMENT 'numero de telefono, ej: 46312345678',
    emp_correo VARCHAR(20) NOT NULL,
               #CONSTRAINT chk_correo( emp_correo LIKE '%@%' ) ,

    PRIMARY KEY (emp_id),
    INDEX idx_nombre_completo(emp_nombre, emp_ap_pat,emp_ap_mat),
    INDEX idx_correo(emp_correo),

    UNIQUE uni_telefono(emp_telefono),
    UNIQUE uni_correo(emp_correo),
    UNIQUE uni_nombre(emp_nombre, emp_ap_pat, emp_ap_mat)
);

CREATE TABLE IF NOT EXISTS puesto(
    pue_id INT AUTO_INCREMENT NOT NULL ,
    pue_nombre VARCHAR(20) NOT NULL ,
    pue_fecha_inicio DATE NOT NULL ,
    pue_fecha_fin DATE,
    pue_salario DECIMAL(12, 2)
        CONSTRAINT chk_salario CHECK ( pue_salario > 100 )   NOT NULL ,
    pue_emp_id INT,
    pue_dep_id INT,

    PRIMARY KEY (pue_id),
    INDEX idx_nombre_pue(pue_nombre),

    CONSTRAINT fk_pue_emp
        FOREIGN KEY (pue_emp_id)
             REFERENCES empleado(emp_id)
             ON DELETE CASCADE
             ON UPDATE CASCADE ,

    CONSTRAINT fk_pue_dep
        FOREIGN KEY (pue_dep_id)
            REFERENCES departamento(dep_id)
            ON DELETE RESTRICT
            ON UPDATE RESTRICT ,

    UNIQUE uni_emp_pue(pue_emp_id, pue_id) # empleado con cierto puesto que sea unico
);

CREATE TABLE IF NOT EXISTS asistencia(
    asi_id INT AUTO_INCREMENT NOT NULL ,
    asi_fecha DATE NOT NULL ,
    asi_hora_entrada TIME NOT NULL,
    asi_hora_salida TIME NOT NULL,
    asi_emp_id INT,

    PRIMARY KEY (asi_id),

    CONSTRAINT fk_asi_emp
       FOREIGN KEY (asi_emp_id)
       REFERENCES empleado(emp_id)
           ON DELETE RESTRICT
           ON UPDATE RESTRICT ,

    CONSTRAINT chk_fecha CHECK ( asi_hora_entrada < asi_hora_salida )
);

###############################



SELECT *
FROM asistencia;