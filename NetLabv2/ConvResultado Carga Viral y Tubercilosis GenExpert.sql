

 SELECT distinct ora.Resultado,ora.idOrdenResultadoAnalito,convResultado, ora.observacion
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden 
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen =  '5A4A5684-6FF5-48BC-AD05-79C12B66490D'  and estatusE = 11)
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	and ora.convResultado is null

	select * from examen where nombre like '%carga%'

DECLARE @Resultado varchar(max),@idOrdenResultadoAnalito uniqueidentifier
declare cCursor CURSOR
FOR
    SELECT distinct ora.Resultado,ora.idOrdenResultadoAnalito--,convResultado
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden 
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'  and estatusE = 11)
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	and ora.convResultado is null
	--and ora.idOrdenResultadoAnalito = '93ED4166-1047-4EB5-9489-FFCACC0D3454'
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenResultadoAnalito
WHILE @@FETCH_STATUS = 0
    BEGIN 	--
	declare @String varchar(200)
	declare @i int = 0
	SELECT @i = count(1) FROM dbo.fNLS_ResultadosJson(@Resultado)
	if  @i = 1
	Begin
		set @String = (select resultado1.value  + ' - ' AS 'data()'   
						from (SELECT 
								codigo = Upper(IdOrdenExamen),
								Id     = IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = id),null),
								Value  = Case When tipo = 'inputtext' then Value 
											  When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
							  FROM dbo.fNLS_ResultadosJson(@Resultado)
							  )				
						resultado1 FOR XML PATH(''))
		--select @String
	End
	Else
	Begin

		set @String = (select (case when resultado1.Id is not null Then '' else resultado1.Id + ': ' end ) + resultado1.value  + ' - ' AS 'data()'   
						from (SELECT 
								codigo = Upper(IdOrdenExamen),
								Id     = IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = id),null),
								Value  = Case When tipo = 'inputtext' then Value 
											  When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
							  FROM dbo.fNLS_ResultadosJson(@Resultado)
							  )				
						resultado1 FOR XML PATH(''))
		--select @String
	End
	if LEN(@String) > 0
	begin
		Update OrdenResultadoAnalito set convResultado =  LEFT(@String, LEN(@String) - 1)  where idOrdenResultadoAnalito = @idOrdenResultadoAnalito
		--select LEFT(@String, LEN(@String) - 1) 
	end
	else
	begin
	print @idOrdenResultadoAnalito
	end
	--
	 FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenResultadoAnalito;
    END;
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
