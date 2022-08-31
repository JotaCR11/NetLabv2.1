--declare  @fecini datetime = convert(date,getdate()-49)
create table #t2         (codigo varchar(100), Id varchar(100),valor varchar(100))
create table #Sars       (codigo varchar(100), Res varchar(100),[CT] varchar(100), [Valor CT] varchar(100), Linaje varchar(100))
create table #PanelVirus (codigo varchar(100), Res varchar(100) ,[SARS-CoV-2] varchar(100),[Fluoroforo] varchar(100),[Valor CT] varchar(100), Linaje varchar(100))
create table #Orden		 (idOrden uniqueidentifier)
--
Insert into #Orden
select od.idOrden
from 
[INSSQL2_3C\S2K8R204].[NetLab_Consultas].[dbo].[PruebaMolecularCovid] o with (nolock)
inner join orden od on o.codigoOrden = od.codigoOrden 
where o.EESSDepOrigen = 'HUANUCO'
AND o.EESS_LAB_Destino = 'INSVIRES - INS VIRUS RESPIRATORIO'
and Convert(date,substring(o.FechaHoraColeccion,1,10)) >= '2021-09-01'
--
DECLARE @Resultado varchar(max),@idOrden uniqueidentifier;
declare cCursor CURSOR
FOR
    Select distinct  Resultado,o.idOrden
	from #Orden o (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden  
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	where oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and estatusE = 11
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	and oe.estado > 0

OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrden;
WHILE @@FETCH_STATUS = 0
    BEGIN try
	  --
	  --
      insert into #t2
		SELECT  codigo = Upper(@idOrden),
				Id = IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res'),
				Value = Case When tipo = 'inputtext' then Value 
							 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
		FROM dbo.fNLS_ResultadosJson(@resultado) where Tipo in ('combo','inputtext')
	  --
	  --
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrden  ;
   END TRY  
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
-- EXISTEN JSON CON DATOS DUPLICADOS!!!!!!!!!!!!

DECLARE @Resultado1 varchar(max),@idOrden1 uniqueidentifier;
declare cCursor1 CURSOR
FOR
    SELECT Resultado,o.idOrden
	from #Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden  
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	where  oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B' --and oe.idordenexamen = upper('bb23ace1-2477-4167-b9ef-06b15b34d654')
	and oe.estatusE = 11 --and oe.idOrden = 'BD21A1D4-CCBF-40EB-8C45-5040E601F5A1'
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	-- select * from examen where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
	and oe.estado > 0
	--and ltrim(convResultado) like 'POSITIVO%'
OPEN cCursor1;
FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrden1;
WHILE @@FETCH_STATUS = 0
    BEGIN try

      insert into #t2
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

--Agrego Linaje y Ct de OrdenExamen
Update #Sars set  [Valor CT] = IsNull(oe.valorct,[Valor CT])
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680    
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
where oe.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
and o.idOrden = codigo

Update #PanelVirus set [Valor CT] = IsNull(oe.valorct,[Valor CT])
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680    
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
where oe.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
and o.idOrden = codigo
--
select Count(1) from #PanelVirus
select Count(1) from #Sars
--
--Códigos de muestra, oficio, fecha de toma de muestra, resultado, valores de ct de las muestras que enviaron la región de Huanuco a Laboratorio covid
--
select distinct o.codigoOrden,mc.codificacion, o.nroOficio, om.fechaColeccion,ps.[SARS-CoV-2],
ps.[Valor CT]
from orden o (nolock)
inner join #PanelVirus ps on ps.codigo = o.idOrden 
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden         
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod         

order by 1


drop table #Sars
drop table #PanelVirus
drop table #t2
drop table #Orden