/*
Conexion a Consultas
*/


USE [Netlab_Consultas]
/*
Si no está la data actualizada ejecutar el SP pPROC_PruebaMolecularCovid_Fecha 
select top 100* from PruebaMolecularCovid
select * from paciente where idPAciente = '29A24020-5331-49ED-8CEC-9A576606E6FD'
select * from PacienteOpenData where idPAciente = '29A24020-5331-49ED-8CEC-9A576606E6FD'
select Max(fechaRegistroOrden) from PruebaMolecularCovid
*/
select 
FECHA_CORTE = '20220623',
UUID = p.id_persona,
Replace(convert(varchar(10),FechaHoraColeccion),'-','') as FECHA_MUESTRA,
Edad,
Sexo = Upper(SexoPaciente),
i.nombreInstitucion Institucion,
UBIGEO_PACIENTE = cdc.idUbigeoActual,
DEPARTAMENTO_PACIENTE = cdc.DepartamentoPacienteActual,
PROVINCIA_PACIENTE = cdc.ProvinciaPacienteActual,
DISTRITO_PACIENTE = cdc.DistritoPacienteActual,
EESSDepOrigen  DEPARTAMENTO_MUESTRA,
EESSProvOrigen PROVINCIA_MUESTRA,
EESSDistOrigen DISTRITO_MUESTRA,
TIPO_MUESTRA = tipomuestra ,
	Case when ltrim(convResultado) like 'POSITIVO%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%SARS-CoV-2 -  NEGATIVO%' ThEN 'NEGATIVO' 
		 wHEN ltrim(convResultado) like '%SARSCoV2   NEGATIVO%' THEN 'NEGATIVO' 		 
		 wHEN ltrim(convResultado) like '%SARSCoV2   POSITIVO%' THEN 'POSITIVO' else convResultado end  RESULTADO
from PruebaMolecularCovid cdc with (nolock)
inner join [INSSQL2_3A\S2K8R204].[NetLab_Nuevo].[dbo].[Institucion] i with (nolock) on i.codigoInstitucion = cdc.Institucion 
inner join [INSSQL2_3A\S2K8R204].[NetLab_Nuevo].[dbo].[PacienteOpenData] p with (nolock) on p.idPaciente = cdc.idPaciente
where convResultado is not null
AND rtrim(ltrim(convResultado)) not in ('INDETERMINADO','INVALIDO - ')
and EstatusResultado = 'Resultado Verificado'
and codigoOrden not in ('RISLNAAT830','21725ACX866','10013AAN760','21725ADA870','21725ACP485','21725ACW892','21725ACG885','21725ACV742','21725ADD120')
and fechavalidado is not null
and EDAD >= 0
and (substring(fechaRegistroOrden,1,4) = '2020' or substring(fechaRegistroOrden,1,4) = '2021' or substring(fechaRegistroOrden,1,4) = '2022')
--and p.id_persona is null
/**/


select tipoDocumento, nroDocumento, count(1) as cant
into #tmp1
from [NetLab_Nuevo].[dbo].[PacienteOpenData]
group by tipoDocumento, nroDocumento
having count(1) > 1
order by nroDocumento

select nroDocumento, count(1)
from #tmp1
group by nroDocumento
having count(1) > 1

select * from [NetLab_Nuevo].[dbo].[Paciente] where idPaciente in (
select idPaciente from [NetLab_Nuevo].[dbo].[PacienteOpenData] where nrodocumento = '116572258')

select * from [NetLab_Nuevo].[dbo].[PacienteOpenData] where nrodocumento = '116572258'


select count(1) 
from PruebaMolecularCovid a
inner join [NetLab_Nuevo].[dbo].[PacienteOpenData] p with (nolock) on p.idPaciente = a.idPaciente 
where convResultado is not null
AND rtrim(ltrim(convResultado)) not in ('INDETERMINADO','INVALIDO - ')
and EstatusResultado = 'Resultado Verificado'
and codigoOrden not in ('RISLNAAT830','21725ACX866','10013AAN760','21725ADA870','21725ACP485','21725ACW892','21725ACG885','21725ACV742','21725ADD120')
and fechavalidado is not null
and EDAD >= 0
and (substring(fechaRegistroOrden,1,4) = '2020' or substring(fechaRegistroOrden,1,4) = '2021')
-- 5108770
-- 5152429


