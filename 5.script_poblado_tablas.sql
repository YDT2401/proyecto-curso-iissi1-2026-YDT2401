<<<<<<< HEAD
INSERT INTO Usuarios (email, contraseña, nombre, telefono) VALUES
('lucia.fernandez@cleanconnect.com', 'hash_demo_01', 'Lucía Fernández',  600000001),
('carlos.mendoza@cleanconnect.com',  'hash_demo_02', 'Carlos Mendoza',   600000002),
('marta.gomez@example.com',          'hash_demo_03', 'Marta Gómez',      611000003),
('javier.ruiz@example.com',          'hash_demo_04', 'Javier Ruiz',      611000004),
('elena.navarro@example.com',        'hash_demo_05', 'Elena Navarro',    611000005),
('pablo.ortega@example.com',         'hash_demo_06', 'Pablo Ortega',     611000006),
('sofia.delgado@example.com',        'hash_demo_07', 'Sofía Delgado',    611000007),
('ana.torres@example.com',           'hash_demo_08', 'Ana Torres',       622000008),
('miguel.castillo@example.com',      'hash_demo_09', 'Miguel Castillo',  622000009),
('rosa.jimenez@example.com',         'hash_demo_10', 'Rosa Jiménez',     622000010),
('daniel.vega@example.com',          'hash_demo_11', 'Daniel Vega',      622000011),
('laura.prieto@example.com',         'hash_demo_12', 'Laura Prieto',     622000012),
('ivan.romero@example.com',          'hash_demo_13', 'Iván Romero',      622000013);

INSERT INTO Administradores (usuarioId) VALUES
(1),
(2);

INSERT INTO Clientes (usuarioId, direccion) VALUES
(3, 'Calle Sierpes 12, 2ºA, Sevilla'),
(4, 'Avenida de la Constitución 5, 1ºB, Sevilla'),
(5, 'Calle Betis 30, 3ºC, Sevilla'),
(6, 'Calle Asunción 18, Bajo D, Sevilla'),
(7, 'Plaza de la Encarnación 4, 4ºA, Sevilla');

INSERT INTO Trabajadores (usuarioId, dni, tarifaHora, validado, zonaTrabajo) VALUES
(8,  '12345678A', 12.00, TRUE,  'Centro'),
(9,  '23456789B', 14.50, TRUE,  'Triana'),
(10, '34567890C', 11.00, TRUE,  'Nervión'),
(11, '45678901D',  9.00, TRUE,  'Los Remedios'),  
(12, '56789012E', 13.00, FALSE, 'Macarena'),        
(13, '67890123F', 15.00, TRUE,  'Centro');

INSERT INTO Especialidades (nombre, descripcion) VALUES
('Limpieza general',     'Limpieza básica de todas las estancias del hogar'),
('Limpieza profunda',    'Limpieza a fondo: electrodomésticos, azulejos y rincones'),
('Limpieza de cristales','Ventanas, balcones y cristaleras interiores y exteriores'),
('Planchado',            'Planchado y organización de ropa'),
('Limpieza post-obra',   'Eliminación de polvo y restos tras una reforma'),
('Desinfección',         'Desinfección de superficies con productos específicos');

INSERT INTO TrabajadorEspecialidad (trabajadorId, especialidadId) VALUES
(1, 1), (1, 2), (1, 3),
(2, 1), (2, 4),
(3, 1), (3, 6),
(4, 1),
(5, 2), (5, 5),
(6, 1), (6, 2), (6, 3), (6, 5);


