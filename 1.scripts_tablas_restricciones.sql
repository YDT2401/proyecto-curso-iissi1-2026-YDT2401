DROP TABLE IF EXISTS Mensajes;
DROP TABLE IF EXISTS Chats;
DROP TABLE IF EXISTS Resenas;
DROP TABLE IF EXISTS Facturas;
DROP TABLE IF EXISTS Incidencias;
DROP TABLE IF EXISTS Servicios;
DROP TABLE IF EXISTS TrabajadorEspecialidad;
DROP TABLE IF EXISTS Especialidades;
DROP TABLE IF EXISTS Trabajadores;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Administradores;
DROP TABLE IF EXISTS Usuarios;

CREATE OR REPLACE TABLE Usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    telefono INT NOT NULL
);

CREATE TABLE Administradores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT NOT NULL UNIQUE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT NOT NULL UNIQUE,
    direccion VARCHAR(255) NOT NULL,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Trabajadores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT NOT NULL UNIQUE,
    dni VARCHAR(255) NOT NULL UNIQUE,
    tarifaHora DECIMAL(8,2) NOT NULL,
    validado BOOLEAN NOT NULL DEFAULT FALSE,
    zonaTrabajo VARCHAR(255) NOT NULL,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

<<<<<<< HEAD
CREATE TABLE Especialidades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    descripcion VARCHAR(255) NOT NULL
=======
CREATE OR REPLACE TABLE Especialidades(
	id INT PRIMARY KEY AUTO_INCREMENT,
	nombre VARCHAR(255) NOT NULL,
	descripcion VARCHAR(255) NOT NULL
>>>>>>> 7f2d5ded76bebe88e55e0d609746d0e1fd7275b6
);

CREATE TABLE TrabajadorEspecialidad (
    id INT PRIMARY KEY AUTO_INCREMENT,
    trabajadorId INT NOT NULL,
    especialidadId INT NOT NULL,
    UNIQUE (trabajadorId, especialidadId),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (especialidadId) REFERENCES Especialidades(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

<<<<<<< HEAD
CREATE TABLE Servicios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clienteId INT NOT NULL,
    trabajadorId INT NOT NULL,
    especialidadId INT NOT NULL,
    fechaInicio DATETIME NOT NULL,
    fechaFin DATETIME NOT NULL CHECK(fechaFin > fechaInicio),
    estadoServicio ENUM('Pendiente','En_proceso','Finalizado','Cancelado') NOT NULL,
    costeTotal DECIMAL(10,2),
    FOREIGN KEY (clienteId) REFERENCES Clientes(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (especialidadId) REFERENCES Especialidades(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
=======
CREATE OR REPLACE TABLE Servicios (
	id INT PRIMARY KEY AUTO_INCREMENT,
	clienteId INT NOT NULL,
	trabajadorId INT NOT NULL,
	especialidadId INT NOT NULL,
	fechaInicio DATETIME NOT NULL,
	fechaFin DATETIME NOT NULL CHECK(fechaFin > fechaInicio),
	estadoServicio ENUM('Pendiente','En_proceso','Finalizado','Cancelado') NOT NULL,
	costeTotal DECIMAL(10,2),
	FOREIGN KEY (clienteId) REFERENCES Clientes(id)
		ON DELETE CASCADE  
		ON UPDATE CASCADE,
	FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(id)
		ON DELETE CASCADE  
		ON UPDATE CASCADE,
	FOREIGN KEY (especialidadId) REFERENCES Especialidades(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
>>>>>>> 7f2d5ded76bebe88e55e0d609746d0e1fd7275b6
);

CREATE TABLE Incidencias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clienteId INT NOT NULL,
    administradorId INT NOT NULL,
    servicioId INT NOT NULL,
    asunto VARCHAR(255) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    estado ENUM('Abierta', 'En revision', 'Resuelta') NOT NULL,
    fechaApertura DATE NOT NULL,
    fechaResolucion DATE CHECK(fechaResolucion IS NULL OR fechaResolucion >= fechaApertura),
    FOREIGN KEY (clienteId) REFERENCES Clientes(id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,
    FOREIGN KEY (administradorId) REFERENCES Administradores(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (servicioId) REFERENCES Servicios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Facturas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fechaPago DATE,
    pagada BOOLEAN NOT NULL CHECK((fechaPago IS NULL AND pagada IS FALSE) OR (fechaPago IS NOT NULL AND pagada IS TRUE)),
    servicioId INT NOT NULL,
    FOREIGN KEY (servicioId) REFERENCES Servicios(id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
);

CREATE TABLE Resenas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    puntuacion INT NOT NULL CHECK(puntuacion BETWEEN 1 AND 5),
    fecha DATETIME NOT NULL,
    comentario VARCHAR(255),
    servicioId INT NOT NULL,
    clienteId INT NOT NULL,
    FOREIGN KEY (servicioId) REFERENCES Servicios(id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,
    FOREIGN KEY (clienteId) REFERENCES Clientes(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

<<<<<<< HEAD
CREATE TABLE Chats (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fechaCreacion DATE NOT NULL,
    activo BOOLEAN NOT NULL,
    servicioId INT NOT NULL,
    incidenciaId INT,
    FOREIGN KEY (servicioId) REFERENCES Servicios(id)
        ON DELETE RESTRICT
=======
CREATE OR REPLACE TABLE Chats(
	 id INT PRIMARY KEY AUTO_INCREMENT,
	 fechaCreacion DATE NOT NULL,
	 activo BOOLEAN NOT NULL,
	 servicioId INT NOT NULL,
	 incidenciaId INT, 
	 FOREIGN KEY (servicioId) REFERENCES Servicios(id) 
        ON DELETE RESTRICT 
>>>>>>> 7f2d5ded76bebe88e55e0d609746d0e1fd7275b6
        ON UPDATE RESTRICT,
    FOREIGN KEY (incidenciaId) REFERENCES Incidencias(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

<<<<<<< HEAD
CREATE TABLE Mensajes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    contenido VARCHAR(255) NOT NULL,
    fechaHora DATETIME NOT NULL,
    leido BOOLEAN NOT NULL DEFAULT FALSE,
    chatId INT NOT NULL,
    usuarioId INT NOT NULL,
    mensajeAnteriorId INT,
    FOREIGN KEY (chatId) REFERENCES Chats(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (mensajeAnteriorId) REFERENCES Mensajes(id)
=======
CREATE OR REPLACE TABLE Mensajes(
	 id INT PRIMARY KEY AUTO_INCREMENT,
	 contenido VARCHAR(255) NOT NULL,
	 fechaHora DATETIME NOT NULL,
	 leido BOOLEAN NOT NULL DEFAULT FALSE,
	 chatId INT NOT NULL,
	 usuarioId INT NOT NULL,
	 mensajeAnteriorId INT,
	 FOREIGN KEY (chatId) REFERENCES Chats(id) 
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id) 
        ON DELETE CASCADE
        ON UPDATE CASCADE,
	FOREIGN KEY (mensajeAnteriorId) REFERENCES Mensajes(id) 
>>>>>>> 7f2d5ded76bebe88e55e0d609746d0e1fd7275b6
        ON DELETE SET NULL
        ON UPDATE CASCADE
);
