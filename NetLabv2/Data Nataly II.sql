use netlab_Nuevo
--select convert(date,getdate()-)
declare  @fecini datetime = convert(date,getdate()-14)
create table #t2         (codigo varchar(100), Id varchar(100),valor varchar(100))
create table #Sars       (codigo varchar(100), Res varchar(100),[CT] varchar(100), [Valor CT] varchar(100), Linaje varchar(100))
create table #PanelVirus (codigo varchar(100), Res varchar(100) ,[SARS-CoV-2] varchar(100),[Fluoroforo] varchar(100),[Valor CT] varchar(100), Linaje varchar(100))

DECLARE @Resultado varchar(max),@idOrden uniqueidentifier;
declare cCursor CURSOR
FOR
    Select distinct  Resultado,o.idOrden
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden  
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and estatusE = 11
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and oe.idorden = '676CE37A-44EB-4B59-8DFB-14D47D838739'  select * from examen where nombre like '%secuenci%'
	and om.fechaColeccion >= @fecini
	--AND o.idOrden = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
	--AND o.idEstablecimiento = 23648
	and o.estado > 0 and oe.estado > 0
	and convResultado like '%SARS-CoV-2 -  POSITIVO%'
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrden;
WHILE @@FETCH_STATUS = 0
    Begin 
	Try
	  --
      insert into #t2
		SELECT  codigo = Upper(@idOrden),
				Id = IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res'),
				Value = Case When tipo = 'inputtext' then Value 
							 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
		FROM dbo.fNLS_ResultadosJson(@resultado) where Tipo in ('combo','inputtext')
	  --
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrden  ;
    End Try  
	BEGIN CATCH  
		print @idOrden
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrden  ;
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
-- delete #PanelVirus

Insert Into #PanelVirus (codigo,Res,[SARS-CoV-2],[Fluoroforo],[Valor CT])
SELECT *
FROM
(SELECT [Codigo], [Id],  [valor] FROM [dbo].[#t2] ) 
AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Res],[SARS-CoV-2],[Fluoroforo],[Valor CT])) AS PivotTable;

-- select * from #PanelVirus where codigo=  '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
truncate table #t2
DECLARE @Resultado1 varchar(max),@idOrden1 uniqueidentifier;
declare cCursor1 CURSOR
FOR
    SELECT Resultado,o.idOrden
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680              
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B' --and oe.idordenexamen = upper('bb23ace1-2477-4167-b9ef-06b15b34d654')
	and oe.estatusE = 11 --and oe.idOrden = 'BD21A1D4-CCBF-40EB-8C45-5040E601F5A1'
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	-- select * from examen where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
	and om.fechaColeccion >= @fecini 
	--AND o.idEstablecimiento = 23648	
	and o.estado > 0 and oe.estado > 0
	and ltrim(convResultado) like 'POSITIVO%'
OPEN cCursor1;
FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrden1;
WHILE @@FETCH_STATUS = 0
    BEGIN 
	Try
      Insert into #t2
		SELECT codigo = Upper(@idOrden1),
			   Id = IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res'),
			   Value = Case When tipo = 'inputtext' then Value 
						 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
		FROM dbo.fNLS_ResultadosJson(@Resultado1)

		FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrden1;
   END TRY  
		BEGIN CATCH  
			  print @idOrden1
		FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrden1;
		END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor1;
