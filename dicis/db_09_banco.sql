-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 12/03/2026
-- DESCRIPCIÓN: bd de banco

CREATE DATABASE IF NOT EXISTS banco;
USE banco;


CREATE TABLE IF NOT EXISTS sucursal(
   suc_id INT AUTO_INCREMENT NOT NULL ,
   suc_nombre VARCHAR(40) NOT NULL ,
   suc_direccion VARCHAR(50) COMMENT 'Dirección de residencia' NOT NULL ,
   suc_telefono CHAR(10) COMMENT 'Numero de 10 digitos' NOT NULL ,

   PRIMARY KEY (suc_id),
   INDEX idx_nombre(suc_nombre),
   UNIQUE uni_nombre(suc_nombre),
   UNIQUE uni_telefono(suc_telefono),
   UNIQUE uni_direccion(suc_direccion)
);



CREATE TABLE IF NOT EXISTS cliente(
      cli_id INT AUTO_INCREMENT NOT NULL ,
      cli_suc_id INT COMMENT 'id de la Sucursal donde el cliente tramitó su cuenta',
      cli_nombre VARCHAR(40) COMMENT 'Nombre(s)' NOT NULL ,
      cli_ap_pat VARCHAR(20) COMMENT 'Apellido paterno' NOT NULL ,
      cli_ap_mat VARCHAR(20) COMMENT 'Apellido materno' ,
      cli_fecha_nac DATE COMMENT 'Fecha de nacimiento'
                    CONSTRAINT chk_fecha CHECK(cli_fecha_nac < '2008-01-01') NOT NULL ,
      cli_direccion VARCHAR(50) COMMENT 'Dirección de residencia' NOT NULL ,
      cli_telefono CHAR(10) COMMENT 'Numero de telefono con 10 digitos' NOT NULL ,
      cli_correo CHAR(30) NOT NULL ,
      cli_rfc VARCHAR(13) COMMENT 'RFC de personas fisicas es de 13 caracteres, para empresas son 12',# NOT NULL ,

      PRIMARY KEY (cli_id),

      INDEX idx_nombre_completo(cli_nombre,cli_ap_pat,cli_ap_mat),
      INDEX idx_correo(cli_correo),

      UNIQUE uni_correo(cli_correo),
      UNIQUE uni_telefono(cli_telefono),
      UNIQUE uni_rfc(cli_rfc),

     CONSTRAINT fk_cli_suc
        FOREIGN KEY (cli_suc_id)
            REFERENCES sucursal(suc_id)
            ON UPDATE  CASCADE
            ON DELETE RESTRICT
);

# la cuenta es independiente de la sucursal, por ejemplo si sacaste la tarjeta en la sucursal A, puedes usarla en la B
# un cliente puede tener varias cuentas, por ejemplo una personal, una de ahorro, ...
# numero de tarjeta
CREATE TABLE IF NOT EXISTS cuenta(
     cue_id INT AUTO_INCREMENT NOT NULL ,
     cue_cli_id INT COMMENT 'id de la cuenta del cliente',
     cue_numero CHAR(10) COMMENT 'Numero de cuenta interno del banco' NOT NULL ,
     cue_clabe CHAR(18) COMMENT 'CLABE interbancaria para transferencia entre bancos' NOT NULL ,
     cue_fecha_apertura DATE COMMENT 'Fecha de inicio de uso de la cuenta',
     cue_tipo ENUM('Personal','empresarial','Comercial','Ahorro','Otro') DEFAULT 'Personal',
     cue_saldo DECIMAL(14,2) COMMENT 'Dinero en la cuenta' NOT NULL,

     PRIMARY KEY (cue_id),
#      PRIMARY KEY (cue_numero, cue_clabe),
     INDEX idx_numero(cue_numero),
     INDEX idx_clabe(cue_clabe),

     UNIQUE uni_numero(cue_numero),
     UNIQUE uni_clabe(cue_clabe),

     CONSTRAINT fk_cuenta_cliente
        FOREIGN KEY (cue_cli_id)
            REFERENCES cliente(cli_id)
                ON UPDATE CASCADE
                ON DELETE RESTRICT
);

# una cuenta de banco puede tener varias tarjetas, es decir, tarjeta referencia a cuenta n veces

