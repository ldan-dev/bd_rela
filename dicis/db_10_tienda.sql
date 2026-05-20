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

USE tienda;

-- ==============================================================================
-- 1. INSERTAR CATEGORÍAS
-- Incluye la categoría 'Salud' (Q9) y evita 'Ratón' para algunas (Q2).
-- ==============================================================================
INSERT INTO categoria (cat_nombre, cat_descripcion) VALUES
('Electrónica', 'Dispositivos de tecnología, gadgets y accesorios electrónicos'),
('Muebles', 'Muebles para interiores, exteriores y oficina'),
('Ratón', 'Mouse y apuntadores para computadora'), -- Categoría a excluir en Q2
('Salud', 'Productos médicos, equipo de diagnóstico y cuidado personal'),
('Computación', 'Componentes, periféricos y accesorios de PC');

-- ==============================================================================
-- 2. INSERTAR CLIENTES
-- C1-C5: Registrados antes del 2024 (Q3, Q11), nombre largo > 15 chars (Q8),
-- correo outlook (Q7), teléfono iniciando en 442 (Q6).
-- ==============================================================================
INSERT INTO cliente (cli_nombre, cli_correo, cli_telefono, cli_direccion, cli_fecha_registro) VALUES
('Alejandro González Pérez', 'alejandro@outlook.com', '4421111111', 'Calle Luna 1', '2023-01-10'),
('Beatriz Hernández Ruiz', 'beatriz@outlook.com', '4422222222', 'Calle Sol 2', '2023-02-15'),
('Carlos Rodríguez Soto', 'carlos@outlook.com', '4423333333', 'Av. Estrella 3', '2023-03-20'),
('Daniela Fernández Luna', 'daniela@outlook.com', '4424444444', 'Blvd. Cometa 4', '2023-04-25'),
('Esteban Martínez Rico', 'esteban@outlook.com', '4425555555', 'Priv. Meteoro 5', '2023-05-30');

-- ==============================================================================
-- 3. INSERTAR PRODUCTOS
-- P1-P5: Precio > 2000 (Q1, Q12), Stock < 50 (Q2).
-- P6-P10: Precio entre 100 y 1000, incluyen palabra "dañado" (Q4), stock < 10 (Q10).
-- P11-P15: Pertenecen a la categoría 'Salud' (Q9).
-- ==============================================================================
INSERT INTO producto (prod_nombre, prod_descripcion, prod_precio, prod_stock, prod_cat_id) VALUES
-- Para Q1, Q2 y Q12
('Laptop Gamer X1', 'Excelente rendimiento para juegos', 25000.00, 40, 1),
('Smartphone Pro Y2', 'Cámara de alta resolución 4K', 15000.00, 20, 1),
('Tablet Ultra Z3', 'Pantalla nítida para diseño', 8000.00, 30, 1),
('Monitor 4K Ultrawide', 'Monitor para productividad', 5000.00, 15, 1),
('Smart TV 65 Pulgadas', 'Sistema operativo webOS', 12000.00, 10, 1),

-- Para Q4 y Q10
('Teclado Mecánico', 'Empaque dañado por agua', 800.00, 5, 5),
('Audífonos Bluetooth', 'Cable dañado en caja exterior', 500.00, 8, 1),
('Funda Protectora', 'Cierre de protección dañado', 150.00, 3, 1),
('Cargador Rápido', 'Pin ligeramente dañado', 300.00, 4, 1),
('Memoria USB 64GB', 'Blister sellado pero dañado', 250.00, 2, 5),

-- Para Q9
('Termómetro Digital', 'Alta precisión y lectura rápida', 350.00, 100, 4),
('Baumanómetro de Brazo', 'Monitor automático', 800.00, 50, 4),
('Masajeador Cervical', 'Relajante muscular térmico', 1200.00, 30, 4),
('Vaporizador Ultrasónico', 'Portátil para terapias', 600.00, 40, 4),
('Oxímetro de Pulso', 'Pantalla LED bicolor', 200.00, 60, 4);

