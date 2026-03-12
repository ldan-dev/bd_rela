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

