-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 12/03/2026
-- DESCRIPCIÓN: bd de una tienda 

CREATE DATABASE IF NOT EXISTS tienda;
USE tienda;

CREATE TABLE IF NOT EXISTS cliente(
    cli_id INT AUTO_INCREMENT NOT NULL ,
    cli_nombre VARCHAR(40) COMMENT 'Nombre completo' NOT NULL ,
    cli_correo VARCHAR(30) NOT NULL ,
    cli_telefono CHAR(10) COMMENT 'Numero de telefono con 10 digitos' NOT NULL ,
    cli_direccion VARCHAR(80) NOT NULL ,
    cli_fecha_registro DATE NOT NULL ,

    PRIMARY KEY (cli_id),

    INDEX idx_nombre(cli_nombre),
    INDEX idx_correo(cli_correo),

    UNIQUE uni_nombre(cli_nombre),
    UNIQUE uni_correo(cli_correo),
    UNIQUE uni_telefono(cli_telefono)
);

# categoria de los products
CREATE TABLE IF NOT EXISTS categoria(
    cat_id INT AUTO_INCREMENT NOT NULL ,
    cat_nombre VARCHAR(30) NOT NULL ,
    cat_descripcion TINYTEXT NOT NULL ,

    PRIMARY KEY (cat_id),
    INDEX idx_nombre(cat_nombre),
    UNIQUE uni_nombre(cat_nombre)

);

CREATE TABLE IF NOT EXISTS producto(
   prod_id INT AUTO_INCREMENT NOT NULL ,
   prod_nombre VARCHAR(70) NOT NULL ,
   prod_descripcion TINYTEXT NOT NULL ,
   prod_precio DECIMAL(10,2) COMMENT 'Precio en MXN'
               CONSTRAINT chk_precio CHECK ( prod_precio > 0 ) NOT NULL ,
   prod_stock INT UNSIGNED COMMENT 'Cantidad de productos disponibles' NOT NULL ,
   prod_cat_id INT NOT NULL ,

   PRIMARY KEY (prod_id),
   INDEX idx_nombre(prod_nombre),

    CONSTRAINT fk_prod_cat
       FOREIGN KEY (prod_cat_id)
           REFERENCES categoria(cat_id)
);


CREATE TABLE IF NOT EXISTS pedido(
    ped_id INT AUTO_INCREMENT NOT NULL ,
    ped_cli_id INT NOT NULL ,
    ped_fecha_hora DATETIME NOT NULL ,
    ped_total DECIMAL(10, 2) COMMENT 'Total a pagar' DEFAULT 0.1 ,

    PRIMARY KEY (ped_id),

    CONSTRAINT fk_ped_cli
        FOREIGN KEY (ped_cli_id)
            REFERENCES cliente(cli_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

# relacion entre el pedido y los productos, es como m:n
CREATE TABLE IF NOT EXISTS detalle_pedido(
    det_ped_id INT COMMENT 'id del pedido' NOT NULL ,
    det_prod_id INT COMMENT 'id del producto a comprar' NOT NULL ,
    det_cantidad INT UNSIGNED COMMENT 'cantidad de un producto en el pedido'
                CONSTRAINT chk_ped_cant CHECK ( det_cantidad > 0 ) NOT NULL ,
    det_subtotal DECIMAL(10, 2) COMMENT 'subtotal  de un producto en un pedido',

    PRIMARY KEY (det_ped_id, det_prod_id),

    CONSTRAINT fk_det_ped
         FOREIGN KEY (det_ped_id)
             REFERENCES pedido(ped_id)
             ON UPDATE CASCADE
             ON DELETE CASCADE, # si elimino un pedido, eliminarlo  del detalle

    CONSTRAINT fk_det_prod
        FOREIGN KEY (det_prod_id)
            REFERENCES producto(prod_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS pago(
    pag_id INT AUTO_INCREMENT NOT NULL ,
    pag_ped_id INT COMMENT 'id del pedido ' NOT NULL,
    pag_fecha_hora DATETIME NOT NULL ,
    pag_monto DECIMAL(10, 2) COMMENT 'Pago en MXN'
        CONSTRAINT chk_pag_monto CHECK ( pag_monto > 0 ) NOT NULL ,
    pag_metodo ENUM('Efectivo', 'Transferencia','Tarjeta', 'Otro') DEFAULT 'Efectivo',

    PRIMARY KEY (pag_id),

    CONSTRAINT fk_pag_ped # pago-pedido
        FOREIGN KEY (pag_ped_id)
            REFERENCES pedido(ped_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