INSERT INTO Servicios (clienteId, trabajadorId, especialidadId, fechaInicio, fechaFin, estadoServicio, costeTotal) VALUES
-- Finalizados "normales"
(1, 1, 1, '2026-10-05 09:00:00', '2026-10-05 11:00:00', 'Finalizado', 24.00),
(1, 2, 4, '2026-10-20 10:00:00', '2026-10-20 13:00:00', 'Finalizado', 43.50),
(2, 1, 2, '2026-10-12 16:00:00', '2026-10-12 19:00:00', 'Finalizado', 36.00),
(3, 3, 1, '2026-11-02 09:00:00', '2026-11-02 12:00:00', 'Finalizado', 33.00),
(4, 2, 1, '2026-11-10 08:00:00', '2026-11-10 10:00:00', 'Finalizado', 29.00),
(2, 6, 5, '2026-11-15 09:00:00', '2026-11-15 13:00:00', 'Finalizado', 60.00),
-- Trabajador 4 (Daniel): 6 servicios finalizados que acabarán con 6 reseñas malas
(1, 4, 1, '2026-09-01 10:00:00', '2026-09-01 12:00:00', 'Finalizado', 18.00),
(2, 4, 1, '2026-09-08 10:00:00', '2026-09-08 12:00:00', 'Finalizado', 18.00),
(3, 4, 1, '2026-09-15 10:00:00', '2026-09-15 12:00:00', 'Finalizado', 18.00),
(4, 4, 1, '2026-09-22 10:00:00', '2026-09-22 12:00:00', 'Finalizado', 18.00),
(5, 4, 1, '2026-09-29 10:00:00', '2026-09-29 12:00:00', 'Finalizado', 18.00),
(1, 4, 1, '2026-10-06 10:00:00', '2026-10-06 12:00:00', 'Finalizado', 18.00),
-- En proceso y pendientes
(5, 1, 1, '2026-12-14 09:00:00', '2026-12-14 11:00:00', 'En_proceso', 24.00),
(3, 2, 4, '2026-12-20 10:00:00', '2026-12-20 13:00:00', 'Pendiente',  43.50),
(4, 3, 6, '2026-12-22 16:00:00', '2026-12-22 18:00:00', 'Pendiente',  22.00),
-- Cancelados (16: con menos de 12 h -> penalización de 1 hora; 17: con antelación -> sin coste)
(2, 1, 1, '2026-11-25 09:00:00', '2026-11-25 11:00:00', 'Cancelado',  12.00),
(5, 6, 1, '2026-12-01 09:00:00', '2026-12-01 11:00:00', 'Cancelado',   0.00),
-- Finalizados con factura pendiente
(3, 1, 1, '2026-11-20 09:00:00', '2026-11-20 11:00:00', 'Finalizado', 24.00),
(5, 3, 1, '2026-11-28 10:00:00', '2026-11-28 12:00:00', 'Finalizado', 22.00);

INSERT INTO Incidencias (clienteId, administradorId, servicioId, asunto, descripcion, estado, fechaApertura, fechaResolucion) VALUES
(3, 1, 18, 'Trabajo incompleto',      'No se limpió el baño durante el servicio.',            'Abierta',     '2026-11-21', NULL),
(3, 1, 4,  'Producto dañado',         'Se rompió un jarrón durante la limpieza del salón.',    'En revision', '2026-11-03', NULL),
(4, 2, 5,  'Retraso del trabajador',  'El trabajador llegó 45 minutos tarde.',                 'Resuelta',    '2026-11-11', '2026-11-14'),
(1, 1, 2,  'Cobro duplicado',         'Se me informó de un importe superior al acordado.',     'Resuelta',    '2026-10-21', '2026-10-23');

INSERT INTO Facturas (fechaPago, pagada, servicioId) VALUES
('2026-10-06', TRUE,  1),
('2026-10-24', TRUE,  2),
('2026-10-13', TRUE,  3),
(NULL,         FALSE, 4),
('2026-11-15', TRUE,  5),
('2026-11-16', TRUE,  6),
('2026-09-02', TRUE,  7),
('2026-09-09', TRUE,  8),
('2026-09-16', TRUE,  9),
('2026-09-23', TRUE,  10),
('2026-09-30', TRUE,  11),
('2026-10-07', TRUE,  12),
('2026-11-26', TRUE,  16),
(NULL,         FALSE, 18),
(NULL,         FALSE, 19);

