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

INSERT INTO departamento (dep_nombre, dep_descripcion, dep_ubicacion) VALUES
('Ventas Norte', 'Operaciones comerciales', 'Planta Baja'), ('Ventas Sur', 'Operaciones comerciales', 'Piso 1'), ('Ventas Este', 'Operaciones comerciales', 'Asotea'), ('Ventas Oeste', 'Operaciones comerciales', 'Estacionamiento'), ('Ventas Centro', 'Operaciones comerciales', 'Piso 2'), ('Ventas Global', 'Operaciones comerciales', 'Piso 3'), ('Ventas Local', 'Operaciones comerciales', 'otro'), ('Ventas Int', 'Operaciones comerciales', 'Planta Baja'), ('Ventas Nac', 'Operaciones comerciales', 'Piso 1'), ('Ventas Reg', 'Operaciones comerciales', 'Asotea'),
('TI Norte', 'Soporte e infraestructura', 'Estacionamiento'), ('TI Sur', 'Soporte e infraestructura', 'Piso 2'), ('TI Este', 'Soporte e infraestructura', 'Piso 3'), ('TI Oeste', 'Soporte e infraestructura', 'otro'), ('TI Centro', 'Soporte e infraestructura', 'Planta Baja'), ('TI Global', 'Soporte e infraestructura', 'Piso 1'), ('TI Local', 'Soporte e infraestructura', 'Asotea'), ('TI Int', 'Soporte e infraestructura', 'Estacionamiento'), ('TI Nac', 'Soporte e infraestructura', 'Piso 2'), ('TI Reg', 'Soporte e infraestructura', 'Piso 3'),
('RH Norte', 'Gestión de talento humano', 'otro'), ('RH Sur', 'Gestión de talento humano', 'Planta Baja'), ('RH Este', 'Gestión de talento humano', 'Piso 1'), ('RH Oeste', 'Gestión de talento humano', 'Asotea'), ('RH Centro', 'Gestión de talento humano', 'Estacionamiento'), ('RH Global', 'Gestión de talento humano', 'Piso 2'), ('RH Local', 'Gestión de talento humano', 'Piso 3'), ('RH Int', 'Gestión de talento humano', 'otro'), ('RH Nac', 'Gestión de talento humano', 'Planta Baja'), ('RH Reg', 'Gestión de talento humano', 'Piso 1'),
('Finanzas Norte', 'Contabilidad y finanzas', 'Asotea'), ('Finanzas Sur', 'Contabilidad y finanzas', 'Estacionamiento'), ('Finanzas Este', 'Contabilidad y finanzas', 'Piso 2'), ('Finanzas Oeste', 'Contabilidad y finanzas', 'Piso 3'), ('Finanzas Centro', 'Contabilidad y finanzas', 'otro'), ('Finanzas Global', 'Contabilidad y finanzas', 'Planta Baja'), ('Finanzas Local', 'Contabilidad y finanzas', 'Piso 1'), ('Finanzas Int', 'Contabilidad y finanzas', 'Asotea'), ('Finanzas Nac', 'Contabilidad y finanzas', 'Estacionamiento'), ('Finanzas Reg', 'Contabilidad y finanzas', 'Piso 2'),
('Marketing Norte', 'Estrategia y publicidad', 'Piso 3'), ('Marketing Sur', 'Estrategia y publicidad', 'otro'), ('Marketing Este', 'Estrategia y publicidad', 'Planta Baja'), ('Marketing Oeste', 'Estrategia y publicidad', 'Piso 1'), ('Marketing Centro', 'Estrategia y publicidad', 'Asotea'), ('Marketing Global', 'Estrategia y publicidad', 'Estacionamiento'), ('Marketing Local', 'Estrategia y publicidad', 'Piso 2'), ('Marketing Int', 'Estrategia y publicidad', 'Piso 3'), ('Marketing Nac', 'Estrategia y publicidad', 'otro'), ('Marketing Reg', 'Estrategia y publicidad', 'Planta Baja'),
('Legal Norte', 'Asuntos jurídicos', 'Piso 1'), ('Legal Sur', 'Asuntos jurídicos', 'Asotea'), ('Legal Este', 'Asuntos jurídicos', 'Estacionamiento'), ('Legal Oeste', 'Asuntos jurídicos', 'Piso 2'), ('Legal Centro', 'Asuntos jurídicos', 'Piso 3'), ('Legal Global', 'Asuntos jurídicos', 'otro'), ('Legal Local', 'Asuntos jurídicos', 'Planta Baja'), ('Legal Int', 'Asuntos jurídicos', 'Piso 1'), ('Legal Nac', 'Asuntos jurídicos', 'Asotea'), ('Legal Reg', 'Asuntos jurídicos', 'Estacionamiento'),
('Soporte Norte', 'Atención a clientes', 'Piso 2'), ('Soporte Sur', 'Atención a clientes', 'Piso 3'), ('Soporte Este', 'Atención a clientes', 'otro'), ('Soporte Oeste', 'Atención a clientes', 'Planta Baja'), ('Soporte Centro', 'Atención a clientes', 'Piso 1'), ('Soporte Global', 'Atención a clientes', 'Asotea'), ('Soporte Local', 'Atención a clientes', 'Estacionamiento'), ('Soporte Int', 'Atención a clientes', 'Piso 2'), ('Soporte Nac', 'Atención a clientes', 'Piso 3'), ('Soporte Reg', 'Atención a clientes', 'otro'),
('Logistica Norte', 'Distribución de recursos', 'Planta Baja'), ('Logistica Sur', 'Distribución de recursos', 'Piso 1'), ('Logistica Este', 'Distribución de recursos', 'Asotea'), ('Logistica Oeste', 'Distribución de recursos', 'Estacionamiento'), ('Logistica Centro', 'Distribución de recursos', 'Piso 2'), ('Logistica Global', 'Distribución de recursos', 'Piso 3'), ('Logistica Local', 'Distribución de recursos', 'otro'), ('Logistica Int', 'Distribución de recursos', 'Planta Baja'), ('Logistica Nac', 'Distribución de recursos', 'Piso 1'), ('Logistica Reg', 'Distribución de recursos', 'Asotea'),
('Compras Norte', 'Adquisiciones', 'Estacionamiento'), ('Compras Sur', 'Adquisiciones', 'Piso 2'), ('Compras Este', 'Adquisiciones', 'Piso 3'), ('Compras Oeste', 'Adquisiciones', 'otro'), ('Compras Centro', 'Adquisiciones', 'Planta Baja'), ('Compras Global', 'Adquisiciones', 'Piso 1'), ('Compras Local', 'Adquisiciones', 'Asotea'), ('Compras Int', 'Adquisiciones', 'Estacionamiento'), ('Compras Nac', 'Adquisiciones', 'Piso 2'), ('Compras Reg', 'Adquisiciones', 'Piso 3'),
('Calidad Norte', 'Aseguramiento y control', 'otro'), ('Calidad Sur', 'Aseguramiento y control', 'Planta Baja'), ('Calidad Este', 'Aseguramiento y control', 'Piso 1'), ('Calidad Oeste', 'Aseguramiento y control', 'Asotea'), ('Calidad Centro', 'Aseguramiento y control', 'Estacionamiento'), ('Calidad Global', 'Aseguramiento y control', 'Piso 2'), ('Calidad Local', 'Aseguramiento y control', 'Piso 3'), ('Calidad Int', 'Aseguramiento y control', 'otro'), ('Calidad Nac', 'Aseguramiento y control', 'Planta Baja'), ('Calidad Reg', 'Aseguramiento y control', 'Piso 1');

