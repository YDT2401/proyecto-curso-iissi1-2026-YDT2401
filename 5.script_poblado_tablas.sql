-- UPDATE Servicios ON Servicios.estadoServicio = 'Cancelado' WHERE Servicios.id = 16;
SELECT *
FROM Servicios
WHERE Servicios.id = 16;
-- UPDATE Servicios ON Servicios.estadoServicio = 'Cancelado' WHERE Servicios.id = 17;
SELECT *
FROM Servicios
WHERE Servicios.id = 17;
INSERT INTO resenas(puntuacion, fecha, comentario, servicioId, clienteId) VALUES
-- (5, '2026-10-06', 'Todo impecable, muy puntual.',1,  1),
-- (5, '2026-11-06', 'Todo bien',14,  3);
INSERT INTO resenas(puntuacion, fecha, comentario, servicioId, clienteId) VALUES
-- (1, '2026-09-30', 'Muy descuidado.', 11, 5),
-- (2, '2026-10-07', 'Poco profesional.', 12, 1);
INSERT INTO Facturas (fechaPago, pagada, servicioId) VALUES
-- ('2026-10-06', TRUE,  18);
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
-- Cancelados despues (17: con menos de 12 h -> penalización de 1 hora; 16: con antelación -> sin coste)
(2, 1, 1, '2026-12-25 09:00:00', '2026-12-25 11:00:00', 'Pendiente',  36.00),
(5, 6, 1, '2026-12-15 17:00:00', '2026-12-15 20:00:00', 'Pendiente',  45.00),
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
(NULL,         FALSE, 19);

INSERT INTO Resenas (puntuacion, fecha, comentario, servicioId, clienteId) VALUES
(4, '2026-10-21', 'Muy buen trabajo, repetiré.',             2,  1),
(5, '2026-10-13', 'Ana es encantadora y muy eficiente.',     3,  2),
(4, '2026-11-03', 'Buen servicio en general.',               4,  3),
(3, '2026-11-11', 'Correcto, aunque llegó tarde.',           5,  4),
(5, '2026-11-16', 'Dejó la casa como nueva.',                6,  2),
(1, '2026-09-02', 'No limpió la cocina.',                    7,  1),
(2, '2026-09-09', 'Trabajo muy mejorable.',                  8,  2),
(1, '2026-09-16', 'Dejó cosas sin limpiar.',                 9,  3),
(2, '2026-11-21', 'No terminó el baño.',                     18, 3);

INSERT INTO Chats (fechaCreacion, activo, servicioId, incidenciaId) VALUES
('2026-12-10', TRUE,  13, NULL),
('2026-12-12', TRUE,  14, NULL),
('2026-11-21', TRUE,  18, 1),
('2026-11-03', TRUE,  4,  2),
('2026-11-11', FALSE, 5,  3),
('2026-10-01', FALSE, 1,  NULL);
INSERT INTO Mensajes (contenido, fechaHora, leido, chatId, usuarioId, mensajeAnteriorId) VALUES
-- Chat 1 (servicio 13: cliente 5 <-> trabajadora 1)
('Hola Ana, ¿puedes traer tus propios productos?',         '2026-12-10 18:00:00', TRUE,  1, 7, NULL),
('Claro, llevo todo lo necesario.',                        '2026-12-10 18:05:00', TRUE,  1, 8, NULL),
('Perfecto, te espero a las 9.',                           '2026-12-13 20:00:00', FALSE, 1, 7, NULL),
-- Chat 2 (servicio 14, planchado: cliente 3 <-> trabajador 2)
('Buenas Miguel, ¿podrías plancharme también las camisas?','2026-12-12 10:00:00', TRUE,  2, 5, NULL),
('Sin problema, lo apunto.',                               '2026-12-12 10:30:00', FALSE, 2, 9, NULL),
-- Chat 3 (incidencia 1: cliente 3, trabajadora 1, admin 1)
('El baño quedó sin limpiar.',                             '2026-11-21 12:00:00', TRUE,  3, 5, NULL),
('Hemos abierto la incidencia, la revisamos hoy.',         '2026-11-21 13:00:00', TRUE,  3, 1, 6),
('Hubo un imprevisto, puedo volver mañana.',               '2026-11-22 09:00:00', FALSE, 3, 8, 7),
-- Chat 4 (incidencia 2: cliente 3, trabajadora 3, admin 1)
('Se rompió un jarrón del salón.',                         '2026-11-03 10:00:00', TRUE,  4, 5, NULL),
('Lo siento, fue un accidente.',                           '2026-11-03 11:00:00', FALSE, 4, 10, NULL),
-- Chat 5 (incidencia 3 resuelta: cliente 4, trabajador 2, admin 2)
('Llegó 45 minutos tarde.',                                '2026-11-11 09:00:00', TRUE,  5, 6, NULL),
('Incidencia resuelta, gracias por avisar.',               '2026-11-14 12:00:00', TRUE,  5, 2, NULL),
-- Chat 6 (servicio 1 finalizado)
('Gracias por el servicio, todo perfecto.',                '2026-10-05 12:00:00', TRUE,  6, 3, NULL),
('A ti por confiar en nosotros.',                          '2026-10-05 12:10:00', TRUE,  6, 8, NULL);
