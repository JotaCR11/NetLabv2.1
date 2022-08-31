
exec pnls_DescargaTotalCovidDatosClinicos
--
ALTER PROCEDURE [dbo].[pnls_DescargaTotalCovidDatosClinicos]  
As  
create table ##Maquina(idOrdenMuestra uniqueidentifier,maquina varchar(30))  
CREATE CLUSTERED INDEX ix_tempCIndexAft ON ##Maquina ([idOrdenMuestra],[maquina]);  
insert into ##Maquina  
select om.idOrdenMuestra,'MASED' from ordenexamenmased oem (nolock) inner join MuestraCodificacion mc (nolock) on oem.codigoLineal = mc.codigoLineal  
inner join OrdenMuestra om (nolock) on mc.idMuestraCod = om.idMuestraCod  
where oem.estado = 2  
insert into ##Maquina  
select om.idOrdenMuestra,'COBAS' from OrdenExamen OE (nolock) INNER JOIN OrdenExamenCOBAS OEC (nolock) ON oe.codigoExamen = oec.IdOrdenExamenCOBAS  
inner join MuestraCodificacion mc (nolock) on oec.IdOrdenExamenCOBAS = mc.codigoLineal  
inner join OrdenMuestra om (nolock) on mc.idMuestraCod = om.idMuestraCod  
where oec.estado = 2 AND OE.idUsuarioIngreso = 1299  
insert into ##Maquina  
select om.idOrdenMuestra,'SIMED' from OrdenExamen OE (nolock) INNER JOIN OrdenExamenCOBAS OEC (nolock) ON oe.codigoExamen = oec.IdOrdenExamenCOBAS  
inner join MuestraCodificacion mc (nolock) on oec.IdOrdenExamenCOBAS = mc.codigoLineal  
inner join OrdenMuestra om (nolock) on mc.idMuestraCod = om.idMuestraCod  
where oec.estado = 2 AND OE.idUsuarioIngreso = 1957  
  
create table ##ResultadoMasedCT(idOrdenMuestra uniqueidentifier,FAM varchar(30), Quasar_705 varchar(30), Cal_Red_610 varchar(30),HEX varchar(30), Texas_Red varchar(30), Cy5 varchar(30),VIC varchar(30))  
CREATE CLUSTERED INDEX ix_RMCT ON ##ResultadoMasedCT ([idOrdenMuestra],[FAM],[Quasar_705],[Cal_Red_610],[HEX],[Texas_Red],[Cy5],[VIC]);  
insert into ##ResultadoMasedCT  
select idOrdenMuestra, FAM, Cy5, Quasar_705, Cal_Red_610,HEX,Texas_Red,VIC   
from OrdenMuestra om 
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod  
inner join ResultadoMasedCT ct on mc.codigoLineal = ct.codigo or mc.codificacion = ct.codigo 
  
SELECT * From (  
select o.idorden,  
convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,      
o.codigoOrden,mc.codificacion,mc.codigoLineal, RTRIM(ltrim(o.nroOficio)) Oficio,   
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
tm.nombre as TipoMuestra,   
'INFECCIONES RESPIRATORIAS' Enfermedad,   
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
 end) as CriteriosRechazo , maq.maquina, rmct.FAM, rmct.Cy5, rmct.Quasar_705,rmct.Cal_Red_610,rmct.HEX, rmct.Texas_Red,RMCT.VIC  
