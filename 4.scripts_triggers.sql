-- R.N.01. Cambios y cancelaciones de reservas
DELIMITER //
CREATE OR REPLACE TRIGGER cancelacionReservas
BEFORE UPDATE ON servicios FOR EACH ROW
BEGIN
	DECLARE precioHora DECIMAL(10, 2);
	IF NEW.estadoServicio = 'Cancelado' AND HOUR(TIMEDIFF(OLD.fechaInicio, SYSDATE())) < 12 THEN 
		SET precioHora = (SELECT trabajadores.tarifaHora
								FROM trabajadores
								WHERE NEW.trabajadorId = trabajadores.id);
		SET NEW.costeTotal = precioHora;
		IF NOT EXISTS(SELECT 1 FROM facturas WHERE NEW.id = facturas.servicioId) THEN 
			INSERT INTO facturas(fechaPago, pagada, servicioId) VALUES (NULL, FALSE, NEW.id);
		END IF;
	ELSE
		SET NEW.costeTotal = 0.0;
	END IF;
END //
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

-- R.N.03. Suspensión por baja calificación
DELIMITER //
CREATE OR REPLACE TRIGGER comprobacionNotaTrabajadores
AFTER INSERT ON resenas FOR EACH ROW 
BEGIN 
	DECLARE media DECIMAL(3,2);
	DECLARE trabajadorId INT;
	DECLARE numResenas INT;
	SET trabajadorId = (SELECT trabajadores.id 
					FROM resenas
					JOIN servicios ON resenas.servicioId = servicios.id
					JOIN trabajadores ON servicios.trabajadorId = trabajadores.id
					WHERE resenas.id = NEW.id);
	SET media = (SELECT AVG(resenas.puntuacion) 
					FROM resenas
					JOIN servicios ON resenas.servicioId = servicios.id
					JOIN trabajadores ON servicios.trabajadorId = trabajadores.id
					WHERE trabajadores.id = trabajadorId);
	SET numResenas = (SELECT COUNT(resenas.id)
					FROM resenas
					JOIN servicios ON resenas.servicioId = servicios.id
					JOIN trabajadores ON servicios.trabajadorId = trabajadores.id
					WHERE trabajadores.id = trabajadorId);					
	IF (media <= 2 AND numResenas > 5) THEN 
		UPDATE trabajadores SET trabajadores.validado = FALSE WHERE trabajadores.id = trabajadorId;
	END IF;
END //
DELIMITER ;

-- R.N.04. Retención de cobro por incidencia
DELIMITER //
CREATE OR REPLACE TRIGGER denegarPagoFactura
BEFORE INSERT OR UPDATE ON facturas FOR EACH ROW 
BEGIN 
	DECLARE incidenciasSinCerrar INT;
	SET incidenciasSinCerrar = (SELECT COUNT(incidencias.id)
										FROM incidencias
										WHERE incidencias.servicioId = NEW.servicioId AND incidencias.estado IN ('Abierta', 'En revision'));
	IF incidenciasSinCerrar > 0 AND NEW.pagada THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede pagar una factura con una incidencia abierta en el servicio';
	END IF;							
END //
DELIMITER ;

-- R.N.05. Rebaja del primer servicio
DELIMITER //
CREATE OR REPLACE TRIGGER rebajaPrimerServicio
BEFORE INSERT OR UPDATE ON servicios FOR EACH ROW 
BEGIN 
	DECLARE numServicios INT;
	SET numServicios = (SELECT COUNT(servicios.id)
								FROM servicios
								WHERE servicios.clienteId = NEW.clienteId AND servicios.estado <> 'Cancelado');
	IF numServicios = 0 THEN
		SET New.costeTotal = NEW.costeTotal/2;
	END IF;					
END //
DELIMITER ;

-- R.N.06. Validación obligatoria de trabajadores
DELIMITER //
CREATE OR REPLACE TRIGGER validacionTrabajadores
BEFORE INSERT ON servicios FOR EACH ROW 
BEGIN
	DECLARE validacion BOOLEAN;
	SET validacion = (SELECT trabajadores.validado
							FROM servicios 
							WHERE servicios.trabajadorId = NEW.trabajadorId);
	IF validacion = FALSE THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede crear un servicio si el trabajador no esta validado';
	END IF;							
END //
DELIMITER ;