-- --------------------------------------------------------
-- 2. Inserción de 100 Empleados
-- Se combina un set de nombres y apellidos paternos para asegurar nombres únicos.
-- Correo está por debajo de los 20 caracteres y teléfono es de 10 caracteres exactos.
-- --------------------------------------------------------
INSERT INTO empleado (emp_nombre, emp_ap_pat, emp_ap_mat, emp_direccion, emp_telefono, emp_correo) VALUES
('Juan', 'Garcia', 'Ruiz', 'Av Central 1', '5510000001', 'e001@bd.mx'), ('Juan', 'Martinez', 'Ruiz', 'Av Central 2', '5510000002', 'e002@bd.mx'), ('Juan', 'Lopez', 'Ruiz', 'Av Central 3', '5510000003', 'e003@bd.mx'), ('Juan', 'Gonzalez', 'Ruiz', 'Av Central 4', '5510000004', 'e004@bd.mx'), ('Juan', 'Perez', 'Ruiz', 'Av Central 5', '5510000005', 'e005@bd.mx'), ('Juan', 'Rodriguez', 'Ruiz', 'Av Central 6', '5510000006', 'e006@bd.mx'), ('Juan', 'Sanchez', 'Ruiz', 'Av Central 7', '5510000007', 'e007@bd.mx'), ('Juan', 'Ramirez', 'Ruiz', 'Av Central 8', '5510000008', 'e008@bd.mx'), ('Juan', 'Cruz', 'Ruiz', 'Av Central 9', '5510000009', 'e009@bd.mx'), ('Juan', 'Flores', 'Ruiz', 'Av Central 10', '5510000010', 'e010@bd.mx'),
('Maria', 'Garcia', 'Diaz', 'Calle 11', '5510000011', 'e011@bd.mx'), ('Maria', 'Martinez', 'Diaz', 'Calle 12', '5510000012', 'e012@bd.mx'), ('Maria', 'Lopez', 'Diaz', 'Calle 13', '5510000013', 'e013@bd.mx'), ('Maria', 'Gonzalez', 'Diaz', 'Calle 14', '5510000014', 'e014@bd.mx'), ('Maria', 'Perez', 'Diaz', 'Calle 15', '5510000015', 'e015@bd.mx'), ('Maria', 'Rodriguez', 'Diaz', 'Calle 16', '5510000016', 'e016@bd.mx'), ('Maria', 'Sanchez', 'Diaz', 'Calle 17', '5510000017', 'e017@bd.mx'), ('Maria', 'Ramirez', 'Diaz', 'Calle 18', '5510000018', 'e018@bd.mx'), ('Maria', 'Cruz', 'Diaz', 'Calle 19', '5510000019', 'e019@bd.mx'), ('Maria', 'Flores', 'Diaz', 'Calle 20', '5510000020', 'e020@bd.mx'),
('Carlos', 'Garcia', 'Mora', 'Plaza 21', '5510000021', 'e021@bd.mx'), ('Carlos', 'Martinez', 'Mora', 'Plaza 22', '5510000022', 'e022@bd.mx'), ('Carlos', 'Lopez', 'Mora', 'Plaza 23', '5510000023', 'e023@bd.mx'), ('Carlos', 'Gonzalez', 'Mora', 'Plaza 24', '5510000024', 'e024@bd.mx'), ('Carlos', 'Perez', 'Mora', 'Plaza 25', '5510000025', 'e025@bd.mx'), ('Carlos', 'Rodriguez', 'Mora', 'Plaza 26', '5510000026', 'e026@bd.mx'), ('Carlos', 'Sanchez', 'Mora', 'Plaza 27', '5510000027', 'e027@bd.mx'), ('Carlos', 'Ramirez', 'Mora', 'Plaza 28', '5510000028', 'e028@bd.mx'), ('Carlos', 'Cruz', 'Mora', 'Plaza 29', '5510000029', 'e029@bd.mx'), ('Carlos', 'Flores', 'Mora', 'Plaza 30', '5510000030', 'e030@bd.mx'),
('Ana', 'Garcia', 'Paz', 'Boulevard 31', '5510000031', 'e031@bd.mx'), ('Ana', 'Martinez', 'Paz', 'Boulevard 32', '5510000032', 'e032@bd.mx'), ('Ana', 'Lopez', 'Paz', 'Boulevard 33', '5510000033', 'e033@bd.mx'), ('Ana', 'Gonzalez', 'Paz', 'Boulevard 34', '5510000034', 'e034@bd.mx'), ('Ana', 'Perez', 'Paz', 'Boulevard 35', '5510000035', 'e035@bd.mx'), ('Ana', 'Rodriguez', 'Paz', 'Boulevard 36', '5510000036', 'e036@bd.mx'), ('Ana', 'Sanchez', 'Paz', 'Boulevard 37', '5510000037', 'e037@bd.mx'), ('Ana', 'Ramirez', 'Paz', 'Boulevard 38', '5510000038', 'e038@bd.mx'), ('Ana', 'Cruz', 'Paz', 'Boulevard 39', '5510000039', 'e039@bd.mx'), ('Ana', 'Flores', 'Paz', 'Boulevard 40', '5510000040', 'e040@bd.mx'),
('Luis', 'Garcia', 'Rios', 'Av Principal 41', '5510000041', 'e041@bd.mx'), ('Luis', 'Martinez', 'Rios', 'Av Principal 42', '5510000042', 'e042@bd.mx'), ('Luis', 'Lopez', 'Rios', 'Av Principal 43', '5510000043', 'e043@bd.mx'), ('Luis', 'Gonzalez', 'Rios', 'Av Principal 44', '5510000044', 'e044@bd.mx'), ('Luis', 'Perez', 'Rios', 'Av Principal 45', '5510000045', 'e045@bd.mx'), ('Luis', 'Rodriguez', 'Rios', 'Av Principal 46', '5510000046', 'e046@bd.mx'), ('Luis', 'Sanchez', 'Rios', 'Av Principal 47', '5510000047', 'e047@bd.mx'), ('Luis', 'Ramirez', 'Rios', 'Av Principal 48', '5510000048', 'e048@bd.mx'), ('Luis', 'Cruz', 'Rios', 'Av Principal 49', '5510000049', 'e049@bd.mx'), ('Luis', 'Flores', 'Rios', 'Av Principal 50', '5510000050', 'e050@bd.mx'),
('Laura', 'Garcia', 'Lara', 'Zona Norte 51', '5510000051', 'e051@bd.mx'), ('Laura', 'Martinez', 'Lara', 'Zona Norte 52', '5510000052', 'e052@bd.mx'), ('Laura', 'Lopez', 'Lara', 'Zona Norte 53', '5510000053', 'e053@bd.mx'), ('Laura', 'Gonzalez', 'Lara', 'Zona Norte 54', '5510000054', 'e054@bd.mx'), ('Laura', 'Perez', 'Lara', 'Zona Norte 55', '5510000055', 'e055@bd.mx'), ('Laura', 'Rodriguez', 'Lara', 'Zona Norte 56', '5510000056', 'e056@bd.mx'), ('Laura', 'Sanchez', 'Lara', 'Zona Norte 57', '5510000057', 'e057@bd.mx'), ('Laura', 'Ramirez', 'Lara', 'Zona Norte 58', '5510000058', 'e058@bd.mx'), ('Laura', 'Cruz', 'Lara', 'Zona Norte 59', '5510000059', 'e059@bd.mx'), ('Laura', 'Flores', 'Lara', 'Zona Norte 60', '5510000060', 'e060@bd.mx'),
('Pedro', 'Garcia', 'Vega', 'Zona Sur 61', '5510000061', 'e061@bd.mx'), ('Pedro', 'Martinez', 'Vega', 'Zona Sur 62', '5510000062', 'e062@bd.mx'), ('Pedro', 'Lopez', 'Vega', 'Zona Sur 63', '5510000063', 'e063@bd.mx'), ('Pedro', 'Gonzalez', 'Vega', 'Zona Sur 64', '5510000064', 'e064@bd.mx'), ('Pedro', 'Perez', 'Vega', 'Zona Sur 65', '5510000065', 'e065@bd.mx'), ('Pedro', 'Rodriguez', 'Vega', 'Zona Sur 66', '5510000066', 'e066@bd.mx'), ('Pedro', 'Sanchez', 'Vega', 'Zona Sur 67', '5510000067', 'e067@bd.mx'), ('Pedro', 'Ramirez', 'Vega', 'Zona Sur 68', '5510000068', 'e068@bd.mx'), ('Pedro', 'Cruz', 'Vega', 'Zona Sur 69', '5510000069', 'e069@bd.mx'), ('Pedro', 'Flores', 'Vega', 'Zona Sur 70', '5510000070', 'e070@bd.mx'),
('Carmen', 'Garcia', 'Gil', 'Privada 71', '5510000071', 'e071@bd.mx'), ('Carmen', 'Martinez', 'Gil', 'Privada 72', '5510000072', 'e072@bd.mx'), ('Carmen', 'Lopez', 'Gil', 'Privada 73', '5510000073', 'e073@bd.mx'), ('Carmen', 'Gonzalez', 'Gil', 'Privada 74', '5510000074', 'e074@bd.mx'), ('Carmen', 'Perez', 'Gil', 'Privada 75', '5510000075', 'e075@bd.mx'), ('Carmen', 'Rodriguez', 'Gil', 'Privada 76', '5510000076', 'e076@bd.mx'), ('Carmen', 'Sanchez', 'Gil', 'Privada 77', '5510000077', 'e077@bd.mx'), ('Carmen', 'Ramirez', 'Gil', 'Privada 78', '5510000078', 'e078@bd.mx'), ('Carmen', 'Cruz', 'Gil', 'Privada 79', '5510000079', 'e079@bd.mx'), ('Carmen', 'Flores', 'Gil', 'Privada 80', '5510000080', 'e080@bd.mx'),
('Jorge', 'Garcia', 'Soto', 'Camino Real 81', '5510000081', 'e081@bd.mx'), ('Jorge', 'Martinez', 'Soto', 'Camino Real 82', '5510000082', 'e082@bd.mx'), ('Jorge', 'Lopez', 'Soto', 'Camino Real 83', '5510000083', 'e083@bd.mx'), ('Jorge', 'Gonzalez', 'Soto', 'Camino Real 84', '5510000084', 'e084@bd.mx'), ('Jorge', 'Perez', 'Soto', 'Camino Real 85', '5510000085', 'e085@bd.mx'), ('Jorge', 'Rodriguez', 'Soto', 'Camino Real 86', '5510000086', 'e086@bd.mx'), ('Jorge', 'Sanchez', 'Soto', 'Camino Real 87', '5510000087', 'e087@bd.mx'), ('Jorge', 'Ramirez', 'Soto', 'Camino Real 88', '5510000088', 'e088@bd.mx'), ('Jorge', 'Cruz', 'Soto', 'Camino Real 89', '5510000089', 'e089@bd.mx'), ('Jorge', 'Flores', 'Soto', 'Camino Real 90', '5510000090', 'e090@bd.mx'),
('Sofia', 'Garcia', 'Rayo', 'Edificio 91', '5510000091', 'e091@bd.mx'), ('Sofia', 'Martinez', 'Rayo', 'Edificio 92', '5510000092', 'e092@bd.mx'), ('Sofia', 'Lopez', 'Rayo', 'Edificio 93', '5510000093', 'e093@bd.mx'), ('Sofia', 'Gonzalez', 'Rayo', 'Edificio 94', '5510000094', 'e094@bd.mx'), ('Sofia', 'Perez', 'Rayo', 'Edificio 95', '5510000095', 'e095@bd.mx'), ('Sofia', 'Rodriguez', 'Rayo', 'Edificio 96', '5510000096', 'e096@bd.mx'), ('Sofia', 'Sanchez', 'Rayo', 'Edificio 97', '5510000097', 'e097@bd.mx'), ('Sofia', 'Ramirez', 'Rayo', 'Edificio 98', '5510000098', 'e098@bd.mx'), ('Sofia', 'Cruz', 'Rayo', 'Edificio 99', '5510000099', 'e099@bd.mx'), ('Sofia', 'Flores', 'Rayo', 'Edificio 100', '5510000100', 'e100@bd.mx');

