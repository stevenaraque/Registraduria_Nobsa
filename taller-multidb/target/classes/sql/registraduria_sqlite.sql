-- ============================================
-- REGISTRADURIA MUNICIPAL DE NOBSA
-- Script para SQLite (sintaxis adaptada)
-- ============================================

-- 1. CIUDADES
CREATE TABLE IF NOT EXISTS ciudades (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    departamento TEXT DEFAULT 'Boyacá',
    codigo_dane TEXT UNIQUE
);

-- 2. ZONAS DE VOTACION
CREATE TABLE IF NOT EXISTS zonas_votacion (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_ciudad INTEGER REFERENCES ciudades(id),
    nombre_zona TEXT NOT NULL,
    puesto_votacion TEXT NOT NULL,
    direccion TEXT NOT NULL
);

-- 3. MESAS DE VOTACION
CREATE TABLE IF NOT EXISTS mesas_votacion (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_zona INTEGER REFERENCES zonas_votacion(id),
    numero_mesa INTEGER NOT NULL,
    capacidad INTEGER DEFAULT 200
);

-- 4. CIUDADANOS
CREATE TABLE IF NOT EXISTS ciudadanos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    numero_documento TEXT NOT NULL UNIQUE,
    nombres TEXT NOT NULL,
    apellidos TEXT NOT NULL,
    fecha_nacimiento TEXT NOT NULL,
    vereda_barrio TEXT NOT NULL,
    telefono TEXT,
    correo TEXT,
    id_mesa INTEGER REFERENCES mesas_votacion(id),
    fecha_registro TEXT DEFAULT (datetime('now'))
);

-- 5. DOCUMENTOS EXPEDIDOS
CREATE TABLE IF NOT EXISTS documentos_expedidos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_ciudadano INTEGER REFERENCES ciudadanos(id),
    tipo_documento TEXT NOT NULL,
    numero_serie TEXT NOT NULL UNIQUE,
    fecha_expedicion TEXT NOT NULL,
    fecha_vencimiento TEXT,
    estado TEXT DEFAULT 'vigente',
    observaciones TEXT
);

-- ============================================
-- DATOS DE PRUEBA (FECHAS CON FORMATO COMPLETO)
-- ============================================

-- Ciudades
INSERT INTO ciudades (nombre, departamento, codigo_dane) VALUES 
('Nobsa', 'Boyacá', '15491'),
('Sogamoso', 'Boyacá', '15762'),
('Duitama', 'Boyacá', '15244');

-- Zonas de votación
INSERT INTO zonas_votacion (id_ciudad, nombre_zona, puesto_votacion, direccion) VALUES 
(1, 'Zona Centro', 'Institución Educativa Nobsa', 'Calle 5 #4-32, Centro'),
(1, 'Zona Heroica', 'Escuela Rural La Heroica', 'Vereda La Heroica s/n'),
(1, 'Zona Norte', 'Colegio Técnico Industrial de Nobsa', 'Carrera 3 #8-15, Norte');

-- Mesas de votación
INSERT INTO mesas_votacion (id_zona, numero_mesa, capacidad) VALUES 
(1, 1, 200),
(1, 2, 200),
(1, 3, 180),
(2, 1, 150),
(2, 2, 150),
(3, 1, 200),
(3, 2, 200),
(3, 3, 200);

-- Ciudadanos (con mesas asignadas)
-- ✅ IMPORTANTE: Las fechas llevan '00:00:00' para que SQLite JDBC las parsee bien
INSERT INTO ciudadanos (numero_documento, nombres, apellidos, fecha_nacimiento, vereda_barrio, telefono, id_mesa) VALUES 
('1052345678', 'Carlos Ernesto', 'Pedraza Rondón', '1985-03-12 00:00:00', 'Centro', '3101234567', 1),
('1052345679', 'María del Carmen', 'Suárez Cely', '1992-07-24 00:00:00', 'Heroica', '3117654321', 2),
('1052345680', 'Jorge Hernando', 'Báez Morales', '1978-11-05 00:00:00', 'San Martín', '3124567890', 4),
('1052345681', 'Luz Amparo', 'Chaparro Torres', '2001-01-30 00:00:00', 'El Pino', '3135678901', 6),
('1052345682', 'Pedro Antonio', 'Fonseca Nieto', '1969-09-18 00:00:00', 'Belén', NULL, NULL);

-- Documentos expedidos
INSERT INTO documentos_expedidos (id_ciudadano, tipo_documento, numero_serie, fecha_expedicion, fecha_vencimiento, estado) VALUES 
(1, 'Cédula de Ciudadanía', 'CC-2015-00123', '2015-06-10 00:00:00', NULL, 'vigente'),
(2, 'Cédula de Ciudadanía', 'CC-2018-00456', '2018-09-22 00:00:00', NULL, 'vigente'),
(3, 'Cédula de Ciudadanía', 'CC-2010-00789', '2010-03-15 00:00:00', NULL, 'vigente'),
(4, 'Tarjeta de Identidad', 'TI-2016-01012', '2016-08-01 00:00:00', '2026-08-01 00:00:00', 'vigente'),
(5, 'Cédula de Ciudadanía', 'CC-2005-01345', '2005-11-30 00:00:00', NULL, 'vigente');