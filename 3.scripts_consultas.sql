-- RF.02. Listado de clientes con más servicios
SELECT usuarios.nombre, clientes.direccion, COUNT(servicios.id) AS numeroServicios
FROM clientes 
JOIN usuarios ON clientes.usuarioId = usuarios.id
JOIN servicios ON clientes.id = servicios.clienteId
GROUP BY usuarios.nombre
ORDER BY COUNT(servicios.id) DESC;

-- RF.04. Servicios finalizados con facturas pendientes
SELECT servicios.id, usuarios.email, usuarios.telefono
FROM servicios
JOIN clientes ON clientes.id = servicios.clienteId
JOIN usuarios ON usuarios.id = clientes.usuarioId
JOIN facturas ON facturas.servicioId = servicios.id
WHERE servicios.estadoServicio = 'Finalizado' AND facturas.pagada = FALSE;

-- RF.06. Mensajes no leídos en chats activos
SELECT mensajes.contenido, mensajes.fechaHora, servicios.id
FROM chats
JOIN mensajes ON mensajes.chatId = chats.id
JOIN servicios ON servicios.id = chats.servicioId
WHERE chats.activo = TRUE AND mensajes.leido = FALSE;

-- RF.07. Productividad de administradores en incidencias
SELECT usuarios.nombre, COUNT(incidencias.id) AS incidenciasResueltas 
FROM administradores
JOIN usuarios ON usuarios.id = administradores.usuarioId
JOIN incidencias ON administradores.id = incidencias.administradorId
WHERE incidencias.estado = 'Resuelta'
GROUP BY administradores.id;

-- RF.09. Ranking de trabajadores validados por valoración media
SELECT Usuarios.nombre, Trabajadores.dni, Trabajadores.zonaTrabajo,
       AVG(Resenas.puntuacion) AS notaMedia, COUNT(Resenas.id) AS numeroResenas
FROM Trabajadores
JOIN Usuarios ON Usuarios.id = Trabajadores.usuarioId
JOIN Servicios ON Servicios.trabajadorId = Trabajadores.id AND Servicios.estadoServicio = 'Finalizado'
JOIN Resenas ON Resenas.servicioId = Servicios.id
WHERE Trabajadores.validado = TRUE
GROUP BY Trabajadores.id, Usuarios.nombre, Trabajadores.dni, Trabajadores.zonaTrabajo
ORDER BY notaMedia DESC;


-- RF.10. Oferta de trabajadores validados y tarifa media por especialidad y zona
SELECT Especialidades.nombre AS especialidad, Trabajadores.zonaTrabajo,
       COUNT(Trabajadores.id) AS numeroTrabajadores, AVG(Trabajadores.tarifaHora) AS tarifaMedia
FROM Especialidades
JOIN TrabajadorEspecialidad ON TrabajadorEspecialidad.especialidadId = Especialidades.id
JOIN Trabajadores ON Trabajadores.id = TrabajadorEspecialidad.trabajadorId
WHERE Trabajadores.validado = TRUE
GROUP BY Especialidades.id, Especialidades.nombre, Trabajadores.zonaTrabajo
ORDER BY Especialidades.nombre ASC, Trabajadores.zonaTrabajo ASC;
