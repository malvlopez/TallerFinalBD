create table log_paciente (
    id_log int auto_increment primary key,
    accion varchar(20),
    nombre_paciente varchar(100),
    fecha timestamp default current_timestamp
);

/*/1./*/
create trigger trg_insert_paciente
after insert on paciente
for each row
insert into log_paciente (accion, nombre_paciente)
values ('insert', new.nombre);

insert into paciente (nombre, edad, telefono)
values ('prueba trigger', 30, '0977777777');


/*/2/*/

create trigger trg_delete_paciente
after delete on paciente
for each row
insert into log_paciente (accion, nombre_paciente)
values ('delete', old.nombre);

delete from cita where id_paciente = 1;
delete from paciente where id_paciente = 1;


/*/3/*/
create trigger trg_update_paciente
after update on paciente
for each row
insert into log_paciente (accion, nombre_paciente)
values ('update', new.nombre);

update paciente set telefono = '0900000000' where id_paciente = 2;


/*/4/*/
delimiter //
create trigger trg_validar_edad
before insert on paciente
for each row
begin
    if new.edad < 0 then
        signal sqlstate '45000'
        set message_text = 'edad invalida';
    end if;
end//
delimiter ;

insert into paciente (nombre, edad, telefono) values ('error edad', -5, '000');

/*/5/*/
create table log_cita (
    id_log int auto_increment primary key,
    descripcion varchar(255),
    fecha timestamp default current_timestamp
);

create trigger trg_insert_cita
after insert on cita
for each row
insert into log_cita (descripcion)
values ('nueva cita registrada');
insert into cita (fecha, hora, id_doctor, id_paciente, motivo)
values ('2026-01-15', '09:00:00', 1, 2, 'prueba trigger cita');

select * from log_paciente;
select * from log_cita;