INSERT INTO Resenas (puntuacion, fecha, comentario, servicioId, clienteId) VALUES
(5, '2026-10-06', 'Todo impecable, muy puntual.',            1,  1),
(4, '2026-10-21', 'Muy buen trabajo, repetiré.',             2,  1),
(5, '2026-10-13', 'Ana es encantadora y muy eficiente.',     3,  2),
(4, '2026-11-03', 'Buen servicio en general.',               4,  3),
(3, '2026-11-11', 'Correcto, aunque llegó tarde.',           5,  4),
(5, '2026-11-16', 'Dejó la casa como nueva.',                6,  2),
(1, '2026-09-02', 'No limpió la cocina.',                    7,  1),
(2, '2026-09-09', 'Trabajo muy mejorable.',                  8,  2),
(1, '2026-09-16', 'Dejó cosas sin limpiar.',                 9,  3),
(2, '2026-09-23', 'No volveré a contratarlo.',               10, 4),
(1, '2026-09-30', 'Muy descuidado.',                         11, 5),
(2, '2026-10-07', 'Poco profesional.',                       12, 1),
(2, '2026-11-21', 'No terminó el baño.',                     18, 3);

INSERT INTO Chats (fechaCreacion, activo, servicioId, incidenciaId) VALUES
('2026-12-10', TRUE,  13, NULL),
('2026-12-12', TRUE,  14, NULL),
('2026-11-21', TRUE,  18, 1),
('2026-11-03', TRUE,  4,  2),
('2026-11-11', FALSE, 5,  3),
('2026-10-01', FALSE, 1,  NULL);

INSERT INTO Mensajes (contenido, fechaHora, leido, chatId, usuarioId) VALUES
-- Chat 1 (servicio 13: cliente 5 <-> trabajadora 1)
('Hola Ana, ¿puedes traer tus propios productos?',         '2026-12-10 18:00:00', TRUE,  1, 7),
('Claro, llevo todo lo necesario.',                        '2026-12-10 18:05:00', TRUE,  1, 8),
('Perfecto, te espero a las 9.',                           '2026-12-13 20:00:00', FALSE, 1, 7),
-- Chat 2 (servicio 14, planchado: cliente 3 <-> trabajador 2)
('Buenas Miguel, ¿podrías plancharme también las camisas?','2026-12-12 10:00:00', TRUE,  2, 5),
('Sin problema, lo apunto.',                               '2026-12-12 10:30:00', FALSE, 2, 9),
-- Chat 3 (incidencia 1: cliente 3, trabajadora 1, admin 1)
('El baño quedó sin limpiar.',                             '2026-11-21 12:00:00', TRUE,  3, 5),
('Hemos abierto la incidencia, la revisamos hoy.',         '2026-11-21 13:00:00', TRUE,  3, 1),
('Hubo un imprevisto, puedo volver mañana.',               '2026-11-22 09:00:00', FALSE, 3, 8),
-- Chat 4 (incidencia 2: cliente 3, trabajadora 3, admin 1)
('Se rompió un jarrón del salón.',                         '2026-11-03 10:00:00', TRUE,  4, 5),
('Lo siento, fue un accidente.',                           '2026-11-03 11:00:00', FALSE, 4, 10),
-- Chat 5 (incidencia 3 resuelta: cliente 4, trabajador 2, admin 2)
('Llegó 45 minutos tarde.',                                '2026-11-11 09:00:00', TRUE,  5, 6),
('Incidencia resuelta, gracias por avisar.',               '2026-11-14 12:00:00', TRUE,  5, 2),
-- Chat 6 (servicio 1 finalizado)
('Gracias por el servicio, todo perfecto.',                '2026-10-05 12:00:00', TRUE,  6, 3),
('A ti por confiar en nosotros.',                          '2026-10-05 12:10:00', TRUE,  6, 8);
=======
-- =====================================================================
-- 5. Script de poblado de tablas - CleanConnect
-- Ejecutar DESPUÉS de 1_scripts_tablas_restricciones.sql y 4_scripts_triggers.sql
-- (los triggers se disparan durante la inserción, así se prueban también).
--
-- Mapa de ids (para no perderse):
--   Usuarios 1-2   -> Administradores 1-2
--   Usuarios 3-7   -> Clientes 1-5       (clienteId  = usuarioId - 2)
--   Usuarios 8-13  -> Trabajadores 1-6   (trabajadorId = usuarioId - 7)
--
-- Casos de prueba incluidos en los datos:
--   * Trabajador 4 (Daniel): 6 reseñas con media 1.5  -> R.N.03 lo suspende (validado = FALSE)
--   * Trabajador 5 (Laura): nunca validado             -> R.N.06
--   * Servicios 4 y 18 con incidencia abierta/en revisión -> factura sin pagar (R.N.04)
--   * Servicio 19 finalizado sin pagar y sin incidencia   -> RF.04
--   * Servicio 16 cancelado con penalización de 1 hora    -> RF.08 / R.N.01
--   * Chats activos con mensajes sin leer                 -> RF.06
-- =====================================================================

