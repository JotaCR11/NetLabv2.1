pNLU_OrdenMuestraRecepcionResultadoMasivo

select * from MuestraCodificacion where codificacion = 10262AAAAJ 
Update MuestraCodificacion set codigoLineal = 000000013241 where idMuestraCod = 462B0F19-31BC-4772-9667-8BEC692EAFDC
Update OrdenExamen set codigoExamen = 000000013240 where idOrden= F39AF3DE-423B-47B0-AA8A-F5839BACE042
select * from ordenmuestra where idMuestraCod = 462B0F19-31BC-4772-9667-8BEC692EAFDC
declare @i varchar(250)
exec pNLU_OrdenMuestraRecepcionyValidacionMasivo 72,12725,995,@i
select @i
alter table OrdenExamenMASED add estado int
select DATEDIFF(day,01/06/2020, getdate())
	
/*--
06/07/2020
--*/000000011954
select * from MuestraCodificacion where codigoLineal = 11954
SELECT CASE WHEN ISNUMERIC(1dw1954 + .e0) = 1 THEN 1 ELSE 0 END AS isInteger 
declare @idUsuario int,        
@codificacion varchar(15),        
@idEstablecimiento int,        
--@UsuarioRom varchar(300),     
@metodoKit char(1)
set @idUsuario = 72
set @codificacion = 000000011958
set @idEstablecimiento= 995
set @metodoKit= 3
select omr.idOrdenMuestraRecepcion, mc.codificacion , oe.idexamen, o.idPaciente , mc.codigoLineal       
from Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and o.estado = 1                   
inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario          
inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen            
inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                 
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1            
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra                 
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                 
inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden                
and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen                
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden                
and omr.idOrdenMaterial = oma.idOrdenMaterial AND omr.estado = 1 and omr.estatusP=4  and conformeR = 1  and omr.idLaboratorioDestino = @idEstablecimiento
where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)
--mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN @codificacion END)
--Case ISNUMERIC(@codificacion) > 0 Then mc.codigoLineal = Convert(int,@codificacion) else mc.codificacion = @codificacion end

--
select @HistPacienteExamen = Existe un examen anterior de -  + ex.nombre +  con el estado de  +   
(Case     
When (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 10  then Pendiente Verificación de Resultados                        
When  (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 11 Then Resultado Verificado                        
 When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
     and                        
     (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio/Rechazo Rom                        
  When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio                        
  When (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
  Then Rechazo Rom                    
  When omr.conformeP is null Then Ingresado por Rom                  
  Else Resultado Pendiente                       
End)     
from Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
inner join Examen ex(nolock) on  oe.idexamen = ex.idExamen    
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrden = o.idOrden              
inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario          
inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen            
inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                 
left join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3                 
where ex.idexamen = @idExamen and o.idPaciente = @idPaciente    
and o.fecharegistro = (Select Max(fechaRegistro) from Orden where idpaciente = @idPaciente and estado = 1)    
--
declare @i varchar(250)
exec pNLU_OrdenMuestraRecepcionyValidacionMasivo 72,11954,995,,@i
select @i
--
Alter Procedure pNLU_OrdenMuestraRecepcionyValidacionMasivo        
/*******************************************************************************                
Descripcion: Registra la recepción y validación de la muestra en Labortorio de manera masiva        
Creado por: Marcos Mejia      
Fecha Creacion: 18/05/2020        
*******************************************************************************/                
@idUsuario int,        
@codificacion varchar(15),        
@idEstablecimiento int,        
--@UsuarioRom varchar(300),     
@metodoKit char(1),   
@Resultado varchar(1250) OUTPUT        
As        
Begin        
Declare @idOrdenMuestraRecepcion uniqueidentifier         
DECLARE @secuenObtencion  INT         
Declare @Estado varchar(30)        
Declare @HistPacienteExamen varchar(2000)      
Declare @idExamen uniqueidentifier    
Declare @idPaciente uniqueidentifier    
 --        
 ----    
 if Exists( select 1        
   from Orden o (nolock)                
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and o.estado = 1                   
   inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario          
   inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen            
   inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                 
   inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1            
   inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra                 
   inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                 
   inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden                
   and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen                
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden                
   and omr.idOrdenMaterial = oma.idOrdenMaterial AND omr.estado = 1 and omr.estatusP=4  and conformeR = 1  and omr.idLaboratorioDestino = @idEstablecimiento
    where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END))       
 Begin        
 --      
 print 1  
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50)    , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier   , @ccodificacionlineal varchar(12)  
 DECLARE cMuestras CURSOR FOR        
 select  omr.idOrdenMuestraRecepcion, mc.codificacion , oe.idexamen, o.idPaciente , mc.codigoLineal  
  from Orden o (nolock)                
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and o.estado = 1                
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario          
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen            
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                 
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1             
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra                 
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                 
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden                
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen              
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden         
  and omr.idOrden=oe.idOrden                
  and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatusP=4 and conformeR = 1    and omr.idLaboratorioDestino = @idEstablecimiento 
  where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)
 OPEN cMuestras        
 -----    
 -----    
 FETCH cMuestras INTO @cidOrdenMuestraRecepcion,@ccodificacion,@cidExamen , @cidPaciente  , @ccodificacionlineal   
        
 WHILE (@@FETCH_STATUS = 0)        
 BEGIN        
 --      
 print 2  
  set @secuenObtencion = (select MAX(secuenObtencion)+1 From OrdenMuestraRecepcion WHERE idLaboratorioDestino = @idEstablecimiento )            
 --        
  UPDATE OrdenMuestraRecepcion                 
   SET  fechaRecepcionP     = GETDATE(),        
  horaRecepcionP      = GETDATE(),                
  idUsuarioRecepcionP = @idUsuario,       
  conformeP           = 1,       
  fechaValidarMuestra = GETDATE(),      
  idUsuarioValidarMuestra = @idUsuario,      
  estatusP            = 6,        
  secuenObtencion     = @secuenObtencion       
    --usuarioRom = @UsuarioRom       
  WHERE idOrdenMuestraRecepcion = @cidOrdenMuestraRecepcion      
    print 2.1    
  set  @Estado = Muestra Recibida y Validada       
  set @idExamen = @cidExamen    
  set @idPaciente = @cidPaciente    
    --        
 --declare @metodoKit char(1)  
 --set @metodoKit = 1  
 print 3  
  --if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null  
  --Begin  
  --print 4  
  --print @ccodificacionlineal  
  --print @Estado  
  -- insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)  
  -- values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())  
  --End  
 --  
 FETCH cMuestras INTO  @cidOrdenMuestraRecepcion, @ccodificacion ,@cidExamen, @cidPaciente , @ccodificacionlineal  
 END        
        
 CLOSE cMuestras        
 DEALLOCATE cMuestras        
 End        
 Else        
 Begin        
 print 5        
 set @Estado = Muestra No Recibida        
 End        
 --    
 print 6  