-- ==============================================================================
-- 4. INSERTAR PEDIDOS
-- O1-O5: Mayo 2026 (mes actual), en Lunes (18-Mayo-2026), en la noche 22:00-23:59 (Q11, Q5, Q12, Q3).
-- O6-O10: Última semana del año 2025 (Q6).
-- O11-O15: En 2026, totales variados.
-- O16-O20: En Miércoles (20-Mayo-2026) (Q9).
-- ==============================================================================
INSERT INTO pedido (ped_cli_id, ped_fecha_hora, ped_total) VALUES
-- Pedidos Nocturnos en Lunes de Mayo 2026 (Para Q5, Q11, Q12)
(1, '2026-05-18 22:30:00', 25000.00),
(2, '2026-05-18 22:45:00', 15000.00),
(3, '2026-05-18 23:10:00', 8000.00),
(4, '2026-05-18 23:25:00', 5000.00),
(5, '2026-05-18 23:50:00', 12000.00),

-- Pedidos Última Semana del Año 2025 (Para Q6) - Semana 52
(1, '2025-12-29 10:00:00', 1600.00),
(2, '2025-12-29 11:00:00', 1000.00),
(3, '2025-12-30 12:00:00', 300.00),
(4, '2025-12-30 13:00:00', 600.00),
(5, '2025-12-31 14:00:00', 500.00),

-- Pedidos en 2026 (Para Detalles con cantidad > 10, Q4, Q7, Q10)
(1, '2026-03-10 12:00:00', 9600.00),
(2, '2026-03-10 12:15:00', 6000.00),
(3, '2026-03-10 12:30:00', 1800.00),
(4, '2026-03-10 12:45:00', 3600.00),
(5, '2026-03-10 13:00:00', 3000.00),

-- Pedidos Miércoles Mayo 2026 (Para Q9)
(1, '2026-05-20 14:00:00', 700.00),
(2, '2026-05-20 15:00:00', 1600.00),
(3, '2026-05-20 16:00:00', 2400.00),
(4, '2026-05-20 17:00:00', 1200.00),
(5, '2026-05-20 18:00:00', 400.00);

-- ==============================================================================
-- 5. INSERTAR DETALLES DE PEDIDO
-- Cantidades > 10 (Q4), Cantidades > 5 (Q7, Q10).
-- ==============================================================================
INSERT INTO detalle_pedido (det_ped_id, det_prod_id, det_cantidad, det_subtotal) VALUES
-- Compras nocturnas (Q12), 1 pieza
(1, 1, 1, 25000.00),
(2, 2, 1, 15000.00),
(3, 3, 1, 8000.00),
(4, 4, 1, 5000.00),
(5, 5, 1, 12000.00),

-- Compras fin de año (Q6), 2 piezas de productos dañados (P6-P10)
(6, 6, 2, 1600.00),
(7, 7, 2, 1000.00),
(8, 8, 2, 300.00),
(9, 9, 2, 600.00),
(10, 10, 2, 500.00),

-- Compras masivas > 10 unidades (Para Q4, Q7, Q10)
(11, 6, 12, 9600.00),
(12, 7, 12, 6000.00),
(13, 8, 12, 1800.00),
(14, 9, 12, 3600.00),
(15, 10, 12, 3000.00),

-- Compras categoría Salud en Miércoles (Para Q9)
(16, 11, 2, 700.00),
(17, 12, 2, 1600.00),
(18, 13, 2, 2400.00),
(19, 14, 2, 1200.00),
(20, 15, 2, 400.00);

-- ==============================================================================
-- 6. INSERTAR PAGOS
-- Pag1-Pag5: Transferencia, monto exacto al pedido, en Lunes (Q5).
-- Pag6-Pag10: Tarjeta (Q8).
-- ==============================================================================
INSERT INTO pago (pag_ped_id, pag_fecha_hora, pag_monto, pag_metodo) VALUES
-- Pagos por Transferencia (Lunes, monto exacto, Q5)
(1, '2026-05-18 22:35:00', 25000.00, 'Transferencia'),
(2, '2026-05-18 22:50:00', 15000.00, 'Transferencia'),
(3, '2026-05-18 23:15:00', 8000.00, 'Transferencia'),
(4, '2026-05-18 23:30:00', 5000.00, 'Transferencia'),
(5, '2026-05-18 23:55:00', 12000.00, 'Transferencia'),

