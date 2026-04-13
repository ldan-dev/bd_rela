-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/12/26
-- DESCRIPCIÓN: Ejercicios para insertar datos

USE agenda;

INSERT INTO contacto (con_nombre, con_telefono, con_direccion, con_correo)
VALUES ('Alejandro Ruiz', '4641234567', 'Calle Morelos 402, Salamanca', 'aruiz@ugto.mx'),
       ('Beatriz Gutiérrez', '4629876543', 'Blvd. Diaz Ordaz 15, Irapuato', 'bgutierrez@gmail.com'),
       ('Carlos Martínez', '4421112233', 'Av. Constituyentes 88, Querétaro', 'cmartinez@outlook.com'),
       ('Diana Salazar', '8182334455', 'Colonia San Jerónimo, Monterrey', 'dsalazar@gmail.com'),
       ('Eduardo Peña', '5556778899', 'Paseo de la Reforma 20, CDMX', 'epena@outlook.com'),
       ('Fernanda Silva', '4642233445', 'Col. Bellavista, Salamanca', 'fsilva@ugto.mx'),
       ('Gerardo Ortiz', '4624455667', 'Fracc. Los Arcos, Irapuato', 'gortiz@gmail.com'),
       ('Hilda Méndez', '4429988776', 'Juriquilla Santa Fe, Querétaro', 'hmendez@outlook.com'),
       ('Iván Torres', '8110203040', 'San Pedro Garza García, Monterrey', 'itorres@gmail.com'),
       ('Jéssica Luna', '5510203040', 'Colonia Roma Norte, CDMX', 'jluna@outlook.com'),
       ('Kevin Castro', '4645566778', 'Zona Centro, Salamanca', 'kcastro@ugto.mx'),
       ('Laura Vidal', '4621122334', 'Villas de Irapuato, Irapuato', 'lvidal@gmail.com'),
       ('Mario Becerra', '4425544332', 'El Campanario, Querétaro', 'mbecerra@outlook.com'),
       ('Natalia Rojas', '8123344556', 'Cumbres 3er Sector, Monterrey', 'nrojas@gmail.com'),
       ('Oscar Paredes', '5566778811', 'Lomas de Chapultepec, CDMX', 'oparedes@outlook.com'),
       ('Paola Meza', '4649900112', 'Col. El Olimpo, Salamanca', 'pmeza@ugto.mx'),
       ('Ricardo Sosa', '4626677889', 'Plaza Cibeles, Irapuato', 'rsosa@gmail.com'),
       ('Sofía Lara', '4423344551', 'Centro Histórico, Querétaro', 'slara@outlook.com'),
       ('Tomás Franco', '8144556677', 'Barrio Antiguo, Monterrey', 'tfranco@gmail.com'),
       ('Úrsula Domínguez', '5522334455', 'Coyoacán Centro, CDMX', 'udominguez@outlook.com'),
       ('Víctor Hugo', '4647788990', 'Av. Faja de Oro, Salamanca', 'vhugo@ugto.mx'),
       ('Wendy Pineda', '4628899001', 'Col. Santa Julia, Irapuato', 'wpineda@gmail.com'),
       ('Ximena Galán', '4420011223', 'Milenio III, Querétaro', 'xgalan@outlook.com'),
       ('Yahir Soto', '8133221100', 'Guadalupe, Monterrey', 'ysoto@gmail.com'),
       ('Zoe Navarro', '5599887766', 'Polanco V Sección, CDMX', 'znavarro@outlook.com'),
       ('Alberto Mendoza', '4640022446', 'Residencial Villa Verde, Salamanca', 'amendoza@ugto.mx'),
       ('Brenda León', '4625566332', 'Col. San Roque, Irapuato', 'bleon@gmail.com'),
       ('César Duarte', '4427788441', 'Corregidora, Querétaro', 'cduarte@outlook.com'),
       ('Daniela Flores', '8199008877', 'Apodaca Centro, Monterrey', 'dflores@gmail.com'),
       ('Esteban Carrillo', '5533445566', 'Condesa, CDMX', 'ecarrillo@outlook.com'),
       ('Fabiola Ríos', '4646677554', 'Col. Las Reinas, Salamanca', 'frios@ugto.mx'),
       ('Gabriel Nava', '4624433221', 'Col. Independencia, Irapuato', 'gnava@gmail.com'),
       ('Humberto Valadez', '4421133557', 'Zibatá, Querétaro', 'hvaladez@outlook.com'),
       ('Irene Robles', '8155443322', 'Santa Catarina, Monterrey', 'irobles@gmail.com'),
       ('Jorge Gallegos', '5588779900', 'Tlatelolco, CDMX', 'jgallegos@outlook.com'),
       ('Karla Orozco', '4648899112', 'Fracc. Soto Innes, Salamanca', 'korozco@ugto.mx'),
       ('Luis Miranda', '4620011447', 'Col. La Pradera, Irapuato', 'lmiranda@gmail.com'),
       ('Mónica Tello', '4426655443', 'Alamos 2da Sección, Querétaro', 'mtello@outlook.com'),
       ('Néstor Islas', '8122114455', 'San Nicolás de los Garza, Monterrey', 'nislas@gmail.com'),
       ('Olga Benítez', '5544556677', 'Narvarte Poniente, CDMX', 'obenitez@outlook.com'),
       ('Pablo Herrera', '4643322115', 'Col. San Pedro, Salamanca', 'pherrera@ugto.mx'),
       ('Quentin Durán', '4627788992', 'Col. Los Presidentes, Irapuato', 'qduran@gmail.com'),
       ('Rosa Esquivel', '4422244668', 'Jurica, Querétaro', 'resquivel@outlook.com'),
       ('Saúl Jiménez', '8111223345', 'Tec de Monterrey, Monterrey', 'sjimenez@gmail.com'),
       ('Teresa Valdés', '5511335577', 'Santa Fe, CDMX', 'tvaldes@outlook.com'),
       ('Uriel Cruz', '4641113335', 'Villas del Valle, Salamanca', 'ucruz@ugto.mx'),
       ('Vanessa Mora', '4623335557', 'Barrio de la Calzada, Irapuato', 'vmora@gmail.com'),
       ('Walter Blanco', '4425557779', 'Tejeda, Querétaro', 'wblanco@outlook.com'),
       ('Xavier López', '8166688800', 'General Escobedo, Monterrey', 'xlopez@gmail.com'),
       ('Yolanda Arce', '5577799911', 'Del Valle Centro, CDMX', 'yarce@outlook.com');


