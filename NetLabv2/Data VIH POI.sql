
select * from CargoUsuarioEstablecimiento

select * from establecimiento where idEstablecimiento = 23737
select * from establecimiento where nombre like '%MASKAQ%'
Ener a Junio
Resultado Verificado
CD4

Virus Respirtario
GEnotype 1 era linea

select * from examen where nombre like '%carga%'
'952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1'

select * from examen where idExamen in('44D0E47B-813D-4A9C-82EF-33BDE1CC5761','46C780E0-81E8-43D1-9219-9F33FCB4EB67','46E4A9A9-ACFD-4033-AAC9-F269AC74D349',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E')

select * from ExamenInacal ei 
inner join examen e on ei.idExamen = e.idExamen
select distinct
ex.nombre,
o.codigoOrden,
Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado))
from		Orden o (nolock)
inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden
inner join ExamenInacal inacal (nolock) on oe.idExamen = inacal.idExamen
inner join Examen ex (nolock) on oe.idExamen = ex.idExamen
--inner join Informe i (nolock) on oe.idOrdenExamen = Convert(uniqueidentifier,i.idOrdenExamen) and oe.idOrden = i.idOrden and Year(fechaImpresion) >= 2021
where 
oe.estatusE = 11
and
Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) >= '01/01/2021'  and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) <= '30/06/2021'  
order by 1
and
-- Year(Isnull(oe.fechaValEdicion,oe.fechaValidado)) >= 2021

select * from informe where Year(fechaImpresion) >= 2021


[5:52 p. m., 1/9/2021] Daniel Santos Anaya: cómo cuantas pruebas de CD4 Y Carga Viral
[5:52 p. m., 1/9/2021] Daniel Santos Anaya: se procesaron
[5:52 p. m., 1/9/2021] Daniel Santos Anaya: en el mes de agosto
[5:52 p. m., 1/9/2021] Daniel Santos Anaya: cuantos fueron en menores de 18
[5:53 p. m., 1/9/2021] Daniel Santos Anaya: cuantos en mayores o igual a 18

952FAB63-2A4D-4561-AE80-0A9491E8C4C2	4356
5A4A5684-6FF5-48BC-AD05-79C12B66490D	6714
F64F0E4F-AE9A-4450-A756-9894D45A9AE1	142




>=18 = 10987	
<18 = 225

select * from examen where idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','5A4A5684-6FF5-48BC-AD05-79C12B66490D')

Select 
sum(convert(int,a)),
sum(convert(int,b))
from 

(select distinct 
oe.idordenexamen,
a= (Case When (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) >= 18 then '1' else '0' end),
b =(Case When (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) < 18  then '1' else '0' end)
from Orden o (nolock)
inner join OrdenExamen  oe (nolock) on o.idOrden    = oe.idOrden
inner join OrdenMuestra om (nolock) on o.idOrden    = om.idOrden
inner join paciente     p  (nolock) on o.idPaciente = p.idPaciente
where 
oe.estatusE = 11
and oe.idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D')
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) >= '20/07/2021'  
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) <= '31/08/2021') P

Select 
sum(convert(int,a)),
sum(convert(int,b))
from 
(select distinct 
oe.idordenexamen,
a= (Case When (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) >= 18 then '1' else '0' end),
b =(Case When (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) < 18  then '1' else '0' end)
from Orden o (nolock)
inner join OrdenExamen  oe (nolock) on o.idOrden    = oe.idOrden
inner join OrdenMuestra om (nolock) on o.idOrden    = om.idOrden
inner join paciente     p  (nolock) on o.idPaciente = p.idPaciente
where 
oe.estatusE = 11
and oe.idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1')
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) >= '20/07/2021'  
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) <= '31/08/2021') P


select distinct Count(1)
from Orden o (nolock)
inner join OrdenExamen      oe (nolock) on o.idOrden    = oe.idOrden
inner join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden
where 
oe.estatusE = 11 and odc.idEnfermedad= 1005635
and oe.idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1')
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) >= '20/07/2021'  
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) <= '31/08/2021'
and idDato = 187 and odc.ValorDatoClinico = 'GESTANTE'


select distinct Count(1)
from Orden o (nolock)
inner join OrdenExamen      oe (nolock) on o.idOrden    = oe.idOrden
inner join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden
where 
oe.estatusE = 11 and odc.idEnfermedad= 1005635
and oe.idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D')
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) >= '20/07/2021'  
and Convert(date,Isnull(oe.fechaValEdicion,oe.fechaValidado)) <= '31/08/2021'
and idDato = 187 and odc.ValorDatoClinico = 'GESTANTE'