-- ---------------------------------------------------------------------
-- USUARIOS
-- ---------------------------------------------------------------------
INSERT INTO Usuarios (id, email, contraseña, nombre, telefono) VALUES
(1,  'lucia.fernandez@cleanconnect.com', 'hash_demo_01', 'Lucía Fernández',  600000001),
(2,  'carlos.mendoza@cleanconnect.com',  'hash_demo_02', 'Carlos Mendoza',   600000002),
(3,  'marta.gomez@example.com',          'hash_demo_03', 'Marta Gómez',      611000003),
(4,  'javier.ruiz@example.com',          'hash_demo_04', 'Javier Ruiz',      611000004),
(5,  'elena.navarro@example.com',        'hash_demo_05', 'Elena Navarro',    611000005),
(6,  'pablo.ortega@example.com',         'hash_demo_06', 'Pablo Ortega',     611000006),
(7,  'sofia.delgado@example.com',        'hash_demo_07', 'Sofía Delgado',    611000007),
(8,  'ana.torres@example.com',           'hash_demo_08', 'Ana Torres',       622000008),
(9,  'miguel.castillo@example.com',      'hash_demo_09', 'Miguel Castillo',  622000009),
(10, 'rosa.jimenez@example.com',         'hash_demo_10', 'Rosa Jiménez',     622000010),
(11, 'daniel.vega@example.com',          'hash_demo_11', 'Daniel Vega',      622000011),
(12, 'laura.prieto@example.com',         'hash_demo_12', 'Laura Prieto',     622000012),
(13, 'ivan.romero@example.com',          'hash_demo_13', 'Iván Romero',      622000013);

INSERT INTO Administradores (id, usuarioId) VALUES
(1, 1),
(2, 2);

INSERT INTO Clientes (id, usuarioId, direccion) VALUES
(1, 3, 'Calle Sierpes 12, 2ºA, Sevilla'),
(2, 4, 'Avenida de la Constitución 5, 1ºB, Sevilla'),
(3, 5, 'Calle Betis 30, 3ºC, Sevilla'),
(4, 6, 'Calle Asunción 18, Bajo D, Sevilla'),
(5, 7, 'Plaza de la Encarnación 4, 4ºA, Sevilla');

