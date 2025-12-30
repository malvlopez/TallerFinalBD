delimiter //
create function edad_promedio()
returns decimal(5,2)
deterministic
begin
    return (select avg(edad) from paciente);
end//
delimiter ;
select edad_promedio();


delimiter //
create function contar_citas_doctor(p_id_doctor int)
returns int
deterministic
begin
    return (select count(*) from cita where id_doctor = p_id_doctor);
end//
delimiter ;
select contar_citas_doctor(1);


delimiter //
create function contar_citas_paciente(p_id_paciente int)
returns int
deterministic
begin
    return (select count(*) from cita where id_paciente = p_id_paciente);
end//
delimiter ;
select contar_citas_paciente(1);


delimiter //
create function es_mayor_edad(p_edad int)
returns boolean
deterministic
begin
    return p_edad >= 18;
end//
delimiter ;
select es_mayor_edad(20);



delimiter //
create function nombre_doctor(p_id_doctor int)
returns varchar(100)
deterministic
begin
    return (select nombre from doctor where id_doctor = p_id_doctor);
end//
delimiter ;
select nombre_doctor(1);
