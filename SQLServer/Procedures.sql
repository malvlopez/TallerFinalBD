create procedure sp_insertar_doctor
    @nombre varchar(100),
    @especialidad varchar(100),
    @telefono varchar(20)
as
begin
    insert into doctor (nombre, especialidad, telefono)
    values (@nombre, @especialidad, @telefono);
end;
go

exec sp_insertar_doctor 'dr. marco paz', 'cardiologia', '0998887777';

select * from doctor where nombre like 'dr. marco paz';




create procedure sp_insertar_paciente
    @nombre varchar(100),
    @edad int,
    @telefono varchar(20)
as
begin
    insert into paciente (nombre, edad, telefono)
    values (@nombre, @edad, @telefono);
end;
go

exec sp_insertar_paciente 'lucia fernandez', 29, '0951112222';

select * from paciente where nombre like 'lucia fernandez'



create procedure sp_insertar_cita
    @fecha date,
    @hora time,
    @id_doctor int,
    @id_paciente int,
    @motivo varchar(255)
as
begin
    insert into cita (fecha, hora, id_doctor, id_paciente, motivo)
    values (@fecha, @hora, @id_doctor, @id_paciente, @motivo);
end;
go

exec sp_insertar_cita '2026-03-01', '10:00', 1, 2, 'control general';
select * from cita where id_cita = 24;



create procedure sp_listar_citas_doctor
    @id_doctor int
as
begin
    select
        c.id_cita,
        c.fecha,
        c.hora,
        p.nombre as paciente,
        c.motivo
    from cita c
    join paciente p on c.id_paciente = p.id_paciente
    where c.id_doctor = @id_doctor
    order by c.fecha, c.hora;
end;
go

exec sp_listar_citas_doctor 1;


create procedure sp_listar_citas_paciente
    @id_paciente int
as
begin
    select
        c.id_cita,
        c.fecha,
        c.hora,
        d.nombre as doctor,
        d.especialidad,
        c.motivo
    from cita c
    join doctor d on c.id_doctor = d.id_doctor
    where c.id_paciente = @id_paciente
    order by c.fecha, c.hora;
end;
go
exec sp_listar_citas_paciente 2;