INSERT INTO Trabajadores (id, usuarioId, dni, tarifaHora, validado, zonaTrabajo) VALUES
(1, 8,  '12345678A', 12.00, TRUE,  'Centro'),
(2, 9,  '23456789B', 14.50, TRUE,  'Triana'),
(3, 10, '34567890C', 11.00, TRUE,  'Nervión'),
(4, 11, '45678901D',  9.00, TRUE,  'Los Remedios'),   -- será suspendido por R.N.03
(5, 12, '56789012E', 13.00, FALSE, 'Macarena'),        -- nunca validado (R.N.06)
(6, 13, '67890123F', 15.00, TRUE,  'Centro');

-- ---------------------------------------------------------------------
-- ESPECIALIDADES (la relación con los trabajadores va en TrabajadorEspecialidad)
-- ---------------------------------------------------------------------
INSERT INTO Especialidades (id, nombre, descripcion) VALUES
(1, 'Limpieza general',    'Limpieza básica de todas las estancias del hogar'),
(2, 'Limpieza profunda',   'Limpieza a fondo: electrodomésticos, azulejos y rincones'),
(3, 'Limpieza de cristales','Ventanas, balcones y cristaleras interiores y exteriores'),
(4, 'Planchado',           'Planchado y organización de ropa'),
(5, 'Limpieza post-obra',  'Eliminación de polvo y restos tras una reforma'),
(6, 'Desinfección',        'Desinfección de superficies con productos específicos');

INSERT INTO TrabajadorEspecialidad (trabajadorId, especialidadId) VALUES
(1, 1), (1, 2), (1, 3),
(2, 1), (2, 4),
(3, 1), (3, 6),
(4, 1),
(5, 2), (5, 5),
(6, 1), (6, 2), (6, 3), (6, 5);

-- ---------------------------------------------------------------------
-- SERVICIOS
-- costeTotal = tarifaHora * horas. Si el trigger R.N.05 está activo, el
-- primer servicio de cada cliente se guardará con el 50 % de descuento;
-- el importe de una factura es el costeTotal de su servicio.
-- ---------------------------------------------------------------------
INSERT INTO Servicios (id, clienteId, trabajadorId, especialidadId, fechaInicio, fechaFin, estadoServicio, costeTotal) VALUES
-- Finalizados "normales"
(1, 1, 1, 1, '2026-10-05 09:00:00', '2026-10-05 11:00:00', 'Finalizado', 24.00),
(2, 1, 2, 4, '2026-10-20 10:00:00', '2026-10-20 13:00:00', 'Finalizado', 43.50),
(3, 2, 1, 2, '2026-10-12 16:00:00', '2026-10-12 19:00:00', 'Finalizado', 36.00),
(4, 3, 3, 6, '2026-11-02 09:00:00', '2026-11-02 12:00:00', 'Finalizado', 33.00),
(5, 4, 2, 1, '2026-11-10 08:00:00', '2026-11-10 10:00:00', 'Finalizado', 29.00),
(6, 2, 6, 5, '2026-11-15 09:00:00', '2026-11-15 13:00:00', 'Finalizado', 60.00),
-- Trabajador 4 (Daniel): 6 servicios finalizados que acabarán con 6 reseñas malas
(7, 1, 4, 1, '2026-09-01 10:00:00', '2026-09-01 12:00:00', 'Finalizado', 18.00),
(8, 2, 4, 1, '2026-09-08 10:00:00', '2026-09-08 12:00:00', 'Finalizado', 18.00),
(9, 3, 4, 1, '2026-09-15 10:00:00', '2026-09-15 12:00:00', 'Finalizado', 18.00),
(10, 4, 4, 1, '2026-09-22 10:00:00', '2026-09-22 12:00:00', 'Finalizado', 18.00),
(11, 5, 4, 1, '2026-09-29 10:00:00', '2026-09-29 12:00:00', 'Finalizado', 18.00),
(12, 1, 4, 1, '2026-10-06 10:00:00', '2026-10-06 12:00:00', 'Finalizado', 18.00),
-- En proceso y pendientes
(13, 5, 1, 1, '2026-12-14 09:00:00', '2026-12-14 11:00:00', 'En_proceso', 24.00),
(14, 3, 2, 4, '2026-12-20 10:00:00', '2026-12-20 13:00:00', 'Pendiente',  43.50),
(15, 4, 3, 6, '2026-12-22 16:00:00', '2026-12-22 18:00:00', 'Pendiente',  22.00),
-- Cancelados (16: con menos de 12 h -> penalización de 1 hora; 17: con antelación -> sin coste)
(16, 2, 1, 3, '2026-11-25 09:00:00', '2026-11-25 11:00:00', 'Cancelado',  12.00),
(17, 5, 6, 2, '2026-12-01 09:00:00', '2026-12-01 11:00:00', 'Cancelado',   0.00),
-- Finalizados con factura pendiente
(18, 3, 1, 1, '2026-11-20 09:00:00', '2026-11-20 11:00:00', 'Finalizado', 24.00),
(19, 5, 3, 1, '2026-11-28 10:00:00', '2026-11-28 12:00:00', 'Finalizado', 22.00);