-- 4997029
select top 10 * from PruebaMolecularCovid
select count(1) from [NetLab_Nuevo].[dbo].[Paciente]
select count(1) from [NetLab_Nuevo].[dbo].[PacienteOpenData]

Select Count(1) --a.idPaciente, a.tipoDocumento, a.nroDocumento
From [NetLab_Nuevo].[dbo].[Paciente] a
Left Join [NetLab_Nuevo].[dbo].[PacienteOpenData] b on a.idPaciente = b.idPaciente
Where b.idPaciente is null
-- 2971345 -- 
-- 2971346
/*
paso 1. insertar los nuevois pacientes

Insert into [NetLab_Nuevo].[dbo].[PacienteOpenData] (idPaciente, tipoDocumento, nroDocumento)
Select a.idPaciente, a.tipoDocumento, a.nroDocumento
From [NetLab_Nuevo].[dbo].[Paciente] a
Left Join [NetLab_Nuevo].[dbo].[PacienteOpenData] b on a.idPaciente = b.idPaciente
Where b.idPaciente is null

paso 2 actualizar el tipo de documento que usa el minsa

update [NetLab_Nuevo].[dbo].[PacienteOpenData]
set tipo_documento = b.TipoDocumentoMINSA
from [NetLab_Nuevo].[dbo].[PacienteOpenData] a
inner join [NetLab_Nuevo].[dbo].[TipoDocumentoOpenData] b on (a.tipoDocumento = b.idtipoDocumento)
where tipo_documento is null

paso 3 . generar el uuid

update [NetLab_Nuevo].[dbo].[PacienteOpenData]
set uuid = convert(varchar(64),HASHBYTES('SHA2_256',concat(tipo_documento,nroDocumento)),2)
where uuid is null

paso 4 buscar y actualizaar el id_persona del minsa

update [NetLab_Nuevo].[dbo].[PacienteOpenData]
set id_persona = b.id_persona
from [NetLab_Nuevo].[dbo].[PacienteOpenData] a
inner join [Netlab_Consultas].[datos_abiertos].[TB_PERSONA_UUID] b on (a.uuid = b.uuid)
where a.id_persona is null

*/

select top 10 *
from [NetLab_Nuevo].[dbo].[PacienteOpenData]
where uuid is null
/*


*/

NETLAB_NUEVO
113 Null
select distinct     
FECHA_CORTE = '20220121',
p2.id_persona as UUID ,
Replace(convert(varchar(10),om.fechaColeccion),'-','') as FECHA_MUESTRA,
Edad = (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)),
Sexo = Upper(ldtd2.glosa),
i.nombreInstitucion Institucion,
UBIGEO_PACIENTE = p.idUbigeoActual,
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DEPARTAMENTO_PACIENTE,    
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) PROVINCIA_PACIENTE,    
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DISTRITO_PACIENTE,
UbigeoEstablecimientoOrigen.Departamento  DEPARTAMENTO_MUESTRA,
UbigeoEstablecimientoOrigen.Provincia PROVINCIA_MUESTRA,
UbigeoEstablecimientoOrigen.Distrito DISTRITO_MUESTRA,
TIPO_MUESTRA =   tm.nombre ,     
Replace(RTrim(LTrim(ora.convResultado)),'-','')  as  RESULTADO    
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and idEnfermedad = 1005680  and o.estado = 1 and estatusSol = 0  
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen         
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1    
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)    
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1      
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
inner join Institucion i (nolock) on e.codigoInstitucion = i.codigoInstitucion
left join PACIENTEopendata p2 with (nolock) on p.idPaciente = p2.idPaciente
where omr.idLaboratorioDestino =  995 and  oe.estatusE = 11
and oe.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'

--select * from PACIENTEopendata
/**/
--sp_help PruebaMolecularCovid
----
--select * from PruebaMolecularCovid with (nolock) where fechaRegistroOrden >= '01/01/2021'
--select max(Fecha_Hora_Registro_Orden) from PruebaMolecularCovid with (nolock) where fechaRegistroOrden >= '01/01/2021'
--12304AAQ019

select max(Fecha_Hora_Registro_Orden) from PruebaMolecularCovid with (nolock)

