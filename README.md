# CleanConnect

## Miembros del grupo L8-AM-3

1. Rodríguez Ortiz, David
2. Pérez Dot, Pol
3. Rodríguez González, Gerard
4. Ruiz Núñez, Manuel

---

## 1. Introducción al problema
Hoy en día, el ritmo de vida que llevamos y las jornadas de trabajo eternas hacen que las familias y los profesionales independientes no tengan tiempo libre. De toda la vida, contratar a alguien para limpiar en casa siempre ha sido gracias a recomendaciones de conocidos o gracias a agencias cuyas comisiones son altísimas. Al final de todo, es un sector donde hay muchísimo trabajo en negro, los precios nunca están fijados y cuesta la misma vida dar con alguien, establecer confianza y hallar huecos donde la persona esté disponible.

En cuanto a los clientes, los principales problemas son la falta de confianza para meter a una persona ajena en tu casa, lo difícil que es encontrar a alguien disponible a las horas que te interesan, tener que pagar siempre en efectivo y no tener ningún tipo de referencia o descripción sobre la actitud de la persona.

En cuanto a los profesionales, se encuentran con que les cuesta bastante dar con clientes fijos, sufren impagos o cancelaciones a última hora, pierden muchísimo tiempo entre casa y casa, y encima no tienen herramientas profesionales para organizarse en el día a día.

Para solucionar todo esto proponemos el proyecto CleanConnect, que busca digitalizar y estructurar este sector mediante una aplicación móvil y web al estilo de Uber. La plataforma servirá de intermediaria para asegurar que los clientes puedan encontrar a alguien rápido de manera sencilla, ver perfiles con identidad verificada, consultar opiniones con estrellas y comentarios, y pagar de forma segura. Mientras tanto, a los profesionales les garantiza flexibilidad de horarios, cobrar siempre de manera segura, gestionar su agenda fácilmente e ir construyendo su propia reputación en el sector.

---


## 2. Glosario de términos
-)Usuario: Representa a cualquier persona registrada en la plataforma (cliente, trabajador o administrador). Almacena los datos de perfil básicos (nombre y teléfono), las credenciales de acceso (email y contraseña) y permite crear mensajes.

-)Cliente: Usuarios que contratan los servicios de limpieza y pueden abrir incidencias y escribir reseñas. Además de los datos de perfil de un usuario, se almacena su dirección.

-)Trabajador: Representa a los profesionales que ofrecen sus servicios en la plataforma. Incluye sus datos personales (añadiendo su dni), el estado de validación de su cuenta, zona de trabajo, tarifa horaria y además puede tener especialidades.

-)Administrador: Representa al personal interno encargado de la gestión y supervisión de la plataforma. Almacena sus datos de acceso y es capaz de validar las cuentas de los trabajadores, gestionar las especialidades y gestionar las incidencias reportadas.

-)Especialidad: Representa los distintos tipos de limpieza que se ofrecen. Sirve para categorizar las habilidades del trabajador y facilitar la búsqueda al cliente y está compuesta por un nombre y una descripción.

-)Servicio: Es la entidad principal de la plataforma. Representa la reserva de un trabajo de limpieza concreto entre un cliente y un trabajador, guardando la fecha y hora de inicio y de fin, el estado (PENDIENTE, EN_PROCESO, FINALIZADO o CANCELADO) y el coste total. El servicio emite una factura, pertenece a una especialidad, puede generar un chat y puede haber una reseña sobre dicho servicio.

-)Reseña: Guarda la valoración que realiza un cliente al terminar el servicio. Incluye una puntuación en estrellas (1-5), una fecha y un comentario para construir la reputación pública del profesional.

-)Incidencia: Registra los problemas reportados por un cliente asociados a un servicio para que el administrador pueda gestionarlos, mediar y resolverlos, pudiendo existir un chat que atienda a dicha incidencia. Esta contiene un asunto, una descripción, un estado (ABIERTA, EN_REVISION o RESUELTA), una fecha de apertura y otra de resolución (esta última es opcional).

-)Factura: Almacena los datos del pago y del comprobante de cada servicio realizado. Registra la fecha de pago (opcional) y si este se ha realizado ya.