select @HistPacienteExamen = Existe el mismo examen con el estado de  +   
(Case     
When (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 10  then Pendiente Verificación de Resultados                        
When  (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 11 Then Resultado Verificado                        
 When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
     and                        
     (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio/Rechazo Rom                        
  When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio                        
  When (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
  Then Rechazo Rom                    
  When omr.conformeP is null Then Ingresado por Rom                  
  Else Resultado Pendiente                       
End)+  con NroOrden:     +  o.codigoOrden
from Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
inner join Examen ex(nolock) on  oe.idexamen = ex.idExamen    
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrden = o.idOrden              
inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario          
inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen            
inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                 
left join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3                 
where    
ex.idexamen = @idExamen and o.idPaciente = @idPaciente    
and o.fecharegistro = (Select Max(fechaRegistro) from Orden where idpaciente = @idPaciente and estado = 1)    
and (select count(1) from orden where idpaciente = @idPaciente and estado = 1) > 1
 --    
 print estado:  
 print @Estado  
 print @HistPacienteExamen  
 print @HistPacienteExamen  
 set  @Resultado = (SELECT STUFF((        
 select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado + ,  + isNull(@HistPacienteExamen,)    
 from Orden o inner join OrdenMuestra om on o.idOrden = om.idOrden      
 inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1      
 inner join Paciente p on o.idPaciente = p.idPaciente      
 inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento      
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END) FOR XML PATH() ),1,1, ))      
     print @Resultado  
 print @Resultado  
 if @Resultado is null   
  set @Resultado = ,+@codificacion+,,,,,Muestra no existe      
      
 select @Resultado        
End 


select * from OrdenExamenMASED
--
pNLU_OrdenMuestraRecepcionResultadoMasivo
declare @i varchar(250)
exec pNLU_OrdenMuestraRecepcionResultadoMasivo 72,000000011958,995,Juna...,@i
select @i
--
ALTER Procedure pNLU_OrdenMuestraRecepcionResultadoMasivo    
/*******************************************************************************            
Descripcion: Registra los recepcion de la muestra en Labortorio de manera masiva    
Creado por: Juan Muga     OESSAAFEHD
Fecha Creacion: 13/07/2019    
*******************************************************************************/            
@idUsuario int,    
@codificacion varchar(15),    
@idEstablecimiento int,    
@UsuarioRom varchar(300),  
@Resultado varchar(250) OUTPUT    
As    
Begin    
Declare @idOrdenMuestraRecepcion uniqueidentifier     
DECLARE @secuenObtencion  INT     
Declare @Estado varchar(30)           
Declare @HistPacienteExamen varchar(2000)      
Declare @idExamen uniqueidentifier    
Declare @idPaciente uniqueidentifier   
 --    
 if Exists(select 1    
			from Orden o (nolock)            
			inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and o.estado = 1            
			inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario      
			inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen        
			inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento             
			inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen   and ora.estado = 1      
			inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra             
			inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
			inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden            
			and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen            
			inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden            
			and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatusP=4    and conformeR = 1 and omr.idLaboratorioDestino = @idEstablecimiento             
			where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END) )    
 Begin    
 --  
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50) , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier   
 , @ccodificacionlineal varchar(12)     
 DECLARE cMuestras CURSOR FOR    
 select  omr.idOrdenMuestraRecepcion, mc.codificacion , oe.idexamen, o.idPaciente , mc.codigoLineal   
  from Orden o (nolock)            
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and o.estado = 1            
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario      
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen        
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento             
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1       
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra             
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden            
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen            
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden     
  and omr.idOrden=oe.idOrden            
  and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatusP=4   and conformeR = 1   
  and omr.idLaboratorioDestino = @idEstablecimiento
  where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)
 OPEN cMuestras    
    
 FETCH cMuestras INTO @cidOrdenMuestraRecepcion,@ccodificacion ,@cidExamen, @cidPaciente , @ccodificacionlineal     
    
 WHILE (@@FETCH_STATUS = 0)    
 BEGIN    
 --  
  set @secuenObtencion = (select MAX(secuenObtencion)+1 From OrdenMuestraRecepcion WHERE idLaboratorioDestino = @idEstablecimiento )        
 --    
 print 2 
  UPDATE OrdenMuestraRecepcion             
   SET fechaRecepcionP     = GETDATE(),    
    horaRecepcionP      = GETDATE(),            
    idUsuarioRecepcionP = @idUsuario,    
    estatusP            = 5,    
    conformeP           = null,    
    secuenObtencion     = @secuenObtencion ,  
    usuarioRom = @UsuarioRom   
  WHERE idOrdenMuestraRecepcion = @cidOrdenMuestraRecepcion         
    
 print2.1
  set  @Estado = Muestra Recibida        
  set @idExamen = @cidExamen    
  set @idPaciente = @cidPaciente      
    --    
 FETCH cMuestras INTO  @cidOrdenMuestraRecepcion, @ccodificacion ,@cidExamen, @cidPaciente , @ccodificacionlineal  
 END    
    
 CLOSE cMuestras    
 DEALLOCATE cMuestras    
 End    
 Else    
 Begin    
 print3    
 set @Estado = Muestra No Recibida    
 End    
 --
 --
 select @HistPacienteExamen = Existe el mismo examen con el estado de  +   
