-- RF.01. Suma total de los importes de los pagos
SELECT SUM(servicios.costeTotal)
FROM facturas
JOIN servicios ON facturas.servicioId = servicios.id
WHERE facturas.pagada IS TRUE;

-- RF.02. Listado de clientes con más servicios
SELECT usuarios.nombre, clientes.direccion, COUNT(servicios.id)
FROM clientes 
JOIN usuarios ON clientes.usuarioId = usuarios.id
JOIN servicios ON clientes.id = servicios.clienteId
GROUP BY usuarios.nombre
ORDER BY COUNT(servicios.id) DESC;

-- RF.04. Servicios finalizados con facturas pendientes
SELECT usuarios.email, usuarios.telefono
FROM servicios
JOIN clientes ON clientes.id = servicios.clienteId
JOIN usuarios ON usuarios.id = clientes.usuarioId
JOIN facturas ON facturas.servicioId = servicios.id
WHERE servicios.estadoServicio = 'Finalizado' AND facturas.pagada = FALSE;

-- RF.06. Mensajes no leídos en chats activos6
SELECT mensajes.contenido, mensajes.fechaHora, servicios.id
FROM chats
JOIN mensajes ON mensajes.chatId = chats.id
JOIN servicios ON servicios.id = chats.servicioId
WHERE chats.activo = TRUE AND mensajes.leido = FALSE;

-- RF.07. Productividad de administradores en incidencias
SELECT usuarios.nombre, COUNT(incidencias.id)	
FROM administradores
JOIN usuarios ON usuarios.id = administradores.usuarioId
JOIN incidencias ON administradores.id = incidencias.administradorId
WHERE incidencias.estado = 'Resuelta'
GROUP BY administradores.id;

-- RF.08. Ingresos y servicios finalizados por especialidad
SELECT especialidad.nombre, COUNT(servicios.id) AS totalServicios, SUM(servicios.costeTotal) AS ingresosTotales
FROM especialidad
JOIN servicios ON servicios.especialidadId = especialidad.id
JOIN facturas ON facturas.servicioId = servicios.Id
WHERE servicios.estadoServicio = 'Finalizado' AND facturas.pagada = TRUE
GROUP BY especialidad.id, especialidadnombre
ORDER BY ingresosTotales DESC;

-- RF.09. Ranking de trabajadores validados por valoración media
SELECT nombre, descripcion
FROM especialidad
ORDER BY nombre ASC;

-- RF.10. Oferta de trabajadores validados y tarifa media por especialidad y zona
SELECT dni, tarifaHora
FROM trabajadores 
WHERE tarifaHora <= 33.00
  AND validado = TRUE
ORDER BY tarifaHora ASC;

-- RF.11. Chats activos de mediación en incidencias sin resolver
SELECT asunto, descripcion
FROM incidencias
WHERE estado = 'En revision';

-- RF.12. Trazabilidad de respuestas en conversaciones de servicios
SELECT COUNT(*) AS totalMensajesMesActual
FROM mensajes
WHERE MONTH (fechaHora) = MONTH(CURDATE())
  AND YEAR(fechaHora) = YEAR(CURDATE());