-- --------------------------------------------------------
-- 3. Inserción de 100 Puestos
-- Asigna exactamente 1 puesto a cada empleado (emp_id 1 al 100) en el departamento (dep_id 1 al 100).
-- Cumple con salario > 100. Algunos tienen fecha_fin NULL (activos) y otros tienen fecha.
-- --------------------------------------------------------
INSERT INTO puesto (pue_nombre, pue_fecha_inicio, pue_fecha_fin, pue_salario, pue_emp_id, pue_dep_id) VALUES
('Analista', '2023-01-15', NULL, 15000.00, 1, 1), ('Gerente', '2022-05-10', NULL, 35000.00, 2, 2), ('Desarrollador', '2024-02-01', NULL, 22000.00, 3, 3), ('Soporte', '2021-08-20', '2026-01-01', 12000.00, 4, 4), ('Auditor', '2020-11-11', NULL, 18000.00, 5, 5), ('Asistente', '2025-06-15', NULL, 10500.00, 6, 6), ('Coordinador', '2019-03-22', NULL, 25000.00, 7, 7), ('Consultor', '2023-09-09', NULL, 28000.00, 8, 8), ('Director', '2018-01-01', NULL, 55000.00, 9, 9), ('Ejecutivo', '2024-04-10', NULL, 16000.00, 10, 10),
('Analista', '2023-02-15', NULL, 15500.00, 11, 11), ('Gerente', '2022-06-10', NULL, 35500.00, 12, 12), ('Desarrollador', '2024-03-01', NULL, 22500.00, 13, 13), ('Soporte', '2021-09-20', '2026-02-01', 12500.00, 14, 14), ('Auditor', '2020-12-11', NULL, 18500.00, 15, 15), ('Asistente', '2025-07-15', NULL, 11000.00, 16, 16), ('Coordinador', '2019-04-22', NULL, 25500.00, 17, 17), ('Consultor', '2023-10-09', NULL, 28500.00, 18, 18), ('Director', '2018-02-01', NULL, 55500.00, 19, 19), ('Ejecutivo', '2024-05-10', NULL, 16500.00, 20, 20),
('Analista', '2023-03-15', NULL, 16000.00, 21, 21), ('Gerente', '2022-07-10', NULL, 36000.00, 22, 22), ('Desarrollador', '2024-04-01', NULL, 23000.00, 23, 23), ('Soporte', '2021-10-20', '2026-03-01', 13000.00, 24, 24), ('Auditor', '2021-01-11', NULL, 19000.00, 25, 25), ('Asistente', '2025-08-15', NULL, 11500.00, 26, 26), ('Coordinador', '2019-05-22', NULL, 26000.00, 27, 27), ('Consultor', '2023-11-09', NULL, 29000.00, 28, 28), ('Director', '2018-03-01', NULL, 56000.00, 29, 29), ('Ejecutivo', '2024-06-10', NULL, 17000.00, 30, 30),
('Analista', '2023-04-15', NULL, 16500.00, 31, 31), ('Gerente', '2022-08-10', NULL, 36500.00, 32, 32), ('Desarrollador', '2024-05-01', NULL, 23500.00, 33, 33), ('Soporte', '2021-11-20', '2026-04-01', 13500.00, 34, 34), ('Auditor', '2021-02-11', NULL, 19500.00, 35, 35), ('Asistente', '2025-09-15', NULL, 12000.00, 36, 36), ('Coordinador', '2019-06-22', NULL, 26500.00, 37, 37), ('Consultor', '2023-12-09', NULL, 29500.00, 38, 38), ('Director', '2018-04-01', NULL, 56500.00, 39, 39), ('Ejecutivo', '2024-07-10', NULL, 17500.00, 40, 40),
('Analista', '2023-05-15', NULL, 17000.00, 41, 41), ('Gerente', '2022-09-10', NULL, 37000.00, 42, 42), ('Desarrollador', '2024-06-01', NULL, 24000.00, 43, 43), ('Soporte', '2021-12-20', '2026-05-01', 14000.00, 44, 44), ('Auditor', '2021-03-11', NULL, 20000.00, 45, 45), ('Asistente', '2025-10-15', NULL, 12500.00, 46, 46), ('Coordinador', '2019-07-22', NULL, 27000.00, 47, 47), ('Consultor', '2024-01-09', NULL, 30000.00, 48, 48), ('Director', '2018-05-01', NULL, 57000.00, 49, 49), ('Ejecutivo', '2024-08-10', NULL, 18000.00, 50, 50),
('Analista', '2023-06-15', NULL, 17500.00, 51, 51), ('Gerente', '2022-10-10', NULL, 37500.00, 52, 52), ('Desarrollador', '2024-07-01', NULL, 24500.00, 53, 53), ('Soporte', '2022-01-20', '2026-06-01', 14500.00, 54, 54), ('Auditor', '2021-04-11', NULL, 20500.00, 55, 55), ('Asistente', '2025-11-15', NULL, 13000.00, 56, 56), ('Coordinador', '2019-08-22', NULL, 27500.00, 57, 57), ('Consultor', '2024-02-09', NULL, 30500.00, 58, 58), ('Director', '2018-06-01', NULL, 57500.00, 59, 59), ('Ejecutivo', '2024-09-10', NULL, 18500.00, 60, 60),
('Analista', '2023-07-15', NULL, 18000.00, 61, 61), ('Gerente', '2022-11-10', NULL, 38000.00, 62, 62), ('Desarrollador', '2024-08-01', NULL, 25000.00, 63, 63), ('Soporte', '2022-02-20', '2026-07-01', 15000.00, 64, 64), ('Auditor', '2021-05-11', NULL, 21000.00, 65, 65), ('Asistente', '2025-12-15', NULL, 13500.00, 66, 66), ('Coordinador', '2019-09-22', NULL, 28000.00, 67, 67), ('Consultor', '2024-03-09', NULL, 31000.00, 68, 68), ('Director', '2018-07-01', NULL, 58000.00, 69, 69), ('Ejecutivo', '2024-10-10', NULL, 19000.00, 70, 70),
('Analista', '2023-08-15', NULL, 18500.00, 71, 71), ('Gerente', '2022-12-10', NULL, 38500.00, 72, 72), ('Desarrollador', '2024-09-01', NULL, 25500.00, 73, 73), ('Soporte', '2022-03-20', '2026-08-01', 15500.00, 74, 74), ('Auditor', '2021-06-11', NULL, 21500.00, 75, 75), ('Asistente', '2026-01-15', NULL, 14000.00, 76, 76), ('Coordinador', '2019-10-22', NULL, 28500.00, 77, 77), ('Consultor', '2024-04-09', NULL, 31500.00, 78, 78), ('Director', '2018-08-01', NULL, 58500.00, 79, 79), ('Ejecutivo', '2024-11-10', NULL, 19500.00, 80, 80),
('Analista', '2023-09-15', NULL, 19000.00, 81, 81), ('Gerente', '2023-01-10', NULL, 39000.00, 82, 82), ('Desarrollador', '2024-10-01', NULL, 26000.00, 83, 83), ('Soporte', '2022-04-20', '2026-09-01', 16000.00, 84, 84), ('Auditor', '2021-07-11', NULL, 22000.00, 85, 85), ('Asistente', '2026-02-15', NULL, 14500.00, 86, 86), ('Coordinador', '2019-11-22', NULL, 29000.00, 87, 87), ('Consultor', '2024-05-09', NULL, 32000.00, 88, 88), ('Director', '2018-09-01', NULL, 59000.00, 89, 89), ('Ejecutivo', '2024-12-10', NULL, 20000.00, 90, 90),
('Analista', '2023-10-15', NULL, 19500.00, 91, 91), ('Gerente', '2023-02-10', NULL, 39500.00, 92, 92), ('Desarrollador', '2024-11-01', NULL, 26500.00, 93, 93), ('Soporte', '2022-05-20', '2026-10-01', 16500.00, 94, 94), ('Auditor', '2021-08-11', NULL, 22500.00, 95, 95), ('Asistente', '2026-03-01', NULL, 15000.00, 96, 96), ('Coordinador', '2019-12-22', NULL, 29500.00, 97, 97), ('Consultor', '2024-06-09', NULL, 32500.00, 98, 98), ('Director', '2018-10-01', NULL, 59500.00, 99, 99), ('Ejecutivo', '2025-01-10', NULL, 20500.00, 100, 100);

