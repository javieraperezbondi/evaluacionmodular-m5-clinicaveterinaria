/* EVALUACIÓN MODULAR 3
   BASE DE DATOS: CLÍNICA VETERINARIA*/


CREATE DATABASE clinica_veterinaria;

USE clinica_veterinaria;

-- TABLA DUEÑO
CREATE TABLE Dueno (
    id_dueno INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200),
    telefono VARCHAR(20)
);

-- TABLA MASCOTA
CREATE TABLE Mascota (
    id_mascota INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(50),
    fecha_nacimiento DATE,
    id_dueno INT,
    FOREIGN KEY (id_dueno)
        REFERENCES Dueno(id_dueno)
);

-- TABLA PROFESIONAL
CREATE TABLE Profesional (
    id_profesional INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100)
);

-- TABLA ATENCIÓN
CREATE TABLE Atencion (
    id_atencion INT AUTO_INCREMENT PRIMARY KEY,
    fecha_atencion DATE,
    descripcion TEXT,
    id_mascota INT,
    id_profesional INT,

    FOREIGN KEY (id_mascota)
        REFERENCES Mascota(id_mascota),

    FOREIGN KEY (id_profesional)
        REFERENCES Profesional(id_profesional)
);


-- INSERTAR DUEÑOS
INSERT INTO Dueno (nombre, direccion, telefono)
VALUES
('Juan Pérez', 'Calle Falsa 123', '555-1234'),
('Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
('Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

-- INSERTAR MASCOTAS
INSERT INTO Mascota (nombre, tipo, fecha_nacimiento, id_dueno)
VALUES
('Rex', 'Perro', '2020-05-10', 1),
('Luna', 'Gato', '2019-02-20', 2),
('Fido', 'Perro', '2021-03-15', 3);

-- INSERTAR PROFESIONALES
INSERT INTO Profesional (nombre, especialidad)
VALUES
('Dr. Martínez', 'Veterinario'),
('Dr. Pérez', 'Especialista en dermatología'),
('Dr. López', 'Cardiólogo veterinario');

-- INSERTAR ATENCIONES
INSERT INTO Atencion
(fecha_atencion, descripcion, id_mascota, id_profesional)
VALUES
('2025-03-01', 'Chequeo general', 1, 1),
('2025-03-05', 'Tratamiento dermatológico', 2, 2),
('2025-03-07', 'Consulta cardiológica', 3, 3);

-- MOSTRAR DUEÑOS Y SUS MASCOTAS
SELECT
    d.nombre AS Dueno,
    m.nombre AS Mascota,
    m.tipo
FROM Dueno d
INNER JOIN Mascota m
ON d.id_dueno = m.id_dueno;

-- MOSTRAR ATENCIONES Y PROFESIONALES
SELECT
    m.nombre AS Mascota,
    a.fecha_atencion,
    a.descripcion,
    p.nombre AS Profesional,
    p.especialidad
FROM Atencion a
INNER JOIN Mascota m
ON a.id_mascota = m.id_mascota
INNER JOIN Profesional p
ON a.id_profesional = p.id_profesional;

-- CANTIDAD DE ATENCIONES POR PROFESIONAL
SELECT
    p.nombre,
    COUNT(a.id_atencion) AS Cantidad_Atenciones
FROM Profesional p
LEFT JOIN Atencion a
ON p.id_profesional = a.id_profesional
GROUP BY p.nombre;

-- ACTUALIZAR DIRECCIÓN
UPDATE Dueno
SET direccion = 'Nueva Dirección 456'
WHERE id_dueno = 1;

-- Verificar actualización
SELECT * FROM Dueno;

-- ELIMINAR UNA ATENCIÓN
DELETE FROM Atencion
WHERE id_atencion = 2;

-- VERIFICACIÓN
SELECT * FROM Atencion;

-- TRANSACCIÓN
START TRANSACTION;

INSERT INTO Mascota
(nombre, tipo, fecha_nacimiento, id_dueno)
VALUES
('Max', 'Perro', '2022-08-10', 1);

INSERT INTO Atencion
(fecha_atencion, descripcion, id_mascota, id_profesional)
VALUES
('2025-03-10', 'Vacunación anual', 4, 1);

UPDATE Dueno
SET telefono = '555-9999'
WHERE id_dueno = 1;

COMMIT;

-- Si ocurre algún error ROLLBACK

-- VERIFICACIÓN FINAL
SELECT * FROM Dueno;
SELECT * FROM Mascota;
SELECT * FROM Profesional;
SELECT * FROM Atencion;