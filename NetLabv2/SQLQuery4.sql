 /*
 select * from OrdenResultadoAnalito where idOrdenResultadoAnalito ='ECD0BB54-FC86-46C0-A208-3F032254FC69'
 select * from ordenexamen where idOrdenExamen = '2102E661-2A30-4B5C-91F8-14471F47D313'
 select * from orden where idOrden = 'D8637F72-1025-418E-9941-8414C2DF627A'
 select * from analitoOpcionResultado where idAnalitoOpcionResultado = 460


 [{"AnalitoId":"f2be66bc-479e-48d9-8110-e9ab1a6f9a05","Id":"F2BE66BC-479E-48D9-8110-E9AB1A6F9A05","Value":"0","IdOrdenExamen":"2102E661-2A30-4B5C-91F8-14471F47D313","IdOrdenResultadoAnalito":"-newidordenresultadoanalito-","Tipo":"combo"}]
 [{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"C8EF896A-191E-46CD-A8EB-F75D928CD279","Value":"2318","IdOrdenExamen":"42addcab-8c0f-497e-91ce-0a5e5cf4ec1b","IdOrdenResultadoAnalito":"d24314a3-af7f-46f8-8810-782bc0716c92","Tipo":"combo","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2466","Value":null,"IdOrdenExamen":"42addcab-8c0f-497e-91ce-0a5e5cf4ec1b","IdOrdenResultadoAnalito":"d24314a3-af7f-46f8-8810-782bc0716c92","Tipo":"inputtext","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2467","Value":null,"IdOrdenExamen":"42addcab-8c0f-497e-91ce-0a5e5cf4ec1b","IdOrdenResultadoAnalito":"d24314a3-af7f-46f8-8810-782bc0716c92","Tipo":"inputtext","Visible":"1"}]

select * 
FROM 
	dbo.fNLS_ResultadosJson('[{"AnalitoId":"045254d5-dafb-400f-ad18-79c4cc9e418e","Id":"045254D5-DAFB-400F-AD18-79C4CC9E418E","Value":"2379","IdOrdenExamen":"f59248e4-9908-4155-962f-8a7ee12915b4","IdOrdenResultadoAnalito":"ecd0bb54-fc86-46c0-a208-3f032254fc69","Tipo":"combo","Visible":"1"}]')

select * 
FROM 
	dbo.fNLS_ResultadosJson('[{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"C8EF896A-191E-46CD-A8EB-F75D928CD279","Value":"2318","IdOrdenExamen":"42addcab-8c0f-497e-91ce-0a5e5cf4ec1b","IdOrdenResultadoAnalito":"d24314a3-af7f-46f8-8810-782bc0716c92","Tipo":"combo","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2466","Value":null,"IdOrdenExamen":"42addcab-8c0f-497e-91ce-0a5e5cf4ec1b","IdOrdenResultadoAnalito":"d24314a3-af7f-46f8-8810-782bc0716c92","Tipo":"inputtext","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2467","Value":null,"IdOrdenExamen":"42addcab-8c0f-497e-91ce-0a5e5cf4ec1b","IdOrdenResultadoAnalito":"d24314a3-af7f-46f8-8810-782bc0716c92","Tipo":"inputtext","Visible":"1"}]')
	
	('B3F8D69C-FD4D-41D1-A27D-3900E35F18FA')
[{"AnalitoId":"966c2169-51fe-4872-a77e-7518d352b0d3","Id":"966C2169-51FE-4872-A77E-7518D352B0D3","Value":"4060","IdOrdenExamen":6A3E15C0-C696-4AA5-8DB2-752D0703085F,"IdOrdenResultadoAnalito":72156F07-C3E2-4CB0-9D79-EF41D634F90E,"Tipo":"combo"}]
	  select Replace('-  Copias ARN (cp/mL): &lt; 40 -  Copias ARN (log 10): 1.60 ','&lt;','<')
	  select Resultado,idOrdenResultadoAnalito from OrdenResultadoAnalito where resultado is not null and convResultado is null and idOrdenResultadoAnalito = '72156F07-C3E2-4CB0-9D79-EF41D634F90E'
*/
DECLARE @Resultado varchar(max),@idOrdenResutladoAnalito uniqueidentifier,  @I int
SET @I = 0
declare cCursor CURSOR
FOR
    select  *--Resultado,idOrdenResultadoAnalito 
	from OrdenResultadoAnalito where resultado is not null and convResultado is null 
	and idOrdenResultadoAnalito in ('751A4810-583D-48E2-B6AB-E9F19979C11F','19617ACF-1138-4855-BDC4-B257D2353F96','72156F07-C3E2-4CB0-9D79-EF41D634F90E')