-- ---------------------------------------------------------------------
-- INCIDENCIAS (antes de las facturas, para que R.N.04 las tenga en cuenta)
-- ---------------------------------------------------------------------
INSERT INTO Incidencias (id, clienteId, administradorId, servicioId, asunto, descripcion, estado, fechaApertura, fechaResolucion) VALUES
(1, 3, 1, 18, 'Trabajo incompleto',      'No se limpió el baño durante el servicio.',            'Abierta',     '2026-11-21', NULL),
(2, 3, 1, 4,  'Producto dañado',         'Se rompió un jarrón durante la limpieza del salón.',    'En revision', '2026-11-03', NULL),
(3, 4, 2, 5,  'Retraso del trabajador',  'El trabajador llegó 45 minutos tarde.',                 'Resuelta',    '2026-11-11', '2026-11-14'),
(4, 1, 1, 2,  'Cobro duplicado',         'Se me informó de un importe superior al acordado.',     'Resuelta',    '2026-10-21', '2026-10-23');

-- ---------------------------------------------------------------------
-- FACTURAS (una por servicio finalizado y por el cancelado con penalización)
-- Sin pagar: 4 y 18 (incidencia sin cerrar) y 19 (sin incidencia, pendiente de cobro).
-- ---------------------------------------------------------------------
INSERT INTO Facturas (fechaPago, pagada, servicioId)
SELECT CASE WHEN s.id IN (4, 18, 19) THEN NULL ELSE DATE(s.fechaFin) END,
       s.id NOT IN (4, 18, 19),
       s.id
FROM Servicios s
WHERE s.estadoServicio = 'Finalizado' OR s.id = 16
ORDER BY s.id;

-- ---------------------------------------------------------------------
-- RESEÑAS (solo de servicios finalizados, hechas por el cliente del servicio)
-- Las reseñas del trabajador 4 (media 1.5) disparan la suspensión de R.N.03 al llegar a 5.
-- ---------------------------------------------------------------------
INSERT INTO Resenas (id, puntuacion, fecha, comentario, servicioId, clienteId) VALUES
(1,  5, '2026-10-06', 'Todo impecable, muy puntual.',            1,  1),
(2,  4, '2026-10-21', 'Muy buen trabajo, repetiré.',             2,  1),
(3,  5, '2026-10-13', 'Ana es encantadora y muy eficiente.',     3,  2),
(4,  4, '2026-11-03', 'Buen servicio en general.',               4,  3),
(5,  3, '2026-11-11', 'Correcto, aunque llegó tarde.',           5,  4),
(6,  5, '2026-11-16', 'Dejó la casa como nueva.',                6,  2),
(7,  1, '2026-09-02', 'No limpió la cocina.',                    7,  1),
(8,  2, '2026-09-09', 'Trabajo muy mejorable.',                  8,  2),
(9,  1, '2026-09-16', 'Dejó cosas sin limpiar.',                 9,  3),
(10, 2, '2026-09-23', 'No volveré a contratarlo.',               10, 4),
(11, 1, '2026-09-30', 'Muy descuidado.',                         11, 5),
(12, 2, '2026-10-07', 'Poco profesional.',                       12, 1),
(13, 2, '2026-11-21', 'No terminó el baño.',                     18, 3);

