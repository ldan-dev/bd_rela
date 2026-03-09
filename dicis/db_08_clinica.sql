-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 09/03/2026
-- DESCRIPCIÓN: bd de gestion de una clinica

CREATE DATABASE IF NOT EXISTS clinica;
USE clinica;

CREATE TABLE IF NOT EXISTS paciente(
    pac_id INT AUTO_INCREMENT NOT NULL ,
    pac_nombre VARCHAR(50) NOT NULL ,
    pac_ap_pat VARCHAR(30) COMMENT 'Apellido paterno' NOT NULL ,
    pac_ap_mat VARCHAR(30) COMMENT 'Apellido materno' ,
    pac_fecha_nacimiento DATE NOT NULL ,
    pac_genero ENUM('M','F','Otro') COMMENT 'genero' NOT NULL ,
    pac_correo VARCHAR(30) NOT NULL ,
    pac_telefono CHAR(12) NOT NULL ,

    PRIMARY KEY (pac_id),

    INDEX pac_nombre_completo(pac_nombre, pac_ap_pat, pac_ap_mat),
    INDEX pac_correo(pac_correo),

    UNIQUE uni_nombre_completo(pac_nombre, pac_ap_pat, pac_ap_mat),
    UNIQUE uni_correo(pac_correo),
    UNIQUE uni_telefono(pac_telefono)
);


CREATE TABLE IF NOT EXISTS medicamento(
      mei_id INT AUTO_INCREMENT NOT NULL ,
      mei_nombre VARCHAR(30) COMMENT 'Ej Tempra, Flanax' NOT NULL ,
      mei_sustancias_activas SET('Paracetamol', 'Flanax', 'Otro'),
      mei_cantidades_dosis ENUM('200mg', '100mg','10mg','1 cucharada', '1 onza','otro')
                            DEFAULT '1 cucharada' NOT NULL ,
      mei_presentacion ENUM('caja con 30 capsulas', 'Frasco con 100ml', 'caja con 1 inyeccion','otro'),

    PRIMARY KEY(mei_id),
    INDEX idx_nombre(mei_nombre)
);

CREATE TABLE IF NOT EXISTS medico(
    med_id INT AUTO_INCREMENT NOT NULL ,
    med_nombre VARCHAR(30) NOT NULL ,
    med_ap_pat VARCHAR(20) COMMENT 'Apellido paterno' NOT NULL ,
    med_ap_mat VARCHAR(20) COMMENT 'Apellido materno' ,
    med_especialidad ENUM('General','Ginecologo','Oncologo','Dermatologo','Urologo','Dentista')
                                 DEFAULT 'General' NOT NULL ,
    med_correo VARCHAR(30) NOT NULL ,
    med_telefono VARCHAR(12) NOT NULL ,
    med_honorarios DECIMAL(12, 2) COMMENT 'Cuánto cobra el medico'
        CONSTRAINT chk_honorario CHECK (med_honorarios >= 2000 ) NOT NULL ,

    PRIMARY KEY (med_id),
    INDEX idx_nombre_completo(med_nombre,med_ap_pat, med_ap_mat),

    UNIQUE uni_nombre_completo(med_nombre,med_ap_pat, med_ap_mat),
    UNIQUE uni_tel(med_telefono),
    UNIQUE uni_correo(med_correo)
);

CREATE TABLE IF NOT EXISTS cita(
       cit_id INT AUTO_INCREMENT NOT NULL ,#
       cit_pac_id INT COMMENT 'id del paciente',
       cit_med_id INT COMMENT 'id del medico',
       cit_fecha DATE NOT NULL ,
       cit_hora TIME COMMENT 'Hora en formato: HH:MM:SS' NOT NULL ,
       cit_resumen TINYTEXT COMMENT 'Resumen de los síntomas y estudios del paciente' NOT NULL ,
       cit_diagnostico TINYTEXT COMMENT 'Diagnostico del medic sobre qué tiene el paciente' NOT NULL ,


        PRIMARY KEY (cit_id), # una cita puede tener el paciente y medico repetidos
        UNIQUE uni_cita_unica(cit_fecha,cit_hora),

       CONSTRAINT fk_cit_pac
            FOREIGN KEY (cit_pac_id)
                REFERENCES paciente(pac_id)
                ON UPDATE CASCADE
                ON DELETE RESTRICT,

       CONSTRAINT fk_cit_med
           FOREIGN KEY (cit_med_id)
               REFERENCES medico(med_id)
               ON UPDATE CASCADE
               ON DELETE RESTRICT

);