from Orden o (nolock)      
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado = 1    
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen         
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1  
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)  
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento    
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
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5     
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
LEFT JOIN ##Maquina maq   (nolock) on om.idOrdenMuestra = maq.idOrdenMuestra  
LEFT JOIN ##ResultadoMasedCT rmct (nolock) on om.idOrdenMuestra = rmct.idOrdenMuestra  
where    
 ex.idExamen in(  
'8B5823DE-6DED-42A0-A0BA-44241DA4E40B',  
'2499D3AC-49B2-466A-ADC3-482AEF35A069',  
'1B2BEC28-772C-49DF-BCC2-85E0C5CCA667',  
'3DF3C0C8-3579-4F63-AB32-D8D24F92BA90',  
'0F35E2E1-41D6-4423-8458-F20DCE9C62BD',  
'C5F591F3-C858-42CA-8CC8-32B42972F13B',  
'9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',  
'AC902142-398F-4FF3-8D29-B353329F73F4')
and Replace(RTrim(LTrim(ora.convResultado)),'-','') = 'POSITIVO'
) Q   
inner join   
(SELECT * From (  
select odc.idOrden,valorDatoClinico AS amount,prefijo AS category  from Orden o inner join OrdenExamen oe on o.idOrden = oe.idOrden and o.estado = 1  
inner join OrdenDatoClinico odc on o.idOrden = odc.idOrden and oe.idExamen in (  
'8B5823DE-6DED-42A0-A0BA-44241DA4E40B',  
'2499D3AC-49B2-466A-ADC3-482AEF35A069',  
'1B2BEC28-772C-49DF-BCC2-85E0C5CCA667',  
'3DF3C0C8-3579-4F63-AB32-D8D24F92BA90',  
'0F35E2E1-41D6-4423-8458-F20DCE9C62BD',  
'C5F591F3-C858-42CA-8CC8-32B42972F13B',  
'9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',  
'AC902142-398F-4FF3-8D29-B353329F73F4')   
inner join Dato d (nolock) on odc.idDato = d.idDato and d.estado = 1 and odc.estado = 1  
 ) x pivot (max(amount) for category in (  
 [1. Ciudad],[1. País],[1era Prueba Rápida],[2. Ciudad],[2. País],[2da Prueba Rapida],[3. Ciudad],[3. País],[4. Ciudad],[4. País],[Asma],[Cardiopatia cronica],[Cefalea],  
 [Centro de trabajo],[Clasificación Clínica de Severidad],[Comorbilidad - Daño Hepático],[Comorbilidad - Diabetes],[Comorbilidad - Emabarzo],[Comorbilidad - Enf. Cardiovascular],  
 [Comorbilidad - Enf. Crónica Neurológica o Neuromuscular],[Comorbilidad - Enf. Hepática],[Comorbilidad - Enf. Renal],[Comorbilidad - Inmunodeficiencia (Incluye VIH)],  
 [Comorbilidad - Pos Parto(< 6 semenas)],[Congestión nasal],[Contacto con aves o cerdos en ese país],[Contacto con caso confirmado o probable en los 14 días antes del inicio de sintomoas],  
 [Contacto con caso de IRAG en últimos 7 días],[Contacto o crianza de aves],[Contacto o crianza de cerdos],[Diabetes miellitus],[Diagnóstico presuntivo],[Diarrea],[Dificultad respiratoria],  
 [Dolor Adbominal],[Dolor Articulaciones],[Dolor de garganta],[Dolor Muscular],[Dolor Pecho],[Enfermedad neurológica crónica],[Enfermedad renal crónica],[Fallecimiento],[Fecha 1era Prueba Rápida],  
 [Fecha 2da Prueba Rápida],[Fecha de alta],[FECHA DE ENVÍO DE LA MUESTRA],[Fecha de hospitalización],[Fecha de Ingreso en UCI],[Fecha de Inicio de administración],[Fecha de Inicio de Sintomas],  
 [Fecha de Obtención],[Fecha defunción],[Fecha hospitalización],[Fecha notificación],[Fiebre o antecedente de fiebre],[Fiebre/Escalofrío],[Gestación],[Hepatopatía crónica],[Hospitalización],  
 [INFECCION RESPIRATORIA AGUDA GRAVE (IRAG)],[Ingreso a UCI],[Inmunodeficiencia],[IRAG INUSCITADA],[Irritabilidad/Confusión],[Malestar general],[Muerte por IRAG de causa desconocida],  
 [Nauseas/Vomitos],[Nombre del país de visita en los últimos 15 días],[Obesidad],[Ocupación],[Oseltamivir],[Otra enfermedad pulmonar crónica],[Otro priorizado],[Otro],[Otros signos y síntomas],  
 [Otros],[Paciente entre 5 a 60 años de edad ],[Procedencia de solicitud de diagnóstico],[Puerperio],[Signos - Coma],[Signos - Convulsión],[Signos - Disnea/Taquipnea],[Signos - Exudado Faringeo],  
 [Signos - Inyección Conjuntival],[Signos - Otros],[SINDROME GRIPAL],[Sindrome],[Temperatura],[TIPOS DE MUESTRA],[Toma de Muestras],[Tos],[Trabajador de salud],[Trimestre],  
 [Vacunación antigripal en los últimos 12 meses],[Viaje a otro país / Provincias Perú, en los últimos 15 días]  
 )              
) P ) R on q.idOrden = r.idOrden  
  
drop table ##Maquina  
drop table ##ResultadoMasedCT