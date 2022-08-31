create table #Covid       (codigo varchar(100), Resultado varchar(100),FLUOROFORO VARCHAR(100), VALCT VARCHAR(100),ValQuasar varchar(10))
create table #t2 (codigo varchar(100), Id varchar(100),valor varchar(100))

--select * from #t2 where id= 'Valor Quasar 705'
--select * from ordenexamen where idOrdenExamen = 'EF410C60-537F-4D3E-8B88-78B5EDE09F00'
--select * from OrdenResultadoAnalito where idOrdenExamen = 'EF410C60-537F-4D3E-8B88-78B5EDE09F00'



--select * from dbo.fNLS_ResultadosJson(
--'[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"1c166b61-b7e0-41da-8f12-b085a9480b64","Value":"2581","IdOrdenExamen":"ef410c60-537f-4d3e-8b88-78b5ede09f00","IdOrdenResultadoAnalito":"1c166b61-b7e0-41da-8f12-b085a9480b64","Tipo":"combo"}]')

--select * from dbo.fNLS_ResultadosJson('[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Value":"2582","IdOrdenExamen":"5b140d6d-1aed-4614-9dbb-b542f654b5ed","IdOrdenResultadoAnalito":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Tipo":"combo"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"5b140d6d-1aed-4614-9dbb-b542f654b5ed","IdOrdenResultadoAnalito":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Tipo":"checkbox"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"5b140d6d-1aed-4614-9dbb-b542f654b5ed","IdOrdenResultadoAnalito":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Tipo":"checkbox"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"3211","Value":"on","IdOrdenExamen":"5b140d6d-1aed-4614-9dbb-b542f654b5ed","IdOrdenResultadoAnalito":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Tipo":"checkbox"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2659","IdOrdenExamen":"5b140d6d-1aed-4614-9dbb-b542f654b5ed","IdOrdenResultadoAnalito":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Tipo":"combo"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"17.45","IdOrdenExamen":"5b140d6d-1aed-4614-9dbb-b542f654b5ed","IdOrdenResultadoAnalito":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Tipo":"inputtext"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"3212","Value":"0","IdOrdenExamen":"5b140d6d-1aed-4614-9dbb-b542f654b5ed","IdOrdenResultadoAnalito":"916c8ae4-6689-401e-bf03-aebbdaf04b7a","Tipo":"inputtext"}]')

DECLARE @Resultado2 varchar(max),@idOrdenExamen2 uniqueidentifier--,@idExamen uniqueidentifier;  
declare cCursor2 CURSOR  
FOR  
    SELECT Resultado,ora.idOrdenExamen--,idexamen  
	 from OrdenResultadoAnalito ora with(nolock)  
	 inner join OrdenExamen oe with(nolock) on ora.idOrdenExamen = oe.idOrdenExamen  
	 where idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B')    
		and estatusE = 11 
		and idPlataforma = 17	
	 and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito with(nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)  
	 --and oe.idOrdenExamen in ('ef410c60-537f-4d3e-8b88-78b5ede09f00')
OPEN cCursor2;  
FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2--,@idExamen;  
WHILE @@FETCH_STATUS = 0  
    BEGIN  
	try
      Insert into #t2   
	  SELECT codigo = @idOrdenExamen2,   
	  Id = isnull((select glosa from AnalitoOpcionResultado with(nolock) where convert(varchar(100),idAnalitoOpcionResultado)= id),'SARS-CoV-2'),   
	  Value = Case When tipo = 'inputtext' then isNull(Value ,'')
				   When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) 
				   else '0' end    
	  FROM    DBO.fNLS_ResultadosJson(@Resultado2)   
	  where value not in ('on')  
        FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2--,@idExamen;  
    End try
	begin catch
	 print  @Resultado2
	 print  @idOrdenExamen2
	 FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2--,@idExamen;  
	end catch
IF @@FETCH_STATUS <> 0  
      
CLOSE cCursor2;  
DEALLOCATE cCursor2;  

Insert Into #Covid 
SELECT *  
FROM  
(  
    SELECT [Codigo],  
           [Id],  
           [valor]  
    FROM [dbo].[#t2]  
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN([SARS-CoV-2],[Fluoroforo],[Valor CT],[Valor Quasar 705])) AS PivotTable;  

--select * from #t2
select distinct   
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
      
Case When omr.conformeR is not null and omr.estatusR > 2 Then      
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) else '' end as FechaRecepcionROM,         
  
Case When  omr.conformeR is not null and omr.estatusR > 2 Then      
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) else '' end as FechaHoraRecepcionLAB,       
convert(varchar(10),oe.fechavalidado,103) FechaResultado,
 covid.Resultado 'SarsCoV2', covid.FLUOROFORO, covid.VALCT,   covid.ValQuasar

from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado > 0 and oe.estatusSol = 0     
inner join #Covid covid on covid.codigo = oe.idOrdenExamen  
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
--where covid.ValQuasar is not null and covid.ValQuasar != '0' and covid.ValQuasar != ''


drop table #t2 
drop table #Covid 

  