INSERT INTO cita (cit_lugar, cit_fecha, cit_hora, cit_con_id)
VALUES -- Contactos de Salamanca (LADA 464)
       ('Plaza Galerías, Salamanca', '2026-03-20', '10:00:00', 1),
       ('Zona Centro, Salamanca', '2026-04-05', '12:30:00', 1),
       ('Plaza Vía Alta, Salamanca', '2026-03-22', '11:15:00', 6),
       ('Parque Industrial, Salamanca', '2026-05-10', '16:00:00', 11),
       ('Plaza Galerías, Salamanca', '2026-05-12', '18:45:00', 16),
       ('Restaurante El Jardín, Salamanca', '2026-04-18', '14:00:00', 21),
       ('Plaza Vía Alta, Salamanca', '2026-03-15', '10:45:00', 26),
       ('Zona Centro, Salamanca', '2026-05-20', '19:00:00', 31),

       -- Contactos de Irapuato (LADA 462)
       ('Plaza Cibeles, Irapuato', '2026-03-25', '11:00:00', 2),
       ('Hospital MAC, Irapuato', '2026-04-10', '09:30:00', 2),
       ('Plaza Jacarandas, Irapuato', '2026-03-12', '15:20:00', 7),
       ('Plaza Cibeles, Irapuato', '2026-05-02', '17:00:00', 12),
       ('Estadio Sergio León Chávez, Irapuato', '2026-04-22', '19:30:00', 17),
       ('Plaza Cibeles, Irapuato', '2026-03-28', '10:15:00', 22),
       ('Villas de Irapuato, Irapuato', '2026-05-15', '13:00:00', 27),

       -- Contactos de Querétaro (LADA 442)
       ('Antea Lifestyle Center, Qro', '2026-03-18', '16:00:00', 3),
       ('Plaza del Parque, Qro', '2026-05-05', '11:30:00', 3),
       ('Centro Histórico, Qro', '2026-04-12', '18:00:00', 8),
       ('Antea Lifestyle Center, Qro', '2026-03-30', '14:45:00', 13),
       ('Juriquilla, Qro', '2026-05-22', '10:00:00', 18),
       ('Plaza Boulevares, Qro', '2026-04-01', '12:00:00', 23),
       ('Antea Lifestyle Center, Qro', '2026-03-14', '20:00:00', 28),
       ('Los Arcos, Qro', '2026-05-18', '09:15:00', 33),

       -- Contactos de Monterrey (LADA 81)
       ('Paseo San Pedro, Monterrey', '2026-03-21', '13:30:00', 4),
       ('Parque Fundidora, Monterrey', '2026-04-15', '10:00:00', 4),
       ('Galerías Monterrey, Monterrey', '2026-03-05', '17:45:00', 9),
       ('San Pedro Garza García', '2026-05-08', '15:00:00', 14),
       ('Plaza Fiesta San Agustín, Mty', '2026-04-30', '11:20:00', 19),
       ('Macroplaza, Monterrey', '2026-03-27', '18:30:00', 24),
       ('Paseo San Pedro, Monterrey', '2026-05-25', '12:00:00', 29),

       -- Contactos de CDMX (LADA 55)
       ('Torre Reforma, CDMX', '2026-03-11', '10:00:00', 5),
       ('Centro Comercial Perisur, CDMX', '2026-04-20', '16:30:00', 5),
       ('Palacio de Bellas Artes, CDMX', '2026-03-19', '11:00:00', 10),
       ('Angel de la Independencia, CDMX', '2026-05-04', '14:00:00', 15),
       ('Centro comercial Santa Fe, CDMX', '2026-04-14', '13:45:00', 20),
       ('Torre Latinoamericana, CDMX', '2026-03-08', '19:15:00', 25),
       ('Polanco, CDMX', '2026-05-11', '15:30:00', 30),

       -- Citas adicionales para completar la muestra (IDs aleatorios 35-50)
       ('Plaza Cibeles, Irapuato', '2026-04-02', '10:00:00', 35),
       ('Antea Lifestyle Center, Qro', '2026-03-29', '11:30:00', 36),
       ('Paseo San Pedro, Monterrey', '2026-05-01', '16:00:00', 37),
       ('Plaza Galerías, Salamanca', '2026-04-25', '12:00:00', 38),
       ('Torre Reforma, CDMX', '2026-03-23', '14:20:00', 39),
       ('Villas de Irapuato, Irapuato', '2026-05-19', '10:45:00', 40),
       ('Juriquilla, Qro', '2026-04-08', '18:30:00', 41),
       ('Plaza Vía Alta, Salamanca', '2026-03-10', '15:15:00', 42),
       ('Zona Centro, Salamanca', '2026-05-30', '11:00:00', 43),
       ('Parque Fundidora, Monterrey', '2026-04-11', '13:00:00', 44),
       ('Centro Histórico, Qro', '2026-03-26', '16:45:00', 45),
       ('Plaza Cibeles, Irapuato', '2026-05-07', '12:30:00', 46),
       ('Angel de la Independencia, CDMX', '2026-04-03', '10:15:00', 47),
       ('Plaza Galerías, Salamanca', '2026-03-17', '18:00:00', 48),
       ('Antea Lifestyle Center, Qro', '2026-05-14', '11:00:00', 49),
       ('San Pedro Garza García', '2026-04-28', '15:30:00', 50);