-- Pagos con Tarjeta (Q8)
(6, '2025-12-29 10:05:00', 1600.00, 'Tarjeta'),
(7, '2025-12-29 11:05:00', 1000.00, 'Tarjeta'),
(8, '2025-12-30 12:05:00', 300.00, 'Tarjeta'),
(9, '2025-12-30 13:05:00', 600.00, 'Tarjeta'),
(10, '2025-12-31 14:05:00', 500.00, 'Tarjeta'),

-- Resto de pagos para no dejar los demás pedidos huerfanos (Efectivo por defecto)
(11, '2026-03-10 12:05:00', 9600.00, 'Efectivo'),
(12, '2026-03-10 12:20:00', 6000.00, 'Efectivo'),
(13, '2026-03-10 12:35:00', 1800.00, 'Efectivo'),
(14, '2026-03-10 12:50:00', 3600.00, 'Efectivo'),
(15, '2026-03-10 13:05:00', 3000.00, 'Efectivo'),
(16, '2026-05-20 14:05:00', 700.00, 'Tarjeta'),
(17, '2026-05-20 15:05:00', 1600.00, 'Transferencia'),
(18, '2026-05-20 16:05:00', 2400.00, 'Tarjeta'),
(19, '2026-05-20 17:05:00', 1200.00, 'Transferencia'),
(20, '2026-05-20 18:05:00', 400.00, 'Efectivo');


#####

INSERT INTO categoria (cat_nombre, cat_descripcion)
	VALUES
		('Laptops', 'Equipos portátiles para oficina, hogar y alto rendimiento (gaming).'),
		('Componentes', 'Hardware interno como procesadores, tarjetas madre y memorias RAM.'),
		('Almacenamiento', 'Unidades de estado sólido (SSD), discos mecánicos (HDD) y memorias USB.'),
		('Periféricos', 'Dispositivos de interacción: teclados, ratones y cámaras web.'),
		('Monitores', 'Pantallas de alta resolución, monitores curvos y de diseño profesional.'),
		('Redes', 'Equipos de conectividad como routers, switches y puntos de acceso.'),
		('Software', 'Sistemas operativos, suites de productividad y licencias de seguridad.'),
		('Impresoras', 'Equipos de inyección de tinta, láser y sistemas multifuncionales.'),
		('Energía', 'Sistemas de respaldo (UPS), reguladores de voltaje y fuentes de poder.'),
		('Accesorios', 'Cables, adaptadores, soportes y fundas para equipo de cómputo.');

