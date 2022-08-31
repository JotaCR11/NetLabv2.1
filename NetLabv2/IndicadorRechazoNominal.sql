pNLS_RechazoLABINS

Declare
@fechaini datetime,                
@fechafin datetime,    
@idExamenAgrupado int 


set @fechaini = '01/01/2021'
set @fechafin = '31/12/2021'
set @idExamenAgrupado = 5
/*
 Código de muestra/ Código de orden
-  Tipo de muestra
-  Lugar de origen 
-  Lugar de envío 
- Tipo de rechazo
- Año
-Mes
Todo TBC
- Muestras acidificadas
- Muestras alcalinizadas
- Muestras hemoptoicas
- Muestras salivales
- Muestras sin restos de alimentos
- Muestras de esputo > 72 horas
- Muestras de cepas (cultivos) > 45 días (+ 10 UFC)
- Muestras contaminadas, 
- Muestras insuficientes
Y se propuso eliminar "Muestra inadecuada"

*/
select o.codigoOrden, mc.codificacion,en.Establecimiento Origen,tm.nombre TipoMuestra,envio.Establecimiento Envio,
Year(omrr.fechaRegistro) Anio, Month(omrr.fechaRegistro) Mes, DateName(Month,(omrr.fechaRegistro)) Mes2, cr.Glosa Rechazo    
   from Orden o (nolock)     
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen      
   inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra 
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
   inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
   inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo 
   inner join establecimientoNominal en on o.idEstablecimiento = en.idEstablecimiento
   inner join establecimientoNominal envio on o.idEstablecimientoEnvio = envio.idEstablecimiento
  where     
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
   and ex.idExamenAgrupado = @idExamenAgrupado     
   and omr.idLaboratorioDestino = 983    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
order by 1,2