select * from PruebaMolecularCovid with (nolock) WHERE codigoOrden = '12304AAQ019'
select distinct(fechavalidado) from PruebaMolecularCovid

select distinct(Convert(date,fechaRegistroOrden)) 
from PruebaMolecularCovid with (nolock) 
where COnvert(date,fechaRegistroOrden) >= '2021-04-28'

15664
select distinct(EstatusResultado)
from PruebaMolecularCovid with (nolock) 
where COnvert(date,fechaRegistroOrden) >= '2021-04-28'


select fechaRegistroOrden,fechavalidado
from PruebaMolecularCovid with (nolock) 
where 
 COnvert(date,fechaRegistroOrden) >= '2021-04-01'
and COnvert(date,fechaRegistroOrden) <= '2021-04-30'

select pm.fecharegistroorden, o.fechaRegistro,oe.fechaValidado, pm.fechavalidado,pm.convResultado,pm.codigoOrden,pm.MesFechaValidado
from [10.120.12.20].[NetLab_Nuevo].[dbo].[Orden] o with (nolock) 
inner join [10.120.12.20].[NetLab_Nuevo].[dbo].[OrdenExamen] oe with (nolock) on o.idOrden = oe.idOrden
inner join PruebaMolecularCovid pm with (nolock) on o.codigoOrden = pm.codigoOrden
where pm.fechavalidado is not null
and COnvert(date,o.fechaRegistro) >= '2021-04-01'
and COnvert(date,o.fechaRegistro) <= '2021-04-30'
and pm.codigoOrden in ('08266ADI802','08266AJI169','08266AJI167','08266AJI176','08266AJI217','08266AJI221','08266AJI251','08266AJH687','08266AJH718','08266AJH720',
'08266AJH724','08266AJI242','08266AJI239','08266AJI236','08266AJI717','08266AJH727','08266AJH777','08266AJI245','08266AJI471','08266AJI938','08266AJI915','08266AJI874',
'08266AJH811','08266AJH857','08266AJI509','08266AJI513','08266AJI583','08266AJI549','08266AJI924','08266AJI969','08266AJH946','08266AJI900','08266AJI690','08266AJI695',
'08266AJI703','08266AJI681','08266AJI751','08266AJI730','08266AJI735','08266AJI725','08266AJI830','08266AJI873','08266AJI814','08266AJI812','08266AJI822','08266AJI757',
'08266AJI755','08266AJI753','08266AJI760')

Abr  9 202

Update pm
set pm.fechavalidado = convert(date,oe.fechavalidado)
--pm.fecharegistroorden, o.fechaRegistro,oe.fechaValidado, pm.fechavalidado,pm.convResultado,pm.codigoOrden,pm.MesFechaValidado
from [INSSQL2_3A\S2K8R204].[NetLab_Nuevo].[dbo].[Orden] o with (nolock) 
inner join [INSSQL2_3A\S2K8R204].[NetLab_Nuevo].[dbo].[OrdenExamen] oe with (nolock) on o.idOrden = oe.idOrden
inner join PruebaMolecularCovid pm with (nolock) on o.codigoOrden = pm.codigoOrden
where pm.fechavalidado is not null
--and COnvert(date,o.fechaRegistro) >= '2021-04-01'
--and COnvert(date,o.fechaRegistro) <= '2021-04-30'
and pm.codigoOrden in ('08266ADI802','08266AJI169','08266AJI167','08266AJI176','08266AJI217','08266AJI221','08266AJI251','08266AJH687','08266AJH718','08266AJH720',
'08266AJH724','08266AJI242','08266AJI239','08266AJI236','08266AJI717','08266AJH727','08266AJH777','08266AJI245','08266AJI471','08266AJI938','08266AJI915','08266AJI874',
'08266AJH811','08266AJH857','08266AJI509','08266AJI513','08266AJI583','08266AJI549','08266AJI924','08266AJI969','08266AJH946','08266AJI900','08266AJI690','08266AJI695',
'08266AJI703','08266AJI681','08266AJI751','08266AJI730','08266AJI735','08266AJI725','08266AJI830','08266AJI873','08266AJI814','08266AJI812','08266AJI822','08266AJI757',
'08266AJI755','08266AJI753','08266AJI760')
sp_help PruebaMolecularCovid

