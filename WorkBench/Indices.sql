

create index idx_doctor_nombre on doctor(nombre);


create index idx_doctor_especialidad on doctor(especialidad);


create index idx_paciente_nombre on paciente(nombre);


create index idx_cita_fecha on cita(fecha);


create index idx_cita_doctor_paciente on cita(id_doctor, id_paciente);


show index from doctor;
show index from paciente;
show index from cita;
