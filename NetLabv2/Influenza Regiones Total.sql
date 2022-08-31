USE [Netlab_Nuevo]
--select * from PruebaMolecularCovid
declare @fechaDesde varchar(19),@fechaHasta VARCHAR(19)
--------------------------------------------
set @fechaDesde = '2019-01-01 20:00:00' 
set @fechaHasta = '2021-09-10 19:01:00'
-------------------------------------------
select 
UbigeoEstablecimientoOrigen.Departamento Regiones,
DAteName(Month,oe.fechavalidado),Month(oe.fechavalidado),
DAteName(year,oe.fechavalidado),
count(o.codigoOrden) PM
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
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
where oe.idExamen in (
'509A2636-69E9-4A01-861D-078B0E1A0863',
'EB47FAE5-8459-4DDE-967A-7115670B7727','6D7423F8-A52C-4372-974F-739B637FB55B','C1662945-7E68-46D3-BD1E-CC5BF7DAC46B','3370EE44-C75D-4661-8EBE-EE91C9AF9B1F',
'44D0E47B-813D-4A9C-82EF-33BDE1CC5761',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E')
and oe.estatusE = 11
and omr.idLaboratorioDestino = 995
--and oe.fechaValidado > '11-06-2020'
and (convert(varchar,oe.fechavalidado,120) >= @fechaDesde
and convert(varchar,oe.fechavalidado,120) <= @fechaHasta)
and o.estado > 0 and oe.estado > 0  --and o.nroOficio not in ('PROTOCOLOOI03520V1PCRLAMP') 2561
group by UbigeoEstablecimientoOrigen.Departamento,DAteName(Month,oe.fechavalidado),Month(oe.fechavalidado),
DAteName(year,oe.fechavalidado)

order by 1,2





