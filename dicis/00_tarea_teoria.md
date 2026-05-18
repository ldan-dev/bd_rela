<!-- tarea_teoria.pdf -->

<!-- hoja 1 -->
149190 Aviña Neri Leonardo Daniel
Curso: Bases de Datos Relacionales
Carrera: Ingeniería de Datos e Inteligencia Artificial

<!-- RM: respuesta mia -->
<!-- RAI: respuesta AI -->
---- 

# 1. (2pts) Explica a detalle qué es un modelo de datos, describe a detalle al menos tres de estos modelos y da un ejemplo práctico  detallado para cada uno explicando por qué es ese tipo de modelo. (Sección 1.3.3 fundamentos_de_bases_de_datos_silberschatz.pdf)

## RM (pag 30 pdf):
el modelo de datos: una colección de herramientas
conceptuales para describir los datos, sus relaciones, su semántica y las restricciones de consistencia.
Los modelos de datos ofrecen un modo de describir el diseño de las bases de datos en los niveles físico,
lógico y de vistas.
En este texto se van a tratar varios modelos de datos diferentes. Los modelos de datos pueden clasificarse en cuatro categorías diferentes:

- Modelo relacional. El modelo relacional usa una colección de tablas para representar tanto los
datos como sus relaciones. Cada tabla tiene varias columnas, y cada columna tiene un nombre
único. El modelo relacional es un ejemplo de un modelo basado en registros. Los modelos basados en registros se denominan así porque la base de datos se estructura en registros de formato
fijo de varios tipos. Cada tabla contiene registros de un tipo dado. Cada tipo de registro define un
número fijo de campos, o atributos. Las columnas de la tabla se corresponden con los atributos del tipo de registro. El modelo de datos relacional es el modelo de datos más ampliamente usado,
y una gran mayoría de sistemas de bases de datos actuales se basan en el modelo relacional. Los
Capítulos 2 al 7 tratan el modelo relacional en detalle.

- El modelo entidad-relación. El modelo de datos entidad-relación (E-R) se basa en una percepción
del mundo real que consiste en una colección de objetos básicos, denominados entidades, y de las
relaciones entre ellos. Una entidad es una “cosa” u “objeto” del mundo real que es distinguible
de otros objetos. El modelo entidad-relación se usa mucho en el diseño de bases de datos y en el
Capítulo 6 se examina detalladamente.

- Modelo de datos orientado a objetos. El modelo de datos orientado a objetos es otro modelo de
datos que está recibiendo una atención creciente. El modelo orientado a objetos se puede considerar como una extensión del modelo E-R con los conceptos de la encapsulación, los métodos
(funciones) y la identidad de los objetos. En el Capítulo 9 se examina este modelo de datos

- Modelo de datos semiestructurados. El modelo de datos semiestructurados permite la especificación de datos donde los elementos de datos individuales del mismo tipo pueden tener diferentes conjuntos de atributos. Esto lo diferencia de los modelos de datos mencionados anteriormente, en los que cada elemento de datos de un tipo particular debe tener el mismo conjunto
de atributos. El lenguaje de marcas extensible ( XML, eXtensible Markup Language) se emplea
mucho para representar datos semiestructurados. Se estudia en el Capítulo 10.

El modelo de datos de red y el modelo de datos jerárquico precedieron cronológicamente al relacional. Estos modelos estuvieron íntimamente ligados a la implementación subyacente y complicaban la
tarea del modelado de datos. En consecuencia, se usan muy poco hoy en día, excepto en el código de
bases de datos antiguas que sigue estando en servicio en algunos lugares. Se describen brevemente en
los Apéndices A y B para los lectores interesados.


## RAI:
Un modelo de datos es un conjunto de conceptos que sirven para describir la estructura de una base de datos, lo cual incluye los datos en sí, las relaciones entre ellos y las restricciones que deben cumplirse. Estos modelos conforman una jerarquía de abstracción que permite ocultar los detalles de almacenamiento físico.

