
create table #EstablecimientoOrigen (idEstablecimiento int, Institucion varchar(100) ,Disa varchar(200),Red varchar(200),MicroRed varchar(200), codigoUnico varchar(8),Departamento varchar(200),Provincia varchar(200),Distrito varchar(200),establecimiento varchar(200))

Insert into #EstablecimientoOrigen
select distinct	idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    w.codigoUnico,
				dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
				dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
				dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
				w.nombre    
from dbo.vwDatosEstablecimimiento w    
inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
inner join Disa d (nolock) on w.idDISA = d.idDISA    
inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred 




select distinct
mc.codificacion, RTRIM(ltrim(o.nroOficio)) Oficio,     
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,    
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,    
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,    
UbigeoEstablecimientoOrigen.Institucion EESSSubSector,    
UbigeoEstablecimientoOrigen.DISA EESSDisaOrigen,    
UbigeoEstablecimientoOrigen.Red EESSRedOrigen,    
UbigeoEstablecimientoOrigen.MicroRed EESSMicroRedOrigen,     
UbigeoEstablecimientoOrigen.codigoUnico+' - '+ Replace(RTrim(LTrim(UbigeoEstablecimientoOrigen.establecimiento)),char(9),' ') as EstablecimientoOrigen,    
UbigeoEstablecimientoDestino.Departamento EESSDepDestino,    
UbigeoEstablecimientoDestino.Provincia EESSProvDestino,    
UbigeoEstablecimientoDestino.Distrito EESSDistDestino,    
UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,    
UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,    
UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,    
ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,    
ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,  
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,    
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,    
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,   
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,      
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,    
ldtd2.glosa SexoPaciente,      

o.fechaRegistro,      
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,    
  
Case When omr.conformeR is not null and omr.estatusR > 2 Then  
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) else '' end as FechaRecepcionROM,          
  
Case When  omr.conformeR is not null and omr.estatusR > 2 Then  
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108)  
else '' end as FechaHoraRecepcionLAB,   
  
Case When oe.estatusE = 11 Then  
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108)  
else '' end as FechaHoraValidado,  
ora.convResultado
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
--inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1        
inner join #EstablecimientoOrigen UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)   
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
where oe.estatusE = 11
and ora.convResultado in (' Linaje BA.1 - ',' Linaje BA.1.1 - ',' Linaje BA.2 - ')
	and o.estado > 0 and oe.estado > 0