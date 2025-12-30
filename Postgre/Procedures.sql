CREATE PROCEDURE insertar_doctor(
    p_nombre VARCHAR,
    p_especialidad VARCHAR,
    p_telefono VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO doctor(nombre, especialidad, telefono)
    VALUES (p_nombre, p_especialidad, p_telefono);
END;
$$;

call insertar_doctor('dr. test', 'cardiología', '0999999999');

select * from doctor where id_doctor = 21;



create procedure insertar_paciente(
    p_nombre varchar,
    p_edad int,
    p_telefono varchar
)
language plpgsql
as $$
begin
    insert into paciente(nombre, edad, telefono)
    values (p_nombre, p_edad, p_telefono);
end;
$$;

call insertar_paciente('juan pérez', 35, '0982222222');

select * from paciente where nombre like 'juan pérez';


create procedure insertar_cita(
    p_fecha date,
    p_hora time,
    p_id_doctor int,
    p_id_paciente int,
    p_motivo varchar
)
language plpgsql
as $$
begin
    insert into cita(fecha, hora, id_doctor, id_paciente, motivo)
    values (p_fecha, p_hora, p_id_doctor, p_id_paciente, p_motivo);
end;
$$;

call insertar_cita('2026-01-15', '09:30', 1, 1, 'consulta general');

select * from cita;



create function obtener_citas_doctor(p_id_doctor int)
returns table (
    fecha date,
    hora time,
    paciente varchar,
    motivo varchar
) 
language plpgsql
as $$
begin
    return query
    select c.fecha, c.hora, p.nombre, c.motivo
    from cita c
    join paciente p on c.id_paciente = p.id_paciente
    where c.id_doctor = p_id_doctor
    order by c.fecha, c.hora;
end;
$$;

select * from obtener_citas_doctor(1);



create function obtener_citas_paciente(p_id_paciente int)
returns table (
    fecha date,
    hora time,
    doctor varchar,
    especialidad varchar,
    motivo varchar
) 
language plpgsql
as $$
begin
    return query
    select c.fecha, c.hora, d.nombre, d.especialidad, c.motivo
    from cita c
    join doctor d on c.id_doctor = d.id_doctor
    where c.id_paciente = p_id_paciente
    order by c.fecha, c.hora;
end;
$$;

select * from obtener_citas_paciente(1);