----select * from orden where nroOficio = '38DPCGADYTGHNGAIGRPAESSALUD2021'


----select distinct   
----o.codigoOrden,mc.codificacion,mc.codigolineal,   
----EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),

----ex.nombre nombreExamen, o.fechaRegistro fechahoraRegistroOrden, 
----convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
----DateName(Month,o.fechaRegistro) fechaMesRegistroOrden,
----convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,     
----convert(varchar(10),om.fechaColeccion,103) fechaColeccion,
----convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,  
----convert(varchar(5),o.horaRecepcionINS,108)  horaRecepcionOrden,                            
----convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                        
----convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,     
----convert(varchar(10),oe.fechavalidado,103) fechahoravalidado,
----DateName(Month,oe.fechavalidado) fechaMesValidado,
----convert(varchar(5),oe.fechavalidado,108) as HoraValidado,     
----(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                        
----inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
---- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
---- Then                    
---- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                        
----inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
---- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
---- else                    
---- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                        
----inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
---- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
---- end) as CriteriosRechazo  ,  
----case when oe.estatusE = 11 then 
----Replace(RTrim(LTrim(ora.convResultado)),'-','') 
----else '' end as convResultado,
---- (Case   When (Select Count(1)                     
----      from OrdenMuestraResultadoRechazo d                     
----      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
----      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
----When  (Select Count(1)                     
----      from OrdenMuestraResultadoRechazo d                     
----      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
----      oe.estatusE = 11 Then 'Resultado Verificado'                    
---- When (Select Count(1)                     
----    from OrdenMuestraResultadoRechazo d                     
----    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
----     and                    
----     (Select Count(1)                     
----    from OrdenMuestraRecepcionRechazo d                     
----    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
----    Then 'Rechazo Laboratorio/Rechazo Rom'                    
----  When (Select Count(1)                     
----    from OrdenMuestraResultadoRechazo d                     
----    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
----    Then 'Rechazo Laboratorio'                    
----  When (Select Count(1)                     
----    from OrdenMuestraRecepcionRechazo d                     
----    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
----  Then 'Rechazo Rom'                
----  When omr.conformeP is null Then 'Ingresado por Rom'
----  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
----  When oe.estatusE=9 Then 'Rechazado por Verificador'  
----  Else 'Resultado Pendiente'                   
----End) as EstatusResultado
--select mc.codificacion,o.codigoOrden
--from Orden o (nolock)          
--inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
--inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                             
--inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1 and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)
--inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
--inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
--inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
--inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
--and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
--inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
--and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
--where o.nroOficio = '38DPCGADYTGHNGAIGRPAESSALUD2021'
--and oe.estatusE = 7
--and o.codigoOrden not in ('09251ABG439','09251ABG440')



--Drop table #tmpResultado
--Create table  #tmpResultado (idOrdenExamen uniqueidentifier,idOrdenREsultadoAnalito uniqueidentifier,Resultado varchar(max), convResultado varchar(200))



--select * from #tmpResultado
declare @idOrdenExamen uniqueidentifier, @IdOrdenResultadoAnalito uniqueidentifier ,@convResultado varchar(200)
declare cCursor CURSOR
FOR

    select LOWER(oe.idORdenExamen), LOWER(ora.idOrdenResultadoAnalito)
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
	inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                             
	inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1 and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
	inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
	and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
	where o.nroOficio = '38DPCGADYTGHNGAIGRPAESSALUD2021'
	and oe.estatusE = 7
	and o.codigoOrden not in ('09251ABG439','09251ABG440')

OPEN cCursor;
FETCH NEXT FROM cCursor INTO @idOrdenExamen , @IdOrdenResultadoAnalito 
WHILE @@FETCH_STATUS = 0
    BEGIN
	declare @Rees varchar(max) 
	set @Rees = '[{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"6CDFC111-0882-46E2-85E3-16F9A167688D","Value":"2649","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"2638","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"2643","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"2645","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"2647","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"on","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"on","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"on","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"on","IdOrdenExamen":"' + convert(varchar(60),@idOrdenExamen) + '","IdOrdenResultadoAnalito":"' + convert(varchar(60),@IdOrdenResultadoAnalito) +'","Tipo":"checkbox"}]'

        Update OrdenExamen   
		Set estatusE      = 10,  
			ingresado     = 1,  
			fechaIngreso     = GETDATE() ,
			idUsuarioIngreso = 2821,  
			idExamenMetodo   = 606
		Where idOrdenExamen=@idOrdenExamen              
		--      
		Update OrdenResultadoAnalito               
			Set resultado = @Rees,  
				observacion = null,  
				idUsuarioEdicion = 2821,  
				fechaEdicion = GETDATE(),
				convResultado = 'Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  NEGATIVO -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO'            
		Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito
		--
		--print @Rees
        FETCH NEXT FROM cCursor INTO @idOrdenExamen , @IdOrdenResultadoAnalito 
    END;
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;

--select * from examen where nombre like '%sars%'
--select * from examenmetodo where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'
----select idAnalito,Lower(idAnalito) from ExamenAnalito where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'
--select 
--'[{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"6CDFC111-0882-46E2-85E3-16F9A167688D","Value":"2468","IdOrdenExamen":"' + convert(varchar(60),newid()) + '","IdOrdenResultadoAnalito":"' + newid() +'","Tipo":"combo"}{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2469","Value":"2471","IdOrdenExamen":"' + newid() + '","IdOrdenResultadoAnalito":"' + newid() +'","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"' + newid() + '","IdOrdenResultadoAnalito":"' + newid() +'","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2469","Value":"on","IdOrdenExamen":"' + newid() + '","IdOrdenResultadoAnalito":"' + newid() +'","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2470","Value":"on","IdOrdenExamen":"' + newid() + '","IdOrdenResultadoAnalito":"' + newid() +'","Tipo":"checkbox"}]'




--select top 100 * from OrdenResultadoAnalito with(nolock) where convResultado like '%SARS-CoV-2%NEGATIVO%'


-- Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  NEGATIVO -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 



-- Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 
--  Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 
--   Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 
--    Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 

-- Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 
-- Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 

--  Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  POSITIVO -  Fluoroforo -  CT -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 
-- select * from AnalitoOpcionResultado where idAnalito = '6CDFC111-0882-46E2-85E3-16F9A167688D'
-- Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 



--SELECT * FROM ExamenInacal
--SELECT * FROM EXAMEN WHERE IDEXAMEN = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
--SELECT * FROM EXAMEN WHERE IDEXAMEN = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
--SELECT * FROM ExamenMetodo WHERE IDEXAMEN = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
--SELECT * FROM ExamenMetodo WHERE idExamenMetodo = 556

--uPDATE ExamenInacal set idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'  where idMEtodo = 556
--idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'

--insert into ExamenInacal
--select '952FAB63-2A4D-4561-AE80-0A9491E8C4C2',
--'01/02/2020','22/06/2022',72,getdate(),null