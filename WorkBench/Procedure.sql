delimiter //
create procedure insertar_doctor(
    in p_nombre varchar(100),
    in p_especialidad varchar(100),
    in p_telefono varchar(20)
)
begin
    insert into doctor (nombre, especialidad, telefono)
    values (p_nombre, p_especialidad, p_telefono);
end//
delimiter ;

call insertar_doctor('dr. jose paz', 'cirugia', '095647898');

select * from doctor where nombre = "dr. jose paz";


delimiter //
create procedure insertar_paciente(
    in p_nombre varchar(100),
    in p_edad int,
    in p_telefono varchar(20)
)
begin
    insert into paciente (nombre, edad, telefono)
    values (p_nombre, p_edad, p_telefono);
end//
delimiter ;
call insertar_paciente('Maria Paz', 25, '0985897265');
select * from paciente where nombre = "maria paz";


delimiter //
create procedure insertar_cita(
    in p_fecha date,
    in p_hora time,
    in p_id_doctor int,
    in p_id_paciente int,
    in p_motivo varchar(255)
)
begin
    insert into cita (fecha, hora, id_doctor, id_paciente, motivo)
    values (p_fecha, p_hora, p_id_doctor, p_id_paciente, p_motivo);
end//
delimiter ;
call insertar_cita('2026-01-10', '10:00:00', 1, 1, 'control general');
select * from cita where id_doctor = 1 and id_paciente = 1;


delimiter //
create procedure listar_citas_por_doctor(in p_id_doctor int)
begin
    select c.fecha, c.hora, p.nombre as paciente, c.motivo
    from cita c
    join paciente p on c.id_paciente = p.id_paciente
    where c.id_doctor = p_id_doctor;
end//
delimiter ;
call listar_citas_por_doctor(1);


delimiter //
create procedure listar_citas_por_paciente(in p_id_paciente int)
begin
    select c.fecha, c.hora, d.nombre as doctor, c.motivo
    from cita c
    join doctor d on c.id_doctor = d.id_doctor
    where c.id_paciente = p_id_paciente;
end//
delimiter ;
call listar_citas_por_paciente(1);


