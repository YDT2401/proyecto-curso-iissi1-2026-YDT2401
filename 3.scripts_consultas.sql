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

-- RF.08. Recaudación por cancelación de servicios


-- RF.09. Catálogo de especialidades
SELECT nombre, descripcion
FROM especialidad
ORDER BY nombre ASC;

-- RF.10. Búsqueda de trabajadores por tarifa
SELECT dni, tarifaHora
FROM trabajadores 
WHERE tarifaHora 

-- RF.11. Control de incidencias en revisión


-- RF.12. Recuento de mensajes del sistema
SELECT 
