-- 1. índice en nombre de doctor
create index idx_doctor_nombre on doctor(nombre);

-- 2. índice en especialidad
create index idx_doctor_especialidad on doctor(especialidad);

-- 3. índice en nombre de paciente
create index idx_paciente_nombre on paciente(nombre);

-- 4. índice en fecha de cita
create index idx_cita_fecha on cita(fecha);

-- 5. índice compuesto en doctor + paciente en citas
create index idx_cita_doctor_paciente on cita(id_doctor, id_paciente);