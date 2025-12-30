
create view vw_citas_doctor_paciente as
select
    c.id_cita,
    c.fecha,
    c.hora,
    d.nombre as nombre_doctor,
    p.nombre as nombre_paciente,
    c.motivo
from cita c
inner join doctor d on c.id_doctor = d.id_doctor
inner join paciente p on c.id_paciente = p.id_paciente;

select * from vw_citas_doctor_paciente;


create view vista_pacientes_mayores_40 as
select 
    id_paciente,
    nombre,
    edad,
    telefono
from paciente
where edad > 40;
select * from vista_pacientes_mayores_40;

create view vista_doctores_especialidad as
select 
    especialidad,
    nombre,
    telefono
from doctor
order by especialidad;
select * from vista_pacientes_mayores_40;


create view vista_proximas_citas as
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
where c.fecha >= CURDATE();
select * from vista_proximas_citas;


create view vista_citas_por_paciente as
select 
    p.id_paciente,
    p.nombre as paciente,
    c.fecha,
    c.hora,
    d.nombre as doctor,
    c.motivo
from cita c
join paciente p on c.id_paciente = p.id_paciente
join doctor d on c.id_doctor = d.id_doctor
order by p.nombre, c.fecha;

select * from vista_citas_por_paciente;


