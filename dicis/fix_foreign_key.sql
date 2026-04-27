-- Verificar valores existentes en la tabla carrera
USE carreras;
SELECT * FROM carrera;

-- Insertar valores faltantes en carrera
INSERT IGNORE INTO carrera (car_id, car_nombre, car_abrv, car_division, car_sede)
VALUES
    (1, 'Carrera 1', 'C1', 'DIV1', 'Sede 1'),
    (2, 'Carrera 2', 'C2', 'DIV2', 'Sede 2'),
    (3, 'Carrera 3', 'C3', 'DIV3', 'Sede 3');

-- Verificar valores en la tabla estudiante
SELECT * FROM estudiante;
