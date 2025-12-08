-- 1. Crear la tabla (Si ya existe, la borra primero para evitar errores)
DROP TABLE IF EXISTS estudiantes_ia;

CREATE TABLE estudiantes_ia (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    materia_favorita VARCHAR(50),
    nivel_bateria INT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Insertar datos de prueba
INSERT INTO estudiantes_ia (nombre, materia_favorita, nivel_bateria)
VALUES
    ('Leonardo', 'Inteligencia Artificial', 100),
    ('Fedora User', 'Sistemas Operativos', 85),
    ('Data Scientist', 'Probabilidad y Estadística', 90);

-- 3. Consultar la tabla para ver si se guardó todo
SELECT * FROM estudiantes_ia;