-- --------------------------------------------------------
-- 4. Inserción de 100 Asistencias
-- Todos cumplen asi_hora_entrada < asi_hora_salida. Un registro por empleado.
-- --------------------------------------------------------
INSERT INTO asistencia (asi_fecha, asi_hora_entrada, asi_hora_salida, asi_emp_id) VALUES
('2026-03-02', '08:00:00', '17:00:00', 1), ('2026-03-02', '08:05:00', '17:05:00', 2), ('2026-03-02', '08:10:00', '17:15:00', 3), ('2026-03-02', '07:55:00', '16:50:00', 4), ('2026-03-02', '08:02:00', '17:01:00', 5), ('2026-03-02', '08:15:00', '17:30:00', 6), ('2026-03-02', '07:45:00', '16:45:00', 7), ('2026-03-02', '08:00:00', '17:10:00', 8), ('2026-03-02', '08:30:00', '18:00:00', 9), ('2026-03-02', '08:00:00', '17:00:00', 10),
('2026-03-03', '08:01:00', '17:05:00', 11), ('2026-03-03', '08:06:00', '17:08:00', 12), ('2026-03-03', '08:11:00', '17:18:00', 13), ('2026-03-03', '07:56:00', '16:55:00', 14), ('2026-03-03', '08:03:00', '17:03:00', 15), ('2026-03-03', '08:16:00', '17:35:00', 16), ('2026-03-03', '07:46:00', '16:50:00', 17), ('2026-03-03', '08:01:00', '17:15:00', 18), ('2026-03-03', '08:31:00', '18:05:00', 19), ('2026-03-03', '08:01:00', '17:02:00', 20),
('2026-03-04', '08:02:00', '17:10:00', 21), ('2026-03-04', '08:07:00', '17:12:00', 22), ('2026-03-04', '08:12:00', '17:20:00', 23), ('2026-03-04', '07:57:00', '16:58:00', 24), ('2026-03-04', '08:04:00', '17:05:00', 25), ('2026-03-04', '08:17:00', '17:40:00', 26), ('2026-03-04', '07:47:00', '16:55:00', 27), ('2026-03-04', '08:02:00', '17:20:00', 28), ('2026-03-04', '08:32:00', '18:10:00', 29), ('2026-03-04', '08:02:00', '17:05:00', 30),
('2026-03-05', '08:03:00', '17:15:00', 31), ('2026-03-05', '08:08:00', '17:15:00', 32), ('2026-03-05', '08:13:00', '17:22:00', 33), ('2026-03-05', '07:58:00', '17:00:00', 34), ('2026-03-05', '08:05:00', '17:08:00', 35), ('2026-03-05', '08:18:00', '17:45:00', 36), ('2026-03-05', '07:48:00', '17:00:00', 37), ('2026-03-05', '08:03:00', '17:25:00', 38), ('2026-03-05', '08:33:00', '18:15:00', 39), ('2026-03-05', '08:03:00', '17:08:00', 40),
('2026-03-06', '08:04:00', '17:20:00', 41), ('2026-03-06', '08:09:00', '17:20:00', 42), ('2026-03-06', '08:14:00', '17:25:00', 43), ('2026-03-06', '07:59:00', '17:05:00', 44), ('2026-03-06', '08:06:00', '17:10:00', 45), ('2026-03-06', '08:19:00', '17:50:00', 46), ('2026-03-06', '07:49:00', '17:05:00', 47), ('2026-03-06', '08:04:00', '17:30:00', 48), ('2026-03-06', '08:34:00', '18:20:00', 49), ('2026-03-06', '08:04:00', '17:10:00', 50),
('2026-03-09', '08:05:00', '17:25:00', 51), ('2026-03-09', '08:10:00', '17:25:00', 52), ('2026-03-09', '08:15:00', '17:30:00', 53), ('2026-03-09', '08:00:00', '17:10:00', 54), ('2026-03-09', '08:07:00', '17:15:00', 55), ('2026-03-09', '08:20:00', '17:55:00', 56), ('2026-03-09', '07:50:00', '17:10:00', 57), ('2026-03-09', '08:05:00', '17:35:00', 58), ('2026-03-09', '08:35:00', '18:25:00', 59), ('2026-03-09', '08:05:00', '17:15:00', 60),
('2026-03-10', '08:06:00', '17:30:00', 61), ('2026-03-10', '08:11:00', '17:30:00', 62), ('2026-03-10', '08:16:00', '17:35:00', 63), ('2026-03-10', '08:01:00', '17:15:00', 64), ('2026-03-10', '08:08:00', '17:20:00', 65), ('2026-03-10', '08:21:00', '18:00:00', 66), ('2026-03-10', '07:51:00', '17:15:00', 67), ('2026-03-10', '08:06:00', '17:40:00', 68), ('2026-03-10', '08:36:00', '18:30:00', 69), ('2026-03-10', '08:06:00', '17:20:00', 70),
('2026-03-11', '08:07:00', '17:35:00', 71), ('2026-03-11', '08:12:00', '17:35:00', 72), ('2026-03-11', '08:17:00', '17:40:00', 73), ('2026-03-11', '08:02:00', '17:20:00', 74), ('2026-03-11', '08:09:00', '17:25:00', 75), ('2026-03-11', '08:22:00', '18:05:00', 76), ('2026-03-11', '07:52:00', '17:20:00', 77), ('2026-03-11', '08:07:00', '17:45:00', 78), ('2026-03-11', '08:37:00', '18:35:00', 79), ('2026-03-11', '08:07:00', '17:25:00', 80),
('2026-03-12', '08:08:00', '17:40:00', 81), ('2026-03-12', '08:13:00', '17:40:00', 82), ('2026-03-12', '08:18:00', '17:45:00', 83), ('2026-03-12', '08:03:00', '17:25:00', 84), ('2026-03-12', '08:10:00', '17:30:00', 85), ('2026-03-12', '08:23:00', '18:10:00', 86), ('2026-03-12', '07:53:00', '17:25:00', 87), ('2026-03-12', '08:08:00', '17:50:00', 88), ('2026-03-12', '08:38:00', '18:40:00', 89), ('2026-03-12', '08:08:00', '17:30:00', 90),
('2026-03-13', '08:09:00', '17:45:00', 91), ('2026-03-13', '08:14:00', '17:45:00', 92), ('2026-03-13', '08:19:00', '17:50:00', 93), ('2026-03-13', '08:04:00', '17:30:00', 94), ('2026-03-13', '08:11:00', '17:35:00', 95), ('2026-03-13', '08:24:00', '18:15:00', 96), ('2026-03-13', '07:54:00', '17:30:00', 97), ('2026-03-13', '08:09:00', '17:55:00', 98), ('2026-03-13', '08:39:00', '18:45:00', 99), ('2026-03-13', '08:09:00', '17:35:00', 100);

SELECT *
FROM asistencia;