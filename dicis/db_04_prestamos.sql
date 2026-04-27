-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/19/26
-- DESCRIPCIÓN: implementacion basica de una BD de prestamos

CREATE DATABASE IF NOT EXISTS prestamos;
USE prestamos;

CREATE TABLE IF NOT EXISTS cliente(
    cli_id INT AUTO_INCREMENT NOT NULL ,
    cli_nombre VARCHAR(70) NOT NULL ,
    cli_correo VARCHAR(70) NOT NULL ,
    cli_telefono CHAR(10),
    cli_direccion VARCHAR(100) NOT NULL ,

    PRIMARY KEY (cli_id),
    INDEX idx_nombre(cli_nombre),
    UNIQUE uni_correo(cli_correo),
    UNIQUE uni_telefono(cli_telefono)
);

CREATE TABLE IF NOT EXISTS prestamo(
    pre_id INT AUTO_INCREMENT NOT NULL ,
    pre_monto DECIMAL(8,2) NOT NULL COMMENT 'Cantidad en MXN'
              CONSTRAINT chk_monto_prestamo CHECK (pre_monto >= 1000),
    pre_tasa_interes DECIMAL(5,2) NOT NULL
                     DEFAULT 5.0
                     COMMENT 'Tasa de interés anual' ,
    pre_fecha_inicio DATE NOT NULL ,
    pre_fecha_vencimiento DATE NOT NULL,
    pre_cli_id INT NOT NULL,

    PRIMARY KEY (pre_id),
    INDEX idx_fecha_inicio(pre_fecha_inicio),
    INDEX idx_fecha_fin(pre_fecha_vencimiento),
#     INDEX idx_fecha_vencimiento(pre_fecha_vencimiento),
    CONSTRAINT chk_fechas CHECK ( pre_fecha_vencimiento >  pre_fecha_inicio),
    CONSTRAINT fk_pre_cli_id
        FOREIGN KEY (pre_cli_id)
        REFERENCES cliente(cli_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS pago(
    pag_id INT AUTO_INCREMENT NOT NULL ,
    pag_fecha DATE NOT NULL ,
    pag_monto DECIMAL(8,2 ) NOT NULL
              COMMENT 'Cantidad en MXN'
              CONSTRAINT chk_monto_pago CHECK (pag_monto >= 100),
    pag_metodo ENUM('Efectivo', 'Transferencia', 'Tarjeta') NOT NULL,
    pag_pre_id INT NOT NULL ,

     PRIMARY KEY (pag_id),
    INDEX idx_fecha(pag_fecha),
    INDEX idx_metodo(pag_metodo),

    CONSTRAINT fk_pag_pre_id
            FOREIGN KEY (pag_pre_id)
            REFERENCES prestamo(pre_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

# 1. Implementación
# 2. Hacer el modelo/diagrama
# 3. Insertar datos
    # 1. Insertar 5 clientes diversos.
    # 2. Insertar entre 1 y 2 préstamos para cada cliente registrado.
    # 3. Insertar entre 2 y 3 pagos para cada préstamo.


INSERT INTO cliente (cli_nombre, cli_correo, cli_telefono, cli_direccion) VALUES
('Ana López', 'ana.lopez@email.com', '5551234567', 'Calle 1 #100'),
('Luis Pérez', 'luis.perez@email.com', '5552345678', 'Calle 2 #200'),
('María García', 'maria.garcia@email.com', '5553456789', 'Calle 3 #300'),
('Carlos Ruiz', 'carlos.ruiz@email.com', '5554567890', 'Calle 4 #400'),
('Sofía Torres', 'sofia.torres@email.com', '5555678901', 'Calle 5 #500');

# 2. Insertar entre 1 y 2 préstamos para cada cliente registrado.
INSERT INTO prestamo (pre_monto, pre_tasa_interes, pre_fecha_inicio, pre_fecha_vencimiento, pre_cli_id) VALUES
(5000.00, 5.0, '2026-02-01', '2026-08-01', 1),
(7000.00, 6.0, '2026-03-01', '2026-09-01', 1),
(3000.00, 5.5, '2026-02-10', '2026-08-10', 2),
(4500.00, 5.0, '2026-02-15', '2026-08-15', 3),
(6000.00, 6.0, '2026-03-05', '2026-09-05', 3),
(3500.00, 5.0, '2026-02-20', '2026-08-20', 4),
(8000.00, 6.5, '2026-03-10', '2026-09-10', 5);

# 3. Insertar entre 2 y 3 pagos para cada préstamo.
INSERT INTO pago (pag_fecha, pag_monto, pag_metodo, pag_pre_id) VALUES
('2026-02-15', 1000.00, 'Efectivo', 1),
('2026-03-15', 1500.00, 'Transferencia', 1),
('2026-04-15', 2000.00, 'Tarjeta', 1),
('2026-03-20', 2000.00, 'Efectivo', 2),
('2026-04-20', 2500.00, 'Transferencia', 2),
('2026-02-25', 1200.00, 'Efectivo', 3),
('2026-03-25', 1800.00, 'Tarjeta', 3),
('2026-02-28', 1500.00, 'Efectivo', 4),
('2026-03-28', 2000.00, 'Transferencia', 4),
('2026-04-28', 1000.00, 'Tarjeta', 4),
('2026-03-10', 2000.00, 'Efectivo', 5),
('2026-04-10', 2500.00, 'Transferencia', 5),
('2026-02-22', 1200.00, 'Efectivo', 6),
('2026-03-22', 1800.00, 'Tarjeta', 6),
('2026-03-15', 3000.00, 'Efectivo', 7),
('2026-04-15', 3500.00, 'Transferencia', 7);

# 3.



SELECT *
FROM cliente;

SELECT *
FROM prestamo;

SELECT *
FROM pago;