CREATE TABLE IF NOT EXISTS receta(
     rec_mei_id INT COMMENT 'id del medicamento', # medicamento
     rec_cit_id INT COMMENT 'id de la cita', # con cita ya tienes el medico, paciente, fecha, hora
     rec_dosis VARCHAR(20) COMMENT 'Ej. 2 pastillas, 10 ml, 1 in' NOT NULL ,
     rec_frecuencia FLOAT COMMENT 'Frecuencia en horas, ej. 6h, 12h,' NOT NULL ,
     rec_indicaciones VARCHAR(50) COMMENT 'Ej. con alimentos, antes de comer, en ayunas',


    PRIMARY KEY (rec_cit_id, rec_mei_id), # cita & medicamento: romper la relacion n:m
    # de esta manera una cita puede tener muchos medicamentos, un medicamento puede pertenecer a muchas citas,
    # pero un medicamento no puede estar en la misma receta

    CONSTRAINT fk_rec_mei
       FOREIGN KEY (rec_mei_id)
         REFERENCES medicamento(mei_id)
           ON UPDATE CASCADE
           ON DELETE CASCADE,

       CONSTRAINT fk_rec_cit
           FOREIGN KEY (rec_cit_id)
           REFERENCES cita(cit_id)
           ON UPDATE CASCADE
           ON DELETE CASCADE
);

# -----------------

# - BD de clinica -

# -----------------

# 1. Inserta 10 médicos de diferentes especialidades y honorarios diversos
INSERT INTO medico (med_nombre, med_ap_pat, med_ap_mat, med_especialidad, med_correo, med_telefono, med_honorarios) VALUES
    ('Carlos', 'Martinez', 'Gomez', 'General', 'cmartinez@clinica.com', '4621112233', 2500.00),
    ('Ana', 'Lopez', 'Perez', 'Ginecologo', 'alopez@clinica.com', '4622223344', 3500.00),
    ('Luis', 'Ramirez', 'Diaz', 'Oncologo', 'lramirez@clinica.com', '4623334455', 4000.00),
    ('Maria', 'Garcia', 'Sanchez', 'Dermatologo', 'mgarcia@clinica.com', '4624445566', 3000.00),
    ('Jorge', 'Hernandez', 'Torres', 'Urologo', 'jhernandez@clinica.com', '4625556677', 3200.00),
    ('Elena', 'Ruiz', 'Mendez', 'Dentista', 'eruiz@clinica.com', '4626667788', 2100.00),
    ('Miguel', 'Vargas', 'Rios', 'General', 'mvargas@clinica.com', '4627778899', 2200.00),
    ('Sofia', 'Castro', 'Luna', 'Ginecologo', 'scastro@clinica.com', '4628889900', 3600.00),
    ('Pedro', 'Morales', 'Rojas', 'Dermatologo', 'pmorales@clinica.com', '4629990011', 2900.00),
                                                                                                                        ('Laura', 'Ortiz', 'Cruz', 'Dentista', 'lortiz@clinica.com', '4620001122', 2500.00);

