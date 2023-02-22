--exec pNLS_ConsultaProductividadROM 72,'01-01-2021','28-03-2021'  


select distinct   
o.codigoOrden,mc.codificacion,  o.nroOficio,           
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,      
ed.nombre as EstablecimientoDestino,                  
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente, 
tm.nombre as TipoMuestra,              
ex.nombre nombreExamen, 
o.fechaSolicitud ,
o.fechaRegistro fechahoraRegistroOrden, 
convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,     
convert(varchar(10),om.fechaColeccion,103) fechaColeccion,
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,  
convert(varchar(5),o.horaRecepcionINS,108)  horaRecepcionOrden,                            
UsuarioDigitador = (select  nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario with (nolock)  where idUsuario= o.idUsuarioRegistro),
(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
 Then                    
 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
 else                    
 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
 end) as CriteriosRechazo  ,  

 (Case   When (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
When  (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 11 Then 'Resultado Verificado'                    
 When (Select Count(1)                     
    from OrdenMuestraResultadoRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
     and                    
     (Select Count(1)                     
    from OrdenMuestraRecepcionRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
    Then 'Rechazo Laboratorio/Rechazo Rom'                    
  When (Select Count(1)                     
    from OrdenMuestraResultadoRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
    Then 'Rechazo Laboratorio'                    
  When (Select Count(1)                     
    from OrdenMuestraRecepcionRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  Then 'Rechazo Rom'                
  When omr.conformeP is null Then 'Ingresado por Rom'
  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
  When oe.estatusE=9 Then 'Rechazado por Verificador'  
  Else 'Resultado Pendiente'                   
End) as EstatusResultado    
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,    
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      

inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
   INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
left join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where 
a.idAnalito in ('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D') 
and omr.idLaboratorioDestino in (991,995)
and o.idUsuarioRegistro in (select idUsuario from Usuario u (nolock) where u.idUsuario in (select distinct idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 and estado = 1) )
and (Month(o.fechaRegistro) in(1,2,3) and Year(o.fechaRegistro) = 2022)
and o.estado > 0 and oe.estado > 0 


--select Year(getdate())




--exec pNLS_ConsultaProductividadROM 190,'2022-01-10','2022-01-10'  
Alter procedure pNLS_ConsultaProductividadROM    
@idusuario int, --usuarioregistro    
@fechasInicio datetime, --fechaRegistro tabla Orden    
@FechaFin    datetime --fechaRegistro tabla Orden    
as    
Declare @fechaDesde date = convert(date,@fechasInicio), @fechaHasta date = convert(date,@FechaFin)    
  
Declare @log varchar(max) = 'idUsuario=' + convert(varchar(6),@idusuario) + ', fechaInicio=' + convert(varchar(10),@fechasInicio,103) + ', fechaFin=' + convert(varchar(10),@FechaFin,103)  
Declare @fechaRegistro datetime = getdate()  
Declare @fechaRegistroVarchar varchar(8) = convert(varchar(8),@fechaRegistro,112)  
--
select o.idorden, o.codigoOrden,
convert (varchar(18),o.fechaSolicitud,103) as fechaSolicitud,o.fechaRegistro,
o.fechaRecepcionRomINS as fechaRecepcion
from orden o
--where convert(date, o.fechaRegistro) >= @fechaDesde and  convert(date, o.fechaRegistro) <= @fechaHasta 
where o.idUsuarioRegistro=72 and convert(date, o.fechaRegistro) >= '01/01/2021' and  convert(date, o.fechaRegistro) <= '31/12/2021'
and    
--  
select 
distinct 
mc.codificacion as CodMuestra, 
tm.nombre as Muestra,(isnull(pa.nombres,'') +' '+ isnull(pa.apellidoPaterno,'') + ' ' + isnull(pa.apellidoMaterno,'')) as Paciente,    
o.codigoOrden, (e.codigoUnico + ' - ' +  e.nombre) as EstablecimientoOrigen, 
convert (varchar(18),o.fechaSolicitud,103) as fechaSolicitud,o.fechaRegistro,
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as fechaRecepcion,     
omr.idLaboratorioOrigen, 
enf.nombre as Enfermedad,
omr.idLaboratorioDestino, 
ex.nombre as Examen,
convert(varchar(10),om.fechaColeccion,103) FechaTomaMuestra, 
(ed.codigoUnico + ' - ' + ed.nombre) EstablecimientoDestino,    
ldtd.glosa+' - '+pa.nroDocumento as DocIdentidad, 
(Cast(datediff(dd,isnull(pa.fechaNacimiento,o.fechaRegistro),om.fechaColeccion) / 365.25 as int)) edad, 
ldtd2.glosa SexoPaciente, 
o.nroOficio, 
o.observacion    
from Orden o with (nolock)     
inner join OrdenExamen oe with (nolock) on o.idOrden = oe.idOrden and o.estado = 1    
inner join OrdenMuestra om with (nolock) on o.idOrden = om.idOrden    
inner join OrdenMaterial oma with (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
inner join OrdenMuestraRecepcion omr with (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5     
inner join MuestraCodificacion mc with (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1    
inner join Establecimiento e with (nolock) on o.idEstablecimiento = e.idEstablecimiento    
inner join Paciente pa with (nolock) on o.idPaciente = pa.idPaciente    
inner join TipoMuestra tm with (nolock) on om.idTipoMuestra = tm.idTipoMuestra    
inner join Enfermedad enf with (nolock) on oe.idEnfermedad = enf.idEnfermedad     
inner join Examen ex with (nolock) on oe.idExamen = ex.idExamen    
inner join Establecimiento ed with (nolock) on omr.idLaboratorioDestino = ed.idEstablecimiento    
inner join ListaDetalle ldtd (nolock) on pa.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7            
inner join ListaDetalle ldtd2 (nolock) on pa.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4     
where convert(date, o.fechaRegistro) >= @fechaDesde and convert(date, o.fechaRegistro) <= @fechaHasta 
and o.idUsuarioRegistro=@idusuario    
--order by o.fechaRegistro,o.codigoOrden   
  
Insert into logConsultaProductividad values(@idusuario,@fechaRegistro,@log,@fechaRegistroVarchar)  
  
--select '' CodMuestra, '' Muestra,'' Paciente,    
--'' codigoOrden, '' EstablecimientoOrigen, '' fechaSolicitud,convert(datetime,'2022-01-01') fechaRegistro,'' fechaRecepcion,     
--0 idLaboratorioOrigen, '' Enfermedad,0 idLaboratorioDestino, '' Examen, '' FechaTomaMuestra, '' EstablecimientoDestino,    
--'' DocIdentidad, 0 edad, '' SexoPaciente, '' nroOficio, '' observacion    
--select * from LogConsultaOnline





select distinct   
o.codigoOrden,mc.codificacion,  o.nroOficio,           
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,      
ed.nombre as EstablecimientoDestino,                  
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente, 
tm.nombre as TipoMuestra,              
ex.nombre nombreExamen, 
o.fechaSolicitud ,
o.fechaRegistro fechahoraRegistroOrden, 
convert(date,o.fechaRegistro,103) fechaRegistroOrden,
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,     
convert(varchar(10),om.fechaColeccion,103) fechaColeccion,
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,  
convert(varchar(5),o.horaRecepcionINS,108)  horaRecepcionOrden,                            
UsuarioDigitador = (select  nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario with (nolock)  where idUsuario= o.idUsuarioRegistro),
documentoindentidad = (select  documentoIdentidad from Usuario with (nolock)  where idUsuario= o.idUsuarioRegistro),
(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
 Then                    
 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
 else                    
 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
 end) as CriteriosRechazo  ,  

 (Case   When (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
When  (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 11 Then 'Resultado Verificado'                    
 When (Select Count(1)                     
    from OrdenMuestraResultadoRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
     and                    
     (Select Count(1)                     
    from OrdenMuestraRecepcionRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
    Then 'Rechazo Laboratorio/Rechazo Rom'                    
  When (Select Count(1)                     
    from OrdenMuestraResultadoRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
    Then 'Rechazo Laboratorio'                    
  When (Select Count(1)                     
    from OrdenMuestraRecepcionRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  Then 'Rechazo Rom'                
  When omr.conformeP is null Then 'Ingresado por Rom'
  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
  When oe.estatusE=9 Then 'Rechazado por Verificador'  
  Else 'Resultado Pendiente'                   
End) as EstatusResultado    
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,    
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      

inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
   INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where 
--a.idAnalito in ('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D') 
--and omr.idLaboratorioDestino in (991,995)
 o.idUsuarioRegistro in (143,144)
AND CONVERT(DATE,o.fechaRegistro) >= '01/01/2022'
--and (Month(o.fechaRegistro) in(1) and Year(o.fechaRegistro) = 2022)
and o.estado > 0 and oe.estado > 0 

select * from usuario where login = 'aarias'


select * from usuario where documentoIdentidad in ('45335149','40245412','76526069','70656246','71976731','45864118','46217276','47171599','70559077','71962035','73605460','71254874','75138555',
'71951739','10158036','73457664','46969944','46115934','48182379','72940084','42113488','71927673','75331174')





--exec pNLS_ConsultaProductividadROM 190,'2022-01-10','2022-01-10'    
CREATE procedure [dbo].[pNLS_ConsultaProductividadROM]  
 @idusuario    Int, --usuarioregistro  
 @fechasInicio Datetime, --fechaRegistro tabla Orden  
 @FechaFin     Datetime --fechaRegistro tabla Orden  
As  
Begin  
 Set Dateformat ymd  
 Set NoCount On  
 --  
 Declare @fechaDesde Datetime  
 Declare @fechaHasta Datetime  
 --  
 Set @fechaDesde = convert(varchar,@fechasInicio,112)  
 Set @fechaHasta = convert(varchar,@FechaFin,112)  
 Set @fechaHasta = @fechaHasta + 1  
 --  
 Declare @log varchar(max) = 'idUsuario=' + convert(varchar(6),@idusuario) + ', fechaInicio=' + convert(varchar(10),@fechasInicio,103) + ', fechaFin=' + convert(varchar(10),@FechaFin,103)    
 --  
 Declare @fechaRegistro datetime = getdate()    
 Declare @fechaRegistroVarchar varchar(8) = convert(varchar(8),@fechaRegistro,112)    
 --   
 Select Distinct   
   o.idPaciente,  
   om.fechaColeccion,  
   mc.codificacion As CodMuestra,   
   tm.nombre As Muestra,  
   --(isnull(pa.nombres,'') +' '+ isnull(pa.apellidoPaterno,'') + ' ' + isnull(pa.apellidoMaterno,'')) As Paciente,  
   o.codigoOrden,   
   (e.codigoUnico + ' - ' +  e.nombre) As EstablecimientoOrigen,   
   convert (varchar(18),o.fechaSolicitud,103) As fechaSolicitud,  
   o.fechaRegistro,  
   convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) As fechaRecepcion,   
   omr.idLaboratorioOrigen,   
   enf.nombre As Enfermedad,  
   omr.idLaboratorioDestino,   
   ex.nombre As Examen,   
   convert(varchar(10),om.fechaColeccion,103) As FechaTomaMuestra,   
   (ed.codigoUnico + ' - ' + ed.nombre) As EstablecimientoDestino,  
   --ldtd.glosa + ' - ' + pa.nroDocumento As DocIdentidad,   
   --(Cast(datediff(dd,isnull(pa.fechaNacimiento,o.fechaRegistro),om.fechaColeccion) / 365.25 As int)) edad,   
   --ldtd2.glosa As SexoPaciente,   
   o.nroOficio,   
   o.observacion  
 Into #Tmp_Datos  
 From Orden o With (Nolock)   
 inner join OrdenExamen oe With (Nolock) On o.idOrden = oe.idOrden and o.estado = 1  
 inner join OrdenMuestra om With (Nolock) On o.idOrden = om.idOrden  
 inner join OrdenMaterial oma With (Nolock) On o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra    
 inner join OrdenMuestraRecepcion omr With (Nolock) On omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5   
 inner join MuestraCodificacion mc With (Nolock) On om.idMuestraCod = mc.idMuestraCod and mc.estado = 1  
 inner join Establecimiento e With (Nolock) On o.idEstablecimiento = e.idEstablecimiento  
 --inner join Paciente pa With (Nolock) On o.idPaciente = pa.idPaciente  
 inner join TipoMuestra tm With (Nolock) On om.idTipoMuestra = tm.idTipoMuestra  
 inner join Enfermedad enf With (Nolock) On oe.idEnfermedad = enf.idEnfermedad   
 inner join Examen ex With (Nolock) On oe.idExamen = ex.idExamen  
 inner join Establecimiento ed With (Nolock) On omr.idLaboratorioDestino = ed.idEstablecimiento  
 --inner join ListaDetalle ldtd (Nolock) On pa.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7  
 --inner join ListaDetalle ldtd2 (Nolock) On pa.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4   
 where o.fechaRegistro >= @fechaDesde   
   And o.fechaRegistro < @fechaHasta    
   And o.idUsuarioRegistro = @idusuario  
 --order by o.fechaRegistro,o.codigoOrden     
 ------------------------------------------------------------------  
 Create Index ix_Tmp_Datos_01 On #Tmp_Datos(idPaciente)  
 ------------------------------------------------------------------  
 Select o.CodMuestra,   
   o.Muestra,  
   (isnull(pa.nombres,'') +' '+ isnull(pa.apellidoPaterno,'') + ' ' + isnull(pa.apellidoMaterno,'')) As Paciente,  
   o.codigoOrden,   
   o.EstablecimientoOrigen,   
   o.fechaSolicitud,  
   o.fechaRegistro,  
   o.fechaRecepcion,   
   o.idLaboratorioOrigen,   
   o.Enfermedad,  
   o.idLaboratorioDestino,   
   o.Examen,   
   o.FechaTomaMuestra,   
   o.EstablecimientoDestino,  
   ldtd.glosa + ' - ' + pa.nroDocumento As DocIdentidad,   
   (Cast(datediff(dd,isnull(pa.fechaNacimiento,o.fechaRegistro),o.fechaColeccion) / 365.25 As int)) edad,   
   ldtd2.glosa As SexoPaciente,   
   o.nroOficio,   
   o.observacion  
 From #Tmp_Datos o  
 Inner Join Paciente pa        With (Nolock) On o.idPaciente = pa.idPaciente  
 inner join ListaDetalle ldtd  With (Nolock) On pa.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7  
 inner join ListaDetalle ldtd2 With (Nolock) On pa.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4   
 --  
 ---------------------------------------  
 Insert into logConsultaProductividad values(@idusuario,@fechaRegistro,@log,@fechaRegistroVarchar)    
 ----------------------------------------------------  
 --  
 --select '' CodMuestra, '' Muestra,'' Paciente,  
 --'' codigoOrden, '' EstablecimientoOrigen, '' fechaSolicitud,convert(datetime,'2022-01-01') fechaRegistro,'' fechaRecepcion,   
 --0 idLaboratorioOrigen, '' Enfermedad,0 idLaboratorioDestino, '' Examen, '' FechaTomaMuestra, '' EstablecimientoDestino,  
 --'' DocIdentidad, 0 edad, '' SexoPaciente, '' nroOficio, '' observacion  
 --select * from LogConsultaOnline  
End




select distinct   
count(o.idorden) Total ,Month(o.fechaRegistro) Mes,
u.nombres, u.apellidoPaterno, u.apellidoMaterno
from Orden o (nolock)     
inner join usuario u on o.idUsuarioRegistro = u.idUsuario
where 
o.idUsuarioRegistro in (select idUsuario from Usuario u (nolock) where u.idUsuario in (select distinct idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 and estado = 1) )
and (Month(o.fechaRegistro) in(10,11) and Year(o.fechaRegistro) = 2022)

group by Month(o.fechaRegistro),u.nombres, u.apellidoPaterno, u.apellidoMaterno

select top 10 * from orden where codigoOrden = '26663ABW405'
select top 10 * from orden where idUsuarioRegistro = 72 order by fechaRegistro desc

select * from paciente where idPaciente = 'A42D97BE-84EA-4A83-B9EF-28F7CD0E4112'