SELECT *
FROM contacto;

SELECT *
FROM cita;

# --------------------
# BD CARRERAS
# --------------------

# 1. insertar 2 carreras de diis, 2 de DCEA y 2 de DICIVA
# INSERT INTO carrera(car_nombre, car_abrv, car_division, car_sede)
#     VALUES
#        ('Inteligencia artificial', 'LIDIA','DICIS','Irapuato-salamanca'),
#        ('Sistemas', 'LSCM','DICIS','Irapuato-salamanca'),
#
#        ('Licenciatura En Relaciones Industriales', 'LRI', 'DCEA','Guanajuato'),
#        ('Licenciatura En Filosofía', 'LACP', 'DCEA','Guanajuato'),
#
#        ('Agronegocios', 'AGR','DICIVA','Irapuato'),
#        ('Enfermería y Obstetricia', 'EO','DICIVA','Irapuato');
#
# SELECT *
# FROM carrera;
#
# # 2. insertar 3 estudiantes en cada carrera
# INSERT INTO estudiante( est_nombre, est_ap_pat, est_ap_mat, est_correo, est_semestre, est_anio_ingreso, est_promedio_gral, est_car_id)
#     VALUES
#       # DICIS
#       ('Dani','Aviña','Neri','ld.avinaneri@ugto.mx',4,2024,9.87,8),
#       ('Pepe','Perez','Muñoz','pp.mun@guto.mx',7,2021,8.82,8),
#       ('Lia','Queen','Sweet','li.queswe@ugto.mx',2,2025,9.21,8),
#
#       ('Jose','De León','Hernandez','jos.leonher@ugto.mx',8,2017,7.8,1),
#       ('Lucas','Alamo','Aranza','lucalamaran@ugto.mx',1,2026,8.1,1),
#       ('Sofia','Valentina','Elizalde','sof.valeliz@ugto.mx',4,2024,8.81,1),
#
#        # DCEA
#       ('Julio','Castorena','Bustos','ju.castbus@ugto.mx',3,2025,9,10),
#       ('Marco','Castorena','Bustos','ma.castbus@ugto.mx',4,2025,9.3,10),
#       ('Luis','Salazar','Tobon','luis.salaztob@ugto.mx',6,2023,7.8,10),
#
#       ('Fulano','Mengano','De tal','fulano.mengano@ugto.mx',12,2016,7.2,11),
#       ('Juan','Avila','Sanchez','juan.avisanz@ugto.mx',9,2018,8.5,11),
#       ('Kaly','Linus','Macarena','kaly.linus@ugto.mx',2,2025,9.5,11),
#
#         # DICIVA
#       ('Maria','Perez','Perez','ma.perper@ugto.mx',1,2026,9,12),
#       ('Alex','Zarate','Paramo','ale.zarapar@ugto.mx',2,2025,8.1,12),
#       ('Emma','Zamora','Pulido','emazampu@ugto.mx',6,2018,7.7,12),
#
#       ('Karen','Guerrero','Gonzales','kar.guergon@ugto.mx',8,2018,7,13),
#       ('Francisco','Parza','Lubiano','fran.parlu@ugto.mx',7,2019,7.3,13),
#       ('Fernanda','Vega','Avila','fer.vegavi@ugto.mx',2,2025,8.21,13);
#
# SELECT *
# FROM estudiante;