(Case     
When (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 10  then Pendiente Verificación de Resultados                        
When  (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 11 Then Resultado Verificado                        
 When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
     and                        
     (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio/Rechazo Rom                        
  When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio                        
  When (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
  Then Rechazo Rom                    
  When omr.conformeP is null Then Ingresado por Rom                  
  Else Resultado Pendiente                       
End)+  con NroOrden:     +  o.codigoOrden
from Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
inner join Examen ex(nolock) on  oe.idexamen = ex.idExamen    
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrden = o.idOrden              
inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario          
inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen            
inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                 
left join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3                 
where  ex.idexamen = @idExamen and o.idPaciente = @idPaciente    
and o.fecharegistro = (Select Max(fechaRegistro) from Orden where idpaciente = @idPaciente and estado = 1)    
and (select count(1) from orden where idpaciente = @idPaciente and estado = 1) > 1
--
print @HistPacienteExamen
print @HistPacienteExamen
--
set  @Resultado = (SELECT STUFF((    
 select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado + ,  + isNull(@HistPacienteExamen,)   
 from Orden o inner join OrdenMuestra om on o.idOrden = om.idOrden  
 inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1  
 inner join Paciente p on o.idPaciente = p.idPaciente  
 inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento  
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)  FOR XML PATH()),1,1, ))   
  
 if @Resultado is null  
  set @Resultado = ,+@codificacion+,,,,Muestra no existe  
  
select @Resultado   
End

---
declare @i varchar(250)
exec pNLU_OrdenMuestraRecepcionValidarMasivo 72,000000011966,995,1,@i
select @i
---
pNLU_OrdenMuestraRecepcionValidarMasivo
--
/*******************************************************************************              
Descripcion: Registra la validacion de la muestra en Labortorio de manera masiva      
Creado por: Juan Muga      
Fecha Creacion: 13/08/2019      
*******************************************************************************/    
ALTER Procedure pNLU_OrdenMuestraRecepcionValidarMasivo                
@idUsuario int,      
@codificacion varchar(15),      
@idEstablecimiento int,   
@metodoKit char(1),  
@Resultado varchar(250) OUTPUT      
As      
Begin      
Declare @idOrdenMuestraRecepcion uniqueidentifier       
DECLARE @secuenObtencion  INT       
Declare @Estado varchar(30)     
Declare @HistPacienteExamen varchar(2000)      
Declare @idExamen uniqueidentifier    
Declare @idPaciente uniqueidentifier     
 --
 --
 if Exists(select 1      
   from Orden o (nolock)              
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and o.estado = 1             
   inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario        
   inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen          
   inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento               
   inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1         
   inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra               
   inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod               
   inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden              
   and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen              
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden              
   and omr.idOrdenMaterial = oma.idOrdenMaterial AND   omr.estado = 1 and omr.estatusP=5  and conformeR = 1 and omr.idLaboratorioDestino = @idEstablecimiento 
    where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END) )      
 Begin      
 --    
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50) , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier   
 , @ccodificacionlineal varchar(12)
 DECLARE cMuestras CURSOR FOR      
 select  omr.idOrdenMuestraRecepcion, mc.codificacion , oe.idexamen, o.idPaciente , mc.codigoLineal
  from Orden o (nolock)              
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         and o.estado = 1       
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario        
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen          
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento               
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1         
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra               
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod               
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden              
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen              
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden       
  and omr.idOrden=oe.idOrden              
  and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatusP=5   and conformeR = 1 and omr.idLaboratorioDestino = @idEstablecimiento    
  where   mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)    
 OPEN cMuestras      
      
 FETCH cMuestras INTO @cidOrdenMuestraRecepcion,@ccodificacion ,@cidExamen, @cidPaciente , @ccodificacionlineal      
      
 WHILE (@@FETCH_STATUS = 0)      
 BEGIN      
  --    
  set @secuenObtencion = (select MAX(secuenObtencion) From OrdenMuestraRecepcion WHERE idLaboratorioDestino = @idEstablecimiento )          
  --      
  UPDATE OrdenMuestraRecepcion         
  SET conformeP               = 1,    
      fechaValidarMuestra     = GETDATE(),    
      idUsuarioValidarMuestra = @idUsuario,    
      estatusP                = 6        
  WHERE idOrdenMuestraRecepcion = @cidOrdenMuestraRecepcion        
  --    
  --if LEN(ISNULL(@metodoKit, )) = 0 and @ccodificacionlineal is not null  
  --Begin  
  --print 10
  -- insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)  
  -- values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())  
  --End  
  --  
  set  @Estado = Muestra Validada  
  set @idExamen = @cidExamen    
  set @idPaciente = @cidPaciente     
  --      
 FETCH cMuestras INTO  @cidOrdenMuestraRecepcion,@ccodificacion ,@cidExamen, @cidPaciente , @ccodificacionlineal     
 END      
      
 CLOSE cMuestras      
 DEALLOCATE cMuestras      
 End      
 Else      
 Begin      
 print3      
 set @Estado = Muestra No Validada      
 End      
 --
 select @HistPacienteExamen = Existe el mismo examen con el estado de  +   