-- ---------------------------------------------------------------------
-- CHATS (activos e inactivos; algunos ligados a una incidencia)
-- ---------------------------------------------------------------------
INSERT INTO Chats (id, fechaCreacion, activo, servicioId, incidenciaId) VALUES
(1, '2026-12-10', TRUE,  13, NULL),
(2, '2026-12-12', TRUE,  14, NULL),
(3, '2026-11-21', TRUE,  18, 1),
(4, '2026-11-03', TRUE,  4,  2),
(5, '2026-11-11', FALSE, 5,  3),
(6, '2026-10-01', FALSE, 1,  NULL);

-- ---------------------------------------------------------------------
-- MENSAJES (usuarioId = usuario que escribe: 1-2 admin, 3-7 clientes, 8-13 trabajadores)
-- ---------------------------------------------------------------------
INSERT INTO Mensajes (id, contenido, fechaHora, leido, chatId, usuarioId, mensajeAnteriorId) VALUES
(1, 'Hola Ana, ¿puedes traer tus propios productos?',         '2026-12-10 18:00:00', TRUE,  1, 7, NULL),
(2, 'Claro, llevo todo lo necesario.',                        '2026-12-10 18:05:00', TRUE,  1, 8, 1),
(3, 'Perfecto, te espero a las 9.',                           '2026-12-13 20:00:00', FALSE, 1, 7, 2),
(4, 'Buenas Miguel, ¿podrías encargarte también del planchado?',    '2026-12-12 10:00:00', TRUE,  2, 5, NULL),
(5, 'Sin problema, lo apunto.',                               '2026-12-12 10:30:00', FALSE, 2, 9, 4),
(6, 'El baño quedó sin limpiar.',                             '2026-11-21 12:00:00', TRUE,  3, 5, NULL),
(7, 'Hemos abierto la incidencia, la revisamos hoy.',         '2026-11-21 13:00:00', TRUE,  3, 1, 6),
(8, 'Hubo un imprevisto, puedo volver mañana.',               '2026-11-22 09:00:00', FALSE, 3, 8, 7),
(9, 'Se rompió un jarrón del salón.',                         '2026-11-03 10:00:00', TRUE,  4, 5, NULL),
(10, 'Lo siento, fue un accidente.',                           '2026-11-03 11:00:00', FALSE, 4, 10, 9),
(11, 'Llegó 45 minutos tarde.',                                '2026-11-11 09:00:00', TRUE,  5, 6, NULL),
(12, 'Incidencia resuelta, gracias por avisar.',               '2026-11-14 12:00:00', TRUE,  5, 2, 11),
(13, 'Gracias por el servicio, todo perfecto.',                '2026-10-05 12:00:00', TRUE,  6, 3, NULL),
(14, 'A ti por confiar en nosotros.',                          '2026-10-05 12:10:00', TRUE,  6, 8, 13);

-- =====================================================================
-- COMPROBACIONES (ejecutar y revisar a ojo)
-- =====================================================================