CREATE TABLE IF NOT EXISTS tarjeta(
#       tar_cue_numero CHAR(10) COMMENT '# de la cuenta del cliente',
#       tar_cue_clabe CHAR(18) COMMENT 'clabe de la cuenta',
      tar_cue_id INT COMMENT 'id de la cuenta del cliente',
      tar_numero CHAR(16) COMMENT 'Numero de tarjeta' NOT NULL ,
      tar_fecha_expiracion DATE NOT NULL ,
      tar_cvv VARCHAR(4) COMMENT 'Card Verification Value, 3 o 4 caracteres' , # puede ser null, algunas tienen cvv dinamico
      tar_estado ENUM('Activa','Apagada','Vencida','Bloqueada','Robada','Otro'),

      PRIMARY KEY (tar_cue_id, tar_numero), # combinada, de la cuenta y numero de tarjeta

      UNIQUE uni_numero(tar_numero),

#       PRIMARY KEY (tar_cue_numero, tar_cue_clabe, tar_numero), # combinada, de la cuenta y numero de tarjeta

#       CONSTRAINT fk_tar_cue
#           FOREIGN KEY (tar_cue_numero, tar_cue_clabe)
#               REFERENCES cuenta(cue_numero, cue_clabe)
#                   ON UPDATE CASCADE
#                   ON DELETE RESTRICT
      CONSTRAINT fk_tar_cue
          FOREIGN KEY (tar_cue_id)
              REFERENCES cuenta(cue_id)
              ON UPDATE CASCADE
              ON DELETE RESTRICT
);


CREATE TABLE IF NOT EXISTS movimiento(
     mov_id INT AUTO_INCREMENT NOT NULL ,
     mov_cue_id INT COMMENT 'id de la cuenta que hace el movimiento (from)',
     mov_tipo ENUM('Depósito','Retiro','Transferencia','Otro') NOT NULL ,
     mov_monto DECIMAL(14,2)
         CONSTRAINT chk_monto CHECK( mov_monto > 0 ) NOT NULL ,
     mov_fecha_hora DATETIME NOT NULL ,
     mov_concepto VARCHAR(50) COMMENT 'Concepto del movimiento (Opcional)' DEFAULT 'Movimiento de cuenta',

    PRIMARY KEY (mov_id),

    CONSTRAINT fk_mov_cue
        FOREIGN KEY (mov_cue_id)
            REFERENCES cuenta(cue_id)
            ON UPDATE CASCADE
            ON DELETE RESTRICT
);

# la PK no puede tener valores nulos
# Transeferencia de una cuenta A a una cuenta B
# La referencia en una transferencia bancaria es un código numérico o alfanumérico único (generalmente de hasta 7 o 30 dígitos) que
# identifica una transacción específica. Sirve para que el receptor concilie el pago, rastree la operación y asegure que el dinero se asocie a
# la factura o motivo correcto
CREATE TABLE IF NOT EXISTS transferencia(
    tra_id INT AUTO_INCREMENT NOT NULL ,
    tra_referencia VARCHAR(30) COMMENT 'Referencia (única) para identificar la transferencia' NOT NULL ,
    tra_mov_id INT COMMENT 'id del movimiento',
    tra_cue_destino INT COMMENT 'id de la cuenta de destino',
#     tra_monto DECIMAL(12,2) COMMENT '$' NOT NULL ,
    tra_fecha_hora DATETIME COMMENT 'fecha y hora del mov.' NOT NULL ,
#     tra_concepto VARCHAR(50) COMMENT 'motivo de la transferencia' DEFAULT 'Transferencia de cuenta' ,
    tra_medio ENUM('Ventanilla', 'App', 'Web','Otro') NOT NULL ,
    tra_estado ENUM('En proceso','Completada','Rechazada','Otro'),

    PRIMARY KEY (tra_id),
#     PRIMARY KEY (tra_referencia),
    INDEX idx_estado(tra_estado),
    INDEX idx_fecha(tra_fecha_hora),

    CONSTRAINT fk_tra_mov
        FOREIGN KEY (tra_mov_id)
            REFERENCES movimiento(mov_id),

    CONSTRAINT fk_tra_cue_dest
        FOREIGN KEY (tra_cue_destino)
            REFERENCES cuenta(cue_id)
);


USE banco;

-- ==============================================================================
-- 1. INSERTAR SUCURSALES
-- Se incluyen sucursales con las palabras 'Centro', 'Norte' y 'Sur' en su dirección o nombre para las consultas 1 y 8.
-- ==============================================================================
INSERT INTO sucursal (suc_nombre, suc_direccion, suc_telefono) VALUES
('Sucursal Centro Histórico', 'Av. Benito Juárez 100, Col. Centro', '5510001001'),
('Sucursal Plaza Norte', 'Calzada Vallejo 200, Norte', '5510001002'),
('Sucursal Galerías Sur', 'Periférico Sur 300, Jardines', '5510001003'),
('Sucursal Torre Centro', 'Paseo de la Reforma 400, Centro', '5510001004'),
('Sucursal Valle', 'Av. Universidad 500, Del Valle', '5510001005');