-)Chat: Sala de comunicación vinculada obligatoriamente a un servicio y que puede atender a una incidencia. Agrupa la conversación activa entre los usuarios implicados, registrando su estado de actividad y fecha de creación y está compuesta por mensajes.

-)Mensaje: Interacción individual enviada dentro de un chat. Incluye la fecha y hora de envío, el contenido del texto intercambiado entre los usuarios y si ha sido leído o no.
  
---

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01. Gestión de usuarios
Como usuario del sistema

Quiero gestionar mis datos personales y de acceso

Para identificarme y autenticarme correctamente dentro de la plataforma

#### R.G.02. Gestión de administradores del sistema
Como administrador del sistema

Quiero gestionar las cuentas y perfiles de los administradores

Para garantizar la supervisión y mantenimiento de la plataforma

#### R.G.03. Gestión de clientes
Como cliente

Quiero gestionar una cuenta y un perfil de cliente

Para poder contratar los servicios de limpieza de un trabajador

#### R.G.04. Gestión de trabajadores
Como trabajador

Quiero gestionar una cuenta y un perfil de trabajador

Para ofrecer mis servicios y poder ser contratado por un cliente

#### R.G.05. Gestión de especialidades
Como administrador del sistema

Quiero gestionar las especialidades de limpieza disponibles

Para categorizar los servicios que pueden ofrecer los trabajadores

#### R.G.06. Gestión de servicios
Como cliente o trabajador

Quiero gestionar las reservas de servicios de limpieza

Para coordinar la asistencia del profesional al domicilio

#### R.G.07. Gestión de reseñas
Como cliente

Quiero gestionar las reseñas sobre los trabajadores

Para construir la reputación pública de los profesionales

#### R.G.08. Gestión de incidencias
Como administrador del sistema o cliente

Quiero gestionar las incidencias reportadas 

Para resolver mediaciones y disputas de forma justa

#### R.G.09. Gestión de chats
Como usuario

Quiero gestionar la apertura y estado de las salas de chat asociadas a un servicio

Para mantener un canal de comunicación activo y organizado sobre el trabajo a realizar

#### R.G.10. Gestión de mensajes
Como usuario
  
Quiero gestionar los mensajes enviados dentro de un chat

Para intercambiar detalles específicos sobre la ejecución del servicio

#### R.G.11. Gestión de facturas
Como administrador del sistema

Quiero gestionar las facturas de los servicios de los clientes

Para garantizar el cobro correcto y permitir la consulta del historial de pagos 

---
  
### 3.2. Usuarios del sistema

-)Cliente: Usuarios que contratan los servicios de limpieza y pueden abrir incidencias y escribir reseñas. Además de los datos de perfil de un usuario, se almacena su dirección.

-)Trabajador: Representa a los profesionales que ofrecen sus servicios en la plataforma. Incluye sus datos personales (añadiendo su dni), el estado de validación de su cuenta, zona de trabajo, tarifa horaria y además puede tener especialidades.

-)Administrador: Representa al personal interno encargado de la gestión y supervisión de la plataforma. Almacena sus datos de acceso y es capaz de validar las cuentas de los trabajadores, gestionar las especialidades y gestionar las incidencias reportadas.


## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### RF.01. Suma total de los importes de los pagos
Consulta para calcular la suma de los importes totales de las facturas (usando el atributo importeTotal) que están marcadas como pagadas (pagada = true).   

#### RF.02. Listado de clientes con más servicios 
Consulta para obtener un listado de clientes (mostrando su nombre y dirección) ordenados de forma descendente por el número total de servicios que han contratado en la plataforma y que aparezca este número.   

#### RF.03. Trabajadores mejor valorados por especialidad
Consulta para listar el nombre, DNI y tarifaHora de los trabajadores, ordenados por la nota media de la puntuacion de sus reseñas, filtrando exclusivamente por una especialidad concreta.   

#### RF.04. Servicios finalizados con facturas pendientes
Consulta para obtener los servicios cuyo estado sea FINALIZADO, pero cuya factura asociada mantenga el campo pagada en falso, mostrando el email y teléfono del cliente deudor para poder contactarle.   

