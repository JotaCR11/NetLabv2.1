
--DESCARGA TOTAL
select 
distinct       
convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,          
o.codigoOrden,mc.codificacion,mc.codigoLineal, RTRIM(ltrim(o.nroOficio)) Oficio,       
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,      
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,      
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,      
UbigeoEstablecimientoOrigen.nombreInstitucion EESSSubSector,      
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,      
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,      
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,   
e.codigoUnico CodigoRenipressOrigen,    
e.nombre as EstablecimientoOrigen,      
UbigeoEstablecimientoDestino.Departamento EESSDepDestino,      
UbigeoEstablecimientoDestino.Provincia EESSProvDestino,      
UbigeoEstablecimientoDestino.Distrito EESSDistDestino,      
UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,      
UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,      
UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,    
ed.codigoUnico CodigoRenipressDestino,  
ed.nombre as EESS_LAB_Destino,      
ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,       
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DepartamentoPacienteReniec,      
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec) ProvinciaPacienteReniec,      
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DistritoPacienteReniec,      
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,      
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,      
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,    
p.direccionReniec,    
p.direccionActual,       
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,  
convert(varchar(50),p.idPaciente) idPaciente,     
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,p.ocupacion,      
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,      
ldtd2.glosa SexoPaciente,        
--mc.codificacion as CodigoMuestra,      
tm.nombre as TipoMuestra,       
'Arbovirosis' Enfermedad,       
ex.nombre nombreExamen,      
a.nombre as Componente, convert(varchar(10),o.fechaRegistro,103) fechaRegistro,      
    
convert(varchar(10),om.fechaColeccion,103) as FechaHoraColeccion,      
    
Case When omr.conformeR is not null and omr.estatusR > 2 and ed.idLaboratorio = 1 Then    
convert(varchar(10),o.fechaRecepcionRomINS,103) else convert(varchar(10),omr.fechaRecepcion,103) end as FechaRecepcionROM,           
    
Case When  omr.conformeR is not null and omr.estatusR > 2 Then    
convert(varchar(10),omr.fechaRecepcionP,103)  
else '' end as FechaHoraRecepcionLAB,     
    
Case When oe.estatusE = 11 Then    
convert(varchar(10),oe.fechavalidado,103)    
else '' end as FechaHoraValidado,        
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
 end) as CriteriosRechazo, 
 case when oe.estatusE = 11 then     
 Replace(RTrim(LTrim(ora.convResultado)),'-','')     
 else '' end as convResultado,    
 (Case       
  When (Select Count(1)             
    from OrdenMuestraResultadoRechazo d             
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and             
    oe.estatusE = 8  then 'Resultado pendiente finalizar'       
  When (Select Count(1)             
    from OrdenMuestraResultadoRechazo d             
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and             
    oe.estatusE = 9  then 'Resultado rechazado en verificacion'          
   When (Select Count(1)             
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
   When omr.conformeR is null and omr.estatusR = 2 Then 'Pendiente Recepcion por Rom'      
   Else 'Resultado Pendiente'           
End) as EstatusResultado , 
ora2.Dengue,ora2.Chikungunya,ora2.Zika, ora2.Serotipo, ora2.ElisaNS1, ora2.ElisaIgG, ora2.ElisaIgM        
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005683 and o.estado > 0 and oe.estatusSol = 0    
--(DATEPART(year, oe.fechaValidado) = 2020 and DATEPART(month, oe.fechaValidado) = 10 and  DATEPART(day, oe.fechaValidado) >= 27 ) and estatusE = 11 and conforme = 1      
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
--inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
--left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1      
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1  
outer APPLY dbo.fNLS_ConvertJsonToTablePivotArbovirus(ora.resultado,11) ora2        
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1          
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
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5         
--left join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion       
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
--o.fechaRegistro >= @fechaInicio and o.fechaRegistro < @fechafin and
 oe.estatusE = 11 and oe.conforme = 1 and omr.conformeP != 0


 --DESCARGA TOTAL Y SUMATORIA POR TIPO DE RESULTADO AGRUPADO POR EXAMEN Y ESTABLECIMIENTO
 select distinct
o.codigoOrden,
ed.Institucion Institucion,              
ed.Departamento EESSDepOrigen,              
ed.Provincia EESSProvOrigen,              
ed.Distrito EESSDistOrigen,              
ed.nombreDISA EESSDisaOrigen,                                                                    
ed.nombreRed EESSRedOrigen,              
ed.nombreMicroRed EESSMicroRedOrigen,               
ed.codigoUnico+' - '+ Replace(RTrim(LTrim(ed.Establecimiento)),char(9),' ') as Establecimiento,      
ex.nombre nombreExamen,
ora.convResultado,
ora2.Dengue,ora2.Chikungunya,ora2.Zika, ora2.Serotipo, ora2.ElisaNS1, ora2.ElisaIgG, ora2.ElisaIgM 
into #ArbovirosisINS
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino        
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito) 
outer APPLY dbo.fNLS_ConvertJsonToTablePivotArbovirus(ora.resultado,11) ora2   
where 
oe.idEnfermedad = 1005683
and oe.estatusE = 11
and year(oe.fechaValidado) = 2022
and o.codigoOrden = '08656AAA461'
