select distinct codigoOrden,i.numeroInforme,ora.idOrdenResultadoAnalito from Orden o (nolock) inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden 
and o.estado = 1 and oe.estado = 1 and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' and idExamenMetodo != 556 and fechaValidado>='15-09-2020' 
--inner join OrdenMuestra (nolock) om on o.idOrden = om.idOrden
--inner join OrdenMaterial omt (nolock) on o.idOrden = omt.idOrden and oe.idOrdenExamen = omt.idOrdenExamen and om.idOrdenMuestra = omt.idOrdenMuestra
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1 
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)
inner join Informe i (nolock) on o.idOrden = i.idOrden and convert(varchar(50),oe.idOrdenExamen) = i.idOrdenExamen and fechaImpresion <= '25-11-2020'
order by 1

--


select 
count(i.numeroInforme),
enfermedad = ef.nombre
from Orden o (nolock) 
inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden
inner join Enfermedad ef (nolock) on oe.idEnfermedad = ef.idEnfermedad
inner join Informe i (nolock) on o.idOrden = i.idOrden and convert(varchar(50),oe.idOrdenExamen) = i.idOrdenExamen
where  convert(date,fechaImpresion) >= '01/07/2021'
and o.estado = 1 and oe.estado = 1
group by  ef.nombre