create table log_clinica (
    id_log serial primary key,
    tabla varchar(50),
    accion varchar(50),
    fecha_registro timestamp default now(),
    detalles text
);


--1) --
create or replace function tg_log_insert_paciente()
returns trigger as $$
begin
    insert into log_clinica(tabla, accion, detalles)
    values ('paciente', 'insert', 'nuevo paciente: ' || new.nombre);
    return new;
end;
$$ language plpgsql;


create trigger tr_insert_paciente after insert on paciente for each row execute function tg_log_insert_paciente();
select tgname from pg_trigger where tgname = 'tr_insert_paciente';

insert into paciente(nombre, edad, telefono) values ('prueba insert', 25, '0999999999');
select * from log_clinica;



--2) --
create or replace function tg_log_delete_paciente()
returns trigger as $$
begin
    insert into log_clinica(tabla, accion, detalles)
    values ('paciente', 'delete', 'paciente eliminado: ' || old.nombre);
    return old;
end;
$$ language plpgsql;

create trigger tr_delete_paciente after delete on paciente for each row execute function tg_log_delete_paciente();
select tgname from pg_trigger where tgname = 'tr_delete_paciente';

delete from paciente where nombre = 'prueba insert';
select * from log_clinica;


--3) --
create or replace function tg_log_update_paciente()
returns trigger as $$
begin
    insert into log_clinica(tabla, accion, detalles)
    values (
        'paciente',
        'update',
        'paciente actualizado: ' || old.nombre || ' -> ' || new.nombre
    );
    return new;
end;
$$ language plpgsql;

create trigger tr_update_paciente after update on paciente for each row execute function tg_log_update_paciente();
select tgname from pg_trigger where tgname = 'tr_update_paciente';

update paciente set nombre = 'paciente modificado' where id_paciente = 1;
select * from log_clinica;


-- 4) --
create or replace function tg_validar_edad_paciente()
returns trigger as $$
begin
    if new.edad < 1 then
        raise exception 'la edad minima permitida es 1 año';
    end if;
    return new;
end;
$$ language plpgsql;

create trigger tr_validar_edad_paciente before insert on paciente for each row execute function tg_validar_edad_paciente();
-- error
insert into paciente(nombre, edad, telefono) values ('bebe prueba', 0, '0998888888');

-- correcto
insert into paciente(nombre, edad, telefono) values ('niño prueba', 2, '0997777777');


--5)--
create or replace function tg_log_insert_cita()
returns trigger as $$
begin
    insert into log_clinica(tabla, accion, detalles)
    values (
        'cita',
        'insert',
        'cita creada - doctor id: ' || new.id_doctor ||
        ', paciente id: ' || new.id_paciente
    );
    return new;
end;
$$ language plpgsql;


create trigger tr_insert_cita after insert on cita for each row execute function tg_log_insert_cita();

insert into cita(fecha, hora, id_doctor, id_paciente, motivo) values 
('2026-01-05', '09:00:00', 1, 1, 'prueba trigger cita');

select * from log_clinica;



