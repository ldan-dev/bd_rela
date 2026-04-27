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

INSERT INTO cliente (cli_nombre, cli_correo, cli_telefono, cli_direccion) VALUES
('Miguel Herrera', 'mherrera@ejemplo.com', '5511223344', 'Av. Insurgentes Sur 123, CDMX'),
('Valeria Gomez', 'vgomez@ejemplo.com', '8112345678', 'Paseo de los Leones 45, Monterrey'),
('Ricardo Silva', 'rsilva@ejemplo.com', '3312349876', 'Av. Vallarta 500, Guadalajara'),
('Camila Rojas', 'crojas@ejemplo.com', '9998887766', 'Paseo de Montejo 101, Mérida'),
('Fernando Castillo', 'fcastillo@ejemplo.com', '2223334455', 'Blvd. 5 de Mayo 20, Puebla'),
('Lorena Montes', 'lmontes@ejemplo.com', '4421112233', 'Av. 5 de Febrero 80, Querétaro'),
('Diego Navarro', 'dnavarro@ejemplo.com', '4776665544', 'Blvd. Adolfo López Mateos 300, León'),
('Estefanía Blanco', 'eblanco@ejemplo.com', '6649998877', 'Zona Río, Tijuana'),
('Hector Dominguez', 'hdominguez@ejemplo.com', '6561239874', 'Gómez Morín 50, Ciudad Juárez'),
('Daniela Castro', 'dcastro@ejemplo.com', '9984445566', 'Zona Hotelera Km 10, Cancún'),
('Arturo Pineda', 'apineda@ejemplo.com', '7223336699', 'Paseo Tollocan 15, Toluca'),
('Patricia Fuentes', 'pfuentes@ejemplo.com', '8711112222', 'Blvd. Independencia 90, Torreón'),
('Roberto Orozco', 'rorozco@ejemplo.com', '4497778899', 'Av. Aguascalientes Sur 100, Aguascalientes'),
('Gabriela Mejia', 'gmejia@ejemplo.com', '6622223344', 'Blvd. Kino 40, Hermosillo'),
('Javier Ortiz', 'jortiz@ejemplo.com', '6675554433', 'Tres Ríos, Culiacán'),
('Monica Salazar', 'msalazar@ejemplo.com', '8448889900', 'Blvd. V. Carranza 110, Saltillo'),
('Andres Vega', 'avega@ejemplo.com', '7774441122', 'Av. Cuauhnáhuac 25, Cuernavaca'),
('Teresa Lozano', 'tlozano@ejemplo.com', '3112229988', 'Av. Insurgentes 30, Tepic'),
('Oscar Rios', 'orios@ejemplo.com', '9611115566', 'Blvd. Belisario Domínguez 80, Tuxtla Gutiérrez'),
('Silvia Escobedo', 'sescobedo@ejemplo.com', '6147772211', 'Periférico de la Juventud 60, Chihuahua'),
('Eduardo Medina', 'emedina@ejemplo.com', '2288883344', 'Av. Lázaro Cárdenas 120, Xalapa'),
('Gloria Espinoza', 'gespinoza@ejemplo.com', '9513337788', 'Calzada Porfirio Díaz 15, Oaxaca'),
('Hugo Valdes', 'hvaldes@ejemplo.com', '4435556677', 'Av. Camelinas 200, Morelia'),
('Diana Mota', 'dmota@ejemplo.com', '8331118899', 'Av. Hidalgo 50, Tampico'),
('Ignacio Serrano', 'iserrano@ejemplo.com', '7442223344', 'Costera Miguel Alemán 90, Acapulco'),
('Cecilia Cardenas', 'ccardenas@ejemplo.com', '3128889977', 'Camino Real 10, Colima'),
('Mario Franco', 'mfranco@ejemplo.com', '6184445566', 'Blvd. Domingo Arrieta 70, Durango'),
('Alicia Ponce', 'aponce@ejemplo.com', '4921112233', 'Blvd. Héroes de Chapultepec 85, Zacatecas'),
('Victor Bernal', 'vbernal@ejemplo.com', '9813334455', 'Malecón de la Ciudad 12, Campeche'),
('Jimena Solis', 'jsolis@ejemplo.com', '6125556677', 'Paseo Álvaro Obregón 150, La Paz');

