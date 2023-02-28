
select Distinct mc.codificacion,o.codigoOrden, oe.idOrdenExamen, o.fecharegistro,  omr.idlaboratorioOrigen, omr.idlaboratorioDestino,ora.convresultado, oe.estatusE
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden     
inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino      
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
        and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)   
where oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
and omr.idLaboratorioDestino in(24021,996)
and oe.estatusE in(7,10)
and (omr.conformeR = 1 or  omr.conformeR is null)
and (omr.conformeP = 1 or  omr.conformeP is null)
order by o.fecharegistro

--

Update OrdenExamen set estatusE = -300, estado = -300 ,ESTATUS = -300
where idOrdenExamen in (
select 
oe.idOrdenExamen
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden     
inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino      
LEFT JOIN OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
        and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)   
where 
oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
and omr.idLaboratorioDestino in(24021,996)
and oe.estatusE in(7,10)
--and (omr.conformeR = 1 or  omr.conformeR is null)
--and (omr.conformeP = 1 or  omr.conformeP is null)
and mc.codificacion in (
'18321AAFNZ','18321AAIWW','05947AAGWI','05947AAGWF','05947AAGWH','05946ADIND','05946ADINN','05946ADINZ','05946ADINB','05946ADINR',
'05946ADINM','05946ADINI','05946ADINF','05946ADINK','05946ADINU','05946ADINT','05946ADINS','05946ADINA','05946ADINC','05946ADINV',
'05576AAFEW','08709AABUL','05947AAHUJ','05742AAEGV','05791AAGWQ','05791AAGWV','05946ADPPT','06132AAKTP','18321AAQLL','18321AAQKY',
'07634AANTK','18321AAQNN'))


select * from ordenexamen where estatusE = -300 and estado = -300 
Update OrdenExamen set estatus = -300 where idOrdenExamen = 'D570C9A6-AEC1-4E72-9771-019A4BFA5FEA'

Update OrdenExamen set estatusE = -300, estado = -300 ,ESTATUS = -300 where estatusE = -300 and estado = -300 