(Case     
When (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 10  then Pendiente Verificación de Resultados                        
When  (Select Count(1)                         
      from OrdenMuestraResultadoRechazo d                         
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 11 Then Resultado Verificado                        
 When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
     and                        
     (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio/Rechazo Rom                        
  When (Select Count(1)                         
    from OrdenMuestraResultadoRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then Rechazo Laboratorio                        
  When (Select Count(1)                         
    from OrdenMuestraRecepcionRechazo d                         
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
  Then Rechazo Rom                    
  When omr.conformeP is null Then Ingresado por Rom                  
  Else Resultado Pendiente                       
End)  +  con NroOrden:     +  o.codigoOrden
from Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
inner join Examen ex(nolock) on  oe.idexamen = ex.idExamen    
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrden = o.idOrden                  
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 --and omr.estatus = 3                 
where ex.idexamen = @idExamen and o.idPaciente = @idPaciente    
and o.fecharegistro = (Select Max(fechaRegistro) from Orden where idpaciente = @idPaciente and estado = 1) 
and (select count(1) from orden where idpaciente = @idPaciente and estado = 1) > 1
----
--select * from paciente where nroDocumento = 33404840
--select * from orden where idpaciente = ABA6D8CD-5500-43A5-BD49-D1A34E1C3494
--Select Max(fechaRegistro) from Orden where idpaciente = ABA6D8CD-5500-43A5-BD49-D1A34E1C3494 and estado = 1
--
 set  @Resultado = (SELECT STUFF((      
 select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado  + ,  + isNull(@HistPacienteExamen,)      
 from Orden o inner join OrdenMuestra om on o.idOrden = om.idOrden    
 inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1    
 inner join Paciente p on o.idPaciente = p.idPaciente    
 inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento    
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)  FOR XML PATH()),1,1, ))     
    
 if @Resultado is null    
  set @Resultado = ,+@codificacion+,,,,Muestra no existe    
    
select @Resultado     
End

select * from opcion
select top 100 * from ordenresultadoanalito where convresultado like '%NEGATIVO%' order by fecharegistro desc

[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2581","IdOrdenExamen":"ada51b05-760d-4ce5-bb8e-f9ecfa3d425c","IdOrdenResultadoAnalito":"350c675e-45df-4e93-bb9b-69053e208bba","Tipo":"combo","visible":0}]



'[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"f4508d9c-e06e-4731-a295-c7040ba6c9b3","IdOrdenResultadoAnalito":"b02c9fbb-d01b-45d6-8860-b8e9ea4f8554","Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2656","IdOrdenExamen":"f4508d9c-e06e-4731-a295-c7040ba6c9b3","IdOrdenResultadoAnalito":"b02c9fbb-d01b-45d6-8860-b8e9ea4f8554","Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"f4508d9c-e06e-4731-a295-c7040ba6c9b3","IdOrdenResultadoAnalito":"b02c9fbb-d01b-45d6-8860-b8e9ea4f8554","Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"f4508d9c-e06e-4731-a295-c7040ba6c9b3","IdOrdenResultadoAnalito":"b02c9fbb-d01b-45d6-8860-b8e9ea4f8554","Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"29.14","IdOrdenExamen":"f4508d9c-e06e-4731-a295-c7040ba6c9b3","IdOrdenResultadoAnalito":"b02c9fbb-d01b-45d6-8860-b8e9ea4f8554","Tipo":"inputtext","visible":0}]'

[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2667","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"-,IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"inputtext","visible":0}]

2657	658DD06A-9D49-4539-A43B-5B72354041EA	Cy5
2656	658DD06A-9D49-4539-A43B-5B72354041EA	FAM

Update ordenresultadoanalito set idSecuen = 1,orden= 1 , resultado = 
where idOrdenResultadoAnalito = 
select * from AnalitoOpcionResultado where idanalito = '658DD06A-9D49-4539-A43B-5B72354041EA'

Update ordenresultadoanalito set idSecuen = 1,orden= 1 , resultado = '[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2667","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"-,IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"inputtext","visible":0}]' 
where idOrdenResultadoAnalito = '6B2FB5D3-A779-431C-902C-80AD305F2FF0'

Update ordenresultadoanalito set idSecuen = 1,orden= 1 , resultado = '[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2667","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"-,IdOrdenExamen":"BF5527FC-215D-4A37-96FA-18F1ECA0B644,IdOrdenResultadoAnalito":"6B2FB5D3-A779-431C-902C-80AD305F2FF0,Tipo":"inputtext","visible":0}]'       where idOrdenResultadoAnalito = '6B2FB5D3-A779-431C-902C-80AD305F2FF0'

select * from menu
Update Menu set URL = '/OrdenCovid/Index' where idMenu = 80

select * from usuario where login = 'rpomari'
select * from examen where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
--12:17 am = 356 + 93 + 180 + 191 +153 + 144 + 150 +786
UPDATE OrdenMuestraRecepcion   
set
  fechaRecepcionP     = GETDATE(),        
  horaRecepcionP      = GETDATE(),                
  idUsuarioRecepcionP = 218,       
  conformeP           = 1,       
  fechaValidarMuestra = GETDATE(),      
  idUsuarioValidarMuestra = 218,      
  estatusP            = 6       
  WHERE idOrdenMuestraRecepcion in ( 
select omr.idOrdenMuestraRecepcion--,oe.idExamen,o.codigoOrden, o.fecharegistro
  from Orden o (nolock)            
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and o.estado = 1            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen                  
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1       
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra             
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden            
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen            
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden     
  and omr.idOrden=oe.idOrden            
  and omr.idOrdenMaterial = oma.idOrdenMaterial  
  where omr.estado = 1 and omr.estatusP=4 and conformeR = 1 
  and omr.idLaboratorioDestino = 995 and oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B'))








select mc.codificacion,oe.idordenexamen,ora.idOrdenResultadoAnalito,ora.resultado
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and o.estado = 1            
inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen                  
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1       
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra             
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden            
and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen            
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden     
and omr.idOrden=oe.idOrden            
and omr.idOrdenMaterial = oma.idOrdenMaterial  
where omr.estado = 1 and omr.estatusP=6 and conformeR = 1   
and omr.idLaboratorioDestino = 995 and oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B')
and ora.resultado is null and mc.codificacion in 
('ISLESAFNBO','ISLESAFNBP','ISLESAFNBQ','ISLESAFNBR','ISLESAFNBS','ISLESAFNBT','ISLESAFNBU','ISLESAFNBV',
'ISLESAFNBW','ISLESAFNBX','ISLESAFNBY','ISLESAFNBZ','ISLESAFNCA','ISLESAFNCB','ISLESAFNCC','ISLESAFNCD',
'ISLESAFNCE','ISLESAFNCF','ISLESAFNCG','ISLESAFNCH','ISLESAFNCI','ISLESAFNCJ','ISLESAFNCK','ISLESAFNCL','ISLESAFNCM',
'ISLESAFNCN','ISLESAFNCO','ISLESAFNCP','ISLESAFNCQ','ISLESAFNCR','ISLESAFNCS','ISLESAFNCT','ISLESAFNCU','ISLESAFNCV',
'ISLESAFNCW',
'ISLESAFNCX',
'ISLESAFNCY',
'ISLESAFNCZ',
'ISLESAFNDA',
'ISLESAFNDB',
'ISLESAFNDC',
'ISLESAFNDD',
'ISLESAFNDE',
'ISLESAFNDF',
'ISLESAFNDG',
'ISLESAFNDH',
'ISLESAFNDI',
'ISLESAFNDJ',
'ISLESAFNDK',
'ISLESAFNDL',
'ISLESAFNDM',
'ISLESAFNDN',
'ISLESAFNDO',
'ISLESAFNDP',
'ISLESAFNDQ',
'ISLESAFNDR',
'ISLESAFNDS',
'ISLESAFNDT',
'ISLESAFNDU',
'ISLESAFNDV',
'ISLESAFNDW',
'ISLESAFNDX',
'ISLESAFNDY',
'ISLESAFNDZ',
'ISLESAFNEA',
'ISLESAFNEB',
'ISLESAFNEC',
'ISLESAFNED',
'ISLESAFNEE',
'ISLESAFNEF',
'ISLESAFNEG',
'ISLESAFNEH',
'ISLESAFNEI',
'ISLESAFNEJ',
'ISLESAFNEK',
'ISLESAFNEL',
'ISLESAFNEM',
'ISLESAFNEN',
'ISLESAFNEO',
'ISLESAFNEP',
'ISLESAFNEQ',
'ISLESAFNER',
'ISLESAFNES',
'ISLESAFNET',
'ISLESAFNEU',
'ISLESAFNEV',
'ISLESAFNEW',
'ISLESAFNEX',
'ISLESAFNEY',
'ISLESAFNEZ',
'ISLESAFNFA',
'ISLESAFNFF',
'ISLESAFNFG',
'ISLESAFNFH',
'ISLESAFNFI',
'ISLESAFNFJ',
'ISLESAFNFK',
'ISLESAFNFL',
'ISLESAFNFM',
'ISLESAFNFN',
'ISLESAFNFO',
'ISLESAFNFP',
'ISLESAFNFQ',
'ISLESAFNFR',
'ISLESAFNFS',
'ISLESAFNFT',
'ISLESAFNFU',
'ISLESAFNFV',
'ISLESAFNFW',
'ISLESAFNFX',
'ISLESAFNFY',
'ISLESAFNFZ',
'ISLESAFNGA',
'ISLESAFNGB',
'ISLESAFNGC',
'ISLESAFNGD',
'ISLESAFNGE',
'ISLESAFNGF',
'ISLESAFNGG',
'ISLESAFNGH',
'ISLESAFNGI',
'ISLESAFNGJ',
'ISLESAFNGK',
'ISLESAFNGL',
'ISLESAFNGM',
'ISLESAFNGN',
'ISLESAFNGO',
'ISLESAFNGP',
'ISLESAFNGQ',
'ISLESAFNGR',
'ISLESAFNGS',
'ISLESAFNGT',
'ISLESAFNGU',
'ISLESAFNGV',
'ISLESAFNGW',
'ISLESAFNGX',
'ISLESAFNGY',
'ISLESAFNGZ',
'ISLESAFNHA',
'ISLESAFNHB',
'ISLESAFNHC',
'ISLESAFNHD',
'ISLESAFNHE',
'ISLESAFNHF',
'ISLESAFNHG',
'ISLESAFNHH',
'ISLESAFNHI',
'ISLESAFNHJ',
'ISLESAFNHK',
'ISLESAFNHL',
'ISLESAFNHM',
'ISLESAFNHN',
'ISLESAFNHO',
'ISLESAFNHP',
'ISLESAFNHQ',
'ISLESAFNHR',
'ISLESAFNHS',
'ISLESAFNHT',
'ISLESAFNHU',
'ISLESAFNHV',
'ISLESAFNHW',
'ISLESAFNHX',
'ISLESAFNHY',
'ISLESAFNHZ',
'ISLESAFNIA',
'ISLESAFNIB',
'ISLESAFNIC',
'ISLESAFNID',
'ISLESAFNIE',
'ISLESAFNIF',
'ISLESAFNIG',
'ISLESAFNIH',
'ISLESAFNII',
'ISLESAFNIJ',
'ISLESAFNIK',
'ISLESAFNIL',
'ISLESAFNIM',
'ISLESAFNIN',
'ISLESAFNIO',
'ISLESAFNIP',
'ISLESAFNIQ',
'ISLESAFNIR',
'SAORHAABPT',
'SAORHAABPU',
'SAORHAABPV',
'SAORHAABPW',
'SAORHAABPX',
'SAORHAABPY',
'SAORHAABPZ',
'SAORHAABQA',
'SAORHAABQB',
'SAORHAABQC',
'SAORHAABQD',
'SAORHAABQE',
'SAORHAABQF',
'SAORHAABQG',
'SAORHAABQH',
'SAORHAABQI',
'SAORHAABQJ',
'SAORHAABQK',
'SAORHAABQL',
'SAORHAABQM',
'SAORHAABQN',
'SAORHAABQO',
'NPPERADFMG',
'NPPERADFMH',
'NPPERADFMI',
'NPPERADFMJ',
'NPPERADFMK',
'NPPERADFML',
'NPPERADFMM',
'NPPERADFMN',
'NPPERADFMO',
'NPPERADFMP',
'NPPERADFMQ',
'NPPERADFMR',
'NPPERADFMS',
'NPPERADFMT',
'NPPERADFMU',
'NPPERADFMV',
'NPPERADFMW',
'NPPERADFMX',
'NPPERADFMY',
'NPPERADFMZ',
'NPPERADFNA',
'NPPERADFNB',
'NPPERADFNC',
'NPPERADFND',
'NPPERADFNE',
'NPPERADFNF',
'NPPERADFNG',
'NPPERADFNH',
'NPPERADFNI',
'NPPERADFNJ',
'NPPERADFNK',
'NPPERADFNL',
'NPPERADFNM',
'NPPERADFNN',
'NPPERADFNO',
'NPPERADFNP',
'NPPERADFNQ',
'NPPERADFNR',
'NPPERADFNS',
'NPPERADFNT',
'ISLCEAKRTK',
'ISLCEAKRTL',
'ISLCEAKRTM',
'ISLCEAKRTN',
'ISLCEAKRTO',
'ISLCEAKRTP',
'ISLCEAKRTQ',
'ISLCEAKRTR',
'ISLCEAKRTS',
'ISLCEAKRTT',
'ISLCEAKRTU',
'ISLCEAKRTV',
'ISLCEAKRTW',
'ISLCEAKRTX',
'ISLCEAKRTY',
'ISLCEAKRTZ',
'ISLCEAKRUA',
'ISLCEAKRUB',
'ISLCEAKRUC',
'ISLCEAKRUD',
'ISLCEAKRUE',
'ISLCEAKRUF',
'ISLCEAKRUG',
'ISLCEAKRUH',
'ISLCEAKRUI',
'ISLCEAKRSW',
'ISLCEAKRSX',
'ISLCEAKRSY',
'ISLCEAKRSZ',
'ISLCEAKRZL',
'ISLCEAKRZM',
'ISLCEAKRZN',
'ISLCEAKRZO',
'ISLCEAKRZP',
'ISLCEAKRZQ',
'ISLCEAKRZR',
'ISLCEAKRZS',
'ISLCEAKRZT',
'ISLCEAKRZU',
'ISLCEAKRZV',
'ISLCEAKRZW',
'ISLCEAKRZX',
'ISLCEAKRZY',
'ISLCEAKRZZ',
'ISLCEAKSAA',
'ISLCEAKSAB',
'ISLCEAKSAC',
'ISLCEAKSAD',
'ISLCEAKSAE',
'ISLCEAKSAF',
'ISLCEAKSAG',
'ISLCEAKSAH',
'ISLCEAKSAI',
'ISLCEAKSAJ',
'ISLCEAKSAK',
'ISLCEAKSAL',
'ISLCEAKSAM',
'ISLCEAKSAN',
'ISLCEAKSAO',
'ISLCEAKSAP',
'ISLCEAKSAQ',
'ISLCEAKSAR',
'ISLCEAKSAS',
'ISLCEAKSAT',
'ISLCEAKSAU',
'ISLCEAKSAV',
'ISLCEAKSAW',
'ISLCEAKSAX',
'ISLCEAKSAY',
'ISLCEAKSAZ',
'ISLCEAKSBA',
'NPPERADFYY',
'NPPERADFYZ',
'NPPERADFZA',
'NPPERADFZB',
'NPPERADFZC',
'NPPERADFZD',
'NPPERADFZE',
'NPPERADFZF',
'NPPERADFZG',
'ISLCEAKRZI',
'ISLCEAKRZJ',
'ISLCEAKRZK',
'ISLCEAKSBB',
'ISLCEAKSBC',
'ISLCEAKSBD',
'ISLCEAKSBE',
'ISLCEAKSBF',
'ISLCEAKSBG',
'ISLCEAKSBH',
'ISLCEAKSBI',
'ISLCEAKSBJ',
'ISLCEAKSBK',
'ISLCEAKSBL',
'ISLCEAKSBM',
'ISLCEAKSBN',
'ISLCEAKSBO',
'ISLCEAKSBP',
'ISLCEAKSBQ',
'ISLCEAKSBR',
'ISLCEAKSBS',
'ISLCEAKSBT',
'ISLCEAKSBU',
'ISLCEAKSBV',
'ISLCEAKSBW',
'ISLCEAKSBX',
'ISLCEAKSBY',
'ISLCEAKSBZ',
'ISLCEAKSCA',
'ISLCEAKSCB',
'ISLCEAKSCC',
'ISLCEAKSCD',
'ISLCEAKSCE',
'ISLCEAKSCF',
'ISLCEAKSCG',
'ISLCEAKSCH',
'ISLCEAKSCI',
'ISLCEAKSCJ',
'ISLCEAKSCK',
'ISLCEAKSCL',
'ISLCEAKSEF',
'ISLCEAKSEG',
'ISLCEAKSEH',
'ISLCEAKSEI',
'ISLCEAKSEJ',
'ISLCEAKSEK',
'ISLCEAKSEL',
'ISLCEAKSEM',
'ISLCEAKSEN',
'ISLCEAKSEO',
'ISLCEAKSEP',
'ISLCEAKSEQ',
'ISLCEAKSER',
'ISLCEAKSES',
'ISLCEAKSET',
'ISLCEAKSEU',
'ISLCEAKSEV',
'ISLCEAKSEW',
'ISLCEAKSEX',
'ISLCEAKSEY',
'ISLCEAKSEZ',
'ISLCEAKSFA',
'ISLCEAKSFB',
'ISLCEAKSFC',
'ISLCEAKSFD',
'ISLCEAKSFE',
'ISLCEAKSFF',
'ISLCEAKSFG',
'ISLCEAKSFH',
'ISLCEAKSFI',
'ISLCEAKSFJ',
'ISLCEAKSFK',
'ISLCEAKSFL',
'ISLCEAKSFM',
'ISLCEAKSFN',
'ISLCEAKSFO',
'ISLCEAKSFP',
'ISLCEAKSFQ',
'ISLCEAKSFR',
'ISLCEAKSFS',
'ISLCEAKSFT',
'ISLCEAKSFU',
'ISLCEAKSFV',
'ISLCEAKSFW',
'ISLCEAKSFX',
'ISLCEAKSFY',
'OESSAAEWRB',
'OESSAAEWRC',
'OESSAAEWRD',
'OESSAAEWRE',
'OESSAAEWRF',
'OESSAAEWRG',
'OESSAAEWRH',
'OESSAAEWRI',
'OESSAAEWRJ',
'OESSAAEWRK',
'OESSAAEWRL',
'OESSAAEWRM',
'OESSAAEWRN',
'OESSAAEWRO',
'OESSAAEWRP',
'OESSAAEWRQ',
'OESSAAEWRR',
'OESSAAEWRS',
'OESSAAEWRT',
'OESSAAEWRU',
'OESSAAEWRV',
'OESSAAEWRW',
'OESSAAEWRX',
'OESSAAEWRY',
'OESSAAEWRZ',
'OESSAAEWSA',
'OESSAAEWSB',
'OESSAAEWSC',
'OESSAAEWSD',
'OESSAAEWSE',
'OESSAAEWSF',
'OESSAAEWSG',
'OESSAAEWSH',
'OESSAAEWSI',
'OESSAAEWSJ',
'OESSAAEWUM',
'OESSAAEWUN',
'OESSAAEWUO',
'OESSAAEWUP',
'OESSAAEWUQ',
'OESSAAEWUR',
'OESSAAEWUS',
'OESSAAEWUT',
'OESSAAEWUU',
'OESSAAEWUV',
'ISLCEAKSDG',
'ISLCEAKSDH',
'ISLCEAKSDI',
'ISLCEAKSDJ',
'ISLCEAKSDK',
'ISLCEAKSDL',
'ISLCEAKSDM',
'ISLCEAKSDN',
'ISLCEAKSDO',
'ISLCEAKSDP',
'ISLCEAKSDQ',
'ISLCEAKSDR',
'ISLCEAKSDS',
'ISLCEAKSDT',
'ISLCEAKSDU',
'ISLCEAKSDV',
'ISLCEAKSDW',
'ISLCEAKSDX',
'ISLCEAKSDY',
'ISLCEAKSDZ',
'ISLCEAKSEA',
'ISLCEAKSEB',
'ISLCEAKSEC',
'ISLCEAKSED',
'ISLCEAKSEE',
'NPPERADGCV',
'NPPERADGCW',
'NPPERADGCX',
'NPPERADGCY',
'NPPERADGCZ',
'NPPERADGDA',
'NPPERADGDB',
'NPPERADGDC',
'NPPERADGDD',
'NPPERADGDE',
'NPPERADGDF',
'NPPERADGDG',
'NPPERADGDH',
'NPPERADGDI',
'NPPERADGDJ',
'NPPERADGDK',
'NPPERADGDL',
'NPPERADGDM',
'NPPERADGDN',
'NPPERADGDO',
'NPPERADGDP',
'NPPERADGDQ',
'NPPERADGDR',
'NPPERADGDS',
'NPPERADGDT',
'NPPERADGDU',
'NPPERADGDV',
'NPPERADGDW',
'NPPERADGDX',
'NPPERADGDY',
'NPPERADGDZ',
'NPPERADGEA',
'NPPERADGEB',
'NPPERADGEC',
'NPPERADGED',
'NPPERADGEE',
'NPPERADGEF',
'NPPERADGEG',
'NPPERADGEH',
'NPPERADGEI',
'NPPERADGEJ',
'NPPERADGEK',
'NPPERADGEL',
'NPPERADGEM',
'NPPERADGEN',
'NPPERADGEO',
'ISLCEAKSCM',
'ISLCEAKSCN',
'ISLCEAKSCO',
'ISLCEAKSCP',
'ISLCEAKSCQ',
'ISLCEAKSCR',
'ISLCEAKSCS',
'ISLCEAKSCT',
'ISLCEAKSCU',
'ISLCEAKSCV',
'ISLCEAKSCW',
'ISLCEAKSCX',
'ISLCEAKSCY',
'ISLCEAKSCZ',
'ISLCEAKSDA',
'ISLCEAKSDB',
'ISLCEAKSDC',
'ISLCEAKSDD',
'ISLCEAKSDE',
'ISLCEAKSDF')