INSERT INTO producto (prod_nombre, prod_descripcion, prod_precio, prod_stock, prod_cat_id)
	VALUES
		-- Cat 1: Laptops
		('Laptop Pro 14', 'Chip M3, 16GB RAM, 512GB SSD', 34999.00, 50, 1),
		('Gaming Titan X', 'RTX 4080, i9-14900H, 32GB RAM', 52000.00, 20, 1),
		('UltraBook Air', 'Ligera, 13 pulg, 8GB RAM, 256GB SSD', 18500.00, 100, 1),
		('Workstation Z1', 'Xeon, 64GB RAM, Quadro RTX', 75000.00, 10, 1),
		('Student Lite', 'Celeron, 4GB RAM, 128GB eMMC', 5400.00, 200, 1),
		('Flex 2-in-1', 'Pantalla táctil, Ryzen 7, 16GB', 21000.00, 45, 1),
		('Chromebook Cloud', 'ChromeOS, ideal para educación', 6200.00, 150, 1),
		('Dev Studio 16', 'OLED 4K, i7, 32GB RAM', 41500.00, 15, 1),
		('Business X1', 'Carbon fiber, i5 vPro, 16GB', 29000.00, 30, 1),
		('Rugged Tablet', 'Uso industrial, resistente a caídas', 12000.00, 25, 1),

		-- Cat 2: Componentes
		('Procesador Core i9', '24 núcleos, hasta 6.0 GHz', 11500.00, 40, 2),
		('Tarjeta Madre Z790', 'Socket LGA1700, DDR5, WiFi 6E', 6800.00, 35, 2),
		('Memoria RAM 32GB', 'DDR5 6000MHz (2x16GB) RGB', 3200.00, 120, 2),
		('RTX 4070 Super', '12GB GDDR6X Dual Fan', 14500.00, 25, 2),
		('Enfriamiento Líquido', 'Radiador 360mm con ARGB', 2900.00, 60, 2),
		('Fuente de Poder 850W', '80 Plus Gold, Modular', 2450.00, 80, 2),
		('Gabinete ATX Mesh', 'Flujo de aire optimizado, Vidrio templado', 1800.00, 90, 2),
		('Pasta Térmica Pro', 'Alta conductividad, 4g', 250.00, 500, 2),
		('Tarjeta de Sonido PCI-E', '7.1 Canales, Hi-Res Audio', 1900.00, 15, 2),
		('Ryzen 7 7800X3D', 'L3 Cache optimizado para gaming', 8200.00, 30, 2),

		-- Cat 3: Almacenamiento
		('SSD NVMe 1TB', 'Gen4, lectura 7450 MB/s', 2100.00, 150, 3),
		('Disco Duro 4TB', 'SATA III, 7200 RPM para NAS', 2800.00, 80, 3),
		('SSD Externo 2TB', 'USB 3.2 Gen 2x2, Rugged', 3900.00, 40, 3),
		('MicroSD 256GB', 'V30 para video 4K', 750.00, 300, 3),
		('Pendrive USB 128GB', 'Cifrado de hardware AES-256', 550.00, 250, 3),
		('SSD SATA 500GB', 'Mejora para laptops viejas', 950.00, 180, 3),
		('NVMe Gen5 2TB', 'Extremo, 12,000 MB/s', 5800.00, 20, 3),
		('Caja Externa M.2', 'Aluminio, USB-C 10Gbps', 650.00, 110, 3),
		('HDD Portable 1TB', 'Alimentado por USB 3.0', 1200.00, 140, 3),
		('NAS 2-Bay', 'Servidor de archivos personal', 5500.00, 12, 3),

		-- Cat 4: Periféricos
		('Teclado Mecánico', 'Switches Brown, Retroiluminado', 1850.00, 75, 4),
		('Mouse Ergonómico', 'Sensor 25K DPI, Inalámbrico', 1200.00, 120, 4),
		('Webcam 4K Ultra', 'Autoenfoque y micro estéreo', 3200.00, 50, 4),
		('Headset 7.1', 'Cancelación de ruido activa', 2400.00, 85, 4),
		('Micrófono Condensador', 'USB, para Streaming/Podcast', 2100.00, 40, 4),
		('Mousepad XL', 'Superficie de tela micro-tejida', 450.00, 200, 4),
		('Control Gaming PC', 'Bluetooth, gatillos adaptativos', 1350.00, 95, 4),
		('Bocinas 2.1 Bluetooth', 'Subwoofer de madera, 60W RMS', 2800.00, 30, 4),
		('Adaptador Bluetooth 5.3', 'Nano receptor USB', 350.00, 400, 4),
		('Hub USB-C 7 en 1', 'HDMI 4K, PD 100W, SD', 850.00, 130, 4),

		-- Cat 5: Monitores
		('Monitor 27" QHD', '165Hz, IPS, 1ms GtG', 6800.00, 40, 5),
		('Pantalla 4K 32"', 'DCI-P3 95%, para diseño', 12500.00, 20, 5),
		('Curvo Ultrawide 34"', 'WQHD, 144Hz, HDR400', 11000.00, 15, 5),
		('Monitor 24" FHD', '75Hz, Marco ultra delgado', 2900.00, 110, 5),
		('Monitor Gamer 240Hz', 'Panel TN para eSports', 8500.00, 25, 5),
		('Monitor Portátil 15"', 'USB-C, ideal para viajes', 4200.00, 35, 5),
		('OLED 27" Gaming', 'Negros perfectos, 0.03ms', 19500.00, 10, 5),
		('Monitor Dual Setup', 'Paquete de 2 pantallas 24"', 5500.00, 30, 5),
		('Brazo Hidráulico', 'Soporte para 2 monitores', 1450.00, 60, 5),
		('Monitor Táctil 22"', '10 puntos táctiles, Full HD', 5900.00, 15, 5),

		-- Cat 6: Redes
		('Router WiFi 7', 'Tribanda, hasta 19Gbps', 8900.00, 20, 6),
		('Sistema Mesh (3 pack)', 'Cobertura 500m2, WiFi 6', 6400.00, 45, 6),
		('Switch Gigabit 8ptos', 'Carcasa de metal, Plug & Play', 650.00, 150, 6),
		('Adaptador WiFi USB', 'Antena de alta ganancia', 450.00, 220, 6),
		('Cable Ethernet Cat7', '10 metros, blindado', 320.00, 300, 6),
		('Access Point PoE', 'Montaje en techo, WiFi 6 Pro', 3100.00, 30, 6),
		('Tarjeta de Red 10Gbps', 'Interfaz PCIe x4', 2800.00, 15, 6),
		('Modem VDSL/ADSL', 'Compatible con fibra óptica', 1450.00, 40, 6),
		('Antena Direccional', 'Para enlaces de larga distancia', 1850.00, 12, 6),
		('Inyector PoE+', '30W para cámaras/APs', 550.00, 70, 6),

		-- Cat 7: Software
		('Windows 11 Pro', 'Licencia OEM Digital', 3400.00, 500, 7),
		('Office 365 Personal', 'Suscripción anual, 1 usuario', 1299.00, 1000, 7),
		('Antivirus Premium', '3 dispositivos, 1 año', 850.00, 2000, 7),
		('Adobe Creative Cloud', 'Membresía mensual completa', 1450.00, 5000, 7),
		('Software Contable', 'Licencia perpetua PyME', 4800.00, 100, 7),
		('IDE Enterprise', 'Suscripción anual desarrollo', 9500.00, 50, 7),
		('Video Editor Pro', 'Licencia vitalicia', 2700.00, 300, 7),
		('Backup Recovery', 'Solución empresarial 5 equipos', 3200.00, 150, 7),
		('VPN 2 Años', 'Privacidad total, 5 dispositivos', 1100.00, 5000, 7),
		('Taller de SQL Pro', 'Curso interactivo con licencia', 450.00, 5000, 7),

		-- Cat 8: Impresoras
		('EcoTank Color', 'Tanques de tinta, WiFi', 4800.00, 55, 8),
		('Láser Monocromática', '20ppm, Compacta', 2900.00, 80, 8),
		('Multifuncional Láser', 'Color, Escaneo Dúplex', 9500.00, 20, 8),
		('Impresora 3D Resina', 'Alta precisión, 4K', 7200.00, 15, 8),
		('Plotter 24"', 'Para planos y diseño', 18000.00, 5, 8),
		('Tóner Negro XL', 'Rinde 3000 páginas', 1450.00, 120, 8),
		('Pack Tintas CMYK', 'Originales para EcoTank', 980.00, 250, 8),
		('Etiquetadora Térmica', 'Bluetooth, para envíos', 1650.00, 90, 8),
		('Papel Fotográfico', 'A4, Brillo, 50 hojas', 380.00, 400, 8),
		('Scanner Documental', '50 ppm, Alimentador auto', 7400.00, 18, 8),

		-- Cat 9: Energía
		('No-Break 1500VA', '8 contactos, Pantalla LCD', 3600.00, 40, 9),
		('Regulador de Voltaje', '8 soportes, 2000VA', 1100.00, 100, 9),
		('Barra de Supresión', '10 contactos, 3000 Joules', 750.00, 200, 9),
		('Batería de Reemplazo', 'Para UPS 12V 9Ah', 550.00, 60, 9),
		('Inversor Corriente', '12V a 110V, 500W', 1450.00, 30, 9),
		('Power Bank 20000mAh', 'Carga rápida 65W Laptop', 1250.00, 110, 9),
		('Eliminador Universal', 'Puntas intercambiables', 450.00, 150, 9),
		('Fuente redundante', 'Para servidor rack, 750W', 5200.00, 10, 9),
		('Sensor de Voltaje', 'Monitoreo remoto vía WiFi', 890.00, 45, 9),
		('Cable de Poder Pro', 'Calibre 14 AWG, 3 metros', 280.00, 250, 9),

		-- Cat 10: Accesorios
		('Limpiador de Pantallas', 'Kit con microfibra', 150.00, 400, 10),
		('Aire Comprimido', 'Lata grande 440ml', 180.00, 500, 10),
		('Organizador Cables', 'Tiras de velcro, 50 pzs', 220.00, 300, 10),
		('Soporte Laptop', 'Aluminio ajustable', 650.00, 85, 10),
		('Mochila Antirrobo', 'Para laptop 15.6", USB', 1100.00, 120, 10),
		('Funda Neopreno', 'Protección básica 14"', 280.00, 150, 10),
		('Pasta Soldadora', 'Flux para reparaciones', 140.00, 200, 10),
		('Kit Destornilladores', '64 puntas de precisión', 850.00, 70, 10),
		('Lámpara de Monitor', 'Cuidado ocular, USB', 750.00, 55, 10),
		('Alfombrilla Térmica', 'Para reparación electrónica', 450.00, 40, 10);


