DROP PROCEDURE IF EXISTS crear_servicio;
DROP PROCEDURE IF EXISTS cancelar_servicio;
DROP PROCEDURE IF EXISTS registrar_resena;
DROP PROCEDURE IF EXISTS resolver_incidencia;
DROP PROCEDURE IF EXISTS pagar_factura;

DROP FUNCTION IF EXISTS nota_media_trabajador;
DROP FUNCTION IF EXISTS numero_trabajadores_especialidad;
DROP FUNCTION IF EXISTS facturacion_total_pagada;
DROP FUNCTION IF EXISTS total_servicios_cliente;
DROP FUNCTION IF EXISTS importe_recaudado_especialidad;

-- FUNCIONES

DELIMITER //
-- R.I.03. Nota media del trabajador en servicios finalizados
CREATE FUNCTION nota_media_trabajador(
    p_trabajador_id INT
)
RETURNS DECIMAL(3,2)
READS SQL DATA
BEGIN
    DECLARE v_nota_media DECIMAL(3,2);

    SELECT AVG(resenas.puntuacion)
    INTO v_nota_media
    FROM Resenas AS resenas
    JOIN Servicios AS servicios
        ON servicios.id = resenas.servicioId
    WHERE servicios.trabajadorId = p_trabajador_id
      AND servicios.estadoServicio = 'Finalizado';

    RETURN v_nota_media;
END //

-- R.I.01. Número de trabajadores asignados a una especialidad
CREATE FUNCTION numero_trabajadores_especialidad(
    p_especialidad_id INT
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_numero_trabajadores INT;

    SELECT COUNT(*)
    INTO v_numero_trabajadores
    FROM TrabajadorEspecialidad
    WHERE especialidadId = p_especialidad_id;

    RETURN v_numero_trabajadores;
END //

-- RF.01. Suma total de las facturas pagadas
CREATE FUNCTION facturacion_total_pagada()
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,2);

    SELECT COALESCE(SUM(servicios.costeTotal), 0)
    INTO v_total
    FROM Facturas AS facturas
    JOIN Servicios AS servicios
        ON servicios.id = facturas.servicioId
    WHERE facturas.pagada = TRUE;

    RETURN v_total;
END //

-- R.I.02. Número total de servicios contratados por un cliente
CREATE FUNCTION total_servicios_cliente(
    p_cliente_id INT
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT;

    SELECT COUNT(*)
    INTO v_total
    FROM Servicios
    WHERE clienteId = p_cliente_id;

    RETURN v_total;
END //

-- RF.08. Importe recaudado de una especialidad
CREATE FUNCTION importe_recaudado_especialidad(
    p_especialidad_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_importe DECIMAL(10,2);

    SELECT COALESCE(SUM(servicios.costeTotal), 0)
    INTO v_importe
    FROM Servicios AS servicios
    JOIN Facturas AS facturas
        ON facturas.servicioId = servicios.id
    WHERE servicios.especialidadId = p_especialidad_id
        AND servicios.estadoServicio = 'Finalizado'
        AND facturas.pagada = TRUE;

    RETURN v_importe;
END //

-- PROCEDIMIENTOS

-- P.01. Crear un servicio y su chat (R.N.05 rebaja del primer servicio y R.N.06 trabajador validado, vía triggers)
CREATE PROCEDURE crear_servicio(
    IN p_cliente_id INT,
    IN p_trabajador_id INT,
    IN p_especialidad_id INT,
    IN p_fecha_inicio DATETIME,
    IN p_fecha_fin DATETIME
)
BEGIN
    DECLARE v_tarifa DECIMAL(8,2);
    DECLARE v_coste DECIMAL(10,2);
    DECLARE v_servicio_id INT;
    DECLARE v_chat_id INT;

    -- Manejo de errores: deshace la transacción y relanza el error original
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM Clientes WHERE id = p_cliente_id) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El cliente no existe';
    END IF;

    IF p_fecha_fin <= p_fecha_inicio THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de fin debe ser posterior a la de inicio';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM TrabajadorEspecialidad
                   WHERE trabajadorId = p_trabajador_id
                     AND especialidadId = p_especialidad_id) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El trabajador no ofrece esa especialidad';
    END IF;

    -- Coste = tarifa por hora x duración (la rebaja del primer servicio la aplica el trigger)
    SELECT tarifaHora INTO v_tarifa FROM Trabajadores WHERE id = p_trabajador_id;
    SET v_coste = ROUND(v_tarifa * TIMESTAMPDIFF(MINUTE, p_fecha_inicio, p_fecha_fin) / 60, 2);

    -- Crear el servicio (los triggers validan al trabajador y aplican la rebaja)
    INSERT INTO Servicios (clienteId, trabajadorId, especialidadId, fechaInicio, fechaFin, estadoServicio, costeTotal)
    VALUES (p_cliente_id, p_trabajador_id, p_especialidad_id, p_fecha_inicio, p_fecha_fin, 'Pendiente', v_coste);

    SET v_servicio_id = LAST_INSERT_ID();

    -- Crear el chat del servicio
    INSERT INTO Chats (fechaCreacion, activo, servicioId, incidenciaId)
    VALUES (CURDATE(), TRUE, v_servicio_id, NULL);

    SET v_chat_id = LAST_INSERT_ID();

    COMMIT;

    SELECT servicios.*, v_chat_id AS chatId
    FROM Servicios AS servicios
    WHERE servicios.id = v_servicio_id;