#### RF.05. Historial de incidencias de un trabajador
Consulta para listar todas las incidencias (mostrando asunto, estado y fechaApertura) asociadas a los servicios que ha realizado un trabajador específico a lo largo del tiempo.   

#### RF.06. Mensajes no leídos en chats activos
Consulta para obtener el contenido y fechaHora de los mensajes que tienen el atributo leido en falso, pertenecientes únicamente a chats cuyo campo activo sea verdadero, indicando a qué servicio pertenecen.   

#### RF.07. Productividad de administradores en incidencias
Consulta para listar el nombre de cada administrador junto con el recuento total de incidencias que han gestionado y que se encuentran actualmente en estado RESUELTA, evaluando así su volumen de resolución.    

#### RF.08. Ingresos y servicios finalizados por especialidad
Consulta para obtener el nombre de cada especialidad junto con el número total de servicios finalizados y la suma de los importes recaudados (usando el atributo costeTotal) de aquellos cuya factura asociada figure como pagada (pagada = true), ordenados de mayor a menor recaudación.

#### RF.09. Ranking de trabajadores validados por valoración media
Consulta para listar el nombre, DNI y zona de trabajo de los trabajadores validados (validado = true), junto con la puntuación media y el número total de reseñas obtenidas en sus servicios finalizados, ordenados de forma descendente por su nota media.

#### RF.10. Oferta de trabajadores validados y tarifa media por especialidad y zona
Consulta para obtener el nombre de cada especialidad y la zona de trabajo junto con el número de trabajadores validados (validado = true) que la ofrecen y su tarifa por hora media, ordenados alfabéticamente por especialidad y zona.

#### RF.11. Chats activos de mediación en incidencias sin resolver
Consulta para listar el identificador del chat, su fecha de creación, el asunto y estado de la incidencia asociada, el nombre del cliente que la abrió y el nombre del administrador asignado, filtrando únicamente los chats activos (activo = true) vinculados a incidencias en estado ABIERTA o EN_REVISION.

#### RF.12. Trazabilidad de respuestas en conversaciones de servicios
Consulta para obtener los mensajes que responden a otro mensaje previo (mensajeAnteriorId no nulo), mostrando el identificador del servicio asociado al chat, el contenido y autor del mensaje original, y el contenido, autor y fechaHora del mensaje de respuesta, ordenados cronológicamente.

### 4.1.1. Requisitos de información

#### R.I.01 Información sobre especialidades
Como administrador del sistema,

quiero almacenar la siguiente información sobre las especialidades de limpieza:

  -)El nombre y la descripción de la especialidad.

  -)El número de trabajadores asignados a cada especialidad.

Para categorizar las habilidades de los trabajadores y analizar la oferta de servicios de la plataforma.


#### R.I.02 Información sobre clientes
Como administrador del sistema o trabajador,

quiero almacenar la siguiente información sobre los clientes:

  -)Datos personales y de contacto heredados de usuario (nombre, email y teléfono).

  -)Dirección postal completa de su domicilio.

Para identificar al cliente y coordinar la localización de los servicios de limpieza contratados.


#### R.I.03 Información sobre trabajadores
Como cliente o administrador del sistema,

quiero almacenar la siguiente información sobre los trabajadores:

  -)Datos personales y de contacto heredados de usuario (nombre, email y teléfono).

  -)Documento nacional de identidad y tarifa por hora.

  -)Zona de trabajo y especialidades asignadas.

  -)Nota media de valoraciones calculada.

Para evaluar el perfil del profesional y permitir su selección en las búsquedas de la plataforma.


#### R.I.04 Información sobre administrador
Como administrador del sistema,

quiero almacenar la siguiente información sobre el personal interno:

  -)Datos personales y de contacto heredados de usuario (nombre, email, contraseña y teléfono).

Para gestionar, validar cuentas y supervisar el funcionamiento seguro del sistema.


#### R.I.05 Información sobre historial de reservas
Como cliente o trabajador,

quiero almacenar la siguiente información sobre los servicios de limpieza:

  -)Fecha y hora de inicio y fin, y coste total del servicio.

  -)Estado actual de la reserva según los valores del servicio (Pendiente, En_Proceso, Finalizado o Cancelado).

  -)Vínculo con el cliente que solicita, el trabajador asignado y la especialidad contratada.

