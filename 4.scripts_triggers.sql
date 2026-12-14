DELIMITER //

-- R.N.01. Cambios y cancelaciones de reservas
CREATE OR REPLACE TRIGGER cancelacionReservas
BEFORE UPDATE ON Servicios FOR EACH ROW
BEGIN
    IF NEW.estadoServicio = 'Cancelado' AND OLD.estadoServicio <> 'Cancelado' THEN
        IF TIMESTAMPDIFF(HOUR, NOW(), OLD.fechaInicio) < 12 THEN
            SET NEW.costeTotal = (SELECT tarifaHora FROM Trabajadores WHERE id = NEW.trabajadorId);
        ELSE
            SET NEW.costeTotal = 0.00;
        END IF;
    END IF;
END //
<<<<<<< HEAD
=======
DELIMITER ;
 
-- R.N.02. Restricción de reseñas
DELIMITER //
CREATE OR REPLACE TRIGGER comprobarResena
BEFORE INSERT ON resenas FOR EACH ROW 
BEGIN 
	DECLARE estado VARCHAR(255);
	SET estado = (SELECT servicios.estadoServicio
						FROM resenas
						JOIN servicios ON resenas.servicioId = servicios.id
						WHERE resenas.servicioId = NEW.servicioId); 
	IF estado <> 'Finalizado' THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Para poder poner una reseña hace falta que haya un servicio finalizado';
	END IF;
END //
DELIMITER ;
>>>>>>> 7f2d5ded76bebe88e55e0d609746d0e1fd7275b6

CREATE OR REPLACE TRIGGER cancelacionReservasFactura
AFTER UPDATE ON Servicios FOR EACH ROW
BEGIN
    IF NEW.estadoServicio = 'Cancelado' AND OLD.estadoServicio <> 'Cancelado'
       AND NEW.costeTotal > 0
       AND NOT EXISTS (SELECT 1 FROM Facturas WHERE servicioId = NEW.id) THEN
        INSERT INTO Facturas (fechaPago, pagada, servicioId) VALUES (NULL, FALSE, NEW.id);
    END IF;
END //


-- R.N.02. Restricción de reseñas: solo sobre servicios finalizados
CREATE OR REPLACE TRIGGER comprobarResena
BEFORE INSERT ON Resenas FOR EACH ROW
BEGIN
    DECLARE vEstado VARCHAR(20);
    SELECT estadoServicio INTO vEstado FROM Servicios WHERE id = NEW.servicioId;
    IF vEstado IS NULL OR vEstado <> 'Finalizado' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Para poder poner una reseña hace falta que haya un servicio finalizado';
    END IF;
END //


-- R.N.03. Suspensión por baja calificación (media <= 2 con más de 5 reseñas)
CREATE OR REPLACE TRIGGER comprobacionNotaTrabajadores
AFTER INSERT ON Resenas FOR EACH ROW
BEGIN
    DECLARE vTrabajadorId INT;
    DECLARE vMedia DECIMAL(3,2);
    DECLARE vNumResenas INT;

    SELECT trabajadorId INTO vTrabajadorId FROM Servicios WHERE id = NEW.servicioId;

    SELECT AVG(r.puntuacion), COUNT(r.id) INTO vMedia, vNumResenas
    FROM Resenas r
    JOIN Servicios s ON r.servicioId = s.id
    WHERE s.trabajadorId = vTrabajadorId;

    IF vMedia <= 2 AND vNumResenas > 5 THEN
        UPDATE Trabajadores SET validado = FALSE WHERE id = vTrabajadorId;
    END IF;
END //
<<<<<<< HEAD


-- R.N.04. Retención de cobro: no se puede pagar con incidencia sin cerrar
CREATE OR REPLACE TRIGGER denegarPagoFacturaInsert
BEFORE INSERT ON Facturas FOR EACH ROW
BEGIN
    IF NEW.pagada AND EXISTS (SELECT 1 FROM Incidencias
                              WHERE servicioId = NEW.servicioId
                                AND estado IN ('Abierta', 'En revision')) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede pagar una factura con una incidencia abierta en el servicio';
    END IF;
END //

CREATE OR REPLACE TRIGGER denegarPagoFacturaUpdate
BEFORE UPDATE ON Facturas FOR EACH ROW
BEGIN
    IF NEW.pagada AND EXISTS (SELECT 1 FROM Incidencias
                              WHERE servicioId = NEW.servicioId
                                AND estado IN ('Abierta', 'En revision')) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede pagar una factura con una incidencia abierta en el servicio';
    END IF;
END //


-- R.N.05. Rebaja del 50 % en el primer servicio del cliente (solo al insertar)

CREATE OR REPLACE TRIGGER rebajaPrimerServicio
BEFORE INSERT ON Servicios FOR EACH ROW
BEGIN
    IF NEW.estadoServicio <> 'Cancelado'
       AND NOT EXISTS (SELECT 1 FROM Servicios
                       WHERE clienteId = NEW.clienteId
                         AND estadoServicio <> 'Cancelado') THEN
        SET NEW.costeTotal = NEW.costeTotal / 2;
    END IF;
END //


-- R.N.06. Solo trabajadores validados pueden recibir servicios
CREATE OR REPLACE TRIGGER validacionTrabajadores
BEFORE INSERT ON Servicios FOR EACH ROW
BEGIN
    DECLARE vValidado BOOLEAN;
    SELECT validado INTO vValidado FROM Trabajadores WHERE id = NEW.trabajadorId;
    IF IFNULL(vValidado, FALSE) = FALSE THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede crear un servicio si el trabajador no esta validado';
    END IF;
END //

DELIMITER ;
=======
DELIMITER ;
>>>>>>> 7f2d5ded76bebe88e55e0d609746d0e1fd7275b6