--	AND idOrdenResultadoAnalito not in ('8FD4F169-1093-4155-AC98-6E1AE1327ECE','0E0C1F18-E8C6-4E6D-B917-2AB313A4E241','19617ACF-1138-4855-BDC4-B257D2353F96',
--'39CE5E41-4023-400F-BFFD-735B3891416E','B1C944A2-E022-46DA-98CF-F4AC106E1E7F','822BAAED-0F19-4790-87EE-7F7724D206DF','970F0644-1D68-4233-9E10-C8700283A2DD',
--'EAE1B7B8-BF9F-491A-AD99-214759E8ECAE','751A4810-583D-48E2-B6AB-E9F19979C11F','A2D78A39-95A9-4A26-849E-1CE7CA5776BE')
	--and idOrdenResultadoAnalito not in ('19617ACF-1138-4855-BDC4-B257D2353F96','751A4810-583D-48E2-B6AB-E9F19979C11F','72156F07-C3E2-4CB0-9D79-EF41D634F90E')
	
	-- and idOrdenResultadoAnalito in('B3F8D69C-FD4D-41D1-A27D-3900E35F18FA','D24314A3-AF7F-46F8-8810-782BC0716C92')
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenResutladoAnalito
WHILE @@FETCH_STATUS = 0
    BEGIN Try
	--
	 SET @I = @I +1
    declare @String varchar(200)
	--declare @Resultado varchar(max)
	--set @Resultado = '[{"AnalitoId":"045254d5-dafb-400f-ad18-79c4cc9e418e","Id":"045254D5-DAFB-400F-AD18-79C4CC9E418E","Value":"2379","IdOrdenExamen":"35d291c2-be7d-4b53-aec8-b44f46201a13","IdOrdenResultadoAnalito":"5d5598cd-7d50-4d92-91c1-0b9f9b97bb70","Tipo":"combo","Visible":"1"}]'

	set @String = stuff((select Case When resultado.Id = '0' then ' ' else resultado.Id + ': ' end +  convert(varchar(100),resultado.value)  + ' - ' AS 'data()'   
	from (
			SELECT 
			codigo = IdOrdenExamen,	
			Id     = isnull((select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(40),idAnalitoOpcionResultado) = id),'0'),
			Value  = Case When tipo = 'inputtext' then isNull(Value ,'')
						  When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end 
			FROM dbo.fNLS_ResultadosJson(@Resultado)
		  ) resultado where value != '0'
	FOR XML PATH('')), 1, 1, '')
	--SELECT 
	--		codigo = IdOrdenExamen,	
	--		Id     = isnull((select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(40),idAnalitoOpcionResultado) = id),null),
	--		Value  = Case When tipo = 'inputtext' then isNull(Value ,'')
	--					  When tipo = 'combo' then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end 
	--		FROM dbo.fNLS_ResultadosJson(@Resultado)
	--select @String
	
	if Len(@String) > 0
	Begin
	 PRINT @I
	PRINT LEFT(Replace(@String,'&lt;','<'), LEN(@String) - 1)
		--Update OrdenREsultadoAnalito set convResultado = LEFT(Replace(@String,'&lt;','<'), LEN(@String) - 1) where idOrdenResultadoanalito = @idOrdenResutladoAnalito
	 End
	 
	FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenResutladoAnalito
	--
	END TRY  
	BEGIN CATCH  
	FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenResutladoAnalito
			print @idOrdenResutladoAnalito
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;