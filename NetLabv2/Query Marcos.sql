select distinct
convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,    
o.codigoOrden,mc.codificacion, RTRIM(ltrim(o.nroOficio)) Oficio,
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,
UbigeoEstablecimientoOrigen.nombreInstitucion EESSSubSector,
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
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,
ldtd2.glosa SexoPaciente,  
mc.codificacion as CodigoMuestra,
tm.nombre as TipoMuestra,
enf.nombre Enfermedad,
ex.nombre nombreExamen,
a.nombre as Componente, 
convert(date,o.fechaRegistro) as FechaRegistroOrden, convert(char(8),o.fechaRegistro,108) as HoraRegistroOrden,
om.fechaColeccion as FechaColeccion, convert(varchar(5),om.horaColeccion,108) as HoraColeccion,    
convert(date,o.fechaRecepcionRomINS) as FechaRecepcionINSROM,      
omr.fechaRecepcion as FechaRecepcionROM, convert(varchar(5),omr.horaRecepcion,108) as HoraRecepcionROM,          
omr.fechaRecepcionP as FechaRecepcionLAB, convert(varchar(5),omr.horaRecepcionP,108) as HoraRecepcionLAB,          
convert(date,oe.fechavalidado) as FechaValidado, convert(varchar(5),oe.fechavalidado,108) as HoraValidado,

case omr.conformeP when '1' then 'Si' when '0' then 'No' end as MuestraConforme,          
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
 --oe.idOrdenExamen,
 Replace(RTrim(LTrim(ora.convResultado)),'-','') as convResultado,
 --dbo.fn_OcultarResultado(ora.idOrdenExamen)  as convResultado2,
 --oe.fechaValidado,
 --omr.estatusP,omr.estatusR,omr.estatus,omr.conformeR,omr.conformeP,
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
End) as EstatusResultado--,
--valorDatoClinico AS amount,
--prefijo AS category    
from Orden o (nolock)    
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and o.estado = 1  
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen    
inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad    
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo    
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1  
--inner join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden  
--inner join Dato d (nolock) on odc.idDato = d.idDato and d.estado = 1 and odc.estado = 1
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1    
inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,
dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,
dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,
dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,
w.nombre
from dbo.vwDatosEstablecimimiento w
inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion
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
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3    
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
left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7  
left join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4      
where
 o.estado > 0 and omr.estatus != 5 and codigoOrden = '00460AAA525'
