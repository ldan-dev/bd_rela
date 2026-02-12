-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 2/12/26
-- DESCRIPCIÓN: Ejercicios para insertar datos

# --------------------
# BD CARRERAS
# --------------------

# 1. insertar 2 carreras de diis, 2 de DCEA y 2 de DICIVA
INSERT INTO carrera(car_nombre, car_abrv, car_division, car_sede)
    VALUES
       ('Inteligencia artificial', 'LIDIA','DICIS','Irapuato-salamanca'),
       ('Sistemas', 'LSCM','DICIS','Irapuato-salamanca'),

       ('Licenciatura En Relaciones Industriales', 'LRI', 'DCEA','Guanajuato'),
       ('Licenciatura En Filosofía', 'LACP', 'DCEA','Guanajuato'),

       ('Agronegocios', 'AGR','DICIVA','Irapuato'),
       ('Enfermería y Obstetricia', 'EO','DICIVA','Irapuato');

SELECT *
FROM carrera;

# 2. insertar 3 estudiantes en cada carrera
INSERT INTO estudiante( est_nombre, est_ap_pat, est_ap_mat, est_correo, est_semestre, est_anio_ingreso, est_promedio_gral, est_car_id)
    VALUES
      # DICIS
      ('Dani','Aviña','Neri','ld.avinaneri@ugto.mx',4,2024,9.87,8),
      ('Pepe','Perez','Muñoz','pp.mun@guto.mx',7,2021,8.82,8),
      ('Lia','Queen','Sweet','li.queswe@ugto.mx',2,2025,9.21,8),

      ('Jose','De León','Hernandez','jos.leonher@ugto.mx',8,2017,7.8,1),
      ('Lucas','Alamo','Aranza','lucalamaran@ugto.mx',1,2026,8.1,1),
      ('Sofia','Valentina','Elizalde','sof.valeliz@ugto.mx',4,2024,8.81,1),

       # DCEA
      ('Julio','Castorena','Bustos','ju.castbus@ugto.mx',3,2025,9,10),
      ('Marco','Castorena','Bustos','ma.castbus@ugto.mx',4,2025,9.3,10),
      ('Luis','Salazar','Tobon','luis.salaztob@ugto.mx',6,2023,7.8,10),

      ('Fulano','Mengano','De tal','fulano.mengano@ugto.mx',12,2016,7.2,11),
      ('Juan','Avila','Sanchez','juan.avisanz@ugto.mx',9,2018,8.5,11),
      ('Kaly','Linus','Macarena','kaly.linus@ugto.mx',2,2025,9.5,11),

        # DICIVA
      ('Maria','Perez','Perez','ma.perper@ugto.mx',1,2026,9,12),
      ('Alex','Zarate','Paramo','ale.zarapar@ugto.mx',2,2025,8.1,12),
      ('Emma','Zamora','Pulido','emazampu@ugto.mx',6,2018,7.7,12),

      ('Karen','Guerrero','Gonzales','kar.guergon@ugto.mx',8,2018,7,13),
      ('Francisco','Parza','Lubiano','fran.parlu@ugto.mx',7,2019,7.3,13),
      ('Fernanda','Vega','Avila','fer.vegavi@ugto.mx',2,2025,8.21,13);

SELECT *
FROM estudiante;