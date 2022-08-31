


declare @lineal table (id uniqueidentifier, lineal varchar(12))
insert into @lineal
select distinct oe.idOrdenExamen, codigoLineal 
from OrdenExamen oe
inner join OrdenMuestra om on oe.idOrden = om.idOrden
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where codigoLineal is not null and codigoExamen is null


if Exists(Select '1' from @lineal)
	update oe
	set codigoExamen = l.lineal
	from OrdenExamen oe 
	inner join @lineal l on oe.idOrdenExamen = l.id
	where oe.idOrdenExamen = l.id