-- 1) Nº de filas por tabla. Esperado: 13, 2, 5, 6, 6, 14, 19, 4, 15, 13, 6, 14
SELECT 'Usuarios' AS tabla, COUNT(*) AS filas FROM Usuarios
UNION ALL SELECT 'Administradores', COUNT(*) FROM Administradores
UNION ALL SELECT 'Clientes', COUNT(*) FROM Clientes
UNION ALL SELECT 'Trabajadores', COUNT(*) FROM Trabajadores
UNION ALL SELECT 'Especialidades', COUNT(*) FROM Especialidades
UNION ALL SELECT 'TrabajadorEspecialidad', COUNT(*) FROM TrabajadorEspecialidad
UNION ALL SELECT 'Servicios', COUNT(*) FROM Servicios
UNION ALL SELECT 'Incidencias', COUNT(*) FROM Incidencias
UNION ALL SELECT 'Facturas', COUNT(*) FROM Facturas
UNION ALL SELECT 'Resenas', COUNT(*) FROM Resenas
UNION ALL SELECT 'Chats', COUNT(*) FROM Chats
UNION ALL SELECT 'Mensajes', COUNT(*) FROM Mensajes;

-- 2) R.N.03: el trabajador 4 debe aparecer con validado = 0
SELECT t.id, u.nombre, t.validado, ROUND(AVG(r.puntuacion), 2) AS media, COUNT(r.id) AS numResenas
FROM Trabajadores t
JOIN Usuarios u ON u.id = t.usuarioId
LEFT JOIN Servicios s ON s.trabajadorId = t.id
LEFT JOIN Resenas r ON r.servicioId = s.id
GROUP BY t.id, u.nombre, t.validado;

-- 3) R.N.04: facturas sin pagar con incidencia sin cerrar (esperado: servicios 4 y 18)
SELECT f.servicioId, f.pagada, i.estado
FROM Facturas f
JOIN Incidencias i ON i.servicioId = f.servicioId
WHERE i.estado IN ('Abierta', 'En revision');

-- 4) Cada servicio debe tener una especialidad que su trabajador realmente ofrece (esperado: 0 filas)
SELECT s.id, s.trabajadorId, s.especialidadId
FROM Servicios s
LEFT JOIN TrabajadorEspecialidad te ON te.trabajadorId = s.trabajadorId AND te.especialidadId = s.especialidadId
WHERE te.id IS NULL;

-- 5) Reseñas solo de servicios finalizados y del cliente del servicio (esperado: 0 filas)
SELECT r.id
FROM Resenas r JOIN Servicios s ON s.id = r.servicioId
WHERE s.estadoServicio <> 'Finalizado' OR s.clienteId <> r.clienteId;

-- =====================================================================
-- PRUEBAS NEGATIVAS (cada una debe FALLAR; descomentar de una en una)
-- =====================================================================
-- R.N.02: reseña de un servicio no finalizado (14 está Pendiente)
-- INSERT INTO Resenas (puntuacion, fecha, comentario, servicioId, clienteId) VALUES (5, '2026-12-14', 'Prueba', 14, 3);

-- R.N.04: pagar una factura con incidencia abierta (servicio 18)
-- UPDATE Facturas SET pagada = TRUE, fechaPago = '2026-12-14' WHERE servicioId = 18;

-- R.N.06: crear un servicio con un trabajador no validado (5)
-- INSERT INTO Servicios (clienteId, trabajadorId, especialidadId, fechaInicio, fechaFin, estadoServicio, costeTotal)
-- VALUES (1, 5, 2, '2027-01-10 09:00:00', '2027-01-10 11:00:00', 'Pendiente', 26.00);

-- CHECK de fechas: fechaFin anterior a fechaInicio
-- INSERT INTO Servicios (clienteId, trabajadorId, especialidadId, fechaInicio, fechaFin, estadoServicio, costeTotal)
-- VALUES (1, 1, 1, '2027-01-10 11:00:00', '2027-01-10 09:00:00', 'Pendiente', 24.00);

-- CHECK de factura: pagada sin fechaPago
-- INSERT INTO Facturas (fechaPago, pagada, servicioId) VALUES (NULL, TRUE, 13);

-- CHECK de reseña: puntuación fuera de rango
-- INSERT INTO Resenas (puntuacion, fecha, servicioId, clienteId) VALUES (6, '2026-12-14', 19, 5);
>>>>>>> 7f2d5ded76bebe88e55e0d609746d0e1fd7275b6
