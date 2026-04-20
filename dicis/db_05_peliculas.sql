-- Carrera: Licenciatura en Ingeniería de Datos e Inteligencia Artificial
-- CURSO: Bases de datos relacionales
-- SEMESTRE: 2026 Enero-Junio
-- PROFESOR: DR. Juan Carlos Gómez Carranza
-- AUTOR: Aviña Neri Leonardo Daniel
-- FECHA: 26/02/2026
-- DESCRIPCIÓN: Base de datos de catalogo de peliculas
# Nombre de la base: catalo_peliculas +
# Tipos de dato para cada atributo +
# Atributos con AUTO_INCREMENT +
# Atributos que sean NOT NULL +
# Atributos con COMMENT +
# Atributos con DEFAULT +
# Atributos con CHECK +
#     Definición de llave primaria +
# Definición de INDEX +
# Definición de UNIQUE +
# Definición de CHECK para la tabla +
# Definición de llaves foráneas +
# Definición de opciones en ON DELETE y ON UPDATE en las llaves foráneas
#
#     1. Implementación
#     2. Hacer el modelo/diagrama
#     3. Insertar datos
#     1. Inserta películas de cada uno de los siguientes géneros: acción, fantasía, drama, terror y ciencia ficción, considera las clasificaciones A, B y C de manera diversa.
#     2. Inserta 3 actores en cada película, de preferencia que sean de distintos países.
#     3. Inserta los registros correspondientes en la tabla elenco para ligar los actores con sus películas

CREATE DATABASE IF NOT EXISTS catalogo_peliculas;
USE catalogo_peliculas;

CREATE TABLE IF NOT EXISTS pelicula (
    pel_id INT AUTO_INCREMENT NOT NULL ,
    pel_titulo VARCHAR(60) NOT NULL,
    pel_fecha_estreno DATE NOT NULL ,
    pel_genero VARCHAR(20) COMMENT 'Por ej. Terror, accion' NOT NULL ,
    pel_clasificacion ENUM('AA','A','B','B15','R','M','C')
        DEFAULT 'AA'
        COMMENT 'por ejemplo AA, A, B, B15' NOT NULL ,
    pel_duracion TIME
        CONSTRAINT chk_duracion CHECK ( pel_duracion BETWEEN '00:01:00' AND '30:00:00' )
        COMMENT 'duración en formato HH:MM:SS
        ' DEFAULT '01:00:00' NOT NULL ,
    pel_director VARCHAR(50) NOT NULL ,
    pel_sinopsis MEDIUMTEXT NOT NULL ,

    PRIMARY KEY (pel_id),
    INDEX idx_titulo(pel_titulo),
    INDEX idx_genero(pel_genero),
    INDEX idx_clasificacion(pel_clasificacion),
    INDEX idx_director(pel_director),

    UNIQUE uni_titfecha(pel_titulo, pel_fecha_estreno)

);


CREATE TABLE IF NOT EXISTS actor(
    act_id INT AUTO_INCREMENT NOT NULL ,
    act_nombre VARCHAR(50) NOT NULL ,
    act_fecha_nacimiento DATE, #NOT NULL ,
    act_nombre_real VARCHAR(50), # NOT NULL ,
    act_genero ENUM('H', 'M', 'Otro'), # NOT NULL ,
    act_pais VARCHAR(20), # NOT NULL,

    PRIMARY KEY (act_id),
    INDEX idx_nombre(act_nombre),
    INDEX idx_pais(act_pais),
    UNIQUE uni_nombres(act_nombre, act_nombre_real)
);

