create table log_clinica (
    id_log int identity(1,1) primary key,
    tabla varchar(50),
    accion varchar(50),
    fecha_registro datetime default getdate(),
    detalles varchar(255)
);
go


create trigger tg_log_insert_paciente
on paciente
after insert
as
begin
    insert into log_clinica (tabla, accion, detalles)
    select
        'paciente',
        'insert',
        'nuevo paciente: ' + nombre
    from inserted;
end;
go

insert into paciente (nombre, edad, telefono) values ('paciente de prueba', 30, '0900000001');
insert into paciente (nombre, edad, telefono) values ('paciente de prueba Para update', 30, '0900000011');
select * from log_clinica;


create trigger tg_log_delete_paciente
on paciente
after delete
as
begin
    insert into log_clinica (tabla, accion, detalles)
    select
        'paciente',
        'delete',
        'paciente eliminado: ' + nombre
    from deleted;
end;
go

delete from paciente where nombre = 'paciente de prueba';
select * from log_clinica;



create trigger tg_log_update_paciente
on paciente
after update
as
begin
    insert into log_clinica (tabla, accion, detalles)
    select
        'paciente',
        'update',
        'paciente actualizado: ' + nombre
    from inserted;
end;
go
update paciente set telefono = '0911111111' where nombre = 'paciente de prueba Para update';
select * from log_clinica;



create trigger tg_validar_edad_paciente
on paciente
instead of insert
as
begin
    if exists (
        select 1
        from inserted
        where edad < 0
    )
    begin
        raiserror ('la edad no puede ser negativa', 16, 1);
        rollback transaction;
        return;
    end

    insert into paciente (nombre, edad, telefono)
    select nombre, edad, telefono
    from inserted;
end;
go
insert into paciente (nombre, edad, telefono) values ('paciente error edad', -2, '0900002001');
insert into paciente (nombre, edad, telefono) values ('paciente edad correcta', 30, '0900040001');




create trigger tg_log_insert_cita
on cita
after insert
as
begin
    insert into log_clinica (tabla, accion, detalles)
    select
        'cita',
        'insert',
        'nueva cita - doctor id: ' + cast(id_doctor as varchar)
        + ', paciente id: ' + cast(id_paciente as varchar)
    from inserted;
end;
go

insert into cita (fecha, hora, id_doctor, id_paciente, motivo) values ('2026-03-10', '10:30', 1, 2, 'prueba trigger cita');
select * from log_clinica;