INSERT INTO cliente (cli_nombre, cli_direccion, cli_correo, cli_telefono, cli_fecha_registro)
	VALUES
		('Juan Carlos Pérez', 'Av. Reforma 222, Cuauhtémoc, CDMX', 'j.carlos.perez@gmail.com', '5512345678', '2026-01-15'),
		('María Elena García', 'Calle Juárez 450, Col. Centro, Guadalajara, Jal.', 'm.garcia_76@outlook.com', '3398765432', '2026-01-20'),
		('Ricardo Luna Treviño', 'Paseo de los Leones 120, Cumbres, Monterrey, NL', 'ricardo.luna@gmail.com', '8115263748', '2026-02-02'),
		('Ana Sofía Hernández', 'Blvd. Bernardo Quintana 500, Arboledas, Querétaro, Qro.', 'ana.sofia.hdz@outlook.com', '4423158960', '2026-02-10'),
		('Luis Roberto Jiménez', 'Av. Tulum 15, Supermanzana 3, Cancún, QRoo', 'luis.jimenez_ops@gmail.com', '9984561230', '2026-03-01'),
		('Gabriela Torres', 'Calzada de los Arcos 34, Col. Carretas, Querétaro, Qro.', 'gaby.torres.mx@outlook.com', '4429874512', '2026-03-12'),
		('Fernando Espinoza', 'Calle 60 x 57, Col. Centro, Mérida, Yuc.', 'f.espinoza.dev@gmail.com', '9993216547', '2026-03-25'),
		('Patricia Morales', 'Av. de la Paz 1800, Col. Americana, Guadalajara, Jal.', 'paty.morales_m@outlook.com', '3344556677', '2026-04-05'),
		('Alejandro Ruiz', 'Insurgentes Sur 1520, Col. del Valle, CDMX', 'alex.ruiz.99@gmail.com', '5522334455', '2026-04-18'),
		('Mónica Delgado', 'Av. Universidad 102, Col. Lomas del Campestre, León, Gto.', 'monica.delgado.v@outlook.com', '4776543210', '2026-05-01');