DEALLOCATE cCursor1;
--
insert into #Sars (codigo,Res,[CT], [Valor CT])
SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor]
    FROM [dbo].[#t2] where valor is not null --and Codigo = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Res], [CT], [Valor CT])) AS PivotTable;


print 'Tabla cargada'
--DA4D7622-D1D5-4B5E-8194-A080E9FD5BC1
--0E6FC730-B8BC-45C7-8446-4C3CD21A2D77
--849EF0F6-F0E0-47EF-A5F9-0EA7D0FF6993
--3AE1C271-8DD9-4BF1-B3B6-A05CE1A43134
--Agrego Linaje y Ct de OrdenExamen
Update #Sars set  linaje = convResultado, [Valor CT] = IsNull(oe.valorct,[Valor CT])
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680    
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
where oe.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
and o.idOrden = codigo

Update #PanelVirus set  linaje = convResultado, [Valor CT] = IsNull(oe.valorct,[Valor CT])
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680    
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
where oe.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
and o.idOrden = codigo


select Count(1) from #PanelVirus
select Count(1) from #Sars

  
select distinct o.codigoOrden,mc.codificacion,p.nroDocumento,ldtd.glosa,
p.codificacion,
ldtd2.glosa SexoPaciente, 
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,  
FechaInicioSintomas = (Select top 1 p.dato from (Select  case  when  odc.idDato = 681 and (odc.valorDatoClinico is not null or Len(odc.valorDatoClinico) > 1) then odc.valorDatoClinico  
									when  odc.idDato = 527 and (odc.valorDatoClinico is not null or Len(odc.valorDatoClinico) > 1) then odc.valorDatoClinico  
									when  odc.idDato = 630 and (odc.valorDatoClinico is not null or Len(odc.valorDatoClinico) > 1) then odc.valorDatoClinico else ''  end  as dato
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato in (681,527,630)) p where p.dato is not null),
FechaTomaMuestra = Convert(varchar(10),om.fechaColeccion,103),
Origen = UbigeoEstablecimientoOrigen.Departamento,
Obesidad = (Select distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 523),
Enf_Cardiovascular = (Select distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 579),
Diabetes = (Select distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 580),
Enf_Renal = (Select  distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 521),
Enf_Pulmonar = (Select  distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 615),
Enf_Hepatica = (Select  distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 581),
Embarazo = (Select distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 514),
Asma = (Select distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 518),
Cancer = (Select distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 663),
Inmunodeficiencia = (Select distinct odc.valorDatoClinico
					   from OrdenDatoClinico odc (nolock) 
					   where odc.idOrden = o.idOrden and odc.idEnfermedad = 1005680 and odc.idDato = 524),
Linaje = (Case When o.LinajeSars is null then o.LinajePanel else o.LinajeSars end),
ValorCT = (Case When o.ValorCtSars is null then o.ValorCTPanel
				When o.ValorCTPanel is null then o.ValorCtSars
				Else o.valorctExamen end),
Variante = (Select top 1 variante from ResultadoGenomaTrama where codigoMuestra = mc.codificacion) 
from
	(select distinct o.idPaciente, o.idEstablecimiento,o.idOrden, o.codigoOrden, oe.valorct as valorctExamen, 
					 oe.idordenExamen,s.linaje as LinajeSars, s.[Valor CT] as ValorCtSars,
				     ps.linaje as LinajePanel,ps.[Valor CT] as ValorCTPanel
	from Orden o (nolock)        
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
	left join #Sars s on s.codigo = o.idOrden-- and s.Res = 'POSITIVO'
	left join #PanelVirus ps on ps.codigo = o.idOrden --and ps.[SARS-CoV-2] = 'POSITIVO'
	where (s.linaje is not null or ps.linaje is not null)) o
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
inner join OrdenExamenOrdenMuestra oeom (nolock) on o.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra    
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod         
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and o.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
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
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7      
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4  
order by 1


drop table #Sars
drop table #PanelVirus
drop table #t2
/*

select * from #PanelVirus
select * from #Sars



inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 

select * from  #PanelVirus  where [Linaje] is not null
select * from  #Sars  where [Linaje] is not null
select * from ordenexamen 
where idExamen =  'B0CDFEB3-C764-4E2B-ABED-02E103098376'
select * from 
(select distinct o.idOrden
--, o.codigoOrden,--oe.*,p.[SARS-CoV-2], P.[Valor CT]
from orden o
inner join ordenexamen oe on o.idorden = oe.idorden
inner join #PanelVirus p on oe.idordenexamen = p.codigo
where p.[SARS-CoV-2] = 'POSITIVO') x
where exists (select '1' from ordenexamen where idorden = x.idOrden and idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376')


order by 1
oe.idExamen =  'B0CDFEB3-C764-4E2B-ABED-02E103098376'

select * from orden where idOrden = '0159E0C2-B96A-4C51-B734-ECAB9AB14E96'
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
select * from analito where idAnalito = '14F40329-22F6-4F30-A366-62575BEEFA26'


select * from establecimiento where nombre like '%TACNA%'
select * from #PanelVirus
	where [SARS-CoV-2] = 'Positivo' and codigo = 'D5599B4F-D622-4F41-B8D8-DFF366AC0B1D'
select * from orden where idOrden = 'D5599B4F-D622-4F41-B8D8-DFF366AC0B1D'
Update #PanelVirus set Linaje = 
 Select count(1) from #PanelVirus
DECLARE  @idOrden uniqueidentifier;
declare cCursor CURSOR
FOR
    Select distinct  codigo--,Res,[SARS-CoV-2],[Valor CT]
	from #PanelVirus
	where [SARS-CoV-2] = 'Positivo'
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @idOrden;
WHILE @@FETCH_STATUS = 0
    BEGIN try
     declare @linaje varchar(100)
	  --
	  select @linaje = ora.convResultado 
	  from Orden o (nolock)          
		inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680    
		inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
		and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	  where oe.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
	  and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	  and o.idOrden = @idOrden
	  --
	  

		FETCH NEXT FROM cCursor INTO @idOrden  ;
   END TRY  
		BEGIN CATCH  
			  print @idOrden
		END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--




select distinct o.codigoOrden, mc.codificacion,
p.codificacion,
ldtd2.glosa SexoPaciente, 
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad, 
FechaTomaMuestra = Convert(varchar(10),om.fechaColeccion,103),
Origen = UbigeoEstablecimientoOrigen.Departamento,
Linaje = IsNull(o.LinajeSars,o.LinajePanel),
ValorCT =  isNull(o.ValorCtSars,o.ValorCTPanel),
Variante = (Select variante from ResultadoGenomaTrama where codigoMuestra = mc.codificacion)
from
(select distinct o.idPaciente, o.idEstablecimiento,o.idOrden, o.codigoOrden,
					 oe.idordenExamen,s.linaje as LinajeSars, s.[Valor CT] as ValorCtSars,
				     ps.linaje as LinajePanel,ps.[Valor CT] as ValorCTPanel
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
left join #Sars s on s.codigo = o.idOrden and oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
left join #PanelVirus ps on ps.codigo = o.idOrden and oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'
where (s.linaje is not null or ps.linaje is not null)) o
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
inner join OrdenExamenOrdenMuestra oeom (nolock) on o.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra    
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod         
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and o.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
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
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7      
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4  
order by 1


--select ValorCT = (Case  When o.ValorCtSars is null then o.ValorCTPanel
--				  Case	When o.ValorCTPanel is null then o.ValorCtSars
--				  Case  When o.valorctExamen end end end) 
--from #Sars s
--inner join orden o on s.codigo = o.idOrden
--inner join ordenexamen oe on o.codigo = oe.idOrden
--left join #PanelVirus ps on ps.codigo = o.idOrden 
--where o.codigoOrden= '10952AAE306'

*/

select * from #Sars
select * from #PanelVirus

declare  @fecini datetime = convert(date,getdate()-14)
select distinct 
o.idPaciente, o.idEstablecimiento,o.idOrden, o.codigoOrden, oe.valorct as valorctExamen, 
oe.idordenExamen,  
--s.[Valor CT] as ValorCtSars,
--ps.[Valor CT] as ValorCTPanel,
Res = (Select Res from #Sars where codigo = oe.idOrdenExamen),
valCT = (Select ValorCT from #Sars where codigo = oe.idOrdenExamen),
PanelvalCT = (Select ValorCT from #PanelVirus where codigo = oe.idOrdenExamen),
ResPanel = (Select Res from #PanelVirus where codigo = oe.idOrdenExamen)
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
--left join #Sars s on s.codigo = o.idOrden-- and s.Res = 'POSITIVO'
--left join #PanelVirus ps on ps.codigo = o.idOrden --and ps.[SARS-CoV-2] = 'POSITIVO'
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
where  omr.idLaboratorioDestino in(24023, 995)
	and om.fechaColeccion >= @fecini
	and oe.estatusE = 11

select distinct o.idOrden, (Case  When o.ValorCtSars is null then o.ValorCTPanel else
		Case  When o.ValorCTPanel is null then o.ValorCtSars else o.valorctExamen end end) ,
		isNull(o.ValorCtSars,IsNull(o.ValorCTPanel,o.valorctExamen))
from 
(select distinct o.idPaciente, o.idEstablecimiento,o.idOrden, o.codigoOrden, oe.valorct as valorctExamen, 
					 oe.idordenExamen,s.linaje as LinajeSars, s.[Valor CT] as ValorCtSars,
				     ps.linaje as LinajePanel,ps.[Valor CT] as ValorCTPanel
	from Orden o (nolock)        
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
	left join #Sars s on s.codigo = o.idOrden and oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
	left join #PanelVirus ps on ps.codigo = o.idOrden and oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'
	where (s.linaje is not null or ps.linaje is not null) 
	and o.codigoOrden= '10952AAE306') o


	select distinct o.idPaciente, o.idEstablecimiento,o.idOrden, o.codigoOrden, oe.valorct as valorctExamen, 
					 oe.idordenExamen,s.linaje as LinajeSars, s.[Valor CT] as ValorCtSars,
				     ps.linaje as LinajePanel,ps.[Valor CT] as ValorCTPanel
	from Orden o (nolock)        
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
	left join #Sars s on s.codigo = o.idOrden and oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
	left join #PanelVirus ps on ps.codigo = o.idOrden and oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'
	where (s.linaje is not null or ps.linaje is not null)
	and o.idOrden = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'

select * from #Sars where codigo = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
select * from #PanelVirus where codigo = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
select * from #t2 where codigo = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
select * from ordenexamen where idOrdenexamen in ('0B649058-521A-4F2C-8195-8A363A242A54','B20960D2-9E11-4A23-B586-C1C44E34F6CF')
select * from examen where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'


--Insert Into #PanelVirus (codigo,Res,[SARS-CoV-2],[Fluoroforo],[Valor CT])


select * from #Sars where codigo = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
select * from #PanelVirus where codigo = '5ED23C78-1B20-4521-86B3-5A26D5FF6E63'
SELECT * FROM
(SELECT [Codigo], [Id],  [valor] FROM [dbo].[#t2] where codigo=  '5ED23C78-1B20-4521-86B3-5A26D5FF6E63') 
AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Res],[SARS-CoV-2],[Fluoroforo],[Valor CT])) AS PivotTable;


select * from ResultadoGenomaTrama



