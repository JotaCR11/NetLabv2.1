--Fecha Resultado Verificado
SELECT *
FROM
(
	select 
		Count(1) TOTAL,
		ed.Establecimiento ,
		e.nombre Examen,
		e.descripcion Examen2 ,
		DATENAME(month,oe.fechaValidado) Mes	
	from 
	Orden o (nolock)
	inner join ordenExamen oe (nolock) on o.idOrden   = oe.IdOrden
	inner join examen       e (nolock) on oe.idExamen = e.idExamen
	inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
	and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      	
	--inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra    
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
	and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
	INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino  
	where 
	Convert(date,oe.fechaValidado) >= '01-01-2022' and Convert(date,oe.fechaValidado) <= '01-07-2022' and oe.estatusE = 11
	and omr.idLaboratorioDestino in (select idEstablecimiento from establecimiento where clasificacion in('LAB INS','LAB INS.'))
	and not exists(
				SELECT '1' FROM OrdenMuestraResultadoRechazo omr2                                             
				 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
				)
				and not exists(
				SELECT '1' FROM OrdenMuestraRecepcionRechazo omr2                                            
				 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
				)
	group by ed.Establecimiento ,e.nombre,e.descripcion,DATENAME(month,oe.fechaValidado)
) AS SourceTable PIVOT(MAX(total) FOR [Mes] IN([Enero],[Febrero],[Marzo],[Abril],[Mayo],[Junio],[Julio],[Agosto],[Setiembre],[Octubre],[Noviembre],[Diciembre])) AS PivotTable
order by 3
-- Fecha Obtencion
SELECT *
FROM
(
	select 
		Count(1) TOTAL,
		ed.Establecimiento ,
		e.nombre Examen,
		e.descripcion Examen2 ,
		DATENAME(month,oe.fechaValidado) Mes	
	from 
	Orden o 
(nolock)
	inner join ordenExamen oe (nolock) on o.idOrden   = oe.IdOrden
	inner join examen       e (nolock) on oe.idExamen = e.idExamen
	inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
	and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      	
	--inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra    
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
	and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
	INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino  
	where 
	Convert(date,om.fechaColeccion) >= '01-01-2022' and Convert(date,om.fechaColeccion) <= '01-07-2022'-- and oe.estatusE = 11
	and omr.idLaboratorioDestino in (select idEstablecimiento from establecimiento where clasificacion in('LAB INS','LAB INS.'))
	and not exists(
				SELECT '1' FROM OrdenMuestraResultadoRechazo omr2                                             
				 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
				)
				and not exists(
				SELECT '1' FROM OrdenMuestraRecepcionRechazo omr2                                            
				 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
				)
	group by ed.Establecimiento ,e.nombre,e.descripcion,DATENAME(month,oe.fechaValidado)
) AS SourceTable PIVOT(MAX(total) FOR [Mes] IN([Enero],[Febrero],[Marzo],[Abril],[Mayo],[Junio],[Julio],[Agosto],[Setiembre],[Octubre],[Noviembre],[Diciembre])) AS PivotTable
order by 1
--Fecha Recepcion ROM INS
drop table #MuestrasFecRecepcion
select 
		--Count(1) TOTAL,
		om.idOrdenMuestra Id,
		ed.Establecimiento ,
		e.nombre Examen,
		e.descripcion Examen2 ,
		omr.fechaRecepcionP fechaRecepcion Into #MuestrasFecRecepcion
from 
Orden o (nolock)
inner join ordenExamen oe (nolock) on o.idOrden   = oe.IdOrden
inner join examen       e (nolock) on oe.idExamen = e.idExamen
--inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
--and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      	
--inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra    
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino  
where 
Convert(date,omr.fechaRecepcionP) >= '01-01-2022' and Convert(date,omr.fechaRecepcionP) <= '01-07-2022' 
and omr.conformeP = 1
and omr.idLaboratorioDestino in (select idEstablecimiento from establecimiento (NOLOCK) where clasificacion in('LAB INS','LAB INS.'))
and not exists(
			SELECT '1' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                                        
				WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
			)
and not exists(
			SELECT '1' FROM OrdenMuestraRecepcionRechazo omr2     (nolock)                                       
				WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
			)
--Fecha Recepcion Lab
SELECT *
FROM
(
	select 
		 Count(Id) cTotal,
		 Establecimiento ,
		 Examen,
		 Examen2 ,
		DATENAME(month,fechaRecepcion) Mes	
	from #MuestrasFecRecepcion
	Group by  Establecimiento ,Examen,Examen2 ,DATENAME(month,fechaRecepcion)
) AS SourceTable PIVOT(MAX(cTotal) FOR [Mes] IN([Enero],[Febrero],[Marzo],[Abril],[Mayo],[Junio],[Julio],[Agosto],[Setiembre],[Octubre],[Noviembre],[Diciembre])) AS PivotTable
order by 1
