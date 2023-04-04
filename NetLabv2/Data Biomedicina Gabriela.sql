USE Netlab_Nuevo

select distinct   oe.estatusE,
o.codigoOrden,mc.codificacion,mc.codigolineal,   
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.Institucion Institucion,              
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,                                                                    
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,      
ed.Establecimiento as EstablecimientoDestino, 
tm.nombre as TipoMuestra,             
ex.nombre nombreExamen, o.fechaRegistro fechahoraRegistroOrden, 
convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
DateName(Month,o.fechaRegistro) fechaMesRegistroOrden,
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,     
convert(varchar(10),om.fechaColeccion,103) fechaColeccion,
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,  
convert(varchar(5),o.horaRecepcionINS,108)  horaRecepcionOrden,                            
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                        
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,     
convert(varchar(10),oe.fechavalidado,103) fechahoravalidado,
DateName(Month,oe.fechavalidado) fechaMesValidado,
convert(varchar(5),oe.fechavalidado,108) as HoraValidado,     
AnalistaAgregaExamen = (select  nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario with (nolock)  where idUsuario= oe.idusuarioAgregaExamen),
FechaAgregaExamen  = convert(varchar(10),oe.fechaAgregaExamen,103),
--(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
-- Then                    
-- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
-- else                    
-- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
-- end) as CriteriosRechazo  ,  
case when oe.estatusE = 11 then 
Replace(RTrim(LTrim(ora.convResultado)),'-','') 
else '' end as convResultado,
 (Case   When (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
When  (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 11 Then 'Resultado Verificado'                    
 --When (Select Count(1)                     
 --   from OrdenMuestraResultadoRechazo d                     
 --   where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
 --    and                    
 --    (Select Count(1)                     
 --   from OrdenMuestraRecepcionRechazo d                     
 --   where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
 --   Then 'Rechazo Laboratorio/Rechazo Rom'                    
  --When (Select Count(1)                     
  --  from OrdenMuestraResultadoRechazo d                     
  --  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  --  Then 'Rechazo Laboratorio'                    
  --When (Select Count(1)                     
  --  from OrdenMuestraRecepcionRechazo d                     
  --  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  --Then 'Rechazo Rom'                
  When omr.conformeP is null Then 'Ingresado por Rom'
  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
  When oe.estatusE=7 Then 'Resultado Pendiente'  
  When oe.estatusE=9 Then 'Rechazo del Verificador'  
  When oe.estatusE=10 Then 'Pendiente de Verificacion' Else ''                   
End) as EstatusResultado  ,oe.estatusE
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden --and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
--inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
--inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
--inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where 
   (--a.idAnalito = '14F40329-22F6-4F30-A366-62575BEEFA26' -- Secuenciacion COvid
a.idAnalito = 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B' --eexpert covid
--or   a.idAnalito in ('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D')
--or a.idAnalito in ('E81EC304-8908-456A-916F-B47597BAB716') --Monkey
--or a.idAnalito in ('261AE6DF-A10D-4473-B8A1-A66D67C76BE6')--Influenza
--or a.idAnalito in ('66909A3D-36B5-491D-B1E7-03437741AC2C','6CDFC111-0882-46E2-85E3-16F9A167688D') --OVR
)and
--and (oe.estatusE = 7 or  oe.estatusE = 10)
 (oe.estatusE >= 7 and oe.estatusE <= 10)
--and oe.idExamen in ('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66')
and omr.idLaboratorioDestino in(24023, 995)
--and omr.idLaboratorioDestino in (995) 
--and omr.idLaboratorioDestino = 23805
--and oe.estatusE = 11
--and ora.convResultado like '%POSITIVO%'
--mc.codigoLineal = 258775 
--and ex.nombre like '%influenza%'
--and Convert(date,om.fechaColeccion) >= '01-01-2022' and Convert(date,om.fechaColeccion) <= '31-08-2022'
--and convert(date,o.fechaRegistro,108) >= '2021-03-01' --and convert(date,o.fechaRegistro,108) <= '2020-08-01'
and o.estado > 0 and oe.estado > 0 
and not exists(
SELECT '1' FROM OrdenMuestraResultadoRechazo omr2                                             
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
)
and not exists(
SELECT '1' FROM OrdenMuestraRecepcionRechazo omr2                                            
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
)
--select * from Establecimiento where idestablecimiento  in(24023, 995)
--select max(fechaRegistroOrden) from PruebaMolecularCovid where EESSDepOrigen= 'TUMBES' AND EESSProvOrigen= 'ZARUMILLA' AND
--convert(date,fechahoracoleccion)
--select * from ordenmuestrarecepcion where idLaboratorioDestino = 24023
--select * from PruebaMolecularCovid where EESSDepOrigen= 'TUMBES' AND EESSProvOrigen= 'ZARUMILLA' AND
--convert(date,substring(FechaHoraColeccion,1,10)) >= convert(date,getdate()-6)

--select convert(date,getdate()-6)


--select * from ExamenAnalito where idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
--SELECT * FROM ANALITO  where idAnalito in ('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D')

--select * from examen where nombre like '%secuencia%'