select top 100 * from PruebaMolecularCovid with (nolock) 
where Convert(date,SUBSTRING(FechaHoraRecepcionLAB,1,10)) >= '2021-01-01' 
and Institucion not in (17,13) 
and FechaHoraColeccion is null
order by  Convert(date,SUBSTRING(FechaHoraRecepcionLAB,1,10)) asc

select distinct (EstatusResultado)
from PruebaMolecularCovid with (nolock)

select count(1)
from PruebaMolecularCovid with (nolock)
where
(EESS_LAB_Destino = 'INSVIRES - INS VIRUS RESPIRATORIO' or 
EESS_LAB_Destino = 'CDMASKAQ - LABORATORIO MOVIL COVID MASKAQ' or
EESS_LAB_Destino = 'MKQISKAY - LABORATORIO MOVIL COVID MASKAQ ISKAY' or
EESS_LAB_Destino = 'MKQKIMSA - LABORATORIO MOVIL COVID MASKAQ KIMSA')
and convResultado is not null
and EstatusResultado = 'Resultado Verificado'
and fechavalidado is not null
and substring(fechavalidado,1,4) = '2021'
Muestras Procesadas
===================
2021 INS chorrillos = 350330 procesadas
202 INS chorrillos = 553946 procesadas

2020 INS chorrillos + Labs Movil= 559704 procesadas
2021 INS chorrillos + Labs Movil= 374219 procesadas

select count(1)
from PruebaMolecularCovid with (nolock)
where
(EESS_LAB_Destino = 'INSVIRES - INS VIRUS RESPIRATORIO' or 
EESS_LAB_Destino = 'CDMASKAQ - LABORATORIO MOVIL COVID MASKAQ' or
EESS_LAB_Destino = 'MKQISKAY - LABORATORIO MOVIL COVID MASKAQ ISKAY' or
EESS_LAB_Destino = 'MKQKIMSA - LABORATORIO MOVIL COVID MASKAQ KIMSA')
and (EstatusResultado = 'Rechazo Laboratorio' or EstatusResultado = 'Rechazo Rom')
and fechaRegistroOrden is not null
and substring(fechaRegistroOrden,1,4) = '2020'

Muestras Rechazadas
========================
2020 INS chorrillos = 5117 rechazadas
2021 INS chorrillos = 5019 rechazadas

2020 INS chorrillos + Labs Movil= 5301 rechazadas
2021 INS chorrillos + Labs Movil= 5143 rechazadas

--select max(fechaRegistroOrden) from PruebaMolecularCovid

select FechaSolicitud,
codigoOrden,
codificacion,
codigolineal,
Oficio,
EstablecimientoEnvio,
Institucion,
EESSDepOrigen,
EESSProvOrigen,
EESSDistOrigen,
EESSDisaOrigen,
EESSRedOrigen,
EESSMicroRedOrigen,
EstablecimientoOrigen,
EESSDepDestino,
EESSProvDestino,
EESSDistDestino,
EESSDisaDestino,
EESSRedDestino,
EESSMicroRedDestino,
EESS_LAB_Destino,
DocIdentidad,
tipodoc2,
DocIdentidad2,
DepartamentoPacienteReniec,
ProvinciaPacienteReniec,
DistritoPacienteReniec,
Replace(Replace(RTrim(LTrim(direccionReniec)),';',' '),'|','') direccionReniec,
idUbigeoReniec,
idUbigeoActual,
DepartamentoPacienteActual,
ProvinciaPacienteActual,
DistritoPacienteActual,
Replace(Replace(RTrim(LTrim(direccionActual)),';',' '),'|','') direccionActual,
celular1,
celular2,
celular3,
ocupacion,
tipoSeguroSalud,
fechaNacimiento,
Nombre_Apellido_Paciente,
ApellidoPaternoPaciente,
ApellidoMaternoPaciente,
nombrePaciente,
edad,
SexoPaciente,
CodigoMuestra,
TipoMuestra,
Enfermedad,
nombreExamen,
Componente,
Fecha_Hora_Registro_Orden,
fechaRegistroOrden,
MesFechaRegistroOrden,
FechaHoraColeccion,
FechaRecepcionROM,
FechaHoraRecepcionLAB,
FechaHoraValidado,
fechavalidado,
HoraValidado,
MesFechaValidado,
MuestraConforme,
CriteriosRechazo,
Case when ltrim(convResultado) like 'POSITIVO%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%SARS-CoV-2 -  NEGATIVO%' ThEN 'NEGATIVO' 
		 wHEN ltrim(convResultado) like '%SARSCoV2   NEGATIVO%' THEN 'NEGATIVO' 		 
		 wHEN ltrim(convResultado) like '%SARSCoV2   POSITIVO%' THEN 'POSITIVO' else convResultado end 'convResultado',