END //

-- P.02. Cancelar un servicio pendiente y cerrar su chat (R.N.01 penalización de 1 hora si faltan menos de 12 h, vía triggers)
CREATE PROCEDURE cancelar_servicio(
    IN p_servicio_id INT
)
BEGIN
    DECLARE v_estado VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT estadoServicio INTO v_estado
    FROM Servicios
    WHERE id = p_servicio_id
    FOR UPDATE;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El servicio no existe';
    END IF;

    IF v_estado <> 'Pendiente' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Solo se pueden cancelar servicios pendientes';
    END IF;

    -- Los triggers calculan la penalización y generan la factura si procede
    UPDATE Servicios
    SET estadoServicio = 'Cancelado'
    WHERE id = p_servicio_id;

    -- Cerrar los chats del servicio
    UPDATE Chats
    SET activo = FALSE
    WHERE servicioId = p_servicio_id;

    COMMIT;

    SELECT servicios.id AS servicioId,
           servicios.estadoServicio,
           servicios.costeTotal,
           facturas.id AS facturaId,
           facturas.pagada
    FROM Servicios AS servicios
    LEFT JOIN Facturas AS facturas
        ON facturas.servicioId = servicios.id
    WHERE servicios.id = p_servicio_id;
END //

-- P.03. Registrar una reseña (R.N.02 solo servicios finalizados y R.N.03 suspensión por baja nota, vía triggers)
CREATE PROCEDURE registrar_resena(
    IN p_servicio_id INT,
    IN p_cliente_id INT,
    IN p_puntuacion INT,
    IN p_comentario VARCHAR(255)
)
BEGIN
    DECLARE v_trabajador_id INT;
    DECLARE v_resena_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM Servicios
                   WHERE id = p_servicio_id AND clienteId = p_cliente_id) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El servicio no existe o no pertenece a ese cliente';
    END IF;

    IF EXISTS (SELECT 1 FROM Resenas WHERE servicioId = p_servicio_id) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ese servicio ya tiene una reseña';
    END IF;

    -- Los triggers comprueban que el servicio esté finalizado y suspenden al trabajador si procede
    INSERT INTO Resenas (puntuacion, fecha, comentario, servicioId, clienteId)
    VALUES (p_puntuacion, NOW(), p_comentario, p_servicio_id, p_cliente_id);

    SET v_resena_id = LAST_INSERT_ID();

    SELECT trabajadorId INTO v_trabajador_id FROM Servicios WHERE id = p_servicio_id;

    COMMIT;

    SELECT v_resena_id AS resenaId,
           p_puntuacion AS puntuacion,
           nota_media_trabajador(v_trabajador_id) AS notaMediaTrabajador,
           (SELECT validado FROM Trabajadores WHERE id = v_trabajador_id) AS trabajadorValidado;
END //

-- P.04. Resolver una incidencia y cerrar su chat de mediación (libera el cobro, R.N.04)
CREATE PROCEDURE resolver_incidencia(
    IN p_incidencia_id INT
)
BEGIN
    DECLARE v_estado VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT estado INTO v_estado
    FROM Incidencias
    WHERE id = p_incidencia_id
    FOR UPDATE;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La incidencia no existe';
    END IF;

    IF v_estado = 'Resuelta' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La incidencia ya está resuelta';
    END IF;

    UPDATE Incidencias
    SET estado = 'Resuelta',
        fechaResolucion = CURDATE()
    WHERE id = p_incidencia_id;

    UPDATE Chats
    SET activo = FALSE
    WHERE incidenciaId = p_incidencia_id;

    COMMIT;

    SELECT id AS incidenciaId, asunto, estado, fechaApertura, fechaResolucion
    FROM Incidencias
    WHERE id = p_incidencia_id;
END //

-- P.05. Pagar una factura (R.N.04: el trigger impide el pago si hay una incidencia sin cerrar)
CREATE PROCEDURE pagar_factura(
    IN p_factura_id INT
)
BEGIN
    DECLARE v_pagada BOOLEAN;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT pagada INTO v_pagada
    FROM Facturas
    WHERE id = p_factura_id
    FOR UPDATE;

    IF v_pagada IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La factura no existe';
    END IF;

    IF v_pagada = TRUE THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La factura ya está pagada';
    END IF;

    UPDATE Facturas
    SET pagada = TRUE,
        fechaPago = CURDATE()
    WHERE id = p_factura_id;

    COMMIT;

    SELECT facturas.id AS facturaId,
           facturas.servicioId,
           servicios.costeTotal AS importe,
           facturas.pagada,
           facturas.fechaPago
    FROM Facturas AS facturas
    JOIN Servicios AS servicios
        ON servicios.id = facturas.servicioId
    WHERE facturas.id = p_factura_id;
END //
DELIMITER ;

SELECT nota_media_trabajador(1);
SELECT numero_trabajadores_especialidad(1);
SELECT facturacion_total_pagada();
SELECT total_servicios_cliente(1);
SELECT importe_recaudado_especialidad(1);

CALL crear_servicio(1, 1, 1, '2027-01-10 09:00:00', '2027-01-10 11:00:00');
CALL cancelar_servicio(14);
CALL registrar_resena(19, 5, 4, 'Muy buen servicio');
CALL resolver_incidencia(2);
CALL pagar_factura(15);