Tres tipos de modelos de datos principales son:
*   **Modelo conceptual (de alto nivel):** Dispone de conceptos muy cercanos al modo en que los usuarios perciben la información, describiendo el mundo real mediante entidades, atributos y relaciones.
    *   *Ejemplo práctico:* Diseñar cómo funciona una universidad definiendo la entidad "Estudiante" (con el atributo "Matrícula") y la entidad "Materia", conectadas por una relación llamada "Cursa". Es conceptual porque su objetivo es capturar la semántica y el significado del mundo real, de forma fácil de entender para cualquier persona, sin pensar en cómo se programará en la computadora.
*   **Modelo lógico (orientado a registros):** Sus conceptos pueden ser comprendidos por los usuarios finales, pero se organizan en estructuras directamente implementables por un Sistema Gestor de Bases de Datos (SGBD), como el modelo relacional, de red o jerárquico.
    *   *Ejemplo práctico:* El modelo relacional en el que los datos de la universidad anterior se describen mediante una tabla "Estudiantes" y una tabla "Materias", usando columnas y filas. Es un modelo lógico porque oculta detalles físicos de cómo el disco duro guarda la información, pero define una estructura matemática (tablas bidimensionales) que un software (como MySQL) sí puede implementar de forma directa.
*   **Modelo físico (de bajo nivel):** Proporciona conceptos que describen los detalles exactos de cómo se almacenan físicamente los datos en el equipo informático, dirigiéndose al personal informático experto.
    *   *Ejemplo práctico:* Determinar que la tabla "Estudiantes" se guardará en disco usando una estructura de fichero disperso (hashing) y definiendo el formato de bits de los registros. Es un modelo físico porque detalla métodos de acceso e interacción con los bloques de memoria secundaria del hardware de la computadora. *(Nota: Toda la teoría anterior ha sido extraída del documento "bases_de_datos_marques.pdf" disponible en tus fuentes, abordando de forma equivalente los temas que el ejercicio asigna al otro libro)*.

--------

# 2. (2pts) Describe a detalle los elementos básicos de una base de datos relacional: relación, atributo, dominio, tupla y atomicidad (de los atributos). Da un ejemplo práctico de cada uno de esos elementos. (Sección 2.1.1 fundamentos_de_bases_de_datos_silberschatz.pdf)

