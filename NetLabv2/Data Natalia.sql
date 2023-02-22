use Netlab_Nuevo 
--
select convert(date,getdate()-762)
declare @fecini date = convert(date,getdate()-340)
Declare @tipo   int = 2
create table #t2         (codigo varchar(100), Id varchar(100),valor varchar(100))
create table #Sars       (codigo varchar(100), Res varchar(100),[CT] varchar(100), [Valor CT] varchar(100))--Sars y ;amp
create table #PanelVirus (codigo varchar(100), Res varchar(100) ,[SARS-CoV-2] varchar(100),[Fluoroforo] varchar(100),[Valor CT] varchar(100))
create table #EstablecimientoOrigen (idEstablecimiento int, Institucion varchar(100) ,Disa varchar(200),Red varchar(200),MicroRed varchar(200), codigoUnico varchar(8),Departamento varchar(200),Provincia varchar(200),Distrito varchar(200),establecimiento varchar(200))
--
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier;
declare cCursor CURSOR
FOR
    Select distinct  Resultado,oe.idOrdenExamen
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680   
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and estatusE = 11
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and oe.idorden = '676CE37A-44EB-4B59-8DFB-14D47D838739'   select * from examen where idExamen =  '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  
	and om.fechaColeccion >= @fecini
	--AND o.idEstablecimiento = 23648
	and o.estado > 0 and oe.estado > 0
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
WHILE @@FETCH_STATUS = 0
    BEGIN try

      insert into #t2
		SELECT codigo = Upper(IdOrdenExamen),
				Id = IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res'),
				Value = Case When tipo = 'inputtext' then Value 
							 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
		FROM dbo.fNLS_ResultadosJson(@resultado) where Tipo in ('combo','inputtext')
	  --
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen  ;
   END TRY  
		BEGIN CATCH  
			  print @idOrdenExamen
			  FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen  ;
		END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--