EstatusResultado,
Fecha_Inicio_Sintomas,
Fallecimiento,
Fecha_defuncion,
Hospitalizacion,
Fecha_hospitalizacion,
FechaIngresoUCI
from PruebaMolecularCovid with (nolock) 
where convert(date,fechaRegistroOrden) >= '2021-10-01'
and convResultado is not null
AND rtrim(ltrim(convResultado)) not in ('INDETERMINADO','INVALIDO - ')
and EstatusResultado = 'Resultado Verificado'
and codigoOrden Not in ('RISLNAAT830','21725ACX866','10013AAN760','21725ADA870','21725ACP485','21725ACW892','21725ACG885','21725ACV742','21725ADD120')
and fechavalidado is not null
and EDAD >= 0

select count(1),Max(fechaRegistroOrden)
from PruebaMolecularCovid with (nolock) 
where convert(date,fechaRegistroOrden) <= '2021-12-08'
6608292
6619181
select *
from PruebaMolecularCovid with (nolock) 
where convert(date,fechavalidado) >= '2021-06-13'
and convResultado is not null
and EstatusResultado = 'Resultado Verificado'
and fechavalidado is not null

select establecimientoOrigen, EESS_LAB_Destino 
,convresultado,fechavalidado,MesFechaValidado
from PruebaMolecularCovid with (nolock) 
where convResultado = 'INVALIDO'
AND nombreExamen = 'SARS-coronavirus 2 ARN [Presencia] en muestra respiratoria por RT-PCR en tiempo Real.'


select * 
from PruebaMolecularCovid with (nolock) 
where 
convert(date,fechavalidado) >= '2021-04-25' and convert(date,fechavalidado) <= '2021-05-01'
and convResultado is not null
and EstatusResultado = 'Resultado Verificado'
and fechavalidado is not null
22935
select distinct (convResultado) ,
Case when convResultado like '%POSITIVO' ThEN 'POSITIVO'
	 when convResultado like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
	when convResultado like	 '%POSITIVO%POSITIVO%CT%' ThEN 'POSITIVO'
	 when convResultado like '%POSITIVO   POSITIVO : Fluoroforo' ThEN 'POSITIVO'
	 when convResultado like '%Identificación del Panel Virus Respiratorio : SARSCoV2   NEGATIVO' ThEN 'NEGATIVO'
	 when convResultado like '%SARSCoV2   POSITIVO%' ThEN 'POSITIVO' 
	 wHEN convResultado like '%SARSCoV2   NEGATIVO%'tHEN 'NEGATIVO' 
	 wHEN convResultado like '%Identificación del Panel Virus Respiratorio : SARSCoV2   NEGATIVO %'tHEN 'NEGATIVO' 
	 when convResultado like '%NEGATIVO' ThEN 'NEGATIVO' 
	 when convResultado like '%NEGTIVO'  ThEN 'NEGATIVO' else convResultado end as RESULTADO
from PruebaMolecularCovid with (nolock) 
where 
--convert(date,fechavalidado) >= '2021-01-01' --and convert(date,fechavalidado) <= '2020-12-31
 convResultado is not null and convResultado like '%NEGATIVO%'
and EstatusResultado = 'Resultado Verificado'
and fechavalidado is not null
and EESSDepOrigen = 'CUSCO'


select distinct(convResultado) from PruebaMolecularCovid
where convert(date,fechaRegistroOrden) >= '2021-01-01'
and convert(date,fechaRegistroOrden) <= '2021-12-31'

select * from PruebaMolecularCovid where EESS_LAB_Destino like '%tumbes%'
select *
from PruebaMolecularCovid
where EESS_LAB_Destino = '00013886 - LABORATORIO REFERENCIAL DE SALUD PUBLICA TUMBES'