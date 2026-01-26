# Carrera: LICENCIATURA EN INGENIERIA DE DATOS E INTELIGENCIA ARTIFICIAL
# CURSO: BASES DE DATOS RELACIONALES
# SEMESTRE: 2026 ENERO-JUNIO
# PROFESOR: DR. JUAN CARLOS GOMEZ CARRANZA
# AUTOR: AVIÑA NERI LEONARDO DANIEL
# FECHA:
# DESCRIPCION: primeras notas sobre sql y bd

# bases de datos relacionales
# - Organizan datos en tablas:
    # columnas: atributos
    # filas: registro

# SQL: lenguaje pra manejo de bd relacionales
# SQL: Structured Query Language
# implementa de forma practica el modelo relacional de bd
# existe un estandar SQL y despues cada fabricante genera su version a partir de ese estandard
# agregadno funcionalidades y caracteristicas propias (SQL Server, MySQL, Postgres, Oracle, IBM)

# SQL: DDL: Data Definition Language:  CREATE,
#      DML: DATA Manipulation Language INSERT

# SQL es un lenguaje interpretado,
# No tiene una fase de analisis de errores ni compilacion
# En vez de eso, nos conectamos al kernel (nucleo, shell) del lenguaje, que se encarga de crear y ejecutar
# cada linea de codigo ( de una por una)

# en este editor de texto escribimos scripts, (una secuencia de instrucciones) en lenguaje sql que se ejecutan
# de manera secuencial

# Con workbench estamos conectados al servidor de MySQL, el servidor a su vez esta ejecutando el
# kernel

# el DDL: crear la BD con su estructura, sus tablas y sus detalles.

# Diseño: Diagrama Relacional ER (Entidad Relacion)
# - contiene las tablas y los detalles a esas tablas
# - relaciones entre las tablas

# Ejemplo: BD de una agenda
# 1. Cuales son las tablas (entidades) importantes para gestionar la info
#        Contacto y Cita
# 2. Determinar los detalles (columnas) de cada tabla
#     Contacto: id, nombre, telefono, correo, direccion
#     Cita: hora, fecha, lugar, contacto, asunto

# 3. Detalles o propidades de cada columna dentro de cada tabla
# - Tipo de dato
# - NOT NULL, AUTO_INCREMENT, DEFAULT, CHECK,...
# 4. Cual es la relacion entre las tablas
# - Como se conectan las tablas