Para llevar el seguimiento, control y trazabilidad del historial de reservas pasadas y futuras.


#### R.I.06 Información sobre valoraciones y reseñas
Como cliente o trabajador,

quiero almacenar la siguiente información sobre las valoraciones de los servicios:

  -)Puntuación en estrellas (valor numérico entero) y comentario descriptivo redactado por el cliente.

  -)Fecha de publicación de la reseña.

  -)Servicio completado al que está vinculada la reseña.

Para construir y verificar la reputación pública de los profesionales en el sector.


#### R.I.07 Información sobre incidencias
Como administrador del sistema,

quiero almacenar la siguiente información sobre los problemas reportados:

  -)Asunto, descripción detallada y fecha de apertura de la incidencia.

  -)Estado de la incidencia según los valores del sistema (Abierta, En_Revisión o Resuelta) y la fecha de resolución si procede.

  -)Cliente emisor que reporta el problema y servicio afectado asociado.

Para tramitar la resolución de disputas, gestionar mediaciones y retener pagos si procede.


#### R.I.08 Información sobre facturas y pagos
Como cliente o administrador del sistema,

quiero almacenar la siguiente información sobre los pagos y comprobantes:

  -)Estado del pago (indicador de si está pagada o no mediante valor booleano) y su fecha (opcional).

  -)Servicio al que corresponde la factura.

Para disponer de justificantes de cobro, aplicar descuentos y consultar el historial de transacciones.


#### R.I.09 Información sobre mensajes
Como usuario,

quiero almacenar la siguiente información sobre las interacciones del chat:

  -)Fecha y hora exacta de envío y contenido o texto del mensaje.

  -)Indicador de lectura del mensaje.

  -)Usuario emisor, mensaje anterior al que responde (si procede) y el chat (vinculado a un servicio y, opcionalmente, a una incidencia) al que pertenece la conversación.

Para mantener la trazabilidad de la comunicación previa y posterior a la ejecución del servicio.

---

### 4.1.2. Reglas de negocio
#### R.N.01. Cambios y cancelaciones de reservas
Como administrador del sistema,

quiero que los clientes puedan modificar o cancelar la reserva sin coste hasta 12 horas antes del inicio previsto, para dar flexibilidad al cliente sin perjudicar el tiempo reservado del trabajador. Si el servicio se cancela con menos de 12 horas, se cobrará al cliente 1 hora de servicio como penalización.

Pruebas de aceptación:

-)Comprobar que si el usuario cancela con más de 12 horas de antelación respecto a la fecha y hora de inicio, el estado del servicio cambia a "CANCELADO" sin generar ningún cargo adicional al cliente.

-)Verificar que si el usuario cancela con menos de 12 horas de antelación, el sistema registra el estado "CANCELADO" y añade automáticamente a la factura un cargo equivalente a la tarifa de 1 hora del trabajador.

#### R.N.02. Restricción de reseñas
Como administrador del sistema,

quiero que solo se pueda redactar una reseña si existe un servicio vinculado entre el cliente y el trabajador cuyo estado sea FINALIZADO, para evitar valoraciones falsas o manipulación de la reputación.

Pruebas de aceptación:

-)Verificar que el sistema permite registrar una reseña únicamente si el servicio asociado tiene el estado "FINALIZADO".

-)Comprobar que el sistema bloquea y muestra un error si se intenta valorar un servicio en estado "PENDIENTE", "EN_PROCESO" o "CANCELADO".

-)Confirmar que el cliente que intenta publicar la reseña es exactamente el mismo usuario que figura como contratante del servicio.
 
#### R.N.03. Suspensión por baja calificación
Como administrador del sistema,

quiero que si la nota media de un trabajador cae por debajo de 2.0 estrellas (tras acumular al menos 5 reseñas asociadas), su perfil pase automáticamente a un estado de suspensión (no validado), para garantizar unos estándares mínimos de calidad en la plataforma.

Pruebas de aceptación:

-)Comprobar que el sistema recalcula la nota media del trabajador dinámicamente tras la inserción de una nueva reseña.