# un arctor puede interpretar a varios personajes en la misma pelicula
CREATE TABLE IF NOT EXISTS elenco(
    #ele_id INT AUTO_INCREMENT NOT NULL ,
    ele_act_id INT COMMENT 'id del actor',
    ele_pel_id INT COMMENT 'id de la pelicula',
    ele_personaje VARCHAR(30) COMMENT 'Qué personaje hizo el actor: por ej. Spiderman' NOT NULL ,
    ele_categoria ENUM('Protagónico','Soporte','Secundario','Antagonista', 'Extra', 'Otro')
        DEFAULT 'Protagónico'
        COMMENT 'Qué rol tuvo su personaje'
        NOT NULL ,
    ele_salario DECIMAL(15, 2) COMMENT 'Salario en millones de dolares   '
                CONSTRAINT chk_salario CHECK (ele_salario >= 10000)
            DEFAULT 10000 NOT NULL ,

    #PRIMARY KEY (ele_id),
    PRIMARY KEY (ele_act_id, ele_pel_id),

    INDEX idx_personaje(ele_personaje),
    INDEX idx_categoria(ele_categoria),


    CONSTRAINT fk_pel_ele
        FOREIGN KEY (ele_pel_id)
            REFERENCES pelicula(pel_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE,

    CONSTRAINT fk_act_ele
        FOREIGN KEY (ele_act_id)
            REFERENCES actor(act_id)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

# una tabla hijo puede tener 1 o más llaves foraneas, tantas como sea necesario en mi diseño
# Por cada llave foranea, tiene una tabla padre
# tabla padre 1: pelicula
# tabla padre 2: actor

######### INSERCION "##########
# 1. Inserta películas de cada uno de los siguientes
# géneros: acción, fantasía, drama, terror y ciencia ficción,
# considera las clasificaciones A, B y C de manera diversa.
INSERT INTO pelicula (pel_titulo, pel_fecha_estreno, pel_genero,
                      pel_clasificacion, pel_duracion, pel_director, pel_sinopsis)
VALUES
    -- Acción
    ('Die Hard', '1988-07-15', 'Acción', 'C', '02:12:00', 'John McTiernan',
     'Un policía de Nueva York intenta salvar a su esposa y a varios rehenes en un rascacielos tomado por terroristas.'),
    ('Terminator 2: Judgment Day', '1991-07-03', 'Acción', 'C', '02:17:00', 'James Cameron',
     'Un cyborg es enviado al pasado para proteger a un joven destinado a liderar la resistencia humana.'),
    ('The Matrix', '1999-03-31', 'Acción', 'C', '02:16:00', 'Lana Wachowski',
     'Un hacker descubre que la realidad es una simulación y se une a la rebelión contra las máquinas.'),
    ('Gladiator', '2000-05-05', 'Acción', 'C', '02:35:00', 'Ridley Scott',
     'Un general romano traicionado busca venganza como gladiador en el Coliseo.'),
    ('The Dark Knight', '2008-07-18', 'Acción', 'B', '02:32:00', 'Christopher Nolan',
     'Batman enfrenta al Joker, un criminal caótico que siembra el terror en Gotham.'),
    ('Inception', '2010-07-16', 'Acción', 'B', '02:28:00', 'Christopher Nolan',
     'Un ladrón especializado en robar secretos a través de los sueños acepta un encargo imposible.'),
    ('Mad Max: Fury Road', '2015-05-15', 'Acción', 'C', '02:00:00', 'George Miller',
     'En un mundo postapocalíptico, Max ayuda a un grupo de mujeres a escapar de un tirano.'),
    ('John Wick', '2014-10-24', 'Acción', 'C', '01:41:00', 'Chad Stahelski',
     'Un exasesino regresa al mundo criminal tras un acto de violencia personal.'),
    ('Avengers: Endgame', '2019-04-26', 'Acción', 'B', '03:01:00', 'Anthony Russo',
     'Los Vengadores intentan revertir la devastación causada por Thanos.'),
    ('Top Gun: Maverick', '2022-05-27', 'Acción', 'B', '02:11:00', 'Joseph Kosinski',
     'Maverick entrena a una nueva generación de pilotos para una misión peligrosa.'),

    -- Fantasía
    ('Harry Potter y la Piedra Filosofal', '2001-11-16', 'Fantasía', 'B', '02:32:00', 'Chris Columbus',
     'Un niño descubre que es mago y comienza su educación en Hogwarts.'),
    ('El Señor de los Anillos: La Comunidad del Anillo', '2001-12-19', 'Fantasía', 'B', '02:58:00', 'Peter Jackson',
     'Un hobbit emprende un viaje para destruir un anillo de poder oscuro.'),
    ('El Señor de los Anillos: Las Dos Torres', '2002-12-18', 'Fantasía', 'B', '02:59:00', 'Peter Jackson',
     'La comunidad se divide mientras la guerra por la Tierra Media se intensifica.'),
    ('El Señor de los Anillos: El Retorno del Rey', '2003-12-17', 'Fantasía', 'B', '03:21:00', 'Peter Jackson',
     'La batalla final por la Tierra Media decide el destino del anillo.'),
    ('Las Crónicas de Narnia: El León, la Bruja y el Ropero', '2005-12-09', 'Fantasía', 'B', '02:23:00', 'Andrew Adamson',
     'Cuatro hermanos descubren un mundo mágico gobernado por una bruja malvada.'),
    ('Percy Jackson y el Ladrón del Rayo', '2010-02-12', 'Fantasía', 'B', '01:59:00', 'Chris Columbus',
     'Un adolescente descubre que es hijo de Poseidón y debe recuperar el rayo de Zeus.'),
    ('Stardust', '2007-08-10', 'Fantasía', 'B', '02:07:00', 'Matthew Vaughn',
     'Un joven cruza a un reino mágico para recuperar una estrella caída.'),
    ('Alice in Wonderland', '2010-03-05', 'Fantasía', 'B', '01:48:00', 'Tim Burton',
     'Alicia regresa a un mundo fantástico donde debe enfrentar a la Reina Roja.'),
    ('Pan\'s Labyrinth', '2006-10-11', 'Fantasía', 'C', '01:58:00', 'Guillermo del Toro',
     'Una niña encuentra un mundo mágico mientras vive la posguerra española.'),
    ('El Hobbit: Un Viaje Inesperado', '2012-12-14', 'Fantasía', 'B', '02:49:00', 'Peter Jackson',
     'Bilbo Bolsón acompaña a un grupo de enanos para recuperar su reino perdido.'),

    -- Drama
    ('Forrest Gump', '1994-07-06', 'Drama', 'B', '02:22:00', 'Robert Zemeckis',
     'Un hombre con discapacidad intelectual vive momentos clave de la historia estadounidense.'),
    ('The Shawshank Redemption', '1994-09-23', 'Drama', 'B', '02:22:00', 'Frank Darabont',
     'Un banquero injustamente encarcelado forja una amistad y mantiene la esperanza.'),
    ('The Godfather', '1972-03-24', 'Drama', 'C', '02:55:00', 'Francis Ford Coppola',
     'El patriarca de una familia mafiosa transfiere el poder a su hijo menor.'),
    ('The Godfather: Part II', '1974-12-20', 'Drama', 'C', '03:22:00', 'Francis Ford Coppola',
     'Se entrelazan los orígenes de Vito Corleone y el ascenso de Michael.'),
    ('Schindler''s List', '1993-12-15', 'Drama', 'C', '03:15:00', 'Steven Spielberg',
     'Un empresario salva a más de mil judíos durante el Holocausto.'),
    ('Fight Club', '1999-10-15', 'Drama', 'C', '02:19:00', 'David Fincher',
     'Un hombre descontento crea un club secreto que evoluciona en algo peligroso.'),
    ('The Pursuit of Happyness', '2006-12-15', 'Drama', 'B', '01:57:00', 'Gabriele Muccino',
     'Un padre lucha contra la adversidad para darle un mejor futuro a su hijo.'),
    ('A Beautiful Mind', '2001-12-21', 'Drama', 'B', '02:15:00', 'Ron Howard',
     'La vida del matemático John Nash y su batalla contra la esquizofrenia.'),
    ('The Revenant', '2015-12-25', 'Drama', 'B', '02:36:00', 'Alejandro González Iñárritu',
     'Un explorador sobrevive en la naturaleza salvaje buscando venganza.'),
    ('The Green Mile', '1999-12-10', 'Drama', 'B', '03:09:00', 'Frank Darabont',
     'Un guardia de prisión conoce a un recluso con dones sobrenaturales.'),

    -- Terror
    ('The Exorcist', '1973-12-26', 'Terror', 'C', '02:12:00', 'William Friedkin',
     'Una niña es poseída y dos sacerdotes intentan salvarla.'),
    ('A Nightmare on Elm Street', '1984-11-09', 'Terror', 'C', '01:31:00', 'Wes Craven',
     'Un asesino ataca a adolescentes en sus sueños.'),
    ('Halloween', '1978-10-25', 'Terror', 'C', '01:31:00', 'John Carpenter',
     'Un asesino escapa de un hospital psiquiátrico y regresa a su pueblo natal.'),
    ('The Shining', '1980-05-23', 'Terror', 'C', '02:26:00', 'Stanley Kubrick',
     'Un escritor se vuelve violento mientras cuida un hotel aislado.'),
    ('Scream', '1996-12-20', 'Terror', 'B15', '01:51:00', 'Wes Craven',
     'Un asesino enmascarado acecha a estudiantes obsesionados con películas de terror.'),
    ('It', '2017-09-08', 'Terror', 'B15', '02:15:00', 'Andy Muschietti',
     'Un grupo de niños enfrenta a una entidad que toma forma de payaso.'),
    ('Hereditary', '2018-06-08', 'Terror', 'C', '02:07:00', 'Ari Aster',
     'Una familia es acosada por fuerzas oscuras tras la muerte de la abuela.'),
    ('The Conjuring', '2013-07-19', 'Terror', 'B', '01:52:00', 'James Wan',
     'Investigadores paranormales ayudan a una familia aterrorizada por espíritus.'),
    ('Get Out', '2017-02-24', 'Terror', 'B', '01:44:00', 'Jordan Peele',
     'Un joven descubre un inquietante secreto al visitar a la familia de su novia.'),
    ('The Blair Witch Project', '1999-07-30', 'Terror', 'B', '01:21:00', 'Daniel Myrick & Eduardo Sánchez',
     'Tres estudiantes desaparecen mientras investigan una leyenda en el bosque.'),

    -- Ciencia ficción
    ('2001: A Space Odyssey', '1968-04-03', 'Ciencia Ficción', 'A', '02:29:00', 'Stanley Kubrick',
     'Un misterioso monolito influye en la evolución humana y en una misión espacial.'),
    ('Star Wars: Episode IV - A New Hope', '1977-05-25', 'Ciencia Ficción', 'A', '02:01:00', 'George Lucas',
     'Un joven granjero se une a la rebelión contra un imperio galáctico.'),
    ('Alien', '1979-05-25', 'Ciencia Ficción', 'C', '01:57:00', 'Ridley Scott',
     'La tripulación de una nave espacial enfrenta a una criatura letal.'),
    ('Blade Runner', '1982-06-25', 'Ciencia Ficción', 'C', '01:57:00', 'Ridley Scott',
     'Un agente persigue androides rebeldes en un futuro distópico.'),
    ('Minority Report', '2002-06-21', 'Ciencia Ficción', 'B15', '02:25:00', 'Steven Spielberg',
     'Un policía huye tras ser acusado de un crimen que aún no ha cometido.'),
    ('Avatar', '2009-12-18', 'Ciencia Ficción', 'B', '02:42:00', 'James Cameron',
     'Un marine se integra a una cultura alienígena en el planeta Pandora.'),
    ('E.T. the Extra-Terrestrial', '1982-06-11', 'Ciencia Ficción', 'A', '01:55:00', 'Steven Spielberg',
     'Un niño entabla amistad con un extraterrestre perdido en la Tierra.'),
    ('Interstellar', '2014-11-07', 'Ciencia Ficción', 'B', '02:49:00', 'Christopher Nolan',
     'Un grupo de astronautas viaja por un agujero de gusano para salvar a la humanidad.'),
    ('The Terminator', '1984-10-26', 'Ciencia Ficción', 'C', '01:47:00', 'James Cameron',
     'Un cyborg viaja al pasado para matar a la futura madre del líder rebelde.'),
    ('Back to the Future', '1985-07-03', 'Ciencia Ficción', 'A', '01:56:00', 'Robert Zemeckis',
     'Un adolescente viaja accidentalmente al pasado y altera el futuro de su familia.');

# 2. Inserta 3 actores en cada película, de preferencia
# que sean de distintos países.
INSERT INTO actor (act_nombre, act_fecha_nacimiento,
                   act_nombre_real, act_genero, act_pais)
VALUES
    ('Bruce Willis', '1955-03-19', 'Walter Bruce Willis', 'H', 'Alemania'),
    ('Alan Rickman', '1946-02-21', 'Alan Sidney Patrick Rickman', 'H', 'Reino Unido'),
    ('Bonnie Bedelia', '1948-03-25', 'Bonnie Bedelia Culkin', 'M', 'Estados Unidos'),
    ('Arnold Schwarzenegger', '1947-07-30', 'Arnold Alois Schwarzenegger', 'H', 'Austria'),
    ('Linda Hamilton', '1956-09-26', 'Linda Carroll Hamilton', 'M', 'Estados Unidos'),
    ('Edward Furlong', '1977-08-02', 'Edward Walter Furlong', 'H', 'Estados Unidos'),
    ('Keanu Reeves', '1964-09-02', 'Keanu Charles Reeves', 'H', 'Líbano'),
    ('Laurence Fishburne', '1961-07-30', 'Laurence John Fishburne III', 'H', 'Estados Unidos'),
    ('Carrie-Anne Moss', '1967-08-21', 'Carrie-Anne Moss', 'M', 'Canadá'),
    ('Russell Crowe', '1964-04-07', 'Russell Ira Crowe', 'H', 'Nueva Zelanda'),
    ('Joaquin Phoenix', '1974-10-28', 'Joaquin Rafael Bottom', 'H', 'Estados Unidos'),
    ('Connie Nielsen', '1965-07-03', 'Connie Inge-Lise Nielsen', 'M', 'Dinamarca'),
    ('Christian Bale', '1974-01-30', 'Christian Charles Philip Bale', 'H', 'Reino Unido'),
    ('Heath Ledger', '1979-04-04', 'Heath Andrew Ledger', 'H', 'Australia'),
    ('Aaron Eckhart', '1968-03-12', 'Aaron Edward Eckhart', 'H', 'Estados Unidos'),
    ('Leonardo DiCaprio', '1974-11-11', 'Leonardo Wilhelm DiCaprio', 'H', 'Estados Unidos'),
    ('Joseph Gordon-Levitt', '1981-02-17', 'Joseph Leonard Gordon-Levitt', 'H', 'Estados Unidos'),
    ('Ellen Page', '1987-02-21', 'Elliot Page', 'M', 'Canadá'),
    ('Tom Hardy', '1977-09-15', 'Edward Thomas Hardy', 'H', 'Reino Unido'),
    ('Charlize Theron', '1975-08-07', 'Charlize Theron', 'M', 'Sudáfrica'),
    ('Nicholas Hoult', '1989-12-07', 'Nicholas Caradoc Hoult', 'H', 'Reino Unido'),
    ('Michael Nyqvist', '1960-11-08', 'Rolf Åke Mikael Nyqvist', 'H', 'Suecia'),
    ('John Leguizamo', '1964-07-22', 'John Alberto Leguizamo', 'H', 'Colombia'),
    ('Robert Downey Jr.', '1965-04-04', 'Robert John Downey Jr.', 'H', 'Estados Unidos'),
    ('Chris Evans', '1981-06-13', 'Christopher Robert Evans', 'H', 'Estados Unidos'),
    ('Scarlett Johansson', '1984-11-22', 'Scarlett Ingrid Johansson', 'M', 'Estados Unidos'),
    ('Tom Cruise', '1962-07-03', 'Thomas Cruise Mapother IV', 'H', 'Estados Unidos'),
    ('Miles Teller', '1987-02-20', 'Miles Alexander Teller', 'H', 'Estados Unidos'),
    ('Jennifer Connelly', '1970-12-12', 'Jennifer Lynn Connelly', 'M', 'Estados Unidos'),
    ('Daniel Radcliffe', '1989-07-23', 'Daniel Jacob Radcliffe', 'H', 'Reino Unido'),
    ('Emma Watson', '1990-04-15', 'Emma Charlotte Duerre Watson', 'M', 'Francia'),
    ('Rupert Grint', '1988-08-24', 'Rupert Alexander Lloyd Grint', 'H', 'Reino Unido'),
    ('Elijah Wood', '1981-01-28', 'Elijah Jordan Wood', 'H', 'Estados Unidos'),
    ('Ian McKellen', '1939-05-25', 'Sir Ian Murray McKellen', 'H', 'Reino Unido'),
    ('Viggo Mortensen', '1958-10-20', 'Viggo Peter Mortensen Jr.', 'H', 'Estados Unidos'),
    ('Georgie Henley', '1995-07-09', 'Georgina Helen Henley', 'M', 'Reino Unido'),
    ('Skandar Keynes', '1991-09-05', 'Alexander Amin Casper Keynes', 'H', 'Reino Unido'),
    ('Tilda Swinton', '1960-11-05', 'Katherine Matilda Swinton', 'M', 'Reino Unido'),
    ('Logan Lerman', '1992-01-19', 'Logan Wade Lerman', 'H', 'Estados Unidos'),
    ('Alexandra Daddario', '1986-03-16', 'Alexandra Anna Daddario', 'M', 'Estados Unidos'),
    ('Brandon T. Jackson', '1984-03-07', 'Brandon Timothy Jackson', 'H', 'Estados Unidos'),
    ('Charlie Cox', '1982-12-15', 'Charlie Thomas Cox', 'H', 'Reino Unido'),
    ('Claire Danes', '1979-04-12', 'Claire Catherine Danes', 'M', 'Estados Unidos'),
    ('Robert De Niro', '1943-08-17', 'Robert Mario De Niro Jr.', 'H', 'Estados Unidos'),
    ('Mia Wasikowska', '1989-10-14', 'Mia Wasikowska', 'M', 'Australia'),
    ('Johnny Depp', '1963-06-09', 'John Christopher Depp II', 'H', 'Estados Unidos'),
    ('Helena Bonham Carter', '1966-05-26', 'Helena Bonham Carter', 'M', 'Reino Unido'),
    ('Ivana Baquero', '1994-11-11', 'Ivana Baquero Macías', 'M', 'España'),
    ('Doug Jones', '1960-05-24', 'Douglas Jones', 'H', 'Estados Unidos'),
    ('Sergi López', '1965-12-22', 'Sergi López i Ayats', 'H', 'España'),
    ('Martin Freeman', '1971-09-08', 'Martin John Christopher Freeman', 'H', 'Reino Unido'),
    ('Richard Armitage', '1971-08-22', 'Richard Crispin Armitage', 'H', 'Reino Unido'),
    ('Tom Hanks', '1956-07-09', 'Thomas Jeffrey Hanks', 'H', 'Estados Unidos'),
    ('Robin Wright', '1966-04-08', 'Robin Gayle Wright', 'M', 'Estados Unidos'),
    ('Gary Sinise', '1955-03-17', 'Gary Alan Sinise', 'H', 'Estados Unidos'),
    ('Tim Robbins', '1958-10-16', 'Timothy Francis Robbins', 'H', 'Estados Unidos'),
    ('Morgan Freeman', '1937-06-01', 'Morgan Freeman Jr.', 'H', 'Estados Unidos'),
    ('Gil Bellows', '1967-06-28', 'Gil Bellows', 'H', 'Canadá'),
    ('Al Pacino', '1940-04-25', 'Alfredo James Pacino', 'H', 'Estados Unidos'),
    ('Marlon Brando', '1924-04-03', 'Marlon Brando Jr.', 'H', 'Estados Unidos'),
    ('James Caan', '1940-03-26', 'James Edmund Caan', 'H', 'Estados Unidos'),
    ('John Cazale', '1935-08-12', 'John Cazale', 'H', 'Estados Unidos'),
    ('Liam Neeson', '1952-06-07', 'Liam John Neeson', 'H', 'Irlanda del Norte'),
    ('Ben Kingsley', '1943-12-31', 'Sir Ben Kingsley', 'H', 'Reino Unido'),
    ('Ralph Fiennes', '1962-12-22', 'Ralph Nathaniel Twisleton-Wykeham-Fiennes', 'H', 'Reino Unido'),
    ('Edward Norton', '1969-08-18', 'Edward Harrison Norton', 'H', 'Estados Unidos'),
    ('Brad Pitt', '1963-12-18', 'William Bradley Pitt', 'H', 'Estados Unidos'),
    ('Will Smith', '1968-09-25', 'Willard Carroll Smith Jr.', 'H', 'Estados Unidos'),
    ('Thandie Newton', '1972-11-06', 'Thandiwe Newton', 'M', 'Reino Unido'),
    ('Jaden Smith', '1998-07-08', 'Jaden Christopher Syre Smith', 'H', 'Estados Unidos'),
    ('Ed Harris', '1950-11-28', 'Edward Allen Harris', 'H', 'Estados Unidos'),
    ('Will Poulter', '1993-01-28', 'William Jack Poulter', 'H', 'Reino Unido'),
    ('Michael Clarke Duncan', '1957-12-10', 'Michael Clarke Duncan', 'H', 'Estados Unidos'),
    ('Doug Hutchison', '1960-05-26', 'Douglas Keith Hutchison', 'H', 'Estados Unidos'),
    ('Max von Sydow', '1929-04-10', 'Max Carl Wilhelm von Sydow', 'H', 'Suecia'),
    ('Linda Blair', '1959-01-22', 'Linda Denise Blair', 'M', 'Estados Unidos'),
    ('Jason Miller', '1939-07-22', 'Jason Miller', 'H', 'Estados Unidos'),
    ('Heather Langenkamp', '1964-07-17', 'Heather Elizabeth Langenkamp', 'M', 'Estados Unidos'),
    ('Robert Englund', '1947-06-06', 'Robert Barton Englund', 'H', 'Estados Unidos'),
    ('Jamie Lee Curtis', '1958-11-22', 'Jamie Lee Curtis', 'M', 'Estados Unidos'),
    ('Nick Castle', '1947-07-22', 'Nicholas Charles Castle', 'H', 'Estados Unidos'),
    ('Donald Pleasence', '1919-10-05', 'Donald Henry Pleasence', 'H', 'Reino Unido'),
    ('Jack Nicholson', '1937-04-22', 'John Joseph Nicholson', 'H', 'Estados Unidos'),
    ('Shelley Duvall', '1949-07-07', 'Shelley Alexis Duvall', 'M', 'Estados Unidos'),
    ('Danny Lloyd', '1973-10-13', 'Danny Edward Lloyd', 'H', 'Estados Unidos'),
    ('Neve Campbell', '1973-10-03', 'Neve Adrianne Campbell', 'M', 'Canadá'),
    ('Skeet Ulrich', '1970-01-20', 'Bryan Ray Ulrich', 'H', 'Estados Unidos'),
    ('Jamie Kennedy', '1970-05-25', 'Jamie Michael Kennedy', 'H', 'Estados Unidos'),
    ('Jaeden Martell', '2003-01-04', 'Jaeden Lieberher', 'H', 'Estados Unidos'),
    ('Sophia Lillis', '2002-02-13', 'Sophia Lillis', 'M', 'Estados Unidos'),
    ('Bill Skarsgård', '1990-08-09', 'Bill Skarsgård', 'H', 'Suecia'),
    ('Toni Collette', '1972-11-01', 'Toni Collette', 'M', 'Australia'),
    ('Alex Wolff', '1997-11-01', 'Alexander Wolff', 'H', 'Estados Unidos'),
    ('Milie Shapiro', '2002-05-12', 'Milie Shapiro', 'M', 'Estados Unidos'),
    ('Patrick Wilson', '1973-07-03', 'Patrick Joseph Wilson', 'H', 'Estados Unidos'),
    ('Vera Farmiga', '1973-08-06', 'Vera Ann Farmiga', 'M', 'Estados Unidos'),
    ('Lili Taylor', '1967-02-20', 'Lili Anne Taylor', 'M', 'Estados Unidos'),
    ('Daniel Kaluuya', '1989-02-24', 'Daniel Kaluuya', 'H', 'Reino Unido'),
    ('Betty Gabriel', '1981-11-20', 'Betty Gabriel', 'M', 'Estados Unidos'),
    ('Marcus Henderson', '1973-07-17', 'Marcus Henderson', 'H', 'Estados Unidos'),
    ('Heather Donahue', '1974-10-29', 'Heather Donahue', 'M', 'Estados Unidos'),
    ('Michael C. Williams', '1973-08-05', 'Michael C. Williams', 'H', 'Estados Unidos'),
    ('Joshua Leonard', '1975-06-17', 'Joshua Leonard', 'H', 'Estados Unidos'),
    ('Keir Dullea', '1936-05-30', 'Keir Atwood Dullea', 'H', 'Estados Unidos'),
    ('Douglas Rain', '1928-06-13', 'Douglas Rain', 'H', 'Canadá'),
    ('Gary Lockwood', '1937-02-21', 'Gary Lockwood', 'H', 'Estados Unidos'),
    ('Mark Hamill', '1951-09-25', 'Mark Richard Hamill', 'H', 'Estados Unidos'),
    ('Carrie Fisher', '1956-10-21', 'Carrie Frances Fisher', 'M', 'Estados Unidos'),
    ('Harrison Ford', '1942-07-13', 'Harrison Ford', 'H', 'Estados Unidos'),
    ('Sigourney Weaver', '1949-10-08', 'Susan Alexandra Weaver', 'M', 'Estados Unidos'),
    ('Ian Holm', '1931-09-12', 'Ian Holm Cuthbert', 'H', 'Reino Unido'),
    ('Tom Skerritt', '1933-08-25', 'Tom Skerritt', 'H', 'Estados Unidos'),
    ('Sean Young', '1959-11-20', 'Mary Sean Young', 'M', 'Estados Unidos'),
    ('Rutger Hauer', '1944-01-23', 'Rutger Oelsen Hauer', 'H', 'Países Bajos'),
    ('Samantha Morton', '1977-05-13', 'Samantha Jane Morton', 'M', 'Reino Unido'),
    ('Colin Farrell', '1976-05-31', 'Colin James Farrell', 'H', 'Irlanda'),
    ('Sam Worthington', '1976-08-02', 'Samuel Henry John Worthington', 'H', 'Australia'),
    ('Zoe Saldana', '1978-06-19', 'Zoë Yadira Saldaña Nazario', 'M', 'Estados Unidos'),
    ('Stephen Lang', '1952-07-11', 'Stephen Lang', 'H', 'Estados Unidos'),
    ('Henry Thomas', '1971-09-09', 'Henry Jackson Thomas', 'H', 'Estados Unidos'),
    ('Dee Wallace', '1948-12-14', 'Dee Wallace', 'M', 'Estados Unidos'),
    ('Drew Barrymore', '1975-02-22', 'Drew Blythe Barrymore', 'M', 'Estados Unidos'),
    ('Matthew McConaughey', '1969-11-04', 'Matthew David McConaughey', 'H', 'Estados Unidos'),
    ('Anne Hathaway', '1982-11-12', 'Anne Jacqueline Hathaway', 'M', 'Estados Unidos'),
    ('Matt Damon', '1970-10-08', 'Matthew Paige Damon', 'H', 'Estados Unidos'),
    ('Michael Biehn', '1956-07-31', 'Michael Connell Biehn', 'H', 'Estados Unidos'),
    ('Michael J. Fox', '1961-06-09', 'Michael Andrew Fox', 'H', 'Canadá'),
    ('Christopher Lloyd', '1938-10-22', 'Christopher Allen Lloyd', 'H', 'Estados Unidos'),
    ('Thomas F. Wilson', '1959-04-15', 'Thomas Francis Wilson', 'H', 'Estados Unidos');

# 3. Inserta los registros correspondientes en la tabla
# elenco para ligar los actores con sus películas.
INSERT INTO elenco (ele_pel_id, ele_act_id, ele_personaje, ele_categoria, ele_salario)
VALUES
    (1, 1, 'John McClane', 'Protagónico', 5000000),
    (1, 2, 'Hans Gruber', 'Soporte', 1000000),
    (1, 3, 'Holly Gennaro McClane', 'Soporte', 500000),
    (2, 4, 'The Terminator (T-800)', 'Protagónico', 15000000),
    (2, 5, 'Sarah Connor', 'Soporte', 11000000),
    (2, 6, 'John Connor', 'Soporte', 1000000),
    (3, 7, 'Neo', 'Protagónico', 10000000),
    (3, 8, 'Morpheus', 'Soporte', 1000000),
    (3, 9, 'Trinity', 'Soporte', 1000000),
    (4, 10, 'Maximus Decimus Meridius', 'Protagónico', 5000000),
    (4, 11, 'Commodus', 'Soporte', 1000000),
    (4, 12, 'Lucilla', 'Soporte', 500000),
    (5, 13, 'Bruce Wayne / Batman', 'Protagónico', 10000000),
    (5, 14, 'Joker', 'Soporte', 1000000),
    (5, 15, 'Harvey Dent / Two-Face', 'Soporte', 1000000),
    (6, 16, 'Dom Cobb', 'Protagónico', 59000000),
    (6, 18, 'Ariadne', 'Soporte', 500000),
    (7, 19, 'Max Rockatansky', 'Protagónico', 20000000),
    (7, 20, 'Imperator Furiosa', 'Soporte', 1000000),
    (7, 21, 'Nux', 'Soporte', 500000),
    (8, 7, 'John Wick', 'Protagónico', 15000000),
    (8, 22, 'Viggo Tarasov', 'Soporte', 1000000),
    (8, 23, 'Aurelio', 'Soporte', 500000),
    (9, 24, 'Tony Stark / Iron Man', 'Protagónico', 50000000),
    (9, 25, 'Steve Rogers / Captain America', 'Soporte', 15000000),
    (9, 26, 'Natasha Romanoff / Black Widow', 'Soporte', 15000000),
    (10, 27, 'Pete "Maverick" Mitchell', 'Protagónico', 12000000),
    (10, 28, 'Bradley "Rooster" Bradshaw', 'Soporte', 500000),
    (10, 29, 'Penny Benjamin', 'Soporte', 500000),
    (11, 30, 'Harry Potter', 'Protagónico', 250000),
    (11, 31, 'Hermione Granger', 'Soporte', 250000),
    (11, 32, 'Ron Weasley', 'Soporte', 250000),
    (12, 33, 'Frodo Baggins', 'Protagónico', 250000),
    (12, 34, 'Gandalf', 'Soporte', 500000),
    (12, 35, 'Aragorn', 'Soporte', 500000),
    (13, 33, 'Frodo Baggins', 'Protagónico', 250000),
    (13, 34, 'Gandalf', 'Soporte', 500000),
    (13, 35, 'Aragorn', 'Soporte', 500000),
    (14, 33, 'Frodo Baggins', 'Protagónico', 250000),
    (14, 34, 'Gandalf', 'Soporte', 500000),
    (14, 35, 'Aragorn', 'Soporte', 500000),
    (15, 36, 'Lucy Pevensie', 'Protagónico', 250000),
    (15, 37, 'Edmund Pevensie', 'Soporte', 250000),
    (15, 63, 'Aslan', 'Soporte', 1000000),
    (16, 39, 'Percy Jackson', 'Protagónico', 500000),
    (16, 40, 'Annabeth Chase', 'Soporte', 500000),
    (16, 41, 'Grover Underwood', 'Soporte', 250000),
    (17, 42, 'Tristan Thorn', 'Protagónico', 400000),
    (17, 43, 'Yvaine', 'Soporte', 1000000),
    (17, 44, 'Captain Shakespeare', 'Soporte', 3000000),
    (18, 45, 'Alice Kingsleigh', 'Protagónico', 2000000),
    (18, 46, 'Mad Hatter', 'Soporte', 15000000),
    (18, 47, 'Red Queen', 'Soporte', 5000000),
    (19, 48, 'Ofelia', 'Protagónico', 100000),
    (19, 49, 'Faun', 'Soporte', 500000),
    (19, 50, 'Captain Vidal', 'Soporte', 250000),
    (20, 51, 'Bilbo Baggins', 'Protagónico', 1000000),
    (20, 34, 'Gandalf', 'Soporte', 3000000),
    (20, 52, 'Thorin Oakenshield', 'Soporte', 1500000),
    (21, 53, 'Forrest Gump', 'Protagónico', 20000000),
    (21, 54, 'Jenny Curran', 'Soporte', 2000000),
    (21, 55, 'Lieutenant Dan Taylor', 'Soporte', 2000000),
    (22, 56, 'Andy Dufresne', 'Protagónico', 2000000),
    (22, 57, 'Ellis Redding', 'Soporte', 2000000),
    (22, 58, 'Tommy Williams', 'Soporte', 500000),
    (23, 59, 'Michael Corleone', 'Protagónico', 1000000),
    (23, 60, 'Vito Corleone', 'Protagónico', 1000000),
    (23, 61, 'Sonny Corleone', 'Soporte', 500000),
    (24, 59, 'Michael Corleone', 'Protagónico', 1500000),
    (24, 44, 'Vito Corleone', 'Protagónico', 1500000),
    (24, 62, 'Fredo Corleone', 'Soporte', 500000),
    (25, 63, 'Oskar Schindler', 'Protagónico', 6000000),
    (25, 64, 'Itzhak Stern', 'Soporte', 1500000),
    (25, 65, 'Amon Goeth', 'Soporte', 2000000),
    (26, 66, 'Narrator', 'Protagónico', 10000000),
    (26, 67, 'Tyler Durden', 'Protagónico', 10000000),
    (26, 47, 'Marla Singer', 'Soporte', 2000000),
    (27, 68, 'Chris Gardner', 'Protagónico', 10000000),
    (27, 69, 'Linda', 'Soporte', 1500000),
    (27, 70, 'Christopher Gardner', 'Soporte', 500000),
    (28, 10, 'John Nash', 'Protagónico', 10000000),
    (28, 29, 'Alicia Nash', 'Soporte', 5000000),
    (28, 71, 'Parcher', 'Soporte', 2500000),
    (29, 16, 'Hugh Glass', 'Protagónico', 30000000),
    (29, 19, 'John Fitzgerald', 'Soporte', 15000000),
    (29, 72, 'Jim Bridger', 'Soporte', 500000),
    (30, 53, 'Paul Edgecomb', 'Protagónico', 20000000),
    (30, 73, 'John Coffey', 'Soporte', 1500000),
    (30, 74, 'Percy Wetmore', 'Soporte', 500000),
    (31, 75, 'Father Merrin', 'Protagónico', 1000000),
    (31, 76, 'Regan MacNeil', 'Protagónico', 500000),
    (31, 77, 'Father Karras', 'Soporte', 250000),
    (32, 78, 'Nancy Thompson', 'Protagónico', 250000),
    (32, 79, 'Freddy Krueger', 'Soporte', 1000000),
    (32, 46, 'Glen Lantz', 'Soporte', 50000),
    (33, 80, 'Laurie Strode', 'Protagónico', 250000),
    (33, 81, 'Michael Myers', 'Soporte', 1000000),
    (33, 82, 'Dr. Loomis', 'Soporte', 500000),
    (34, 83, 'Jack Torrance', 'Protagónico', 2000000),
    (34, 84, 'Wendy Torrance', 'Soporte', 500000),
    (34, 85, 'Danny Torrance', 'Soporte', 100000),
    (35, 86, 'Sidney Prescott', 'Protagónico', 2500000),
    (35, 87, 'Billy Loomis', 'Soporte', 1500000),
    (35, 88, 'Randy Meeks', 'Soporte', 500000),
    (36, 89, 'Bill Denbrough', 'Protagónico', 1000000),
    (36, 90, 'Beverly Marsh', 'Protagónico', 1000000),
    (36, 91, 'Pennywise', 'Soporte', 2500000),
    (37, 92, 'Annie Graham', 'Protagónico', 2000000),
    (37, 93, 'Peter Graham', 'Soporte', 500000),
    (37, 94, 'Charlie Graham', 'Soporte', 250000),
    (38, 95, 'Ed Warren', 'Protagónico', 2000000),
    (38, 96, 'Lorraine Warren', 'Protagónico', 3000000),
    (38, 97, 'Carolyn Perron', 'Soporte', 500000),
    (39, 98, 'Chris Washington', 'Protagónico', 1000000),
    (39, 99, 'Georgina', 'Soporte', 200000),
    (39, 100, 'Walter', 'Soporte', 200000),
    (40, 101, 'Heather Donahue', 'Protagónico', 250000),
    (40, 102, 'Mike Williams', 'Protagónico', 250000),
    (40, 103, 'Joshua Leonard', 'Protagónico', 250000),
    (41, 104, 'Dr. Dave Bowman', 'Protagónico', 500000),
    (41, 105, 'HAL 9000', 'Soporte', 50000),
    (41, 106, 'Dr. Frank Poole', 'Soporte', 200000),
    (42, 107, 'Luke Skywalker', 'Protagónico', 1000000),
    (42, 108, 'Princess Leia Organa', 'Protagónico', 1000000),
    (42, 109, 'Han Solo', 'Protagónico', 1000000),
    (43, 110, 'Ellen Ripley', 'Protagónico', 11000000),
    (43, 111, 'Ash', 'Soporte', 500000),
    (43, 112, 'Dallas', 'Soporte', 1000000),
    (44, 109, 'Rick Deckard', 'Protagónico', 10000000),
    (44, 113, 'Rachael', 'Soporte', 500000),
    (44, 114, 'Roy Batty', 'Soporte', 1000000),
    (45, 27, 'John Anderton', 'Protagónico', 20000000),
    (45, 115, 'Agatha', 'Soporte', 2500000),
    (45, 116, 'Danny Witwer', 'Soporte', 3000000),
    (46, 117, 'Jake Sully', 'Protagónico', 2000000),
    (46, 118, 'Neytiri', 'Protagónico', 2000000),
    (46, 119, 'Colonel Quaritch', 'Soporte', 1500000),
    (47, 120, 'Elliott', 'Protagónico', 1000000),
    (47, 121, 'Mary', 'Soporte', 500000),
    (47, 122, 'Gertie', 'Soporte', 500000),
    (48, 123, 'Cooper', 'Protagónico', 15000000),
    (48, 124, 'Dr. Amelia Brand', 'Protagónico', 10000000),
    (48, 125, 'Dr. Mann', 'Soporte', 10000000),
    (49, 5, 'Sarah Connor', 'Protagónico', 1000000),
    (49, 126, 'Kyle Reese', 'Soporte', 500000),
    (49, 4, 'Terminator (T-800)', 'Soporte', 1000000),
    (50, 127, 'Marty McFly', 'Protagónico', 2000000),
    (50, 128, 'Doc Brown', 'Soporte', 500000),
    (50, 129, 'Biff Tannen', 'Soporte', 500000);