select * from OrdenResultadoAnalito where Resultado is not null order by fechaRegistro desc

SELECT  codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)
		FROM 
		--DBO.fNLS_ResultadosJson('[{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"6CDFC111-0882-46E2-85E3-16F9A167688D","Value":"2649","IdOrdenExamen":"ceaa074b-1878-43a5-b7c2-347f287cf453","IdOrdenResultadoAnalito":"ec1d49fc-4cf2-47d7-99e3-2fe0ed1834f1","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"2638","IdOrdenExamen":"ceaa074b-1878-43a5-b7c2-347f287cf453","IdOrdenResultadoAnalito":"ec1d49fc-4cf2-47d7-99e3-2fe0ed1834f1","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"2643","IdOrdenExamen":"ceaa074b-1878-43a5-b7c2-347f287cf453","IdOrdenResultadoAnalito":"ec1d49fc-4cf2-47d7-99e3-2fe0ed1834f1","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"2647","IdOrdenExamen":"ceaa074b-1878-43a5-b7c2-347f287cf453","IdOrdenResultadoAnalito":"ec1d49fc-4cf2-47d7-99e3-2fe0ed1834f1","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"on","IdOrdenExamen":"ceaa074b-1878-43a5-b7c2-347f287cf453","IdOrdenResultadoAnalito":"ec1d49fc-4cf2-47d7-99e3-2fe0ed1834f1","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"on","IdOrdenExamen":"ceaa074b-1878-43a5-b7c2-347f287cf453","IdOrdenResultadoAnalito":"ec1d49fc-4cf2-47d7-99e3-2fe0ed1834f1","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"on","IdOrdenExamen":"ceaa074b-1878-43a5-b7c2-347f287cf453","IdOrdenResultadoAnalito":"ec1d49fc-4cf2-47d7-99e3-2fe0ed1834f1","Tipo":"checkbox","visible":0}]')
		where tipo = 'combo'
		and value != '2649'

SELECT *
		FROM 
		DBO.fNLS_ResultadosJson('[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"4920e2e5-cfbd-412f-a747-5d06b18ee20f","IdOrdenResultadoAnalito":"bc6c7992-2cb3-4371-8fb6-47ccc9102c7f","Tipo":"combo","visible":0}]')
		where tipo = 'combo'
		and value != '2649'

select * from OrdenResultadoAnalito where idOrdenResultadoAnalito = 'd56a610a-9fe2-45bc-8190-e4d91ad04d8a'
select * from AnalitoOpcionResultado where idAnalito = 'd9424796-e01b-4743-abb9-e671edf4409a'

   -  Copias ARN (cp/mL) : 99900 -  Copias ARN (log 10) : 5.00 - 

select distinct idAnalitoOpcionResultado from AnalitoOpcionResultado
declare @String varchar(200)
declare @Resultado varchar(max)
set @Resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"4920e2e5-cfbd-412f-a747-5d06b18ee20f","IdOrdenResultadoAnalito":"bc6c7992-2cb3-4371-8fb6-47ccc9102c7f","Tipo":"combo","visible":0}]'
SELECT *
FROM 
dbo.fNLS_ResultadosJson(@Resultado)
--
SELECT 
codigo = IdOrdenExamen,
--Id     = (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = r.id and estado = 1),
[Value]  = Case When tipo = 'inputtext' then Value 
			  When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  2570 and estado = 1) else '' end 
FROM 
dbo.fNLS_ResultadosJson(@Resultado) r
--where tipo != 'combo'
--
SELECT 
codigo = IdOrdenExamen,
Id     = (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = r.id and estado = 1),
[Value]  = Case When tipo = 'inputtext' then Value 
			  When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  2570 and estado = 1) else '' end 
FROM 
dbo.fNLS_ResultadosJson(@Resultado) r
where tipo != 'combo'

--

select * from AnalitoOpcionResultado where  convert(varchar(100),idAnalitoOpcionResultado) = '2468'
--
SELECT 
codigo = IdOrdenExamen,
Id     = (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = id),
Value  = Case When tipo = 'inputtext' then Value end
FROM 
dbo.fNLS_ResultadosJson(@Resultado)
where tipo != 'combo'
--en una fila 

declare @String varchar(200)
declare @Resultado varchar(max)
set @Resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"4920e2e5-cfbd-412f-a747-5d06b18ee20f","IdOrdenResultadoAnalito":"bc6c7992-2cb3-4371-8fb6-47ccc9102c7f","Tipo":"combo","visible":0}]'
set @String = (select resultado.Id + ': ' + resultado.value  + ' - ' AS 'data()'   
from (
SELECT 
codigo = IdOrdenExamen,	
Id     = (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = id),
Value  = (select glosa from AnalitoOpcionResultado where  convert(VARCHAR(100),idAnalitoOpcionResultado) =  CONVERT(VARCHAR(100),VALUE) and estado = 1)
FROM 
dbo.fNLS_ResultadosJson(@Resultado)) resultado FOR XML PATH(''))
where tipo != 'combo'

select LEFT(@String, LEN(@String) - 1) 


--En columnas
--SELECT [IdOrdenExamen],
--           [Id],
--           [Value]
--    FROM dbo.fNLS_ResultadosJson(@Resultado)
--	where tipo != 'combo'
	
	
create table #CD4  (codigo varchar(100), cd4 varchar(100),cd8 varchar(100),cd3 varchar(100),cd4_8 varchar(100),cd4_3 varchar(100),cd8_3 varchar(100))

insert into #CD4
SELECT *
FROM
(
    SELECT [IdOrdenExamen],
           [Id],
           [Value]
    FROM dbo.fNLS_ResultadosJson(@Resultado)
	where tipo != 'combo'
) AS SourceTable PIVOT(MAX(Value) FOR [Id] IN( [1616],
                                               [1617],
                                               [1618],
                                               [1619],
											   [1620],
											   [1621])) AS PivotTable
select * from #CD4
drop table #CD4