insert into #PanelVirus
SELECT *
FROM
(SELECT [Codigo], [Id],  [valor] FROM [dbo].[#t2]) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Res],[SARS-CoV-2],[Fluoroforo],[Valor CT])) AS PivotTable;
--
print 'Tabla Cargada 1'
--
truncate table #t2
----
/*
select * from examen where idExamenAgrupado = 19
select top 10 * from ordenexamen where idExamen = 'AC902142-398F-4FF3-8D29-B353329F73F4' and estatusE = 11
select * from OrdenResultadoAnalito where idOrdenExamen = '205620FC-1ECE-4632-87AE-0004F4F23975'
*/
--
DECLARE @Resultado1 varchar(max),@idOrdenExamen1 uniqueidentifier;
declare cCursor CURSOR
FOR
    SELECT Resultado,oe.idOrdenExamen
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680      
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where 
	ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen (nolock) where idExamen in('C5F591F3-C858-42CA-8CC8-32B42972F13B','AC902142-398F-4FF3-8D29-B353329F73F4')  and estatusE = 11)--Sars y Lamp
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and oe.idorden = '676CE37A-44EB-4B59-8DFB-14D47D838739' select * from examen where idExamen =  'C5F591F3-C858-42CA-8CC8-32B42972F13B'  
	--and oe.idOrdenExamen in('A6CC636B-C030-4432-954D-3EDA50532247','057A6BE6-28C4-4253-AC43-4AEF8B1B50AE','75CC19D4-69BB-42BE-A657-69F5909712F1')
	--and ora.convResultado like '%NEGA%'
	and om.fechaColeccion >=  @fecini 
	--AND o.idEstablecimiento = 23648
	and o.estado > 0 and oe.estado > 0
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado1, @idOrdenExamen1;
WHILE @@FETCH_STATUS = 0
BEGIN try
    insert into #t2
	SELECT codigo = Upper(idOrdenExamen),
			Id = IsNull((select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res'),
			Value = Case When tipo = 'inputtext' then Value 
						 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado (nolock)  where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
	FROM dbo.fNLS_ResultadosJson(@Resultado1)
	/*('[{"AnalitoId":"658DD06A-9D49-4539-A43B-5B72354041EA","idOrdenExamen":"727cce2a-3355-4f7a-8fc9-107202388deb","idOrdenResultadoAnalito":"3f6780b1-bdfa-454d-af9d-311ac31036d6","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2581","Tipo":"combo"}]')
	--
	
	SELECT * FROM dbo.fNLS_ResultadosJson--(@Resultado)
	('[{"AnalitoId":"658DD06A-9D49-4539-A43B-5B72354041EA","idOrdenExamen":"727cce2a-3355-4f7a-8fc9-107202388deb","idOrdenResultadoAnalito":"3f6780b1-bdfa-454d-af9d-311ac31036d6","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2581","Tipo":"combo"}]')
[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"c8a6155c-3eab-4b38-975b-3fe81132297f","Value":"2581","IdOrdenExamen":"cfca7a49-1c99-402b-889b-89a14c0b0f7e","IdOrdenResultadoAnalito":"c8a6155c-3eab-4b38-975b-3fe81132297f","Tipo":"combo"}]

	*/
	FETCH NEXT FROM cCursor INTO @Resultado1, @idOrdenExamen1;
END TRY  
BEGIN CATCH  
	print 'catch'
	print @idOrdenExamen1 
	print ERROR_MESSAGE()
	FETCH NEXT FROM cCursor INTO @Resultado1, @idOrdenExamen1;
END CATCH 
IF @@FETCH_STATUS <> 0
CLOSE cCursor;
DEALLOCATE cCursor;
--TRUNCATE TABLE #t2
--select * from #t2
--
insert into #Sars
SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor]
    FROM [dbo].[#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Res], [CT], [Valor CT])) AS PivotTable;
print 'Tabla cargada'
--
Insert into #EstablecimientoOrigen
select distinct	idEstablecimiento,Institucion,nombreDISA,nombreRed,nombreMicroRed,codigoUnico, Departamento, Provincia, Distrito,Establecimiento
from establecimientoNominal
--
/*
if @tipo = 1
Begin
Insert into #EstablecimientoOrigen
select distinct	idEstablecimiento,Institucion,nombreDISA,nombreRed,nombreMicroRed,codigoUnico, Departamento, Provincia, Distrito,Establecimiento
from establecimientoNominal
where  Departamento in ('LIMA','CALLAO')   
end
if @tipo = 2
Begin
Insert into #EstablecimientoOrigen
select distinct	idEstablecimiento,Institucion,nombreDISA,nombreRed,nombreMicroRed,codigoUnico, Departamento, Provincia, Distrito,Establecimiento
from establecimientoNominal
where  Departamento not in ('LIMA','CALLAO')   
end
*/
/*
select * from #Sars
select * from #PanelVirus
select * from ordenexamen where idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376' and valorct is not null
select * from orden where idorden = 'AE367D34-5E54-491A-8BFB-F4E62B4B4968'
select * from examen where nombre like '%sars%'
---
--declare  @fecini datetime = convert(date,getdate()-6)
--
--DocIdentidad	DepartamentoPacienteActual	ProvinciaPacienteActual	DistritoPacienteActual	fechaNacimiento	edad	SexoPaciente	
--nombreExamen	fechaRegistro	FechaHoraColeccion	FechaRecepcionROM	FechaHoraRecepcionLAB	FechaHoraValidado	convResultado	CT	EstatusResultado


DNI	Sexo	Edad	Fecha Inicio Sintomas	Fecha Toma Muestra	Origen	Obesidad	Enf cardiovascular	Diabetes	Enf Renal	Enf Pulmonar	Enf Hepatica	Embarazo	Asma	Cancer	Inmunodeficiencia	Variante	CT numero
select * from dato where iddato in (select distinct (iddato) from ordendatoclinico where idEnfermedad = 1005680)
select * from enfermedad
select * from establecimiento where codigoUnico = '00029038'
584	Comorbilidad - Inmunodeficiencia (Incluye VIH)


523	Obesidad
579	Comorbilidad - Enf. Cardiovascular
580	Comorbilidad - Diabetes
521	Enfermedad renal crónica
585	Comorbilidad - Enf. Renal
615	ENFERMEDAD PULMONAR CRONICA
581	Comorbilidad - Enf. Hepática
514	Gestación
518	Asma
663	Cancer
524	Inmunodeficiencia

select * from establecimiento where idEstablecimiento = 995
*/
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
CT  = isnull(s.[Valor CT],pv.[Valor CT])
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
left  join #Sars        s on s.codigo   = oe.idOrdenExamen
left  join #PanelVirus pv on pv.codigo  = oe.idOrdenExamen  
--inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1        
inner join #EstablecimientoOrigen UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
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
where oe.estatusE = 11
	and om.fechaColeccion >= @fecini
	and o.estado > 0 and oe.estado > 0
	and (s.[Valor CT] is not null or pv.[Valor CT] is not null)
--
select * from 

 

drop table #Sars
drop table #t2
drop table #EstablecimientoOrigen
drop table #PanelVirus

/*
select * from #PanelVirus
select * from #Sars

 select oe.idorden,
 (Select orax.convResultado 
			  from ordenexamen oex 
			  inner join OrdenResultadoAnalito orax (nolock) on orax.idOrdenExamen = oex.idOrdenExamen
			  --and orax.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where orax.idOrdenResultadoAnalito = orax.idOrdenResultadoAnalito) 
			  where oex.idOrden = '676CE37A-44EB-4B59-8DFB-14D47D838739' and idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376')
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
left join #Sars s on s.codigo  = oe.idOrdenExamen
left join #PanelVirus pv on pv.codigo  = oe.idOrdenExamen  
where 
oe.idorden = '676CE37A-44EB-4B59-8DFB-14D47D838739'


Select convResultado 
from OrdenResultadoAnalito ora (nolock) 
inner join ordenexamen oex (nolock) on ora.idOrdenExamen = oex.idOrdenExamen
where oex.idORden = '0EDC19E7-C562-414C-B2BE-D1958E1B3AE2' and oex.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'

select * from ordenexamen where idOrdenExamen = '21CDE867-0A25-4ABB-AEB5-613C724EA56F'
53475697-BB99-496A-9949-046733FAE84B
0CCECCEA-D5B9-4A6E-A75D-37CE7FBF5EE4
select * from #Sars where codigo = '0CCECCEA-D5B9-4A6E-A75D-37CE7FBF5EE4'
select * from #PanelVirus where codigo = '0CCECCEA-D5B9-4A6E-A75D-37CE7FBF5EE4'

select * from ExamenAnalito where idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
select * from analito where idAnalito = '14F40329-22F6-4F30-A366-62575BEEFA26'*/