# 2. Inserta 10 pacientes, 5 H y 5 M
INSERT INTO paciente (pac_nombre, pac_ap_pat, pac_ap_mat, pac_fecha_nacimiento, pac_genero, pac_correo, pac_telefono) VALUES
-- 5 Hombres ('M')
('Roberto', 'Gomez', 'Salas', '1995-10-20', 'M', 'roberto.g@email.com', '4642345678'),
('Fernando', 'Reyes', 'Perez', '1988-03-12', 'M', 'fernando.r@email.com', '4643456789'),
('Hugo', 'Sanchez', 'Lopez', '2000-07-08', 'M', 'hugo.s@email.com', '4644567890'),
('Alejandro', 'Perez', 'Leon', '1992-12-01', 'M', 'alejandro.p@email.com', '4645678901'),
('Diego', 'Mendoza', 'Soto', '1980-05-15', 'M', 'diego.m@email.com', '4646789012'),
-- 5 Mujeres ('F')
('Valeria', 'Mendez', 'Rios', '1998-02-25', 'F', 'valeria.m@email.com', '4647890123'),
('Carmen', 'Luna', 'Diaz', '1985-06-14', 'F', 'carmen.l@email.com', '4648901234'),
('Lucia', 'Vazquez', 'Cruz', '1990-09-30', 'F', 'lucia.v@email.com', '4649012345'),
('Gabriela', 'Torres', 'Ortiz', '2002-11-18', 'F', 'gabriela.t@email.com', '4640123456'),
('Adriana', 'Ruiz', 'Gomez', '1996-04-05', 'F', 'adriana.r@email.com', '4641234567');

# 3. Inserta 20 medicamentos de diferentes tipos
INSERT INTO medicamento (mei_nombre, mei_sustancias_activas, mei_cantidades_dosis, mei_presentacion) VALUES
     ('Tempra', 'Paracetamol', '200mg', 'caja con 30 capsulas'),
     ('Tylenol', 'Paracetamol', '100mg', 'Frasco con 100ml'),
     ('Flanax Clásico', 'Flanax', '200mg', 'caja con 30 capsulas'),
     ('Apronax', 'Flanax', '100mg', 'caja con 30 capsulas'),
     ('Amoxicilina', 'Otro', '200mg', 'caja con 30 capsulas'),
     ('Ibuprofeno', 'Otro', '200mg', 'caja con 30 capsulas'),
     ('Jarabe Tos', 'Otro', '1 cucharada', 'Frasco con 100ml'),
     ('Pepto Bismol', 'Otro', '1 onza', 'Frasco con 100ml'),
     ('Paracetamol Forte', 'Paracetamol', 'otro', 'caja con 30 capsulas'),
     ('Ketorolaco', 'Otro', '10mg', 'caja con 1 inyeccion'),
     ('Diclofenaco', 'Otro', '100mg', 'caja con 1 inyeccion'),
     ('Loratadina', 'Otro', '10mg', 'caja con 30 capsulas'),
     ('Omeprazol', 'Otro', 'otro', 'caja con 30 capsulas'), -- Se usa 'otro' para dosis como 20mg que no están en el ENUM
     ('Naproxeno', 'Otro', '200mg', 'caja con 30 capsulas'),
     ('Aspirina', 'Otro', '100mg', 'caja con 30 capsulas'),
     ('Vitamina C', 'Otro', '1 cucharada', 'Frasco con 100ml'),
     ('Insulina', 'Otro', 'otro', 'caja con 1 inyeccion'),
     ('Flanax Forte', 'Flanax', 'otro', 'caja con 30 capsulas'),
     ('Paracetamol Plus', 'Paracetamol', '200mg', 'caja con 30 capsulas'),
     ('Clonazepam', 'Otro', '10mg', 'caja con 30 capsulas');

