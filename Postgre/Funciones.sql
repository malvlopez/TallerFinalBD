create function promedio_edad_pacientes()
returns numeric
language plpgsql
as $$
begin
    return (select avg(edad) from paciente);
end;
$$;

select promedio_edad_pacientes();

--
create function contar_citas_doctor(p_id_doctor int)
returns int
language plpgsql
as $$
begin
    return (select count(*) from cita where id_doctor = p_id_doctor);
end;
$$;

select contar_citas_doctor(1);

--
create function contar_citas_paciente(p_id_paciente int)
returns int
language plpgsql
as $$
begin
    return (select count(*) from cita where id_paciente = p_id_paciente);
end;
$$;

select contar_citas_paciente(5);

--
create function es_mayor_edad(p_id_paciente int)
returns boolean
language plpgsql
as $$
begin
    return (select edad >= 18 from paciente where id_paciente = p_id_paciente);
end;
$$;

select es_mayor_edad(3);

--
create function nombre_doctor(p_id_doctor int)
returns varchar
language plpgsql
as $$
begin
    return (select nombre from doctor where id_doctor = p_id_doctor);
end;
$$;

select nombre_doctor(2);s