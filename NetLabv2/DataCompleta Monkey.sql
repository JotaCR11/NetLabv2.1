--4170
Select * from (
select distinct o.idorden,
convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,          
o.codigoOrden,mc.codificacion,mc.codigoLineal, RTRIM(ltrim(o.nroOficio)) Oficio,       
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,      
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,      
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,      
UbigeoEstablecimientoOrigen.Institucion EESSSubSector,      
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
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DepartamentoPacienteReniec,      
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec) ProvinciaPacienteReniec,      
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DistritoPacienteReniec,      
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,      
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,      
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,    
p.direccionReniec,    
p.direccionActual, 
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,       
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,p.ocupacion,      
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,      
ldtd2.glosa SexoPaciente,        
tm.nombre as TipoMuestra,       
'INFECCIONES RESPIRATORIOS' Enfermedad,       
ex.nombre nombreExamen,      
a.nombre as Componente, o.fechaRegistro,   
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,      
    
Case When omr.conformeR is not null and omr.estatusR > 2 and ed.idLaboratorio = 1 Then    
convert(varchar(10),o.fechaRecepcionRomINS,103) else convert(varchar(10),omr.fechaRecepcion,103) end as FechaRecepcionROM,        

Case When  omr.conformeR is not null and omr.estatusR > 2 Then    
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) else '' end as FechaHoraRecepcionLAB,     
    
Case When oe.estatusE = 11 Then    
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108)    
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
 Replace(RTrim(LTrim(ora.convResultado)),'-','') as ResultadoGeneral,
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
End) as EstatusResultado            
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                    
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1      
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1         
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join establecimientoNominal UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4    
--inner join Usuario u (nolock) on oe.idUsuarioValidado = u.idUsuario           
where 
oe.idExamen in('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66')
and oe.estatusE = 11  and o.estado > 0 and oe.estatusSol = 0 ) Q
left join 
(SELECT * From (
select odc.idOrden,valorDatoClinico AS amount,prefijo AS category  from Orden o inner join OrdenExamen oe on o.idOrden = oe.idOrden and o.estado = 1
inner join OrdenDatoClinico odc on o.idOrden = odc.idOrden and oe.idExamen in ('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66') 
inner join Dato d (nolock) on odc.idDato = d.idDato and d.estado = 1 and odc.estado = 1
 ) x pivot (max(amount) for category in ([Contacto con otras personas con sintomatologia de viruela símica en ultimos 21 dias ],
[País-lugar que visito en los últimos 21 días antes de iniciar los síntomas],
[Fecha de Inicio de sintomas],[Cefalea],[Mialgias],[Dolor de Espalda],[Fiebre (mayor o igual a 38,5°C)],[linfadenopatia Localizada],[Hospitalizado],[UCI],
[Defunción],[Fecha Defunción],[Linfadenopatia General],[Fecha de Inicio del exantema agudo],[Distribución Exantemas],[Fecha Hospitalización],[Fecha Alta Hospitalización],
[Fecha Ingreso UCI],[Fecha Alta UCI],[Estadio Exantemas - Macula],[Estadio Exantemas - Pistula],[Estadio Exantemas - Pápula],[Estadio Exantemas - Costra],[Estadio Exantemas - Vesícula],
[Tipo Exantemas - Monomórfico],[Tipo Exantemas - Polimórfico],[Pais Procedencia],[Fecha ida que visitó en los últimos 21 día antes de iniciar los síntomas],
[Fecha de retorno que visitó en los últimos 21 día antes de iniciar los síntomas],[¿En los últimos 21 días antes de inicio de síntomas, acudió?],[Sauna - Nombre],
[Otros lugares],[Persona con viruela del mono (Apellidos y Nombres y Nro Celular)],[Relaciones sexuales con su pareja],[Personas con Exantemas],
[Relaciones sexuales con desconocido(a) o parejas múltiples],[Material potencialmente contaminado (ropa, sábanas ...)],[¿Dónde tuvo el contacto mencionado?],
[Otros Contactos],[¿Tiene contacto frecuente con animales?],[Especificar Animales],[Domiciliarios],[Trabajo],[Parejas Sexuales],[Sociales],
[Otros],[Estado inmunológico deprimido],[VIH con TAR / Recuento CD4],[VIH sin TAR],[Otro estado],[¿Tuvo sífilis en el ultimo año?],[Otras ITS, especifique],[Probable],
[Confirmado],[Descartado])            
) P ) R on q.idOrden = r.idOrden

/*
select * from enfermedad 1005686
select * from datoclinico
select * from datocategoriadato  where idCategoriaDato = 165
select * from dato where idDAto in (select idDato from datocategoriadato  where idCategoriaDato = 165)
SELECT 
 d.idDato,
 d.prefijo,
 d.sufijo,
 d.idTipo
FROM Dato d
INNER JOIN DatoCategoriaDato dcd ON dcd.idDato = d.idDato
INNER JOIN CategoriaDato cd ON dcd.idCategoriaDato = cd.idCategoriaDato
INNER JOIN EnfermedadCategoriaDato ecd ON ecd.idCategoriaDato = dcd.idCategoriaDato
WHERE
 d.estado = 1 
 AND ecd.idEnfermedad = 1005686
 */