# 4. Inserta entre 1 y 2 citas para cada paciente con alguno de los médicos anteriores
INSERT INTO cita (cit_pac_id, cit_med_id, cit_fecha, cit_hora, cit_resumen, cit_diagnostico) VALUES
                 (1, 1, '2026-03-10', '09:00:00', 'Dolor de cabeza y fiebre', 'Infeccion viral leve'),
                 (1, 4, '2026-03-15', '10:00:00', 'Manchas en la piel', 'Dermatitis por contacto'),
                 (2, 2, '2026-03-10', '10:30:00', 'Revision de rutina', 'Sano, sin alteraciones'),
                 (3, 3, '2026-03-11', '11:00:00', 'Estudio preventivo', 'Resultados normales'),
                 (3, 6, '2026-03-12', '16:00:00', 'Dolor de muela', 'Caries en molar inferior'),
                 (4, 5, '2026-03-11', '12:00:00', 'Molestia al orinar', 'Infeccion urinaria'),
                 (5, 7, '2026-03-13', '08:30:00', 'Chequeo general anual', 'Presion arterial alta'),
                 (6, 8, '2026-03-13', '09:30:00', 'Consulta ginecologica', 'Embarazo en primer trimestre'),
                 (6, 10, '2026-03-14', '11:00:00', 'Limpieza dental', 'Gingivitis leve'),
                 (7, 9, '2026-03-14', '12:30:00', 'Alergia en los brazos', 'Urticaria aguda'),
                 (8, 1, '2026-03-15', '14:00:00', 'Fatiga y mareos', 'Anemia leve'),
                 (9, 4, '2026-03-16', '15:30:00', 'Caida de cabello', 'Alopecia androgénica'),
                 (10, 5, '2026-03-16', '17:00:00', 'Dolor en fosa lumbar', 'Calculos renales'),
                 (10, 7, '2026-03-17', '18:00:00', 'Control de peso y glucosa', 'Prediabetes');

# 5. Inserta entre 1 y 3 medicamentos de los anteriores en la receta para cada cita.
INSERT INTO receta (rec_cit_id, rec_mei_id, rec_dosis, rec_frecuencia, rec_indicaciones) VALUES
-- Cita 1 (Dolor/fiebre)
(1, 1, '1 pastilla', 8.0, 'Con alimentos'), -- Tempra
(1, 6, '1 capsula', 12.0, 'Despues de comer'), -- Ibuprofeno
-- Cita 2 (Manchas)
(2, 12, '1 pastilla', 24.0, 'Por la noche'), -- Loratadina
-- Cita 3 (Revisión)
(3, 16, '1 cucharada', 24.0, 'En el desayuno'), -- Vitamina C
-- Cita 4 (Estudio)
(4, 16, '1 cucharada', 24.0, 'Con alimentos'), -- Vitamina C
-- Cita 5 (Muela)
(5, 10, '1 inyeccion', 24.0, 'Aplicacion unica en clinica'), -- Ketorolaco
(5, 5, '1 pastilla', 8.0, 'Evitar lacteos'), -- Amoxicilina
-- Cita 6 (Orinar)
(6, 6, '1 pastilla', 8.0, 'Beber mucha agua'), -- Ibuprofeno
-- Cita 7 (Presión)
(7, 15, '1 pastilla', 24.0, 'Por la mañana'), -- Aspirina
-- Cita 8 (Embarazo)
(8, 16, '1 cucharada', 24.0, 'Vitaminas prenatales'), -- Vitamina C
-- Cita 9 (Limpieza)
(9, 3, '1 pastilla', 12.0, 'Solo en caso de dolor'), -- Flanax
-- Cita 10 (Alergia)
(10, 12, '1 pastilla', 24.0, 'En la noche'), -- Loratadina
-- Cita 11 (Fatiga)
(11, 16, '1 cucharada', 12.0, 'Suplemento vitaminico'), -- Vitamina C
-- Cita 12 (Cabello)
(12, 13, '1 pastilla', 24.0, 'En ayunas'), -- Omeprazol (protección)
-- Cita 13 (Cálculos)
(13, 11, '1 inyeccion', 12.0, 'Intramuscular profunda'), -- Diclofenaco
(13, 14, '1 pastilla', 8.0, 'Con abundante agua'), -- Naproxeno
(13, 13, '1 pastilla', 24.0, 'Media hora antes de la comida'), -- Omeprazol
-- Cita 14 (Prediabetes)
(14, 17, '10 unidades', 24.0, 'Antes del desayuno'); -- Insulina
