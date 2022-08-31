select 
count(codigoOrden) Total,
 DATEPART(ISO_WEEK, fechavalidado) NroSemana, 
 Month(fechavalidado) Mes,
 Year(fechavalidado) Anio,
 EstablecimientoOrigen
from PruebaMolecularCovid
where fechavalidado is not null
and convResultado is not null
and Institucion != 17
group by  fechavalidado,
 EstablecimientoOrigen
 order by Year(fechavalidado),Month(fechavalidado),DATEPART(ISO_WEEK, fechavalidado)