-- ==============================================================================
-- 2. INSERTAR CLIENTES
-- C1-C5: Nacidos antes de 1980 (Q2), con correo gmail (Q5), RFC válido.
-- C6-C10: Sin RFC registrado (Q7), nacidos en 1990.
-- C11-C15: Nacidos en 1985.
-- C16-C20: Clientes adicionales para flujos de destino.
-- ==============================================================================
INSERT INTO cliente (cli_suc_id, cli_nombre, cli_ap_pat, cli_ap_mat, cli_fecha_nac, cli_direccion, cli_telefono, cli_correo, cli_rfc) VALUES
-- Clientes 1 al 5 (Para Q2 y Q5)
(1, 'Carlos', 'Gómez', 'Pérez', '1975-04-12', 'Calle Luna 12', '5520002001', 'carlos.gomez@gmail.com', 'GOPC750412HDF'),
(1, 'María', 'López', 'Cruz', '1976-08-22', 'Calle Sol 34', '5520002002', 'maria.lopez@gmail.com', 'LOCM760822MDF'),
(1, 'Juan', 'Martínez', 'Ruiz', '1978-11-05', 'Calle Estrella 56', '5520002003', 'juan.martinez@gmail.com', 'MARJ781105HDF'),
(1, 'Ana', 'Hernández', 'Díaz', '1972-02-14', 'Calle Cometa 78', '5520002004', 'ana.hernandez@gmail.com', 'HEDA720214MDF'),
(1, 'Luis', 'García', 'Vega', '1979-09-30', 'Calle Meteoro 90', '5520002005', 'luis.garcia@gmail.com', 'GAVL790930HDF'),

-- Clientes 6 al 10 (Para Q7: Sin RFC)
(2, 'Sofía', 'Ramírez', 'Soto', '1990-05-15', 'Av. Norte 11', '5520002006', 'sofia.r@hotmail.com', NULL),
(2, 'Diego', 'Flores', 'Luna', '1992-07-20', 'Av. Norte 22', '5520002007', 'diego.f@hotmail.com', NULL),
(2, 'Laura', 'Torres', 'Mora', '1995-10-10', 'Av. Norte 33', '5520002008', 'laura.t@hotmail.com', NULL),
(2, 'Pedro', 'Vargas', 'Ríos', '1993-01-25', 'Av. Norte 44', '5520002009', 'pedro.v@hotmail.com', NULL),
(2, 'Elena', 'Castro', 'Neri', '1991-12-05', 'Av. Norte 55', '5520002010', 'elena.c@hotmail.com', NULL),

-- Clientes 11 al 15 (Para Q6: Cuentas antiguas y Q10: Origen transferencias)
(3, 'Miguel', 'Rojas', 'Silva', '1985-03-10', 'Blvd Sur 101', '5520002011', 'miguel.r@yahoo.com', 'ROSM850310HDF'),
(3, 'Lucía', 'Ortiz', 'Paz', '1986-06-18', 'Blvd Sur 202', '5520002012', 'lucia.o@yahoo.com', 'ORPL860618MDF'),
(3, 'Jorge', 'Morales', 'Gil', '1984-09-22', 'Blvd Sur 303', '5520002013', 'jorge.m@yahoo.com', 'MOGJ840922HDF'),
(3, 'Carmen', 'Herrera', 'Cano', '1987-11-30', 'Blvd Sur 404', '5520002014', 'carmen.h@yahoo.com', 'HECC871130MDF'),
(3, 'Raúl', 'Mendoza', 'Lara', '1983-01-12', 'Blvd Sur 505', '5520002015', 'raul.m@yahoo.com', 'MELR830112HDF'),

