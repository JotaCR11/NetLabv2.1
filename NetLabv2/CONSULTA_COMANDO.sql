select distinct     count(1)
--TipoDocumento = (Select glosa from ListaDetalle where idLista = 7 and  idDetalleLista =  p.tipoDocumento),
--p.nroDocumento,
--isnull(p.apellidoPaterno,'') as apellidoPaterno,              
--isnull(p.apellidoMaterno,'') as apellidoMaterno,       
--isnull(p.nombres,'') as Nombres,       
--isnull(p.celular1,'') celular1,
--DepartamentoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),      
--ProvinciaPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),      
--DistritoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),      
--p.direccionActual,      
--convert(varchar(10),om.fechaColeccion,103) as FechaHoraColeccion,
--convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,
--ORA.convResultado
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
and oe.estatusE= 11 
--and ora.convResultado like '%POSITIVO%'
and o.estado > 0 and oe.estado > 0
and convert(datetime,oe.fechavalidado,103) >= '06/03/2020'




select count(1)
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 

where oe.idExamen in (select idExamen from examen where nombre like '%2019%')
--and oe.estatusE= 11 
and convert(datetime,o.fechaRegistro,103) >= '06/03/2020'

inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad            
inner join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden        
inner join Dato d (nolock) on odc.idDato = d.idDato and d.estado = 1 and odc.estado = 1      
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
--and oe.estatusE= 11 
--and ora.convResultado like '%POSITIVO%'
and o.estado > 0 and oe.estado > 0



ex.nombre tip_prueba,
ldtd.glosa tip_documento	,
p.nroDocumento nro_documento	,
p.nombre nombres	,
p.apellidoPaterno ape_paterno	,
p.apellidoMaternoape_materno	,
p.celular1, nro_celular	,
p.email	,ubigeo,	des_departamento,	des_provincia	,des_distrito,	direccion,	fec_colección	,hor_coleccion	,fec_validacion	,rest_prueba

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
and oe.estatusE= 11 
--and ora.convResultado like '%POSITIVO%'
and o.estado > 0 and oe.estado > 0





pNLS_CovidResultadobyCodigoOrden


 select  tip_prueba = ex.nombre,   tip_documento = ldtd.glosa,   
 nro_documento = p.nrodocumento,   nombres = p.nombres,   ape_paterno = p.apellidoPaterno,   ape_materno = p.apellidoMaterno,   nro_celular = p.celular1,   email = isnull(p.correoElectronico,''),   
 ubigeo = p.idUbigeoActual,   des_departamento = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),            
des_provincia = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),            
des_distrito = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),             
direccion = p.direccionActual,       fec_colección = convert(varchar(10),om.fechaColeccion,103),    hor_coleccion = convert(varchar(10),om.horaColeccion,108),    fec_validacion = convert(varchar(10),oe.fechaValidado,103) ,    
rest_prueba = Replace(RTrim(LTrim(ora.convResultado)),'-','') from  Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
inner join examen ex on oe.idexamen = ex.idexamen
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
a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B')       
and oe.estatusE= 11       
and o.estado > 0 and oe.estado > 0      


ALTER Procedure [dbo].[pNLS_CovidResultadobyCodigoOrden]         
@idOrden uniqueidentifier      
AS            
BEGIN            
 SET NOCOUNT ON      
 select     tip_documento = ldtd.glosa,   nro_documento = p.nrodocumento,   nombres = p.nombres,   ape_paterno = p.apellidoPaterno,   ape_materno = p.apellidoMaterno,   nro_celular = p.celular1,   email = isnull(p.correoElectronico,''),   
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
a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B')   
and oe.estatusE= 11       
and o.estado > 0 and oe.estado > 0      
and o.idorden = @idOrden      
      
End