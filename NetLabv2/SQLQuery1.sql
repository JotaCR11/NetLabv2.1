
SELECT * FROM PACIENTE where idPaciente = '505281FD-A4A3-47A6-ABD7-C699CD917E50'
pNLS_BuscarHistorialPacientePorUsuario
--Update PACIENTE set apellidoMaterno = '' where idPaciente = '505281FD-A4A3-47A6-ABD7-C699CD917E50'

pNLS_Solicitantes

pNLS_CovidResultadobyCodigoOrden 
pNLS_CovidResultadobyCodigoOrden

CREATE Procedure [dbo].[pNLS_CovidResultadobyCodigoOrden]   
@idOrden uniqueidentifier
AS      
BEGIN      
 SET NOCOUNT ON 
select  
	  tip_documento = ldtd.glosa,
	  nro_documento = p.nrodocumento,
	  nombres = p.nombres,
	  ape_paterno = p.apellidoPaterno,
	  ape_materno = p.apellidoMaterno,
	  nro_celular = p.celular1,
	  email = p.correoElectronico,
	  ubigeo = p.idUbigeoActual,
	  des_departamento = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),      
	  des_provincia = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),      
	  des_distrito = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),      
	  direccion = p.direccionActual,
	  fec_colección = convert(varchar(10),om.fechaColeccion,103),
	  hor_coleccion = convert(varchar(10),om.horaColeccion,108),
	  fec_validacion = convert(varchar(10),oe.fechaValidado,103) ,
	  tip_prueba = (select nombre from examen where idexamen = oe.idexamen),
	  rest_prueba = Replace(RTrim(LTrim(ora.convResultado)),'-','')
from 
Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680          
inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1        
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3          
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
where       
a.idAnalito = 'E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4'  
and oe.estatusE= 11 
and o.estado > 0 and oe.estado > 0
and o.idorden = @idOrden
End

select MotivoFallido,* from RegistroFallidoCovid

ALTER Procedure [dbo].[pNLS_CovidResultadobyCodigoOrden]     
@idOrden uniqueidentifier  
AS        
BEGIN        
 SET NOCOUNT ON  
 select     tip_documento = ldtd.glosa,   nro_documento = p.nrodocumento,   nombres = p.nombres,   ape_paterno = p.apellidoPaterno,   ape_materno = p.apellidoMaterno,   nro_celular = p.celular1,   email = p.correoElectronico,   
 ubigeo = p.idUbigeoActual,   des_departamento = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),        
des_provincia = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),        
des_distrito = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),         
direccion = p.direccionActual,   
	  fec_colección = convert(varchar(10),om.fechaColeccion,103),
	  hor_coleccion = convert(varchar(10),om.horaColeccion,108),
	  fec_validacion = convert(varchar(10),oe.fechaValidado,103) ,
rest_prueba = Replace(RTrim(LTrim(ora.convResultado)),'-','') ,oe.fechavalidado
from  Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680            
inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo             
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1             
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1          
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1            
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden             
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen            
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial              
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3            
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente             
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7       
Where
a.idAnalito in ('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B')       
and oe.estatusE = 11   
and o.estado > 0 and oe.estado > 0  
--and o.idorden = @idOrden  
 and   (convert(datetime,oe.fechavalidado,103) >= '19/05/2020' and convert(varchar(5),oe.fechavalidado,108) >= '19/05/2020') 
    and  
    (convert(varchar(8),oe.fechavalidado,1) + ' ' + convert(varchar(5),oe.fechavalidado,108) < '18/05/2020' + ' ' + '18:00:00')     order by oe.fechavalidado
End


pNLS_ObtenerResultadosDiarios
SELECT TOP(10) 
       *
  FROM sys.all_objects 
 WHERE [type] = 'P' AND [name] = 'pnli_muestracodificacion'
 ORDER BY [modify_date] DESC



 pNLI_MuestraCodificacionKobo

/*******************************************************************************      
Descripcion: Registra el nuevo codigo de muesta para un establecimiento.      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
*******************************************************************************/      
ALTER PROCEDURE [dbo].[pNLI_MuestraCodificacion]      
@idEstablecimiento  int,      
@codificacion varchar(50),      
@idUsuarioRegistro int,    
@icodigoLineal int    
AS      
BEGIN      
--    
declare @codigoLineal varchar(12)    
if @icodigoLineal = 1    
Begin    
Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)    
from MuestraCodificacion    
End    
else    
set @codigoLineal = null    
    