-)Verificar que si un trabajador tiene menos de 5 reseñas en total, su perfil permanece activo independientemente de si su nota media es inferior a 2.0.

-)Confirmar que en el momento en que un trabajador alcanza 5 o más reseñas y su nota media resulta inferior a 2.0, el sistema bloquea su perfil impidiendo que aparezca en el catálogo y reciba nuevas contrataciones.

#### R.N.04. Retención de cobro por incidencia
Como administrador del sistema,

quiero que si hay una incidencia abierta sobre un servicio, la factura asociada mantenga su estado de no pagado, para evitar transferir dinero al trabajador hasta que el conflicto sea resuelto por el administrador.

Pruebas de aceptación:

-)Verificar que al registrarse una incidencia (estado "ABIERTA" o "EN_REVISION") vinculada a un servicio, el sistema impide que el atributo pagada de la factura asociada pase a verdadero.

-)Comprobar que cuando el administrador cambia el estado de la incidencia a "RESUELTA", el sistema libera el bloqueo y permite marcar la factura como pagada para efectuar la liquidación.

#### R.N.05. Rebaja del primer servicio
Como administrador del sistema,

quiero que el primer servicio que contrate un cliente cuente con un 50% de descuento del coste total, para garantizar una buena primera experiencia en CleanConnect.

Pruebas de aceptación:

-)Comprobar que si el cliente no tiene ningún servicio finalizado en su historial, el coste total del servicio (y el importe total en la factura) se reduzcan un 50%.

-)Verificar que si el cliente ya cuenta con servicios finalizados previos, el sistema no aplica ninguna reducción y el importe total de la factura no cambie.

#### R.N.06. Validación obligatoria de trabajadores
Como administrador del sistema,

quiero que un trabajador solo pueda recibir solicitudes de contratación si su identidad ha sido validada y asociada correctamente en el sistema, garantizando la seguridad de los clientes.

Pruebas de aceptación:

-)Comprobar que un trabajador sin validación de identidad no es devuelto en las consultas de búsqueda de profesionales realizadas por los clientes.

-)Verificar que, de forma inmediata tras la aprobación manual del administrador, el perfil del trabajador se vuelve visible en su especialidad y habilitado para reservas.


---

### 4.2. Mapa de historias de usuario (opcional)
<p align="center">
  <img src="imagenes/Mapa de Historias de Usuario.jpg" alt="Mapa de Historias de Usuario" width="100%">
</p>

---

### 4.3. Requisitos no funcionales (opcional)

#### R.N.F. 01. Tiempo de respuesta en búsquedas

Como cliente,

quiero que el tiempo de respuesta al filtrar trabajadores sea menor a 2 segundos con hasta 1000 usuarios concurrentes,

para mejorar la experiencia de uso y evitar la frustración en la navegación.


#### R.N.F. 02. Protección y control de acceso

Como administrador,

quiero que las contraseñas se almacenen cifradas y los datos personales estén protegidos con control de acceso por roles,

para cumplir con la Ley de Protección de Datos y garantizar la privacidad de los usuarios.


#### R.N.F. 03. Disponibilidad del servicio

Como administrador,

quiero que la aplicación esté disponible a todas horas,

para facilitar las contrataciones de servicios de limpieza en cualquier momento.


#### R.N.F. 04. Compatibilidad web

Como usuario,

quiero poder usar la plataforma desde navegadores web estándar,

para poder acceder a la aplicación desde cualquier dispositivo y navegador.


#### R.N.F. 05. Seguridad en el procesamiento de pagos

Como cliente,

quiero que el procesamiento de pagos se realice mediante una pasarela externa certificada,

para garantizar que los datos bancarios no sean almacenados en los servidores de la plataforma.

---

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML
<img src="imagenes/modelado conceptual.png" alt="Modelado conceptual del trabajo" width="1001">

### 5.2. Escenarios de prueba

#### Escenario de prueba 1: Servicio finalizado y reseñado (Flujo Exitoso)
Representa la contratación, ejecución y valoración satisfactoria de un servicio.

