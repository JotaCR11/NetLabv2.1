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


SELECT * FROM ORDEN WHERE CODIGOORDEN= '05617AAU011'
SELECT * FROM ORDENEXAMEN WHERE IDORDEN = 'C7307B2F-7F63-40E5-ADD1-E5AA4F527C26'
SELECT * FROM ORDENmuestra WHERE IDORDEN = 'C7307B2F-7F63-40E5-ADD1-E5AA4F527C26'
select * from muestracodificacion where idMuestraCod = '190056B7-AB97-427B-9970-AE70BA93CA8B'
SELECT * FROM ORDENRESULTADOANALITO WHERE IDORDENEXAMEN = 'B474D7A1-203C-42DD-8563-EE8A2AEF46DB'
select * from DatosAdionalesGexExpert where codigoExamenNetLab = '05617AAYCC'
VASQUEZ	CRISOSTOMO	MARIA LUCIA
select * from usuario where apellidopaterno = 'VASQUEZ' AND APELLIDOMATERNO = 'CRISOSTOMO'
MARIA LUCIA VASQUEZ CRISOSTOMO
---------------------
--VIH
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier,@idOrdenResultadoAnalito uniqueidentifier
Declare cCursor CURSOR
FOR
    Select resultado,idOrdenExamen ,idOrdenResultadoAnalito
    from OrdenResultadoAnalito 
    where idOrdenExamen in (select idOrdenExamen from ordenexamen where estatuse= 10) 
	and convResultado is null 
	and Resultado is not null
	and observacion = 'GE'
	--and idOrdenResultadoAnalito = 'CD7934BF-A917-4970-A5E5-9F3C1EF276EF'
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito
WHILE @@FETCH_STATUS = 0
    BEGIN Try
	--
	--print @Resultado
	if @Resultado is not null
	Begin
	--print 1
		Declare @String varchar(200),@cResultado varchar(200)   
        Set @String =  (Select 
						Case When resultado.Id is null then resultado.value else resultado.Id + ': ' + resultado.value  + ' - ' end
						AS 'data()'
                        from (SELECT codigo = IdOrdenExamen,
                                     Id     = (select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(100),idAnalitoOpcionResultado) = id),           
                                     Value  = Case When tipo = 'inputtext'or tipo = 'inputnumber' then Value 
												   when tipo = 'combo' then (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = Value) else '' end          
                              FROM dbo.fNLS_ResultadosJson(@Resultado)  --Where tipo != 'combo'         
                       ) resultado FOR XML PATH(''))   
        --print @String
		
		Set @cResultado = Rtrim(Ltrim(Replace(Replace((Select Case When CHARINDEX(':', @String, 1) = 0 then @String else LEFT(@String, LEN(@String) - 1) end),'&#x20;',''),'&lt;','<')))
        --Set @cResultado = LEFT(@String, LEN(@String) - 1)  
        print @cResultado
        Update OrdenResultadoAnalito set convResultado = @cResultado where idOrdenExamen = @idOrdenExamen and idOrdenResultadoAnalito = @idOrdenResultadoAnalito
	End
	--
	FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
END TRY  
BEGIN CATCH  
		print @idOrdenExamen
		SELECT  
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_SEVERITY() AS ErrorSeverity  
        ,ERROR_STATE() AS ErrorState  
        ,ERROR_PROCEDURE() AS ErrorProcedure  
        ,ERROR_LINE() AS ErrorLine  
        ,ERROR_MESSAGE() AS ErrorMessage;  
		FETCH NEXT FROM cCursor INTO  @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;


select * from usuario where login = 'ctadeu'
Update Usuario set contrasenia =PWDENCRYPT('123') where idUsuario = 3762



select * from analito where descripcion like '%AMINOGLUCÓSIDOS/ PÉPTIDOS CÍCLICOS Y PRESENCIA DE GENES ASOCIADOS..%'
select * from AnalitoOpcionResultado where idAnalito = 'DF7A8CE8-E00D-4967-81C1-33BC787F1A970'

select * from dato
select * from opciondato order by idOpcionDAto desc
select * from datocategoriadato
select * from listaDato
select * from categoriaDAto







select  --ex.idExamenAgrupado,                        
    o.codigoOrden,
   Year(convert(varchar(10),oe.fechavalidado,103)),        
   Month(convert(varchar(10),oe.fechavalidado,103)),
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),                        
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= 7 Then 1 else 0 end,
   UbigeoEstablecimientoOrigen.Establecimiento,
   UbigeoEstablecimientoEnvio.Establecimiento,
   mc.codificacion codigoMuestra,
   convert(varchar(10),oe.fechaAgregaExamen,103),
   convert(varchar(10),omr.fechaRecepcion,103),
   convert(varchar(10),oe.fechavalidado,103)
 from Orden(nolock) o 
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                        
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                        
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden   
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                            
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                              
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3      
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento  
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                          
 where oe.estatusE = 11
 and oe.fechavalidado  between '24/01/2022' AND dateadd(dd,1,'24/01/2022')                     
 and ex.idExamenAgrupado = 6                    
 and oe.estado > 0            
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                    
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 983,24020))                        
 
 
 
 
 union all                        
 select  o.codigoOrden,
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,        
   Month(convert(varchar(10),oe.fechavalidado,103)),
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,  
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= 7 Then 1 else 0 end Oportuno,
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',
   mc.codificacion codigoMuestra,
   convert(varchar(10),oe.fechaAgregaExamen,103),
   convert(varchar(10),omr.fechaRecepcion,103),
   convert(varchar(10),oe.fechavalidado,103)
 from Orden(nolock) o 
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                        
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                        
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden   
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                            
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                              
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3 
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento  
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                           
 where oe.estatusE = 11 
 and oe.fechavalidado between '24/01/2022' AND dateadd(dd,1,'24/01/2022')                      
 and ex.idExamenAgrupado = 6                
 and oe.estado > 0            
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (983,24020))                    
 and oe.idusuarioAgregaExamen in (Select idUsuario from UsuarioEstablecimiento  (nolock) where idEstablecimiento in (991,983,24020)) 
                    
 union all
 select  o.codigoOrden,
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,        
   Month(convert(varchar(10),oe.fechavalidado,103)),
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= 7 Then 1 else 0 end Oportuno,
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',
   mc.codificacion codigoMuestra,
   convert(varchar(10),oe.fechaAgregaExamen,103),
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion              
 from  Orden (nolock) o 
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                        
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                        
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden   
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                            
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                              
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                    
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento  
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                           
 where  o.codigoOrden = '00354AAD531'
 and oe.estatusE = 11 
 and oe.fechavalidado between '24/10/2022' AND dateadd(dd,1,'24/10/2022')                       
 and ex.idExamenAgrupado = 6                        
 and oe.estado > 0            
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                    
 and oe.idusuarioAgregaExamen is null                        
 and oe.fechaAgregaExamen is null                        