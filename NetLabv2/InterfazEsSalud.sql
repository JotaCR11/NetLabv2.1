sp_helptext 'Interoperabilidad.InterfazSIGTB'
 POSITIVO - 
exec Interoperabilidad.InterfazEsSalud 1, '43699165'
Alter Procedure Interoperabilidad.InterfazEsSalud(
@tipoDocumento int,
@nroDocumento varchar(12)
)    
As    
--    
select distinct     
         o.idOrden,     
         o.idEstablecimiento,    
         o.codigoOrden
into #OrdenPaciente     
from orden o (nolock)
inner join paciente p (nolock) on o.idPaciente = p.idPaciente
where tipoDocumento = @tipoDocumento and nroDocumento = @nroDocumento 
and o.estado >= 1
--
--select * from #OrdenPaciente
--
select distinct         
o.codigoOrden,    
--ed.codigoUnico codigo_establecimiento,    
--ed.Establecimiento,
--estOrigen.codigoUnico as codigo_establecimiento_origen,    
estOrigen.Establecimiento as nombre_establecimiento_origen,      
--mc.codificacion as codigo_muestra,    
--om.fechaColeccion as fecha_muestra,    
estado_muestra = (Case When    
                     (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2  (nolock)                                               
                     WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) > 0 or 
                     (SELECT Count(1) FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                                               
                     WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) > 0 Then 'Muestra con observaciones.' 
                  else 'Muestra sin observaciones.'  end), 
--fecha_observacion_muestra =     
--(SELECT distinct fechaRecepcion FROM OrdenMuestraResultadoRechazo omr2  (nolock)                                               
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion),    
'SARS-coronavirus 2 ARN [Presencia] en muestra respiratoria por RT-PCR en tiempo Real' as Examen,
case when oe.estatusE = 11 then 'Resultado Verificado'     
     when oe.estatusE = 10 then 'Resultado Pendiente'    
     else 'Sin Resultado' end as estado_examen,    
fechaResultado = case When oe.estatusE = 11 then isnull(oe.fechaValEdicion,oe.fechaValidado) end,
Resultado = (Case when ltrim(ora.convResultado) like 'POSITIVO%' and oe.estatusE = 11 ThEN 'POSITIVO'
		          when ltrim(ora.convResultado) like 'NEGATIVO%' and oe.estatusE = 11 ThEN 'NEGATIVO' 
		          when ltrim(ora.convResultado) like '%POSITIVO   POSITIVO :' and oe.estatusE = 11 ThEN 'POSITIVO'                  
		          when ltrim(ora.convResultado) like '%SARS-CoV-2 -  POSITIVO%' and oe.estatusE = 11 ThEN 'POSITIVO'
		          when ltrim(ora.convResultado) like '%SARS-CoV-2 -  NEGATIVO%' and oe.estatusE = 11 ThEN 'NEGATIVO' 
		          when ltrim(ora.convResultado) like '%SARSCoV2   NEGATIVO%' and oe.estatusE = 11 THEN 'NEGATIVO' 		 
		          when ltrim(ora.convResultado) like '%SARSCoV2   POSITIVO%' and oe.estatusE = 11 THEN 'POSITIVO' else '' end)
from #OrdenPaciente o (nolock)              
inner join OrdenExamen oe (nolock) on oe.idOrden  = o.idOrden          
inner join Examen      ex (nolock) on ex.idExamen = oe.idExamen and  ex.idExamenAgrupado = 19                         
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1          
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)    
--left join Analito       a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1            
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden               
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra          
inner join MuestraCodificacion       mc (nolock) on mc.idMuestraCod = om.idMuestraCod               
inner join OrdenMaterial            oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra       
inner join OrdenMuestraRecepcion    omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5            
inner JOIN establecimientoNominal   ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino              
inner JOIN establecimientoNominal   estOrigen (nolock) on estOrigen.idEstablecimiento = o.idEstablecimiento  
where  oe.estatusSol = 0    
--and o.idOrden in (select top 10 oe1.idOrden from ordenExamen oe1 inner join examen ex1 on oe1.idexamen = ex1.idexamen where ex1.idExamenagrupado = 19) 
--and o.idOrden in ('C2BEEC40-712F-43A7-838C-33F0271D11B9','B23C7244-02A7-42C2-AB36-E6F68C57D84F') 

POSITIVO
 Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  POSITIVO -  Fluoroforo -  FAM -  Ct -  34,12 -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 
 Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  POSITIVO -  Fluoroforo -  FAM -  Ct -  13,23 -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 

select top 10 * 
from ordenExamen oe
inner join examen ex on oe.idexamen = ex.idexamen where ex.idExamenagrupado = 19
select * from examenagrupado
select * from examen where idExamenAgrupado = 19
select * from establecimientoNominal

CREATE Procedure Interoperabilidad.InterfazSIGTB(@tipoDocumento int,@nroDocumento varchar(12))    
As    
--  
Create table #OrdenResultado (idOrdenExamen uniqueidentifier, idOrdenResultadoAnalito uniqueidentifier, codigo varchar(200), descripcion varchar(200), resultado varchar(200))  
--  
select  distinct     
     idOrden,     
     idEstablecimiento,    
     codigoOrden,    
     estado    
