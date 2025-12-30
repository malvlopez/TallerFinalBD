-- Crear base de datos (opcional)
CREATE DATABASE clinica;
USE clinica;

-- Tabla de doctores
CREATE TABLE doctor (
    id_doctor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100),
    telefono VARCHAR(20)
);

-- Tabla de pacientes
CREATE TABLE paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    edad INT,
    telefono VARCHAR(20)
);

-- Tabla de citas
CREATE TABLE cita (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    id_doctor INT,
    id_paciente INT,
    motivo VARCHAR(255),
    FOREIGN KEY (id_doctor) REFERENCES doctor(id_doctor),
    FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente)
);

-- Insertar doctores
INSERT INTO doctor (nombre, especialidad, telefono) VALUES
('Dr. Juan Pérez', 'Cardiología', '0991000001'),
('Dra. María López', 'Pediatría', '0991000002'),
('Dr. Carlos Sánchez', 'Dermatología', '0991000003'),
('Dra. Ana Torres', 'Neurología', '0991000004'),
('Dr. Luis Gómez', 'Oftalmología', '0991000005'),
('Dra. Sofía Herrera', 'Ginecología', '0991000006'),
('Dr. Pedro Ramírez', 'Ortopedia', '0991000007'),
('Dra. Elena Cruz', 'Oncología', '0991000008'),
('Dr. Diego Morales', 'Psiquiatría', '0991000009'),
('Dra. Gabriela Vega', 'Endocrinología', '0991000010'),
('Dr. Andrés Castillo', 'Urología', '0991000011'),
('Dra. Patricia Ríos', 'Reumatología', '0991000012'),
('Dr. Fernando León', 'Medicina Interna', '0991000013'),
('Dra. Claudia Méndez', 'Alergología', '0991000014'),
('Dr. Ricardo Silva', 'Otorrinolaringología', '0991000015'),
('Dra. Verónica Ortega', 'Nefrología', '0991000016'),
('Dr. Javier Martínez', 'Traumatología', '0991000017'),
('Dra. Carolina Paredes', 'Hematología', '0991000018'),
('Dr. Miguel Herrera', 'Gastroenterología', '0991000019'),
('Dra. Laura Jiménez', 'Medicina Familiar', '0991000020');

-- Insertar pacientes
INSERT INTO paciente (nombre, edad, telefono) VALUES
('Ana Torres', 30, '0950000001'),
('Luis Gómez', 45, '0950000002'),
('Sofía Herrera', 12, '0950000003'),
('Carlos Ramírez', 28, '0950000004'),
('María López', 36, '0950000005'),
('Jorge Castillo', 52, '0950000006'),
('Elena Cruz', 41, '0950000007'),
('Diego Morales', 19, '0950000008'),
('Gabriela Vega', 33, '0950000009'),
('Andrés Sánchez', 27, '0950000010'),
('Patricia Ríos', 50, '0950000011'),
('Fernando León', 60, '0950000012'),
('Claudia Méndez', 22, '0950000013'),
('Ricardo Silva', 39, '0950000014'),
('Verónica Ortega', 47, '0950000015'),
('Javier Martínez', 31, '0950000016'),
('Carolina Paredes', 26, '0950000017'),
('Miguel Herrera', 55, '0950000018'),
('Laura Jiménez', 34, '0950000019'),
('Pedro Ramírez', 29, '0950000020'),
('Natalia Torres', 23, '0950000021'),
('Esteban Cruz', 42, '0950000022'),
('Valeria Sánchez', 18, '0950000023'),
('Martín López', 37, '0950000024'),
('Camila Gómez', 25, '0950000025'),
('Roberto Castillo', 48, '0950000026'),
('Daniela Vega', 32, '0950000027'),
('Hugo Morales', 53, '0950000028'),
('Paola Méndez', 21, '0950000029'),
('Felipe León', 40, '0950000030');


-- Insertar citas
INSERT INTO cita (fecha, hora, id_doctor, id_paciente, motivo) VALUES
('2025-12-20', '09:00:00', 1, 1, 'Chequeo general'),
('2025-12-20', '10:30:00', 2, 2, 'Consulta pediátrica'),
('2025-12-21', '11:00:00', 3, 3, 'Revisión dermatológica'),
('2025-12-21', '14:00:00', 4, 4, 'Control neurológico'),
('2025-12-22', '09:15:00', 5, 5, 'Examen ocular'),
('2025-12-22', '10:45:00', 6, 6, 'Consulta ginecológica'),
('2025-12-23', '08:30:00', 7, 7, 'Dolor de rodilla'),
('2025-12-23', '13:00:00', 8, 8, 'Seguimiento oncología'),
('2025-12-24', '09:45:00', 9, 9, 'Evaluación psiquiátrica'),
('2025-12-24', '11:15:00', 10, 10, 'Control endocrinológico'),
('2025-12-25', '10:00:00', 11, 11, 'Chequeo urológico'),
('2025-12-25', '12:30:00', 12, 12, 'Dolor articular'),
('2025-12-26', '09:00:00', 13, 13, 'Consulta medicina interna'),
('2025-12-26', '15:00:00', 14, 14, 'Prueba de alergias'),
('2025-12-27', '08:45:00', 15, 15, 'Dolor de garganta'),
('2025-12-27', '10:30:00', 16, 16, 'Control nefrológico'),
('2025-12-28', '09:00:00', 17, 17, 'Fractura en revisión'),
('2025-12-28', '11:00:00', 18, 18, 'Chequeo hematológico'),
('2025-12-29', '09:30:00', 19, 19, 'Consulta gastroenterológica'),
('2025-12-29', '14:00:00', 20, 20, 'Control medicina familiar'),
('2025-12-30', '08:30:00', 1, 21, 'Chequeo cardiológico'),
('2025-12-30', '10:00:00', 2, 22, 'Consulta pediátrica'),
('2025-12-31', '09:15:00', 3, 23, 'Revisión dermatológica'),
('2025-12-31', '11:45:00', 4, 24, 'Control neurológico'),
('2026-01-02', '09:00:00', 5, 25, 'Examen ocular'),
('2026-01-02', '10:30:00', 6, 26, 'Consulta ginecológica'),
('2026-01-03', '08:45:00', 7, 27, 'Dolor de rodilla'),
('2026-01-03', '13:15:00', 8, 28, 'Seguimiento oncología'),
('2026-01-04', '09:30:00', 9, 29, 'Evaluación psiquiátrica'),
('2026-01-04', '11:00:00', 10, 30, 'Control endocrinológico');

