CREATE VIEW vw_citas_completas AS
SELECT
    c.id_cita,
    c.fecha,
    c.hora,
    d.nombre AS doctor,
    p.nombre AS paciente,
    c.motivo
FROM cita c
JOIN doctor d ON c.id_doctor = d.id_doctor
JOIN paciente p ON c.id_paciente = p.id_paciente;

select * from vw_citas_completas


CREATE VIEW vw_pacientes_mayores_40 AS
SELECT *
FROM paciente
WHERE edad > 40;

select * from vw_pacientes_mayores_40;


CREATE VIEW vw_doctores_por_especialidad AS
SELECT especialidad, nombre
FROM doctor
ORDER BY especialidad;

select * from vw_doctores_por_especialidad;



CREATE VIEW vw_proximas_citas AS
SELECT *
FROM cita
WHERE fecha >= CURRENT_DATE;

select * from vw_proximas_citas;


CREATE VIEW vw_citas_por_paciente AS
SELECT
    p.nombre AS paciente,
    c.fecha,
    c.hora,
    c.motivo
FROM cita c
JOIN paciente p ON c.id_paciente = p.id_paciente;

select * from vw_citas_por_paciente;

