create index idx_doctor_nombre on doctor(nombre);
go

create index idx_doctor_especialidad on doctor(especialidad);
go

create index idx_paciente_nombre on paciente(nombre);
go

create index idx_cita_fecha on cita(fecha);
go

create index idx_cita_fecha on cita(fecha);
go

create index idx_cita_doctor_paciente on cita(id_doctor, id_paciente);
go

select
    t.name as tabla,
    i.name as indice,
    i.type_desc
from sys.indexes i
join sys.tables t on i.object_id = t.object_id
where i.name like 'idx_%';