INSERT INTO prestamo (pre_monto, pre_tasa_interes, pre_fecha_inicio, pre_fecha_vencimiento, pre_cli_id) VALUES
(13500.00, 5.8, '2025-02-01', '2026-03-28', 6),
(5400.00, 8.7, '2025-02-22', '2027-01-13', 7),
(12900.00, 8.0, '2023-01-03', '2023-12-29', 8),
(22400.00, 5.8, '2023-09-07', '2025-07-28', 9),
(39800.00, 10.4, '2025-05-26', '2025-11-22', 10),
(8900.00, 5.7, '2025-07-11', '2026-09-04', 11),
(5900.00, 6.9, '2024-02-03', '2025-07-27', 12),
(38300.00, 7.7, '2024-10-09', '2025-05-07', 13),
(16000.00, 10.6, '2023-07-03', '2025-05-23', 14),
(37000.00, 4.6, '2025-06-19', '2026-06-14', 15),
(5000.00, 10.8, '2025-04-25', '2026-07-19', 16),
(33500.00, 10.7, '2023-07-09', '2025-02-28', 17),
(35300.00, 6.1, '2023-06-12', '2024-06-06', 18),
(28300.00, 9.8, '2025-11-03', '2026-09-29', 19),
(48300.00, 9.1, '2023-08-13', '2024-10-06', 20),
(44100.00, 10.1, '2025-04-22', '2026-08-15', 21),
(42200.00, 6.5, '2023-04-27', '2023-11-23', 22),
(45800.00, 9.7, '2024-02-07', '2026-01-27', 23),
(46200.00, 11.3, '2023-11-16', '2025-05-09', 24),
(13600.00, 10.0, '2024-03-09', '2025-01-03', 25),
(22900.00, 11.2, '2025-05-24', '2027-05-14', 26),
(27000.00, 7.9, '2024-06-08', '2025-04-04', 27),
(41500.00, 9.4, '2023-02-05', '2024-01-01', 28),
(31500.00, 12.0, '2025-02-13', '2026-08-07', 29),
(35800.00, 9.8, '2025-05-18', '2025-11-14', 30),
(40300.00, 9.1, '2025-09-25', '2026-11-19', 31),
(24200.00, 4.0, '2023-05-14', '2024-04-08', 32),
(40000.00, 5.4, '2025-12-09', '2027-09-30', 33),
(32100.00, 5.6, '2023-11-10', '2025-08-31', 34),
(48000.00, 4.0, '2024-03-18', '2026-01-07', 35),
(45900.00, 11.9, '2024-01-04', '2025-05-28', 21),
(49400.00, 4.6, '2023-01-08', '2024-12-28', 20),
(7500.00, 9.3, '2023-09-25', '2024-07-21', 32),
(11800.00, 11.4, '2024-09-28', '2026-04-21', 11),
(23400.00, 11.2, '2025-05-13', '2026-10-05', 13),
(18300.00, 4.2, '2023-04-08', '2023-12-04', 29),
(37200.00, 9.0, '2025-04-01', '2025-11-27', 15),
(4600.00, 8.1, '2023-01-28', '2024-05-22', 15),
(7700.00, 9.8, '2025-08-07', '2027-06-28', 18),
(10700.00, 4.8, '2023-08-26', '2025-03-18', 31),
(45200.00, 9.8, '2024-07-14', '2026-03-06', 28),
(41900.00, 10.9, '2023-07-24', '2024-11-15', 7),
(8100.00, 7.4, '2023-04-18', '2024-12-08', 16),
(23600.00, 10.5, '2024-04-28', '2024-12-24', 18),
(5700.00, 11.4, '2023-11-18', '2024-05-16', 7),
(11900.00, 10.9, '2023-07-16', '2025-04-06', 16),
(14500.00, 11.4, '2023-07-01', '2024-12-22', 4),
(34800.00, 9.7, '2024-07-23', '2026-06-13', 30),
(30600.00, 9.9, '2023-05-07', '2023-12-03', 10),
(30900.00, 7.8, '2025-06-02', '2025-12-29', 4);

