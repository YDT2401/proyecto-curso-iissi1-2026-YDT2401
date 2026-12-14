
-- Funciones y procedimientos asociados a requisitos de CleanConnect
DROP PROCEDURE IF EXISTS trabajadores_mejor_valorados_por_especialidad;
DROP PROCEDURE IF EXISTS historial_incidencias_trabajador;
DROP FUNCTION IF EXISTS nota_media_trabajador;
DROP FUNCTION IF EXISTS numero_trabajadores_especialidad;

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
DELIMITER ;

-- Ejemplo: SELECT nota_media_trabajador(1);
-- Ejemplo: SELECT numero_trabajadores_especialidad(1);
-- Ejemplo: CALL trabajadores_mejor_valorados_por_especialidad(1);
-- Ejemplo: CALL historial_incidencias_trabajador(1);