## RM: (pag 53 pdf)
Considérese la tabla cuenta de la Figura 2.1. Tiene tres cabeceras de columna: número_cuenta, nombre
_sucursal y saldo. Siguiendo la terminología del modelo relacional, se puede hacer referencia a estas
cabeceras como atributos. Para cada atributo hay un conjunto de valores permitidos, denominado dominio de ese atributo. Para el atributo nombre_sucursal, por ejemplo, el dominio es el conjunto de todos
los nombres de sucursal. Supóngase que D1 denota el conjunto de todos los números de cuenta, D2
el conjunto de todos los nombres de sucursal y D3 el conjunto de todos los saldos. Todas las filas de
cuenta deben consistir en una tupla (v1, v2, v3), donde v1 es un número de cuenta (es decir, v1 está en


## RAI:
*   **Relación:** Se basa en el concepto matemático del mismo nombre y gráficamente se percibe e implementa como una tabla bidimensional conformada por columnas y filas.
    *   *Ejemplo práctico:* Una tabla llamada `PRODUCTOS` que sirve para almacenar todo el inventario de una ferretería.
*   **Atributo:** Es el nombre asignado a una columna específica dentro de una relación (tabla).
    *   *Ejemplo práctico:* La columna `Precio` o la columna `Descripción` dentro de la tabla `PRODUCTOS`.
*   **Dominio:** Es el conjunto definido de valores legales o permitidos que pueden ser tomados por uno o varios atributos.
    *   *Ejemplo práctico:* El dominio para un "Código Postal" en México está restringido a ser un número de exactamente 5 caracteres numéricos; es decir, no se permiten letras ni palabras.
*   **Tupla:** Es cada una de las filas (o registros) que componen una relación.
    *   *Ejemplo práctico:* Una fila completa que representa un producto específico en la ferretería, como por ejemplo: `{Código: 123, Descripción: "Martillo", Precio: 150.00}`.
*   **Atomicidad (Atributos atómicos o normalizados):** Es una propiedad que indica que los dominios son escalares, lo que significa que en la intersección de cada fila con cada columna (en cada tupla), el atributo debe tomar un solo valor individual, evitando grupos repetitivos.
    *   *Ejemplo práctico:* Si en un atributo `Teléfonos_de_contacto` de un cliente intentamos guardar "555-1234, 555-9876" en la misma celda, se rompe la atomicidad. Para ser atómico, cada celda debe guardar un único teléfono.

-------
# 3. (2pts) Describe a detalle cada uno de los tipos de llaves (claves) que se encuentran en una base de datos relacional: súper llave, llave candidata, llave primaria, llave alternativa y llave foránea (externa). Da un ejemplo práctico de cada una de ellas. (Sección 2.1.3 fundamentos_de_bases_de_datos_silberschatz.pdf)

## RM (pag 57 pdf):

## RAI:
*   **Súper llave (Superclave):** Es un atributo o un conjunto de atributos que logran identificar de modo único a cada una de las tuplas (filas) dentro de una relación.
    *   *Ejemplo práctico:* En una tabla de ciudadanos, la combinación `(CURP, Nombre, Fecha_Nacimiento)` es una súper llave porque no existirán dos filas con esa combinación idéntica, aunque tenga atributos sobrantes para lograr dicha identificación.
*   **Llave candidata:** Es una superclave que cumple con la propiedad de irreducibilidad (o minimalidad); es decir, si se le quita algún atributo del conjunto, pierde la capacidad de identificar de forma única.
    *   *Ejemplo práctico:* En la misma tabla, tanto el atributo `(CURP)` por sí solo, como el atributo `(Numero_Pasaporte)` por sí solo, son llaves candidatas.
*   **Llave primaria:** Es aquella llave candidata que el diseñador de la base de datos ha escogido específicamente para ser la identificadora oficial y única de las tuplas de la relación.
    *   *Ejemplo práctico:* De las dos opciones anteriores, la empresa decide establecer la `CURP` como la llave primaria de la tabla ciudadanos.
*   **Llave alternativa:** Son todas aquellas llaves candidatas que no fueron elegidas para ser la llave primaria.
    *   *Ejemplo práctico:* Dado que la `CURP` se eligió como primaria, el `Numero_Pasaporte` se convierte en una llave alternativa.
*   **Llave foránea (externa o ajena):** Es un atributo (o conjunto de atributos) de una relación, cuyos valores deben coincidir obligatoriamente con los valores existentes en la llave primaria de otra relación (o a veces de la misma tabla) para poder establecer una referencia cruzada o relación entre los datos.
    *   *Ejemplo práctico:* En la tabla de clientes bancarios se agrega una columna `Codigo_Sucursal`. Este atributo es una llave foránea que hace referencia a la llave primaria `Codigo_Sucursal` en la tabla principal de SUCURSALES.

-------
# 4. (2pts) Describe a detalle las diferentes reglas de integridad en el modelo relacional: integridad de nulos, integridad de entidades, integridad de dominio, integridad referencial, reglas de negocio. Da un ejemplo práctico de cada una de ellas. (Sección 2.4 bases_de_datos_marques.pdf)

## RM (pag 33 pdf):

## RAI:
*   **Integridad de nulos (Nulos):** Establece que un nulo representa la ausencia de información o el desconocimiento de un valor; debe tratarse de forma special porque no significa "cero" ni "cadena vacía".
    *   *Ejemplo práctico:* Un paciente entra a urgencias de un hospital en estado inconsciente y no lleva identificación. Su atributo `Nombre` tendrá un valor nulo temporalmente.
*   **Integridad de entidades:** Dicta que en una relación base, ninguno de los atributos que conforman la clave primaria puede llegar a ser nulo. Permitirlo contradeciría el hecho de que esa clave sirve para identificar las filas de forma única.
    *   *Ejemplo práctico:* Al intentar registrar un nuevo automóvil en un padrón vehicular, el sistema jamás permitirá que la `Matricula` (Placa), siendo la llave primaria, se guarde en blanco o nula.
*   **Integridad de dominio (Restricciones de dominio):** Requiere que todos los valores insertados en un atributo pertenezcan al conjunto de valores permitidos (dominio) definidos para esa columna.
    *   *Ejemplo práctico:* Si el atributo `Mes_de_Nacimiento` está configurado para aceptar valores enteros del 1 al 12, el sistema arrojará un error de integridad si se intenta insertar el valor "13" o la letra "A".
*   **Integridad referencial:** Se aplica a las claves ajenas (foráneas) y exige que los valores insertados en ellas coincidan forzosamente con algún valor existente en la clave primaria de la tabla referenciada, o bien, que sean completamente nulos.
    *   *Ejemplo práctico:* Si se elabora una factura asignándola al `Id_Vendedor = 50`, debe existir forzosamente el vendedor con identificador 50 guardado en la tabla de Vendedores.
*   **Reglas de negocio:** Son restricciones adicionales y específicas a nivel corporativo que aseguran que los datos reflejan las políticas y la estrategia de funcionamiento particulares de una empresa.
    *   *Ejemplo práctico:* Un banco tiene una política que establece que una persona no puede recibir un crédito si es menor de 18 años; la base de datos puede restringir esta operación.


-------
# 5. (2pts) Describe a detalle las principales ventajas y desventajas (inconvenientes) de los sistemas gestores de bases de datos (DBMS). Da un ejemplo práctico de cada una de esas funcionalidades, ventajas y desventajas. (Sección 1.5 bases_de_datos_marques.pdf)

## RM (pag 17 pdf):

## RAI:
**Ventajas principales:**
*   **Control sobre la redundancia y consistencia de datos:** Al integrar archivos, elimina copias múltiples innecesarias de la misma información. Si se actualiza un dato, cambia globalmente.
    *   *Ejemplo práctico:* Un alumno cambia su domicilio; solo se actualiza en el sistema general de la universidad y automáticamente el servicio médico, caja y biblioteca ven la nueva dirección, evitando inconsistencias.
*   **Compartición de datos:** La información es un recurso global de la empresa que múltiples departamentos pueden usar y aprovechar simultáneamente.
    *   *Ejemplo práctico:* Tanto el área de compras como el de ventas acceden a la misma base de datos para revisar el inventario en tiempo real.
*   **Mejora en la seguridad:** El SGBD restringe acciones ante usuarios no autorizados mediante controles precisos de acceso a nivel operativo.
    *   *Ejemplo práctico:* Una persona de recursos humanos puede consultar y actualizar el salario de un empleado, pero una recepcionista solo puede consultar la extensión telefónica, estando bloqueada para ver o alterar el salario.
*   **Aumento de la concurrencia y recuperación de fallos:** Gestiona múltiples usuarios a la vez evitando conflictos de sobreescritura, y resguarda datos ante caídas de hardware o software sin pérdida catastrófica.
    *   *Ejemplo práctico:* Dos personas compran un boleto en Ticketmaster al mismo segundo; la concurrencia evita que a ambos se les venda el mismo asiento. Si justo ahí se va la luz, el SGBD recupera la transacción sin alterar el saldo.

**Desventajas (Inconvenientes) principales:**
*   **Alta complejidad y tamaño:** Son paquetes de software enormes y sofisticados, por lo que aprovecharlos y gestionarlos requiere un dominio profundo.
    *   *Ejemplo práctico:* Se necesita personal altamente especializado (como un Administrador de Base de Datos certificado) simplemente para realizar ajustes de rendimiento y programar mantenimientos, lo cual no ocurre en hojas de cálculo simples.
*   **Costos económicos elevados (de SGBD y equipamiento):** Los SGBD para uso empresarial requieren grandes inversiones en licencias, mantenimiento y máquinas (servidores) poderosas, además de un alto costo por migrar desde sistemas viejos.
    *   *Ejemplo práctico:* Adquirir una licencia de Oracle corporativa y servidores dedicados solo para operar el SGBD puede representar una inversión de decenas o cientos de miles de euros para una compañía.
*   **Vulnerabilidad ante fallos centralizados:** Como todo está agrupado mediante un SGBD como interfaz, si el servidor central se avería severamente o sufre un ataque de corrupción profunda, se paraliza la organización entera.
    *   *Ejemplo práctico:* Si el SGBD central de una cadena de supermercados sufre una caída total y no hay un mecanismo distribuido redundante que reaccione a tiempo, las cajas de cobro de todas las sucursales del país se paralizan al mismo tiempo.