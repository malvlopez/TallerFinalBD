create function fn_edad_promedio_pacientes()
returns decimal(5,2)
as
begin
    declare @promedio decimal(5,2);

    select @promedio = avg(cast(edad as decimal(5,2)))
    from paciente;

    return @promedio;
end;
go

select dbo.fn_edad_promedio_pacientes() as edad_promedio;


create function fn_contar_citas_doctor(
    @id_doctor int
)
returns int
as
begin
    declare @total int;

    select @total = count(*)
    from cita
    where id_doctor = @id_doctor;

    return @total;
end;
go

select dbo.fn_contar_citas_doctor(1) as total_citas;



create function fn_contar_citas_paciente(
    @id_paciente int
)
returns int
as
begin
    declare @total int;

    select @total = count(*)
    from cita
    where id_paciente = @id_paciente;

    return @total;
end;
go

select dbo.fn_contar_citas_paciente(2) as total_citas;



create function fn_estado_mayor_edad_paciente(
    @id_paciente int
)
returns table
as
return
(
    select
        nombre as paciente,
        case
            when edad >= 18 then 'mayor de edad'
            else 'menor de edad'
        end as estado
    from paciente
    where id_paciente = @id_paciente
);
go

select * from dbo.fn_estado_mayor_edad_paciente(2);




create function fn_nombre_doctor(
    @id_doctor int
)
returns varchar(100)
as
begin
    declare @nombre varchar(100);

    select @nombre = nombre
    from doctor
    where id_doctor = @id_doctor;

    return @nombre;
end;
go
s
select dbo.fn_nombre_doctor(1) as nombre_doctor;






