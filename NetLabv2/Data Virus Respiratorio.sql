select distinct   
o.codigoOrden,mc.codificacion,mc.codigolineal,   
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.codigoInstitucion Institucion,              
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,              
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,              
--UbigeoEstablecimientoDestino.Departamento EESSDepDestino,              
--UbigeoEstablecimientoDestino.Provincia EESSProvDestino,              
--UbigeoEstablecimientoDestino.Distrito EESSDistDestino,              
--UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,              
--UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,              
--UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,              
--ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,        
--ed.codigoInstitucion InstitucionEESSDestino,
ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,          
ldtd.glosa as tipodoc2,
p.nroDocumento as DocIdentidad2,
DepartamentoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,2) + '0000'),      
ProvinciaPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,4) + '00'),      
DistritoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,6)),      
--p.direccionReniec,        
--p.idUbigeoReniec,    
--p.idUbigeoActual,     
DepartamentoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),      
ProvinciaPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),      
DistritoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),      
p.direccionActual,      
--p.celular1,p.celular2,  p.celular3,   p.ocupacion,
--tipoSeguroSalud = (select  glosa from Listadetalle where iddetallelista = p.tipoSeguroSalud and idLIsta = 8),        
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,               
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,              
isnull(p.apellidoPaterno,'')  as ApellidoPaternoPaciente ,
isnull(p.apellidoMaterno,'') as ApellidoMaternoPaciente ,
isnull(p.nombres,'') as nombrePaciente,              
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
ldtd2.glosa SexoPaciente,                
tm.nombre as TipoMuestra,               
--enf.nombre Enfermedad,               
ex.nombre nombreExamen, o.fechaRegistro fechahoraRegistroOrden, 
convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
DateName(Month,o.fechaRegistro) fechaMesRegistroOrden,
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,                  
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,                              
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                        
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,     
convert(varchar(10),oe.fechavalidado,103) fechahoravalidado,
DateName(Month,oe.fechavalidado) fechaMesValidado,
convert(varchar(5),oe.fechavalidado,108) as HoraValidado,                  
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
End) as EstatusResultado,
EpiWeek = (select dbo.EPIWeek(convert(varchar(10),o.fechaRegistro,103)))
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
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
left join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where 
--o.fechaRegistro >= getdate()-219
--and oe.estatusE in (7,10)
--and omr.idLaboratorioDestino in (995,998,999,982)
--and oe.fechaValidado > '11-06-2020'
--and convert(date,o.fechaRegistro,108) >= '2020-06-01' and convert(date,o.fechaRegistro,108) <= '2020-08-01'
 o.estado > 0 and oe.estado > 0


select getdate()-219



