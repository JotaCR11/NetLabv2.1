select distinct               
convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,                  
o.codigoOrden,mc.codificacion,mc.codigolineal,
RTRIM(ltrim(o.nroOficio)) Oficio,               
UsuarioRegitroOrden = (select login from usuario where idUsuario = o.idUsuarioRegistro),
EstablecimientoUsuarioRegistroOrden 
= (select top 1 nombre from establecimiento exs inner join UsuarioEstablecimiento ue on ue.idEstablecimiento = exs.idEstablecimiento and ue.estado = 1 where ue.idUsuario = o.idUsuarioRegistro),
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,              
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,              
UbigeoEstablecimientoDestino.Departamento EESSDepDestino,              
UbigeoEstablecimientoDestino.Provincia EESSProvDestino,              
UbigeoEstablecimientoDestino.Distrito EESSDistDestino,              
UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,              
UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,              
UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,              
ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,              
ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,          
ldtd.glosa as tipodoc2,
p.nroDocumento as DocIdentidad2,
DepartamentoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,2) + '0000'),      
ProvinciaPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,4) + '00'),      
DistritoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,6)),      
p.direccionReniec,        
p.idUbigeoReniec,    
p.idUbigeoActual,     
DepartamentoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),      
ProvinciaPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),      
DistritoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),      
p.direccionActual,      
p.celular1,p.celular2,  p.celular3,   p.ocupacion,
tipoSeguroSalud = (select  glosa from Listadetalle where iddetallelista = p.tipoSeguroSalud and idLIsta = 8),        
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,               
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,              
isnull(p.apellidoPaterno,'')  as ApellidoPaternoPaciente ,
isnull(p.apellidoMaterno,'') as ApellidoMaternoPaciente ,
isnull(p.nombres,'') as nombrePaciente,              
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
ldtd2.glosa SexoPaciente,                     
tm.nombre as TipoMuestra,               
enf.nombre Enfermedad,               
ex.nombre nombreExamen, 
o.fechaRegistro FechaRegistroOrden,              
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,                  
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaHoraRecepcionROM,                              
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                        
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado, 
convert(varchar(10),om.fechaColeccion,103) as FechaColeccion,                  
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,                              
convert(varchar(10),omr.fechaRecepcionP,103) as FechaRecepcionLAB,                        
convert(varchar(10),oe.fechavalidado,103) as FechaValidado, 
case when oe.estatusE = 11 then 
Replace(RTrim(LTrim(ora.convResultado)),'-','') 
else '' end as Resultado, 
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
  Else 'Resultado Pendiente'                   
End) as EstatusResultado              
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 --    1005635   select * from Enfermedad   
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1        
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,      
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
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3  and omr.estatusR= 3 and omr.estatusP =	6       
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,      
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where       
--a.idAnalito in (select idAnalito from ExamenAnalito where idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1'))
a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B')
 --and omr.conformeP is null 
--and mc.codificacion not in('00R16AAAAB')--muestra de jaime barrantes
--and o.idOrden not in ('33F42303-C45D-42BA-B1BE-5E02689D4AC2','6BF0817C-861F-413D-B96F-7C1F520122EF')

--and o.codigoOrden = '00R16AAD369'
--and oe.estatusE = 11
--and convert(datetime,o.fechaRegistro,103) >= '01/01/2020'
and omr.idLaboratorioDestino = 995
and o.estado > 0 and oe.estado > 0

--select * from establecimiento where idEstablecimiento in (995,958)
--select * from ExamenAnalito where idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1')