- **Usuarios:** Marta Gómez (`c1`) contrata a Ana Torres (`t1`), trabajador validado que ofrece la especialidad Limpieza general (`esp1`).
- **Servicio:** Se crea `s1` para Marta y Ana con inicio el 5 de octubre de 2026 a las 09:00, fin a las 11:00, estado `Finalizado`, especialidad Limpieza general y coste total de 24,00 €.
- **Factura:** Se genera `f1` asociada a `s1`, con fecha de pago 6 de octubre de 2026 y atributo `pagada = true`.
- **Chat y reseña:** Se crea `ch6`, asociado a `s1`, con los mensajes `m13` de Marta y `m14` de Ana. Al estar `s1` en estado `Finalizado`, Marta puede publicar `r1`, con puntuación 5 y comentario "Todo impecable, muy puntual.", cumpliendo RN-02.

Diagrama de objetos UML del escenario 1:

<p align="center">
  <img src="imagenes/escenario1f.png" alt="Diagrama UML del escenario exitoso" width="1000">
</p>

#### Escenario de prueba 2: Incidencia abierta y retención de cobro (Flujo con Disputa)
Valida la apertura de una disputa asociada a un servicio, la gestión por un administrador y la retención del cobro.

- **Usuarios:** Elena Navarro (`c2`) contrató a Ana Torres (`t1`) para el servicio `s18`, de Limpieza general.
- **Servicio y factura:** `s18` se realizó del 20 al 20 de noviembre de 2026, tiene estado `Finalizado` y coste total de 24,00 €. Su factura `f18` tiene `pagada = false` y ninguna fecha de pago.
- **Incidencia:** Elena abre `inc1`, con asunto `Trabajo incompleto`, descripción "No se limpió el baño durante el servicio." y estado `Abierta`. Ana fue vinculada al servicio y Lucía Fernández (`a1`) queda asignada como administradora.
- **Retención y mediación:** RN-04 impide pagar `f18` mientras `inc1` permanezca abierta. Se activa `ch3`, vinculado a `s18` y a `inc1`, para la comunicación con el administrador.
- **Mensajes:** Elena envía `m6` informando del problema, Lucía responde con `m7`, y Ana responde posteriormente con `m8`. En el diagrama, `m7` responde a `m6` y `m8` responde a `m7`, usando la relación `mensajeAnteriorId`.

Diagrama de objetos UML del escenario 2:

<p align="center">
  <img src="imagenes/escenario2f.png" alt="Diagrama UML del escenario con disputa" width="1000">
</p>

## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

