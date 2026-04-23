
-- ==========================================
-- 1. TABLA CIUDADES
-- ==========================================
CREATE TABLE ciudades (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    departamento VARCHAR(60) DEFAULT 'Boyacá',
    codigo_dane VARCHAR(10) UNIQUE
);

-- ==========================================
-- 2. TABLA ZONAS DE VOTACIÓN
-- ==========================================
CREATE TABLE zonas_votacion (
    id SERIAL PRIMARY KEY,
    id_ciudad INTEGER NOT NULL REFERENCES ciudades(id),
    nombre_zona VARCHAR(80) NOT NULL,
    puesto_votacion VARCHAR(120) NOT NULL,
    direccion VARCHAR(150) NOT NULL
);

-- ==========================================
-- 3. TABLA MESAS DE VOTACIÓN
-- ==========================================
CREATE TABLE mesas_votacion (
    id SERIAL PRIMARY KEY,
    id_zona INTEGER NOT NULL REFERENCES zonas_votacion(id),
    numero_mesa INTEGER NOT NULL,
    capacidad INTEGER DEFAULT 200
);

-- ==========================================
-- 4. TABLA CIUDADANOS
-- ==========================================
CREATE TABLE ciudadanos (
    id SERIAL PRIMARY KEY,
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    vereda_barrio VARCHAR(80) NOT NULL,
    telefono VARCHAR(20) NULL,
    correo VARCHAR(100) NULL,
    id_mesa INTEGER NULL REFERENCES mesas_votacion(id),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 5. TABLA DOCUMENTOS EXPEDIDOS
-- ==========================================
CREATE TABLE documentos_expedidos (
    id SERIAL PRIMARY KEY,
    id_ciudadano INTEGER NOT NULL REFERENCES ciudadanos(id),
    tipo_documento VARCHAR(50) NOT NULL, -- 'Cédula de Ciudadanía', 'Tarjeta de Identidad', etc.
    numero_serie VARCHAR(30) NOT NULL UNIQUE,
    fecha_expedicion DATE NOT NULL,
    fecha_vencimiento DATE NULL,
    estado VARCHAR(20) DEFAULT 'vigente', -- vigente, vencido, cancelado
    observaciones VARCHAR(300) NULL
);

-- ==========================================
-- DATOS DE PRUEBA - CONTEXTO REAL NOBSA
-- ==========================================

-- Ciudades del entorno
INSERT INTO ciudades (nombre, departamento, codigo_dane) VALUES 
('Nobsa', 'Boyacá', '15491'),
('Sogamoso', 'Boyacá', '15762'),
('Duitama', 'Boyacá', '15244');

-- Zonas de votación en Nobsa
INSERT INTO zonas_votacion (id_ciudad, nombre_zona, puesto_votacion, direccion) VALUES 
(1, 'Zona Centro', 'Institución Educativa Nobsa', 'Calle 5 #4-32, Centro'),
(1, 'Zona Heroica', 'Escuela Rural La Heroica', 'Vereda La Heroica s/n'),
(1, 'Zona Norte', 'Colegio Técnico Industrial de Nobsa', 'Carrera 3 #8-15, Norte');

-- Mesas de votación
INSERT INTO mesas_votacion (id_zona, numero_mesa, capacidad) VALUES 
(1, 1, 200), (1, 2, 200), (1, 3, 180),
(2, 1, 150), (2, 2, 150),
(3, 1, 200), (3, 2, 200), (3, 3, 200);

-- Ciudadanos de Nobsa (reales del documento)
INSERT INTO ciudadanos (numero_documento, nombres, apellidos, fecha_nacimiento, vereda_barrio, telefono, id_mesa) VALUES 
('1052345678', 'Carlos Ernesto', 'Pedraza Rondón', '1985-03-12', 'Centro', '3101234567', 1),
('1052345679', 'María del Carmen', 'Suárez Cely', '1992-07-24', 'Heroica', '3117654321', 2),
('1052345680', 'Jorge Hernando', 'Báez Morales', '1978-11-05', 'San Martín', '3124567890', 4),
('1052345681', 'Luz Amparo', 'Chaparro Torres', '2001-01-30', 'El Pino', '3135678901', 6),
('1052345682', 'Pedro Antonio', 'Fonseca Nieto', '1969-09-18', 'Belén', NULL, NULL);

-- Documentos expedidos
INSERT INTO documentos_expedidos (id_ciudadano, tipo_documento, numero_serie, fecha_expedicion, fecha_vencimiento, estado) VALUES 
(1, 'Cédula de Ciudadanía', 'CC-2015-00123', '2015-06-10', NULL, 'vigente'),
(2, 'Cédula de Ciudadanía', 'CC-2018-00456', '2018-09-22', NULL, 'vigente'),
(3, 'Cédula de Ciudadanía', 'CC-2010-00789', '2010-03-15', NULL, 'vigente'),
(4, 'Tarjeta de Identidad', 'TI-2016-01012', '2016-08-01', '2026-08-01', 'vigente'),
(5, 'Cédula de Ciudadanía', 'CC-2005-01345', '2005-11-30', NULL, 'vigente');