-- Clientes 16 al 20 (Para Q1 y Q10: Destino transferencias)
(4, 'Patricia', 'Aguilar', 'Rayo', '1988-04-20', 'Plaza Centro 1', '5520002016', 'patricia.a@outlook.com', 'AGRP880420MDF'),
(4, 'Roberto', 'Molina', 'Peña', '1989-08-15', 'Plaza Centro 2', '5520002017', 'roberto.m@outlook.com', 'MOPR890815HDF'),
(4, 'Daniela', 'Suárez', 'Cruz', '1990-12-01', 'Plaza Centro 3', '5520002018', 'daniela.s@outlook.com', 'SUCD901201MDF'),
(4, 'Fernando', 'Blanco', 'Ríos', '1982-05-14', 'Plaza Centro 4', '5520002019', 'fernando.b@outlook.com', 'BLRF820514HDF'),
(4, 'Isabel', 'Navarro', 'Soto', '1985-02-28', 'Plaza Centro 5', '5520002020', 'isabel.n@outlook.com', 'NASI850228MDF');

-- ==============================================================================
-- 3. INSERTAR CUENTAS
-- A1-A5: Abiertas en 2023, sucursal 'Centro', saldo > 50000 (Q1), Empresariales (Q2).
-- A6-A10: Saldo < 1000 (Q3), asociadas a sucursal 'Norte' (Q8).
-- A11-A15: Abiertas hace más de 5 años (< 2021) (Q6), Personales, origen Q10.
-- A16-A20: Abiertas en 2023, sucursal 'Centro', saldo > 50000 (Q1), Personales, dest Q10.
-- ==============================================================================
INSERT INTO cuenta (cue_cli_id, cue_numero, cue_clabe, cue_fecha_apertura, cue_tipo, cue_saldo) VALUES
-- Cuentas 1 al 5 (Empresariales para Q1 y Q2)
(1, '1000000001', '012345678901234561', '2023-05-15', 'empresarial', 65000.00),
(2, '1000000002', '012345678901234562', '2023-06-20', 'empresarial', 72000.50),
(3, '1000000003', '012345678901234563', '2023-07-10', 'empresarial', 80000.00),
(4, '1000000004', '012345678901234564', '2023-08-05', 'empresarial', 55000.75),
(5, '1000000005', '012345678901234565', '2023-09-12', 'empresarial', 90000.00),

-- Cuentas 6 al 10 (Personales de bajo saldo para Q3)
(6, '1000000006', '012345678901234566', '2024-02-10', 'Personal', 450.00),
(7, '1000000007', '012345678901234567', '2024-03-15', 'Personal', 120.50),
(8, '1000000008', '012345678901234568', '2024-04-20', 'Personal', 850.00),
(9, '1000000009', '012345678901234569', '2024-05-25', 'Personal', 30.00),
(10, '1000000010', '012345678901234570', '2024-06-30', 'Personal', 990.99),

-- Cuentas 11 al 15 (Personales antiguas para Q6 y origen transferencias)
(11, '1000000011', '012345678901234571', '2019-01-15', 'Personal', 150000.00),
(12, '1000000012', '012345678901234572', '2019-03-20', 'Personal', 200000.00),
(13, '1000000013', '012345678901234573', '2019-07-10', 'Personal', 180000.00),
(14, '1000000014', '012345678901234574', '2020-02-25', 'Personal', 120000.00),
(15, '1000000015', '012345678901234575', '2020-11-30', 'Personal', 300000.00),

-- Cuentas 16 al 20 (Personales recientes para Q1 y destino transferencias)
(16, '1000000016', '012345678901234576', '2023-01-10', 'Personal', 60000.00),
(17, '1000000017', '012345678901234577', '2023-04-22', 'Personal', 58000.00),
(18, '1000000018', '012345678901234578', '2023-07-05', 'Personal', 71000.00),
(19, '1000000019', '012345678901234579', '2023-10-18', 'Personal', 63000.00),
(20, '1000000020', '012345678901234580', '2023-12-01', 'Personal', 82000.00);

-- ==============================================================================
-- 4. INSERTAR TARJETAS
-- T1-T5: Vencen en 6 meses (Q3: sept-2026), estado 'Bloqueada', ligadas a clientes sin RFC (Q7).
-- Resto: Tarjetas vigentes normales.
-- ==============================================================================
INSERT INTO tarjeta (tar_cue_id, tar_numero, tar_fecha_expiracion, tar_cvv, tar_estado) VALUES
-- Tarjetas 1 al 5 (Para Q3 y Q7) - Expiran en sep 2026, estado Bloqueada
(6, '4152310000000001', '2026-09-01', '123', 'Bloqueada'),
(7, '4152310000000002', '2026-09-01', '456', 'Bloqueada'),
(8, '4152310000000003', '2026-10-01', '789', 'Bloqueada'),
(9, '4152310000000004', '2026-10-01', '321', 'Bloqueada'),
(10,'4152310000000005', '2026-11-01', '654', 'Bloqueada'),