INSERT INTO pago (pag_fecha, pag_monto, pag_metodo, pag_pre_id) VALUES
('2025-03-17', 1190.00, 'Tarjeta', 8),
('2025-03-14', 130.00, 'Tarjeta', 9),
('2023-01-20', 1180.00, 'Efectivo', 10),
('2023-09-24', 1620.00, 'Efectivo', 11),
('2025-07-01', 1300.00, 'Transferencia', 12),
('2025-07-29', 820.00, 'Efectivo', 13),
('2024-03-07', 480.00, 'Efectivo', 14),
('2024-11-12', 510.00, 'Transferencia', 15),
('2023-08-08', 1590.00, 'Tarjeta', 16),
('2025-07-20', 1710.00, 'Transferencia', 17),
('2025-05-16', 300.00, 'Efectivo', 18),
('2023-08-01', 2120.00, 'Efectivo', 19),
('2023-07-18', 3400.00, 'Transferencia', 20),
('2025-12-02', 1710.00, 'Efectivo', 21),
('2023-08-28', 2440.00, 'Tarjeta', 22),
('2025-05-25', 610.00, 'Efectivo', 23),
('2023-05-29', 1190.00, 'Tarjeta', 24),
('2024-03-01', 770.00, 'Transferencia', 25),
('2023-12-29', 450.00, 'Efectivo', 26),
('2024-04-04', 460.00, 'Efectivo', 27),
('2025-06-22', 2230.00, 'Tarjeta', 28),
('2024-07-15', 1640.00, 'Tarjeta', 29),
('2023-03-17', 3440.00, 'Tarjeta', 30),
('2025-02-28', 2930.00, 'Transferencia', 31),
('2025-07-01', 3490.00, 'Efectivo', 32),
('2025-11-09', 780.00, 'Transferencia', 33),
('2023-06-01', 2370.00, 'Efectivo', 34),
('2026-01-16', 2930.00, 'Efectivo', 35),
('2023-12-03', 1540.00, 'Tarjeta', 36),
('2024-04-08', 3770.00, 'Transferencia', 37),
('2024-01-25', 3610.00, 'Tarjeta', 38),
('2023-02-19', 1450.00, 'Tarjeta', 39),
('2023-10-25', 420.00, 'Efectivo', 40),
('2024-10-15', 910.00, 'Transferencia', 41),
('2025-06-23', 800.00, 'Efectivo', 42),
('2023-04-23', 950.00, 'Efectivo', 43),
('2025-05-06', 1440.00, 'Efectivo', 44),
('2023-03-07', 380.00, 'Tarjeta', 45),
('2025-09-13', 640.00, 'Tarjeta', 46),
('2023-09-10', 240.00, 'Efectivo', 47),
('2024-08-28', 3630.00, 'Efectivo', 48),
('2023-08-25', 280.00, 'Transferencia', 49),
('2023-05-21', 800.00, 'Efectivo', 50),
('2024-05-26', 420.00, 'Efectivo', 51),
('2023-12-12', 330.00, 'Efectivo', 52),
('2023-08-28', 550.00, 'Efectivo', 53),
('2023-08-06', 730.00, 'Tarjeta', 54),
('2024-08-10', 1910.00, 'Tarjeta', 55),
('2023-06-19', 2180.00, 'Tarjeta', 56),
('2025-07-10', 890.00, 'Efectivo', 57),
('2025-07-02', 360.00, 'Efectivo', 18),
('2023-10-05', 2200.00, 'Tarjeta', 19),
('2024-10-08', 1460.00, 'Efectivo', 55),
('2024-01-16', 340.00, 'Efectivo', 52),
('2024-03-18', 1120.00, 'Transferencia', 38),
('2023-05-01', 1260.00, 'Efectivo', 30),
('2025-05-03', 350.00, 'Transferencia', 9),
('2024-04-01', 4050.00, 'Transferencia', 25),
('2023-05-27', 2140.00, 'Tarjeta', 30),
('2025-08-09', 170.00, 'Efectivo', 42),
('2023-07-04', 3070.00, 'Transferencia', 24),
('2023-03-03', 860.00, 'Transferencia', 10),
('2023-05-02', 2330.00, 'Tarjeta', 30),
('2023-11-24', 590.00, 'Tarjeta', 40),
('2023-08-29', 320.00, 'Tarjeta', 20),
('2026-01-24', 2760.00, 'Tarjeta', 35),
('2024-07-08', 1030.00, 'Transferencia', 51),
('2025-08-22', 3290.00, 'Transferencia', 12),
('2023-06-18', 480.00, 'Tarjeta', 50),
('2024-06-15', 510.00, 'Transferencia', 27),
('2024-02-09', 450.00, 'Efectivo', 52),
('2023-09-19', 3500.00, 'Transferencia', 20),
('2024-07-05', 1670.00, 'Tarjeta', 51),
('2024-06-14', 800.00, 'Efectivo', 27),
('2024-05-30', 360.00, 'Transferencia', 27),
('2023-04-25', 390.00, 'Transferencia', 45),
('2024-01-22', 2710.00, 'Transferencia', 36),
('2024-09-28', 3470.00, 'Efectivo', 55),
('2024-03-06', 3490.00, 'Tarjeta', 26),
('2023-11-22', 210.00, 'Efectivo', 47);

SELECT *
FROM cliente;

SELECT *
FROM prestamo;

SELECT *
FROM pago;