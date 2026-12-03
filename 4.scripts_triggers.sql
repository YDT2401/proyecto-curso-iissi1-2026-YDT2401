-- R.N.02. Restricción de reseñas
DELIMITER //
CREATE OR REPLACE TRIGGER comprobarReseña
BEFORE INSERT ON resenas FOR EACH ROW 
BEGIN 
	DECLARE estado VARCHAR(255);
	SET estado = (SELECT servicios.estadoServicio
						FROM servicios
						JOIN resenas ON resenas.servicioId = servicios.id
						WHERE resenas.id = NEW.id); 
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
	SET media = (SELECT AVG(resenas.puntuacion) 
					FROM resenas
					JOIN servicios ON resenas.servicioId = servicios.id
					JOIN trabajadores ON servicios.trabajadorId = trabajadores.id);
	SET trabajadorId = (SELECT trabajadores.id 
					FROM resenas
					JOIN servicios ON resenas.servicioId = servicios.id
					JOIN trabajadores ON servicios.trabajadorId = trabajadores.id
					WHERE resenas.id = NEW.id);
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
	DECLARE estadoIncidencia VARCHAR(255);
	SET estadoIncidencia = SELECT	incidencias.estado
									FROM facturas
									JOIN servicios ON servicios.id = facturas.servicioId
									JOIN incidencias ON incidencias.servicioId = servicios.id
									WHERE facturas.id = NEW.id;
	IF estadoIncidencia IN ('Abierta', 'En revision') AND NEW.pagada = TRUE THEN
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
								WHERE servicios.clienteId = NEW.clienteId);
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
	IF estadoIncidencia IN ('Abierta', 'En revision') AND NEW.pagada = TRUE THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede crear un servicio si el trabajador no esta validado';
	END IF;							
END //
DELIMITER ;