| Requisito / Elemento | Usuario | Cliente | Trabajador | Administrador | Especialidad | Servicio | Reseña | Incidencia | Factura | Chat | Mensaje | contrataA | tiene | perteneceA | emite | abre | gestiona | asociadaA | atiende | genera | sobre | escribe | contiene | respondeA | Requisito 1 | Requisito 2 | Requisito 3 | Requisito 4 | Requisito 5 | Requisito 6 |
| :------------------- | :-----: | :-----: | :--------: | :-----------: | :----------: | :------: | :----: | :--------: | :-----: | :--: | :-----: | :-------: | :---: | :--------: | :---: | :--: | :------: | :-------: | :-----: | :----: | :---: | :-----: | :------: | :-------: | :----: | :----: | :----: | :----: | :----: | :----: |
| **R.I.01**           |         |         |     X      |               |      X       |          |        |            |         |      |         |           |   X   |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **R.I.02**           |    X    |    X    |            |               |              |          |        |            |         |      |         |           |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **R.I.03**           |    X    |         |     X      |               |      X       |    X     |   X    |            |         |      |         |     X     |   X   |            |       |      |          |           |         |        |   X   |         |          |           |        |        |        |        |        |        |
| **R.I.04**           |    X    |         |            |       X       |              |          |        |            |         |      |         |           |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **R.I.05**           |         |    X    |     X      |               |      X       |    X     |        |            |         |      |         |     X     |       |     X      |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **R.I.06**           |         |    X    |            |               |              |    X     |   X    |            |         |      |         |           |       |            |       |      |          |           |         |        |   X   |    X    |          |           |        |        |        |        |        |        |
| **R.I.07**           |         |    X    |            |       X       |              |    X     |        |     X      |         |      |         |           |       |            |       |  X   |    X     |     X     |         |        |       |         |          |           |        |        |        |        |        |        |
| **R.I.08**           |         |         |            |               |              |    X     |        |            |    X    |      |         |           |       |            |   X   |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **R.I.09**           |    X    |         |            |               |              |    X     |        |     X      |         |  X   |    X    |           |       |            |       |      |          |           |    X    |   X    |       |    X    |    X     |     X     |        |        |        |        |        |        |
| **RF.01**            |         |         |            |               |              |          |        |            |    X    |      |         |           |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.02**            |    X    |    X    |            |               |              |    X     |        |            |         |      |         |     X     |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.03**            |    X    |         |     X      |               |      X       |    X     |   X    |            |         |      |         |     X     |   X   |     X      |       |      |          |           |         |        |   X   |         |          |           |        |        |        |        |        |        |
| **RF.04**            |    X    |    X    |            |               |              |    X     |        |            |    X    |      |         |     X     |       |            |   X   |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.05**            |         |         |     X      |               |              |    X     |        |     X      |         |      |         |     X     |       |            |       |      |          |     X     |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.06**            |         |         |            |               |              |    X     |        |            |         |  X   |    X    |           |       |            |       |      |          |           |         |   X    |       |         |    X     |           |        |        |        |        |        |        |
| **RF.07**            |    X    |         |            |       X       |              |          |        |     X      |         |      |         |           |       |            |       |      |    X     |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.08**            |         |         |            |               |              |    X     |        |            |    X    |      |         |           |       |            |   X   |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.09**            |         |         |            |               |      X       |          |        |            |         |      |         |           |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.10**            |         |         |     X      |               |              |          |        |            |         |      |         |           |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.11**            |         |         |            |               |              |          |        |     X      |         |      |         |           |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **RF.12**            |         |         |            |               |              |          |        |            |         |      |    X    |           |       |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |        |
| **R.N.01**           |         |    X    |     X      |               |              |    X     |        |            |    X    |      |         |     X     |       |            |   X   |      |          |           |         |        |       |         |          |           |   X    |        |        |        |        |        |
| **R.N.02**           |         |    X    |            |               |              |    X     |   X    |            |         |      |         |     X     |       |            |       |      |          |           |         |        |   X   |    X    |          |           |        |   X    |        |        |        |        |
| **R.N.03**           |         |         |     X      |               |              |    X     |   X    |            |         |      |         |     X     |       |            |       |      |          |           |         |        |   X   |         |          |           |        |        |   X    |        |        |        |
| **R.N.04**           |         |    X    |            |       X       |              |    X     |        |     X      |    X    |      |         |           |       |            |   X   |  X   |    X     |     X     |         |        |       |         |          |           |        |        |        |   X    |        |        |
| **R.N.05**           |         |    X    |            |               |              |    X     |        |            |    X    |      |         |     X     |       |            |   X   |      |          |           |         |        |       |         |          |           |        |        |        |        |   X    |        |
| **R.N.06**           |         |         |     X      |       X       |      X       |    X     |        |            |         |      |         |     X     |   X   |            |       |      |          |           |         |        |       |         |          |           |        |        |        |        |        |   X    |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

  -Usuario(!id, #email, contraseña, nombre, telefono)
  
  -Administrador(!id, @usuarioId)
  
  -Cliente(!id, @usuarioId, direccion)
  
  -Trabajador(!id, @usuarioId, #dni, tarifaHora, validado, zonaTrabajo)
  
  -Especialidad(!id, #nombre, descripcion)
  
  -TrabajadorEspecialidad(!id, #(@trabajadorId, @especialidadId))
    
  -Servicio(!id, @clienteId, @trabajadorId, @especialidadId, estadoServicio(PENDIENTE, EN_PROCESO, FINALIZADO, CANCELADO), fechaInicio, fechaFin, costeTotal)
  
  -Factura(!id, #@servicioId, fechaPago, pagada)
  
  -Resena(!id, #@servicioId, @clienteId, puntuacion, comentario, fecha)
    
  -Incidencia(!id, @servicioId, @clienteId, @administradorId, estadoIncidencia(ABIERTA, EN_REVISION, RESUELTA), asunto, descripcion, fechaApertura, fechaResolucion)
  
  -Chat(!id, @servicioId, #@incidenciaId, fechaCreacion, activo)
  
  -Mensaje(!id, @chatId, @usuarioId, @mensajeAnteriorId, contenido, fechaHora, leido)
  

### 7.1.  Justificación de la estrategia de transformación de jerarquías

- si se identificaron jerarquías en el MC.


### 8. Matriz de trazabilidad MC/SQL (opcional):

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

| Elemento SQL | Usuario | Administrador | Cliente | Trabajador | Especialidad | Servicio | Reseña | Incidencia | Factura | Chat | Mensaje | contrataA | tiene | perteneceA | emite | abre | gestiona | asociadaA | atiende | genera | sobre | escribe | contiene | respondeA | R.N.01 | R.N.02 | R.N.03 | R.N.04 | R.N.05 | R.N.06 |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| TABLA `Usuarios` | X | | | | | | | | | | | | | | | | | | | | | | | | | | | | | |
| TABLA `Administradores` | X | X | | | | | | | | | | | | | | | | | | | | | | | | | | | | |
| TABLA `Clientes` | X | | X | | | | | | | | | | | | | | | | | | | | | | | | | | | |
| TABLA `Trabajadores` | X | | | X | | | | | | | | | | | | | | | | | | | | | | | | | | |
| TABLA `Especialidades` | | | | | X | | | | | | | | | | | | | | | | | | | | | | | | | |
| TABLA `TrabajadorEspecialidad` | | | | X | X | | | | | | | | X | | | | | | | | | | | | | | | | | |
| TABLA `Servicios` | | | X | X | X | X | | | | | | X | | X | | | | | | | | | | | | | | | | |
| TABLA `Incidencias` | | X | X | | | X | | X | | | | | | | | X | X | X | | | | | | | | | | | | |
| TABLA `Facturas` | | | | | | X | | | X | | | | | | X | | | | | | | | | | | | | | | |
| TABLA `Resenas` | | | X | | | X | X | | | | | | | | | | | | | | X | X | | | | | | | | |
| TABLA `Chats` | | | | | | X | | X | | X | | | | | | | | | X | X | | | | | | | | | | |
| TABLA `Mensajes` | X | | | | | | | | | X | X | | | | | | | | | | | X | X | X | | | | | | |
| CONSTRAINT `Usuarios.email UNIQUE` | X | | | | | | | | | | | | | | | | | | | | | | | | | | | | | |
| CONSTRAINT `UNIQUE (trabajadorId, especialidadId)` | | | | X | X | | | | | | | | X | | | | | | | | | | | | | | | | | |
| CONSTRAINT `Servicios.fechaFin > fechaInicio` | | | | | | X | | | | | | | | | | | | | | | | | | | | | | | | |
| CONSTRAINT `Incidencias.fechaResolucion >= fechaApertura` | | | | | | | | X | | | | | | | | | | | | | | | | | | | | | | | 
| CONSTRAINT `Facturas.fechaPago / pagada` | | | | | | | | | X | | | | | | | | | | | | | | | | | | | | | |
| CONSTRAINT `Resenas.puntuacion BETWEEN 1 AND 5` | | | | | | | X | | | | | | | | | | | | | | | | | | | | | | | | 
| TRIG `cancelacionReservas` | | | | X | | X | | | X | | | | | | | | | | | | | | | | X | | | | | |
| TRIG `comprobarReseña` | | | | | | X | X | | | | | | | | | | | | | | X | | | | | X | | | | |
| TRIG `comprobacionNotaTrabajadores` | | | | X | | X | X | | | | | | | | | | | | | | X | | | | | | X | | | |
| TRIG `denegarPagoFactura` | | | | | | X | | X | X | | | | | | X | | | X | | | | | | | | | | X | | |
| TRIG `rebajaPrimerServicio` | | | X | | | X | | | | | | X | | | | | | | | | | | | | | | | | X | |
| TRIG `validacionTrabajadores` | | | | X | | X | | | | | | | | | | | | | | | | | | | | | | | | X |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