-- Tarjetas 6 al 10 (Activas normales)
(1, '4152310000000006', '2028-12-01', '111', 'Activa'),
(2, '4152310000000007', '2028-12-01', '222', 'Activa'),
(3, '4152310000000008', '2028-12-01', '333', 'Activa'),
(4, '4152310000000009', '2028-12-01', '444', 'Activa'),
(5, '4152310000000010', '2028-12-01', '555', 'Activa');

-- ==============================================================================
-- 5. INSERTAR MOVIMIENTOS
-- M1-M5: 'Retiro', fin de semana (Sábado 2026-05-16), monto > 5000, correo gmail (Q5).
-- M6-M10: 'Transferencia', concepto NOT NULL, monto > 20000 para cumplir Q4 (>10000) y Q10 (>20000).
-- M11-M15: Mes 'January', concepto NULL (Q9).
-- ==============================================================================
INSERT INTO movimiento (mov_cue_id, mov_tipo, mov_monto, mov_fecha_hora, mov_concepto) VALUES
-- Movimientos 1 al 5 (Para Q5: Retiros en fin de semana, monto > 5000, Clientes 1-5 tienen gmail)
(1, 'Retiro', 6000.00, '2026-05-16 10:30:00', 'Retiro Cajero ATM'),
(2, 'Retiro', 7500.00, '2026-05-16 11:45:00', 'Retiro Ventanilla'),
(3, 'Retiro', 5500.00, '2026-05-17 09:15:00', 'Retiro Cajero ATM'), -- 17 es Domingo
(4, 'Retiro', 8000.00, '2026-05-17 14:20:00', 'Retiro Cajero ATM'),
(5, 'Retiro', 6200.00, '2026-05-16 16:50:00', 'Retiro Ventanilla'),

-- Movimientos 6 al 10 (Para Q4 y Q10: Transferencias mayores a 20000 entre cuentas personales)
(11, 'Transferencia', 25000.00, '2026-04-10 12:00:00', 'Pago de Renta'),
(12, 'Transferencia', 30000.00, '2026-04-11 13:00:00', 'Pago Servicios'),
(13, 'Transferencia', 22000.00, '2026-04-12 14:00:00', 'Honorarios'),
(14, 'Transferencia', 45000.00, '2026-04-13 15:00:00', 'Compra Vehiculo'),
(15, 'Transferencia', 28000.00, '2026-04-14 16:00:00', 'Abono Deuda'),

-- Movimientos 11 al 15 (Para Q9: Movimientos en Enero ('January') sin concepto/NULL)
(16, 'Depósito', 1500.00, '2026-01-15 09:00:00', NULL),
(17, 'Retiro', 200.00, '2026-01-18 10:30:00', NULL),
(18, 'Transferencia', 3500.00, '2026-01-22 11:45:00', NULL),
(19, 'Depósito', 4000.00, '2026-01-25 12:15:00', NULL),
(20, 'Retiro', 100.00, '2026-01-28 14:00:00', NULL);

-- ==============================================================================
-- 6. INSERTAR TRANSFERENCIAS
-- TR1-TR5: Completadas, por 'App', ligadas a los movimientos M6-M10 (Q4 y Q10).
-- TR6-TR10: Completadas, ligadas a M11-M15.
-- ==============================================================================
INSERT INTO transferencia (tra_referencia, tra_mov_id, tra_cue_destino, tra_fecha_hora, tra_medio, tra_estado) VALUES
-- Transferencias 1 al 5 (Cumplen Q4: App, Completada y Q10: Cuentas Personales origen/destino)
-- M6-M10 son de las cuentas 11-15 (Personales). Destino cuentas 16-20 (Personales).
('REF20260410001', 6, 16, '2026-04-10 12:00:00', 'App', 'Completada'),
('REF20260411002', 7, 17, '2026-04-11 13:00:00', 'App', 'Completada'),
('REF20260412003', 8, 18, '2026-04-12 14:00:00', 'App', 'Completada'),
('REF20260413004', 9, 19, '2026-04-13 15:00:00', 'App', 'Completada'),
('REF20260414005', 10, 20, '2026-04-14 16:00:00', 'App', 'Completada'),

-- Transferencias 6 al 7 (Solo para rellenar la tabla con los movimientos de enero que fueron transferencias)
-- M13 pertenece a cuenta 18. Destino cuenta 6.
('REF20260122006', 13, 6, '2026-01-22 11:45:00', 'Web', 'Completada');