INSERT INTO pedido (ped_fecha_hora, ped_total, ped_cli_id)
	VALUES
		-- Cliente 1
		('2026-01-05 10:30:00', 0.0, 1),
		('2026-02-14 15:45:00', 0.0, 1),
		-- Cliente 2
		('2026-01-10 09:15:00', 0.0, 2),
		('2026-02-20 11:20:00', 0.0, 2),
		('2026-03-05 18:00:00', 0.0, 2),
		-- Cliente 3
		('2026-01-12 14:00:00', 0.0, 3),
		('2026-03-22 10:00:00', 0.0, 3),
		-- Cliente 4
		('2026-01-25 16:30:00', 0.0, 4),
		('2026-02-05 12:00:00', 0.0, 4),
		('2026-03-15 09:45:00', 0.0, 4),
		-- Cliente 5
		('2026-02-10 13:20:00', 0.0, 5),
		('2026-03-01 11:10:00', 0.0, 5),
		-- Cliente 6
		('2026-01-18 17:50:00', 0.0, 6),
		('2026-02-28 14:30:00', 0.0, 6),
		('2026-03-30 16:15:00', 0.0, 6),
		-- Cliente 7
		('2026-01-22 08:00:00', 0.0, 7),
		('2026-03-10 19:20:00', 0.0, 7),
		-- Cliente 8
		('2026-02-02 10:45:00', 0.0, 8),
		('2026-03-18 13:00:00', 0.0, 8),
		('2026-03-25 15:30:00', 0.0, 8),
		-- Cliente 9
		('2026-01-30 11:00:00', 0.0, 9),
		('2026-02-15 14:20:00', 0.0, 9),
		-- Cliente 10
		('2026-02-20 09:00:00', 0.0, 10),
		('2026-03-05 12:40:00', 0.0, 10),
		('2026-03-31 23:59:59', 0.0, 10);

SELECT *
FROM categoria;