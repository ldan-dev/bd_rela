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
# 	1. Insertar 3 clientes diversos
# 	2. Insertar 2 préstamos para cada cliente
# 	3. Insertar 3 pagos para cada préstamo

# 3.

#  	1. Insertar 3 clientes diversos
INSERT INTO cliente (cli_nombre, cli_correo, cli_telefono, cli_direccion) VALUES
('Ana Morales','ana.morales@example.com','5512340001','Calle Olmo 123, Ciudad A'),
('Bruno Díaz','bruno.diaz@example.com','5523450002','Avenida Sol 45, Ciudad B'),
('Carla Pinto','carla.pinto@example.com','5534560003','Boulevard Luna 78, Ciudad C');

#  	2. Insertar 2 préstamos para cada cliente
INSERT INTO prestamo (pre_monto, pre_tasa_interes, pre_fecha_inicio, pre_fecha_vencimiento, pre_cli_id) VALUES
(5000.00,6.50,'2024-01-10','2025-01-10',1),
(12000.00,5.00,'2024-03-01','2026-03-01',1),
(8000.00,5.75,'2024-02-15','2025-02-15',2),
(15000.00,6.00,'2024-06-01','2026-06-01',2),
(10000.00,5.25,'2024-04-10','2025-04-10',3),
(20000.00,7.00,'2024-07-01','2027-07-01',3);

#  	3. Insertar 3 pagos para cada préstamo
INSERT INTO pago (pag_fecha, pag_monto, pag_metodo, pag_pre_id) VALUES
('2024-02-10',500.00,'Transferencia',1),
('2024-03-10',700.00,'Tarjeta',1),
('2024-04-10',600.00,'Efectivo',1),
('2024-04-01',1000.00,'Transferencia',2),
('2024-05-01',1200.00,'Tarjeta',2),
('2024-06-01',1100.00,'Efectivo',2),
('2024-03-15',800.00,'Transferencia',3),
('2024-04-15',900.00,'Tarjeta',3),
('2024-05-15',850.00,'Efectivo',3),
('2024-07-01',1500.00,'Transferencia',4),
('2024-08-01',1600.00,'Tarjeta',4),
('2024-09-01',1550.00,'Efectivo',4),
('2024-05-10',1000.00,'Transferencia',5),
('2024-06-10',1100.00,'Tarjeta',5),
('2024-07-10',1050.00,'Efectivo',5),
('2024-08-01',2000.00,'Transferencia',6),
('2024-09-01',2100.00,'Tarjeta',6),
('2024-10-01',2050.00,'Efectivo',6);

SELECT *
FROM cliente;

SELECT *
FROM prestamo;

SELECT *
FROM pago;