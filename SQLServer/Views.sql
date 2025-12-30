create view vw_citas_detalladas as
select
    c.id_cita,
    c.fecha,
    c.hora,
    d.nombre as doctor,
    d.especialidad,
    p.nombre as paciente,
    c.motivo
from cita c
join doctor d on c.id_doctor = d.id_doctor
join paciente p on c.id_paciente = p.id_paciente;
go

select * from vw_citas_detalladas;


create view vw_pacientes_mayores_40 as
select
    id_paciente,
    nombre,
    edad,
    telefono9
from paciente
where edad > 40;
go

select * from vw_pacientes_mayores_40;


create view vw_doctores_por_especialidad as
select
    especialidad,
    id_doctor,
    nombre,
    telefono
from doctor;
go

select * from vw_doctores_por_especialidad;


create view vw_proximas_citas as
select
    c.id_cita,
    c.fecha,
    c.hora,
    d.nombre as doctor,
    p.nombre as paciente,
    c.motivo
from cita c
join doctor d on c.id_doctor = d.id_doctor
join paciente p on c.id_paciente = p.id_paciente
where c.fecha >= cast(getdate() as date);
go
insert into cita (fecha, hora, id_doctor, id_paciente, motivo) values
('2026-02-10', '09:00', 3, 5, 'control dermatologico'),
('2026-02-12', '11:30', 7, 12, 'revision ortopedica'),
('2026-02-15', '15:00', 14, 20, 'evaluacion alergias');
go

select * from vw_proximas_citas;


create view vw_citas_por_paciente as
select
    p.id_paciente,
    p.nombre as paciente,
    c.id_cita,
    c.fecha,
    c.hora,
    d.nombre as doctor,
    d.especialidad,
    c.motivo
from paciente p
join cita c on p.id_paciente = c.id_paciente
join doctor d on c.id_doctor = d.id_doctor;
go

select * from vw_citas_por_paciente;