--    
 IF NOT EXISTS(SELECT '1' FROM MuestraCodificacion where codificacion = @codificacion)      
 BEGIN      
  INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro, codigoLineal)      
  VALUES(NEWID(),@idEstablecimiento, @codificacion, 0, GETDATE(), @idUsuarioRegistro,@codigoLineal);      
 END      
      
      
--Borrar duplicados      
 Delete  from MuestraCodificacion where idMuestraCod in(      
 select top 1 m.idMuestraCod      
 from      
 (select  codificacion = codificacion      
   ,estado = estado      
   ,Total = count(*)       
 from MUESTRACODIFICACION      
 group by codificacion,estado      
 having count(*) >1) x      
 inner join MUESTRACODIFICACION m on x.codificacion = m.codificacion      
 where m.estado = 0 and m.codificacion = @codificacion)      
  
  
 --DUPLICADO CODIGOlINEAL  
 Delete  from MuestraCodificacion where codigoLineal in(      
 select top 1 m.codigoLineal from      
 (select  codigoLineal = codigoLineal  
   ,Total = count(*)     , fechaRegistro  
 from MUESTRACODIFICACION   
 where codigoLineal is not null and fecharegistro > '17/04/2020'  
 group by codigoLineal ,fechaRegistro    
 having count(*) > 1) x      
 inner join MUESTRACODIFICACION m on x.codigoLineal = m.codigoLineal      
 where m.estado = 0 and m.codigoLineal = @codigoLineal) 
  
END



select * from usuario where login = 'mflorscc'

Update Usuario set contrasenia = PWDENCRYPT('123') where idUsuario = 2550



ALTER Procedure [dbo].[pNLS_CovidResultadobyCodigoOrden]       
@idOrden uniqueidentifier    
AS          
BEGIN          
 SET NOCOUNT ON    
 select     tip_prueba = (select nombre from Examen where idexamen = oe.idExamen), tip_documento = ldtd.glosa,   nro_documento = p.nrodocumento,   nombres = p.nombres,   ape_paterno = p.apellidoPaterno,   ape_materno = p.apellidoMaterno,   nro_celular = p.celular1,   email = isnull(p.correoElectronico,''), 
 ubigeo = p.idUbigeoActual,   des_departamento = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),          
des_provincia = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),          
des_distrito = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),           
direccion = p.direccionActual,       fec_colección = convert(varchar(10),om.fechaColeccion,103),    hor_coleccion = convert(varchar(10),om.horaColeccion,108),    fec_validacion = convert(varchar(10),oe.fechaValidado,103) ,  
rest_prueba = Replace(RTrim(LTrim(ora.convResultado)),'-','') from  Orden o (nolock)              
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680              
inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo               
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1               
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)          
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1            
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1              
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden               
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra          
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden               
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen              
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3              
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente               
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7         where           
a.idAnalito = 'E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4'      
and oe.estatusE= 11     
and o.estado > 0 and oe.estado > 0    
and o.idorden = @idOrden    
    
End




SELECT * FROM ORDEN WHERE codigoOrden = '00461AAR015'

select distinct               
convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,                  
o.codigoOrden,mc.codificacion,mc.codigoLineal,
RTRIM(ltrim(o.nroOficio)) Oficio,          
UbigeoEstablecimientoOrigen.codigoInstitucion InstitucionOrigen,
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
ldtd.glosa as tipodoc,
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
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
ldtd2.glosa SexoPaciente,                
mc.codificacion as CodigoMuestra,              
tm.nombre as TipoMuestra,               
enf.nombre Enfermedad,               
ex.nombre nombreExamen,              
a.nombre as Componente, o.fechaRegistro,              
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,                  
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,                              
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                        
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,                
              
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
Replace(RTrim(LTrim(ora.convResultado)),'-','') as convResultado,                 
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
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680         
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1        
inner join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden        
inner join Dato d (nolock) on odc.idDato = d.idDato and d.estado = 1 and odc.estado = 1      
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed, w.codigoInstitucion,     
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
a.idAnalito = 'E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4'  
and mc.codificacion not in('00R16AAAAB')--muestra de jaime barrantes
and o.idOrden not in ('33F42303-C45D-42BA-B1BE-5E02689D4AC2','6BF0817C-861F-413D-B96F-7C1F520122EF')
and omr.idLaboratorioDestino = 995
--and omr.conformeP is null
and o.observacion not like '%ODK%'
and o.estado > 0 and oe.estado > 0
AND convert(varchar(10),o.fechaRegistro,103) >= '27/04/2020'