into #OrdenPaciente     
from orden (nolock)     
where idPaciente in (Select idPaciente from paciente (nolock) where tipoDocumento = @tipoDocumento and nroDocumento = @nroDocumento )    
--  
--Ordenar Resultados  
--  
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier, @idOrdenResultadoAnalito uniqueidentifier  
declare cCursor CURSOR  
FOR  
   Select Resultado,oe.idOrdenExamen,ora.idOrdenResultadoAnalito  
   from #OrdenPaciente o (nolock)              
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden          
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                        
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1          
 and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)   
 where oe.estatusE = 11 and oe.idEnfermedad = 1005634  
OPEN cCursor;  
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;  
WHILE @@FETCH_STATUS = 0  
     BEGIN TRY  
     --  
  Insert into #OrdenResultado  
  SELECT   
  IdOrdenExamen,  
  idOrdenResultadoAnalito,  
  id,  
  (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = id),  
  (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = value and idOpcionParent = id)   
  FROM DBO.fNLS_ResultadosJson(@Resultado)  
  where tipo = 'combo'  
  --  
        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;  
    END TRY    
 BEGIN CATCH    
  print @Resultado  
  print @idOrdenExamen  
  print @idOrdenResultadoAnalito  
  FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;  
 END CATCH   
IF @@FETCH_STATUS <> 0  
      
CLOSE cCursor;  
DEALLOCATE cCursor;  
--  
--select * from #OrdenResultado  
--    
/*  
Select distinct @idTipoMuestra = om.idTipoMuestra   
from #OrdenPaciente o (nolock)              
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden    
where om.IdTipoMuestra in(select distinct campo3 from TramaDatos where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA')  
--  
select @campo1 = mAX(convert(int,CAMPO1)) +1,@campo5= Max(Convert(int,campo5)) +1  
from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA'  
  
--  
if  @idTipoMuestra = null  
begin  
--  
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    
Select distinct 'EQUIVALENCIA','TIPOMUESTRA',1,1,tm.nombre,tm.idTipoMuestra ,1,getdate()  
from #OrdenPaciente o (nolock)              
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden   
inner join tipomuestra tm (nolock) on om.idTipoMuestra = tm.idtipoMuestra  
--  
  
87115 Baciloscopía: BK   
87116 Cultivo para micobacteria  
87184 Prueba de sensibilidad  
  
  
 */  
--  
  
select distinct         
o.codigoOrden,    
ed.codigoUnico codigo_establecimiento,    
ed.Nombre Establecimiento,    
estOrigen.codigoUnico as codigo_establecimiento_origen,    
estOrigen.Nombre as nombre_establecimiento_origen,    
IsNull(tm.campo5,'238') as codigo_tipo_muestra_procesada,      
IsNull(tm.campo4,'OTROS') as nombre_tipo_muestra_procesada,      
[dbo].[fNLS_ObtieneMuestraPrimariaTbc](oe.idOrdenExamen) tipoMuestraSecundaria,  
mc.codificacion as codigo_muestra,    
om.fechaColeccion as fecha_muestra,    
Case When    
(SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2  (nolock)                                               
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion    
) > 0 Then '03'    
When oe.estatusE = 11 then '02' else '01' end as estado_muestra,    
descripcion_rechazo_muestra =     
(SELECT distinct cr.Glosa FROM OrdenMuestraRecepcionRechazo omr2   (nolock)  
 inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo = cr.idCriterioRechazo                                             
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion),    
fecha_rechazo_muestra =     
(SELECT distinct fechaRecepcion FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                                               
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion),    
ex.nombre + ' | ' + ex.descripcion as nombre_metodo,    
ex.cpt,  
case when oe.estatusE = 11 then '03'     
when oe.estatusE = 11 then '02'    
else '01' end as estado_examen,    
fechaResultado = case When oe.estatusE = 11 then isnull(oe.fechaValEdicion,oe.fechaValidado) else '' end,   
jsonRes.codigo,  
IsNull(jsonRes.descripcion,a.nombre) descripcion,  
jsonRes.resultado  
from #OrdenPaciente     o (nolock)              
inner join OrdenExamen oe (nolock) on oe.idOrden  = o.idOrden          
inner join Examen      ex (nolock) on ex.idExamen = oe.idExamen                        
left  join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1          
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)     
left  join #OrdenResultado jsonRes on jsonRes.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito and jsonRes.idOrdenExamen = ora.idOrdenExamen  
inner join Analito       a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1            
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden               
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra          
inner join MuestraCodificacion       mc (nolock) on mc.idMuestraCod = om.idMuestraCod               
inner join OrdenMaterial            oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra            
inner join OrdenMuestraRecepcion    omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5            
left  join (select Convert(int,Campo3) idTipoMuestra,Campo4,Campo5 from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA')   
tm on tm.idTipoMuestra = om.idTipoMuestra            
inner JOIN establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino              
inner JOIN establecimiento estOrigen (nolock) on estOrigen.idEstablecimiento = o.idEstablecimiento  
where  oe.idEnfermedad = 1005634 and o.estado > 0 and oe.estatusSol = 0      
--and o.idOrden in ('C2BEEC40-712F-43A7-838C-33F0271D11B9','B23C7244-02A7-42C2-AB36-E6F68C57D84F') 