
-- Funciones y procedimientos asociados a requisitos de CleanConnect
DROP PROCEDURE IF EXISTS trabajadores_mejor_valorados_por_especialidad;
DROP PROCEDURE IF EXISTS historial_incidencias_trabajador;
DROP PROCEDURE IF EXISTS mensajes_no_leidos_chats_activos;
DROP PROCEDURE IF EXISTS resumen_servicios_especialidad;
DROP PROCEDURE IF EXISTS chats_activos_mediacion;
DROP FUNCTION IF EXISTS nota_media_trabajador;
DROP FUNCTION IF EXISTS numero_trabajadores_especialidad;
DROP FUNCTION IF EXISTS facturacion_total_pagada;
DROP FUNCTION IF EXISTS total_servicios_cliente;
DROP FUNCTION IF EXISTS importe_recaudado_especialidad;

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

-- RF.03. Trabajadores mejor valorados por especialidad
CREATE PROCEDURE trabajadores_mejor_valorados_por_especialidad(
    IN p_especialidad_id INT
)
BEGIN
    SELECT
        usuarios.nombre,
        trabajadores.dni,
        trabajadores.tarifaHora,
        nota_media_trabajador(trabajadores.id) AS notaMedia
    FROM Trabajadores AS trabajadores
    JOIN Usuarios AS usuarios
        ON usuarios.id = trabajadores.usuarioId
    JOIN TrabajadorEspecialidad AS trabajadorEspecialidad
        ON trabajadorEspecialidad.trabajadorId = trabajadores.id
    WHERE trabajadorEspecialidad.especialidadId = p_especialidad_id
        AND EXISTS (
            SELECT 1
            FROM Servicios AS servicios
            JOIN Resenas AS resenas
                ON resenas.servicioId = servicios.id
            WHERE servicios.trabajadorId = trabajadores.id
            AND servicios.estadoServicio = 'Finalizado'
    )
    ORDER BY
        notaMedia DESC,
        trabajadores.id ASC;
END //

-- RF.05. Historial de incidencias de un trabajador
CREATE PROCEDURE historial_incidencias_trabajador(
    IN p_trabajador_id INT
)
BEGIN
    SELECT
        incidencias.asunto,
        incidencias.estado,
        incidencias.fechaApertura
    FROM Incidencias AS incidencias
    JOIN Servicios AS servicios
        ON servicios.id = incidencias.servicioId
    WHERE servicios.trabajadorId = p_trabajador_id
    ORDER BY
        incidencias.fechaApertura DESC,
        incidencias.id ASC;
END //

-- RF.06. Mensajes no leídos en chats activos
CREATE PROCEDURE mensajes_no_leidos_chats_activos()
BEGIN
    SELECT
        mensajes.contenido,
        mensajes.fechaHora,
        mensajes.chatId,
        chats.servicioId
    FROM Mensajes AS mensajes
    JOIN Chats AS chats
        ON chats.id = mensajes.chatId
    WHERE mensajes.leido = FALSE
        AND chats.activo = TRUE
    ORDER BY
        mensajes.fechaHora ASC,
        mensajes.id ASC;
END //

-- RF.08. Servicios finalizados e ingresos por especialidad
CREATE PROCEDURE resumen_servicios_especialidad()
BEGIN
    SELECT
        especialidades.nombre,
        COUNT(DISTINCT servicios.id) AS numeroServicios,
        COALESCE(SUM(servicios.costeTotal), 0) AS recaudacion
    FROM Especialidades AS especialidades
    LEFT JOIN Servicios AS servicios
        ON servicios.especialidadId = especialidades.id
        AND servicios.estadoServicio = 'Finalizado'
    LEFT JOIN Facturas AS facturas
        ON facturas.servicioId = servicios.id
        AND facturas.pagada = TRUE
    GROUP BY
        especialidades.id,
        especialidades.nombre
    ORDER BY
        recaudacion DESC,
        especialidades.nombre ASC;
END //

-- RF.11. Chats activos asociados a incidencias sin resolver
CREATE PROCEDURE chats_activos_mediacion()
BEGIN
    SELECT
        chats.id AS chatId,
        chats.fechaCreacion,
        incidencias.asunto,
        incidencias.estado,
        clienteUsuario.nombre AS nombreCliente,
        administradorUsuario.nombre AS nombreAdministrador
    FROM Chats AS chats
    JOIN Incidencias AS incidencias
        ON incidencias.id = chats.incidenciaId
    JOIN Clientes AS clientes
        ON clientes.id = incidencias.clienteId
    JOIN Usuarios AS clienteUsuario
        ON clienteUsuario.id = clientes.usuarioId
    JOIN Administradores AS administradores
        ON administradores.id = incidencias.administradorId
    JOIN Usuarios AS administradorUsuario
        ON administradorUsuario.id = administradores.usuarioId
    WHERE chats.activo = TRUE
        AND incidencias.estado IN ('Abierta', 'En revision')
    ORDER BY
        chats.fechaCreacion DESC,
        chats.id ASC;
END //
DELIMITER ;

-- Ejemplo: SELECT nota_media_trabajador(1);
-- Ejemplo: SELECT numero_trabajadores_especialidad(1);
-- Ejemplo: SELECT facturacion_total_pagada();
-- Ejemplo: SELECT total_servicios_cliente(1);
-- Ejemplo: SELECT importe_recaudado_especialidad(1);
-- Ejemplo: CALL trabajadores_mejor_valorados_por_especialidad(1);
-- Ejemplo: CALL historial_incidencias_trabajador(1);
-- Ejemplo: CALL mensajes_no_leidos_chats_activos();
-- Ejemplo: CALL resumen_servicios_especialidad();
-- Ejemplo: CALL chats_activos_mediacion();
