select * from ordenexamenCOBAS
where idOrdenExamenCOBAS = '000000668548'   
iNSERT INTO ORDENEXAMENCOBAS 
select 

select * from OrdenExamenMASED 
where codigolineal = '000000763065'     
000000668548_res

select * from orde
where codigolineal = '000000767317'    r


select * from muestracodificacion where codificacion = 'islnoafcie'


select * from OrdenExamenMASED 
where codigolineal in (select codigolineal from protocolo where nroProtocolo = 'pc2718') AND idusuarioRegistro = 1957)                            

select * from protocolo where nroProtocolo = 'pc1862' AND idusuarioRegistro = 1957

pNLI_ResultadoMasedCT

uPDATE protocolo set idmetodoKit = 10 , nroProtocolo = 'pc1862' where nroProtocolo = 'pc186' AND idusuarioRegistro = 1957


Update OrdenExamenMASED set estado = 1 , tipoMEtodo = 10
where codigolineal = '000000013282'   

Update OrdenExamenMASED set estado = 1
where codigolineal in (select codigolineal from protocolo where nroProtocolo = 'pc2718') 

Update ordenexamen set estatusE= 7 where codigoExamen = '000000013282'

select * from ordenexamen where codigoExamen = '505643'

select * from protocolo where nroProtocolo = 'pc751'

select * from protocolo where codigoLineal = '000000505643'
idUsuarioRegistro = 2770

select * from usuario where  login = 'PLOPE'
select * from OrdenExamenMASED 
where idusuarioregistro = 3051 
and fechaRegistro 

pNLU_OrdenResultadoAnalitoResultadoInterfaz


drop table OrdenExamenMASED
create Table OrdenExamenMASED(
codigoLineal varchar(12),
tipoMetodo int,
estado int,
idUsuarioRegistro int,
fechaRegistro datetime,
fechaEdicion datetime,
PRIMARY KEY (codigoLineal,tipoMetodo)
)

pNLU_OrdenMuestraRecepcionValidarMasivo
pNLU_OrdenMuestraRecepcionyValidacionMasivo

/*******************************************************************************            
Descripcion: Registra la validacion de la muestra en Labortorio de manera masiva    
Creado por: Juan Muga    
Fecha Creacion: 13/08/2019    
*******************************************************************************/  
Alter Procedure pNLU_OrdenMuestraRecepcionValidarMasivo              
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
 --    
 if Exists(select 1    
			from Orden o (nolock)            
			inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden             
			inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario      
			inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen        
			inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento             
			inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen        
			inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra             
			inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
			inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden            
			and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen            
			inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden            
			and omr.idOrdenMaterial = oma.idOrdenMaterial                        
				where omr.estado = 1 and omr.estatusP=5 and o.estado = 1 and ora.estado = 1 and conformeR = 1             
			and mc.codificacion = @codificacion and omr.idLaboratorioDestino = @idEstablecimiento )    
 Begin    
 --  
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50)    , @ccodificacionlineal varchar(12)    
 DECLARE cMuestras CURSOR FOR    
 select  omr.idOrdenMuestraRecepcion, mc.codificacion  ,oe.codigoExamen  , mc.codigoLineal
  from Orden o (nolock)            
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden             
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario      
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen        
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento             
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen        
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra             
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden            
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen            
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden     
  and omr.idOrden=oe.idOrden            
  and omr.idOrdenMaterial = oma.idOrdenMaterial                        
  where omr.estado = 1 and omr.estatusP=5 and o.estado = 1 and ora.estado = 1 and conformeR = 1             
  and mc.codificacion = @codificacion and omr.idLaboratorioDestino = @idEstablecimiento     
 OPEN cMuestras    
    
 FETCH cMuestras INTO @cidOrdenMuestraRecepcion,@ccodificacion    , @ccodificacionlineal
    
 WHILE (@@FETCH_STATUS = 0)    
 BEGIN    
  --  
  set @secuenObtencion = (select MAX(secuenObtencion)+1 From OrdenMuestraRecepcion WHERE idLaboratorioDestino = @idEstablecimiento )        
  --    
  UPDATE OrdenMuestraRecepcion       
  SET conformeP               = 1,  
      fechaValidarMuestra     = GETDATE(),  
      idUsuarioValidarMuestra = @idUsuario,  
      estatusP                = 6      
  WHERE idOrdenMuestraRecepcion = @cidOrdenMuestraRecepcion      
  --  
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null
  Begin
	  insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)
	  values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())
  End
  --
  set  @Estado = Muestra Recibida y Validada   
  --    
 FETCH cMuestras INTO  @cidOrdenMuestraRecepcion, @ccodificacion    
 END    
    
 CLOSE cMuestras    
 DEALLOCATE cMuestras    
 End    
 Else    
 Begin    
	print3    
	set @Estado = Muestra No Validada    
 End    
  
 set  @Resultado = (SELECT STUFF((    
 select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado   
 from Orden o inner join OrdenMuestra om on o.idOrden = om.idOrden  
 inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1  
 inner join Paciente p on o.idPaciente = p.idPaciente  
 inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento  
 where mc.codificacion = @codificacion FOR XML PATH()),1,1, ))   
  
 if @Resultado is null  
  set @Resultado = ,+@codificacion+,,,,Muestra no existe  
  
select @Resultado   
End
---

declare @x varchar(1250)
exec pNLU_OrdenMuestraRecepcionyValidacionMasivo 72,ETROPAAAEM, 995,1, @x

ALTER Procedure pNLU_OrdenMuestraRecepcionyValidacionMasivo      
/*******************************************************************************              
Descripcion: Registra la recepción y validación de la muestra en Labortorio de manera masiva      
Creado por: Marcos Mejia    
Fecha Creacion: 18/05/2020      
*******************************************************************************/              
@idUsuario int,      
@codificacion varchar(15),      
@idEstablecimiento int,      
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
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
   inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario        
   inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen          
   inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento               
   inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen          
   inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra               
   inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod               
   inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden              
   and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen              
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden              
   and omr.idOrdenMaterial = oma.idOrdenMaterial                          
    where omr.estado = 1 and omr.estatusP=4 and o.estado = 1 and ora.estado = 1 and conformeR = 1               
   and (mc.codificacion = @codificacion or mc.codigoLineal = @codificacion) and omr.idLaboratorioDestino = @idEstablecimiento )      
 Begin      
 --    
 print 1
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50)    , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier   , @ccodificacionlineal varchar(12)
 DECLARE cMuestras CURSOR FOR      
 select  omr.idOrdenMuestraRecepcion, mc.codificacion , oe.idexamen, o.idPaciente , mc.codigoLineal
  from Orden o (nolock)              
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario        
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen          
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento               
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen          
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra               
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod               
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden              
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen              
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden       
  and omr.idOrden=oe.idOrden              
  and omr.idOrdenMaterial = oma.idOrdenMaterial                          
  where omr.estado = 1 and omr.estatusP=4 and o.estado = 1 and ora.estado = 1 and conformeR = 1   
  and (mc.codificacion = @codificacion or mc.codigoLineal = @codificacion) and omr.idLaboratorioDestino = @idEstablecimiento       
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null
  Begin
  print 4
  print @ccodificacionlineal
  print @Estado
	  insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)
	  values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())
  End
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
where  
ex.idexamen = @idExamen and o.idPaciente = @idPaciente  
and o.fecharegistro = (Select Max(fechaRegistro) from Orden where idpaciente = @idPaciente and estado = 1)  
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
 where mc.codificacion = @codificacion or mc.codigoLineal = @codificacion FOR XML PATH() ),1,1, ))    
     print @Resultado
 print @Resultado
 if @Resultado is null 
  set @Resultado = ,+@codificacion+,,,,,Muestra no existe    
    
 select @Resultado      
End 

select * from OrdenExamenMASED where  codigolineal = '000000391279'
SELECT STUFF((      
 select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + -- + ,  + isNull(@HistPacienteExamen,)  
 from Orden o inner join OrdenMuestra om on o.idOrden = om.idOrden    
 inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1    
 inner join Paciente p on o.idPaciente = p.idPaciente    
 inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento    
 where mc.codificacion = 05061AAAAH or mc.codigoLineal = 05061AAAAH FOR XML PATH() ),1,1, )

pNLS_ITramaDatosClinicos
SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,          
  sNombres = p.nombres,           
  cCodMuestr = mased.codigoLineal   ,      
  cCodpacien = p.idPaciente   ,    
  cCodPrueba = oe.idExamen    ,mased.fechaRegistro
FROM OrdenExamen oe (nolock)         
inner join OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal        
inner join orden o      (nolock) on o.idOrden = oe.idOrden        
inner join Paciente p   (nolock) on o.idPaciente = p.idPaciente        
WHERE mased.Estado = 1  
order by mased.fechaRegistro desc
select * from OrdenExamenMASED
exec pNLS_MuestrasPendientesMASED 1
Pnls_consultaestadoreniec
ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesMASED           
@Estado int          
AS          
BEGIN          
SET NOCOUNT ON          
          
SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,          
  sNombres = p.nombres,           
  cCodMuestr = mased.codigoLineal   ,      
  cCodpacien = p.idPaciente   ,    
  cCodPrueba = oe.idExamen    ,mased.fechaRegistro
FROM OrdenExamen oe (nolock)         
inner join         
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal        
inner join orden o(nolock) on o.idOrden = oe.idOrden        
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente        
WHERE mased.Estado = @Estado  
and oe.estatusE = 7
order by mased.fechaRegistro desc
END


pNLS_MuestrasPendientesMASED
pNLS_TramaOrdenAnalitoResultadobyCodigoExamen

/*******************************************************************************                      
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados              
Creado por: Juan Muga.            
Fecha Creacion: 28/06/2019                
*******************************************************************************/            
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamen         000000000003,D4FB24CD-8A2E-4BB5-BEA3-6DE8A30E22EE  
CREATE Procedure [dbo].[pNLS_OrdenAnalitoResultadobyCodigoExamenMASED]            
@codigoExamen VARCHAR(100)    ,  
@idExamen varchar(100)    
AS                      
BEGIN              
--           
select oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado     
from ordenexamen oe          
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen
inner join OrdenExamenMASED (nolock) examenMased on oe.codigoExamen = examenMased.codigoLineal
where oe.codigoExamen = @codigoExamen 
and oe.idExamen = @idExamen      
and ora.estado = 1  
and ora.fechaRegistro = (select max(ora2.fechaRegistro) from ordenexamen oe2          
      inner join OrdenResultadoAnalito ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen         
      inner join OrdenExamenOrdenMuestra oexom2 on oe2.idOrdenExamen = oexom2.idOrdenExamen      
      inner join OrdenMuestra om2 on om2.idOrdenMuestra = oexom2.idOrdenMuestra      
      inner join MuestraCodificacion mc2 on om2.idMuestraCod = mc2.idMuestraCod       
      where oe2.codigoExamen = @codigoExamen and oe2.idexamen = @idExamen )  
End

exec pNLS_MuestrasPendientesMASED 1
ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesMASED             
@Estado int            
AS            
BEGIN            
SET NOCOUNT ON            
            
SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,            
  sNombres = p.nombres,             
  cCodMuestr = mased.codigoLineal   ,        
  cCodpacien = p.idPaciente   ,      
  cCodPrueba = oe.idExamen    ,
  kit = mased.tipoMetodo
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE mased.Estado = @Estado    
order by mased.fechaRegistro desc  
END

--

ALter table OrdenExamenMASED add fechaEdicion datetime
pNLU_EstadoOrdenExamenMASED

/*******************************************************************************  
Descripcion: actualiza estados informacion de las muestras pendientes de ejecución.  
Creado por: Terceros  
Fecha Creacion: 26/08/2019  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE pNLU_EstadoOrdenExamenMASED
@codigoLineal varchar(12),  
@Estado int  
AS  
BEGIN  
SET NOCOUNT ON  
  
UPDATE OrdenExamenMASED
SET estado = @Estado,  
 fechaEdicion = Getdate()  
where codigoLineal = @codigoLineal  
  
END  


---
--0907
--

/*******************************************************************************                
Descripcion: Registra la validacion de la muestra en Labortorio de manera masiva        
Creado por: Juan Muga        
Fecha Creacion: 13/08/2019        
*******************************************************************************/      
Alter Procedure pNLU_OrdenMuestraRecepcionValidarMasivo                  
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
Declare @TempOrdenValidacion table (idOrdenMuestraRecepcion uniqueidentifier, codificacion varchar(50),idExamen uniqueidentifier, idPaciente uniqueidentifier, codigoLineal varchar(12))
Insert into @TempOrdenValidacion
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
   and omr.idOrdenMaterial = oma.idOrdenMaterial AND   omr.estado = 1 and omr.estatusP=5  and conformeR = 1 and omr.idLaboratorioDestino = @idEstablecimiento   
    where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)
 --  
 if Exists(select 1 from @TempOrdenValidacion)        
 Begin        
 --      
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50) , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier     
 , @ccodificacionlineal varchar(12)  
 DECLARE cMuestras CURSOR FOR        
 select idOrdenMuestraRecepcion,  
		codificacion ,  
		idexamen,  
		idPaciente ,  
		codigoLineal  
 from @TempOrdenValidacion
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null    
  Begin    
  print 10 
	if @metodoKit > 0
	   insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)    
	   values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())    
  End    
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



ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesMASED                 
@Estado int                
AS                
BEGIN                
SET NOCOUNT ON                
                
SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,                
  sNombres = p.nombres,                 
  cCodMuestr = mased.codigoLineal   ,            
  cCodpacien = p.idPaciente   ,          
  cCodPrueba = oe.idExamen    ,    
  kit = mased.tipoMetodo    
FROM OrdenExamen oe (nolock)               
inner join               
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal              
inner join orden o(nolock) on o.idOrden = oe.idOrden              
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente              
WHERE mased.Estado = @Estado     and mased.codigoLineal = 000000012767  
order by mased.fechaRegistro desc      
END

pNLS_ValidarResultados

SELECT DISTINCT O.idOrden, OE.idOrdenExamen, E.idExamen, E.nombre Examen, e.descripcion NombreExamen, EF.nombre Enfermedad, MC.codificacion CodigoMuestra,       
TM.nombre NombreMuestra, OM.fechaColeccion, OM.horaColeccion, OE.fechaIngreso fechaResultado,       
U.apellidoPaterno +   + U.apellidoMaterno +   + U.nombres Analista, OE.conforme,      
OMR.fechaRecepcion, OMR.horaRecepcion, OMR.fechaRecepcionP, OMR.horaRecepcionP, em.Glosa as Metodo,OMR.idLaboratorioDestino       
select oe.idUsuarioIngEdicion,oe.idUsuarioIngreso, *
from Orden O (nolock)     
inner join OrdenExamen OE (nolock) on O.idOrden = OE.idOrden      
inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = 72    
inner join Examen E (nolock) on OE.idExamen = E.idExamen      
inner join OrdenExamenOrdenMuestra OEOM (nolock) on OE.idOrdenExamen = OEOM.idOrdenExamen     
inner join OrdenMuestra OM (nolock) on OM.idOrden=O.idOrden and OM.idOrden=OE.idOrden and OEOM.idOrdenMuestra = OM.idOrdenMuestra      
inner join OrdenMaterial OMAT (nolock) on OMAT.idOrden=OM.idOrden AND OMAT.idOrden=OE.idOrden AND OMAT.idOrden=O.idOrden       
AND OE.idOrdenExamen = OMAT.idOrdenExamen and OMAT.idOrdenExamen=OEOM.idOrdenExamen       
and OMAT.idOrdenMuestra=OM.idOrdenMuestra and OMAT.idOrdenMuestra=OEOM.idOrdenMuestra       
inner join OrdenMuestraRecepcion OMR (nolock) on OMAT.idOrdenMaterial = OMR.idOrdenMaterial      
AND OMR.idOrden=OM.idOrden AND OMR.idOrden=OE.idOrden AND OMR.idOrden=O.idOrden AND OMR.idOrden=OMAT.idOrden     
inner join Enfermedad EF (nolock) on OE.idEnfermedad = EF.idEnfermedad      
inner join TipoMuestra TM (nolock) on OM.idTipoMuestra = TM.idTipoMuestra       
inner join MuestraCodificacion MC (nolock) on OM.idMuestraCod = MC.idMuestraCod
inner join Usuario U (nolock) ON  U.idUsuario = isnull(oe.idUsuarioIngEdicion,oe.idUsuarioIngreso)         
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo and em.idExamen = oe.idExamen where O.idOrden = Upper(4abf46dc-9ad7-4d06-98ba-fb0a615d4e36)       
O.estado=1 and  AND OE.estado=1 AND OEOM.estado=1 AND OM.estado=1 AND OMAT.estado=1 and omr.estado=1       
and (oe.estatusE=10 or oe.estatusE=11)      
AND OE.ingresado = 1  AND OE.idOrdenExamen = 4b35b779-89d3-4ade-a565-8665ae30ee3d AND OMR.idLaboratorioDestino = 995      
and OMR.fechaRecepcionP is not null and omr.horaRecepcionP is not null --Juan Muga  

select * from usuario where idUsuario = 1957

select * from ordenexamen oe
inner join Usuario U (nolock) ON  U.idUsuario = oe.idUsuarioIngreso
where oe.idOrden = Upper(4abf46dc-9ad7-4d06-98ba-fb0a615d4e36) 
--ORDEN EXAMEN      
      
SELECT DISTINCT O.idOrden, OE.idOrdenExamen, E.idExamen, E.nombre Examen, e.descripcion NombreExamen, EF.nombre Enfermedad, MC.codificacion CodigoMuestra,       
TM.nombre NombreMuestra, OM.fechaColeccion, OM.horaColeccion, OE.fechaIngreso fechaResultado,       
U.apellidoPaterno +   + U.apellidoMaterno +   + U.nombres Analista, OE.conforme,      
OMR.fechaRecepcion, OMR.horaRecepcion, OMR.fechaRecepcionP, OMR.horaRecepcionP, em.Glosa as Metodo,OMR.idLaboratorioDestino        
from Orden O (nolock)      
inner join OrdenExamen OE (nolock) on O.idOrden = OE.idOrden      
inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario    
inner join Examen E (nolock) on OE.idExamen = E.idExamen      
inner join OrdenExamenOrdenMuestra OEOM (nolock) on OE.idOrdenExamen = OEOM.idOrdenExamen      
inner join OrdenMuestra OM (nolock) on OM.idOrden=O.idOrden and OM.idOrden=OE.idOrden and OEOM.idOrdenMuestra = OM.idOrdenMuestra      
inner join OrdenMaterial OMAT (nolock) on OMAT.idOrden=OM.idOrden AND OMAT.idOrden=OE.idOrden AND OMAT.idOrden=O.idOrden       
AND OE.idOrdenExamen = OMAT.idOrdenExamen and OMAT.idOrdenExamen=OEOM.idOrdenExamen       
and OMAT.idOrdenMuestra=OM.idOrdenMuestra and OMAT.idOrdenMuestra=OEOM.idOrdenMuestra      
inner join OrdenMuestraRecepcion OMR (nolock) on OMAT.idOrdenMaterial = OMR.idOrdenMaterial      
AND OMR.idOrden=OM.idOrden AND OMR.idOrden=OE.idOrden AND OMR.idOrden=O.idOrden AND OMR.idOrden=OMAT.idOrden      
inner join Enfermedad EF (nolock) on OE.idEnfermedad = EF.idEnfermedad      
inner join TipoMuestra TM (nolock) on OM.idTipoMuestra = TM.idTipoMuestra       
inner join MuestraCodificacion MC (nolock) on OM.idMuestraCod = MC.idMuestraCod      
inner join Usuario U (nolock) ON isnull(oe.idUsuarioIngEdicion,oe.idUsuarioIngreso) = u.idUsuario     
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo and em.idExamen = oe.idExamen      
where O.estado=1 AND OE.estado=1 AND OEOM.estado=1 AND OM.estado=1 AND OMAT.estado=1 and omr.estado=1       
and (oe.estatusE=10 or oe.estatusE=11)      
AND OE.ingresado = 1 and O.idOrden =@IdOrden AND OE.idOrdenExamen = @idOrdenExamen AND OMR.idLaboratorioDestino = @IdLaboratorioUsuario      
and OMR.fechaRecepcionP is not null and omr.horaRecepcionP is not null --Juan Muga      
END


pNLU_OrdenResultadoAnalitoResultado


/*******************************************************************************              
Descripcion: Registra los resultados de la prueba ejecutada.              
Creado por: Terceros              
Fecha Creacion: 01/01/2017              
Modificacion: Se agegaron comentarios      
     1. Se agregó el campo convResultado para conversion de json a varchar       
     2. Se agregó el campo interpretacion      
  3. SE AGREGA CAMPO PARA REGISTRO Y FINALIZACION  DE RESULTADOS. JMUGA    
*******************************************************************************/              
CREATE PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultado]              
@IdOrdenResultadoAnalito uniqueidentifier,              
@Resultado varchar(max),              
@IdUsuario int,               
@idExamenMetodo int,               
@Observacion varchar(1000),              
@CodigoOpcion varchar(10),      
@convResultado varchar(max),      
@interpretacion varchar(max)=null,    
@RegistraryFinalizar int= null      
AS              
BEGIN              
 declare @idOrdenExamen varchar(36)              
 declare @validado int              
 declare @estadoE int              
               
 select @idOrdenExamen=idOrdenExamen from OrdenResultadoAnalito where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito              
 select @validado=validado,@estadoE=estatusE from OrdenExamen where idOrdenExamen = @idOrdenExamen              
            
 if @estadoE=7              
 begin              
  update OrdenExamen set estatusE=8,ingresado=1,fechaIngreso=GETDATE(),idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo where idOrdenExamen=@idOrdenExamen              
              
  Update OrdenResultadoAnalito               
  set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = GETDATE(), codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion            
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito         
  --    
  if @RegistraryFinalizar = 1    
    UPDATE OrdenExamen       
    SET estatusE = 10,    
     idUsuarioEdicion = @IdUsuario,    
     fechaEdicion = GETDATE()      
    WHERE idOrdenExamen = @idOrdenExamen      
  --         
 end              
              
 if @estadoE=8              
 begin              
  update OrdenExamen set fechaIngEdicion=GETDATE(),idUsuarioIngEdicion=@IdUsuario,idExamenMetodo = @idExamenMetodo where idOrdenExamen=@idOrdenExamen              
              
  Update OrdenResultadoAnalito               
  set resultado = @Resultado,observacion = @Observacion,idUsuarioEdicion = @IdUsuario,fechaEdicion = GETDATE(), codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion               
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito              
 end              
               
 if @estadoE=9              
 begin              
  update OrdenExamen set validado=null,fechaValidado=null,idUsuarioValidado=null,conforme=null, motivoNoConforme=null,              
  fechaIngEdicion=GETDATE(),idUsuarioIngEdicion=@IdUsuario,idExamenMetodo = @idExamenMetodo               
  where idOrdenExamen=@idOrdenExamen              
                
  Update OrdenResultadoAnalito               
  set resultado = @Resultado,observacion = @Observacion,idUsuarioEdicion = @IdUsuario,fechaEdicion = GETDATE(), codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion               
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito              
 end            
  if @estadoE = 11            
  begin            
  update OrdenExamen set fechaEdicion=GETDATE(),idUsuarioEdicion=@IdUsuario, estatusSol=0             
  where idOrdenExamen=@idOrdenExamen              
  ---Insertamos un nuevo registro a la tabla ordenresultadoanalito            
              
 declare @idAnalito varchar(36)               
 declare @idSecuen int            
 declare @orden int            
 declare @nuevSecuen int   
        
  select @idOrdenExamen = idOrdenExamen,@idAnalito= idAnalito, @idSecuen= MAX(idSecuen), @orden =orden             
  from OrdenResultadoAnalito              
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito            
  group by idOrdenExamen,idAnalito,idSecuen,orden            
            
  set @nuevSecuen = @idSecuen + 1            
              
  insert into OrdenResultadoAnalito values(@IdOrdenResultadoAnalito, @idOrdenExamen,@idAnalito,@nuevSecuen,@orden,@CodigoOpcion,            
           @Resultado,@Observacion,1,GETDATE(),@IdUsuario,GETDATE(),@IdUsuario,@convResultado,@interpretacion)            
              
 --update OrdenResultadoAnalito set estado = 0 where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito and idSecuen = @idSecuen              
              
  end                     
END


pruebas
/*******************************************************************************            
Descripcion: Registra los resultados de la prueba ejecutada.            
Creado por: Terceros            
Fecha Creacion: 01/01/2017            
Modificacion: Se agegaron comentarios    
     1. Se agregó el campo convResultado para conversion de json a varchar     
     2. Se agregó el campo interpretacion    
  3. SE AGREGA CAMPO PARA REGISTRO Y FINALIZACION  DE RESULTADOS. JMUGA  
*******************************************************************************/            
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultado]            
@IdOrdenResultadoAnalito uniqueidentifier,            
@Resultado varchar(max),            
@IdUsuario int,             
@idExamenMetodo int,             
@Observacion varchar(1000),            
@CodigoOpcion varchar(10),    
@convResultado varchar(max),    
@interpretacion varchar(max)=null,  
@RegistraryFinalizar int= null    
AS            
BEGIN            
 declare @idOrdenExamen varchar(36)            
 declare @validado int            
 declare @estadoE int            
             
 select @idOrdenExamen=idOrdenExamen from OrdenResultadoAnalito where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito            
 select @validado=validado,@estadoE=estatusE from OrdenExamen where idOrdenExamen = @idOrdenExamen            
          
 if @estadoE=7            
 begin            
  update OrdenExamen set estatusE=8,ingresado=1,fechaIngreso=GETDATE(),idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo where idOrdenExamen=@idOrdenExamen            
            
  Update OrdenResultadoAnalito             
  set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = GETDATE(), codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion          
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito       
  --  
  if @RegistraryFinalizar = 1  
    UPDATE OrdenExamen     
    SET estatusE = 10,  
	 fechaIngEdicion = getdate(),
	 idUsuarioIngEdicion = @IdUsuario,
     idUsuarioEdicion = @IdUsuario,  
     fechaEdicion = GETDATE()    
    WHERE idOrdenExamen = @idOrdenExamen    
  --       
 end            
            
 if @estadoE=8            
 begin            
  update OrdenExamen set fechaIngEdicion=GETDATE(),idUsuarioIngEdicion=@IdUsuario,idExamenMetodo = @idExamenMetodo where idOrdenExamen=@idOrdenExamen            
            
  Update OrdenResultadoAnalito             
  set resultado = @Resultado,observacion = @Observacion,idUsuarioEdicion = @IdUsuario,fechaEdicion = GETDATE(), codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion             
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito            
 end            
             
 if @estadoE=9            
 begin            
  update OrdenExamen set validado=null,fechaValidado=null,idUsuarioValidado=null,conforme=null, motivoNoConforme=null,            
  fechaIngEdicion=GETDATE(),idUsuarioIngEdicion=@IdUsuario,idExamenMetodo = @idExamenMetodo             
  where idOrdenExamen=@idOrdenExamen            
              
  Update OrdenResultadoAnalito             
  set resultado = @Resultado,observacion = @Observacion,idUsuarioEdicion = @IdUsuario,fechaEdicion = GETDATE(), codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion             
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito            
 end          
  if @estadoE = 11          
  begin          
  update OrdenExamen set fechaEdicion=GETDATE(),idUsuarioEdicion=@IdUsuario, estatusSol=0           
  where idOrdenExamen=@idOrdenExamen            
  ---Insertamos un nuevo registro a la tabla ordenresultadoanalito          
            
 declare @idAnalito varchar(36)             
 declare @idSecuen int          
 declare @orden int          
 declare @nuevSecuen int          
             
  select @idOrdenExamen = idOrdenExamen,@idAnalito= idAnalito, @idSecuen= MAX(idSecuen), @orden =orden           
  from OrdenResultadoAnalito            
  where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito          
  group by idOrdenExamen,idAnalito,idSecuen,orden          
          
  set @nuevSecuen = @idSecuen + 1          
            
  insert into OrdenResultadoAnalito values(@IdOrdenResultadoAnalito, @idOrdenExamen,@idAnalito,@nuevSecuen,@orden,@CodigoOpcion,          
           @Resultado,@Observacion,1,GETDATE(),@IdUsuario,GETDATE(),@IdUsuario,@convResultado,@interpretacion)          
            
 --update OrdenResultadoAnalito set estado = 0 where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito and idSecuen = @idSecuen            
            
  end                 
END

ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesMASED                   
@Estado int                  
AS                  
BEGIN                  
SET NOCOUNT ON                  
                  
SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,                  
  sNombres = p.nombres,                   
  cCodMuestr = mased.codigoLineal   ,              
  cCodpacien = p.idPaciente   ,            
  cCodPrueba = oe.idExamen    ,      
  kit = mased.tipoMetodo     ,mased.fechaRegistro 
FROM OrdenExamen oe (nolock)                 
inner join                 
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal                
inner join orden o(nolock) on o.idOrden = oe.idOrden                
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente                
WHERE mased.Estado = @Estado    and mased.codigoLineal = 000000012767    
order by mased.fechaRegistro desc        
END


pNLS_OrdenIngresoResultadosAPUsuario


/*******************************************************************************    
Descripcion: 

informacion de los resultados de las pruebas para validar el mismo.    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Modificacion: Se agegaron comentarios   
exec pNLS_OrdenIngresoResultadosAPUsuario 72,10,0,1,60849620-20CC-4268-ABCC-E0CF40494459,BE963E23-8DE5-40E8-9F27-24563BA84597,991   
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLS_OrdenIngresoResultadosAPUsuario]     
@IdUsuario int,     
@IdAreaProcesamiento int,    
@EdadPaciente int,     
@GeneroPaciente int,    
@IdOrden uniqueidentifier,    
@IdOrdenExamen uniqueidentifier,   
@IdLaboratorioUsuario int    
AS    
BEGIN    
SET NOCOUNT ON    
declare @IdUsuario int,     
@IdAreaProcesamiento int,    
@EdadPaciente int,     
@GeneroPaciente int,    
@IdOrden uniqueidentifier,    
@IdOrdenExamen uniqueidentifier,   
@IdLaboratorioUsuario int 

set @IdUsuario = 72    
set @IdAreaProcesamiento = 10
set @EdadPaciente = 33
set @GeneroPaciente = 2  
set @IdOrden  = 4ABF46DC-9AD7-4D06-98BA-FB0A615D4E36
set @IdOrdenExamen = 4B35B779-89D3-4ADE-A565-8665AE30EE3D
set @IdLaboratorioUsuario = 995
 select distinct oe.idOrdenExamen, oe.estatusE, ora.idOrdenResultadoAnalito, ora.resultado, oe.ingresado, oe.validado, --oe.liberado,     
 oe.idExamenMetodo, ora.observacion, e.idExamen,a.idAnalito, omr.idOrdenMaterial,     
 om.fechaColeccion, om.horaColeccion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP,     
 e.nombre as Examen,a.nombre as Analito, a.tipo TipoAnalito, uni.glosa unidad,     
 av.glosa ValorNormal,av.valorInferior, av.valorSuperior,     
 enf.nombre as nombreEnfermedad,    
 tm.idTipoMuestra, tm.nombre nombreTipoMuestra, m.idMaterial, m.volumen, pre.idPresentacion,     
 pre.glosa nombrePresentacion,r.idReactivo, r.glosa  nombreReactivo, mc.idMuestraCod, mc.codificacion, oe.motivoNoConforme,ea.ordenAnalito, oe.codigoExamen CodigoBarra,e.descripcion    
 from Examen e (nolock)    
 inner join ExamenAnalito ea (nolock) on e.idExamen=ea.idExamen    
 inner join Analito a (nolock) on a.idAnalito=ea.idAnalito     
 inner join OrdenExamen oe (nolock) on oe.idExamen = e.idExamen and oe.idExamen=ea.idExamen   
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad     
 inner join OrdenResultadoAnalito ora (nolock) on ora.idAnalito = a.idAnalito and ora.idAnalito=ea.idAnalito    and ora.idOrdenExamen = oe.idOrdenExamen     
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oeom.idOrdenExamen = oe.idOrdenExamen and oeom.idOrdenExamen=ora.idOrdenExamen  
 inner join OrdenMuestra om (nolock) on om.idOrdenMuestra = oeom.idOrdenMuestra and om.idOrden=oe.idOrden     
 inner join OrdenMaterial oma (nolock) on oma.idOrden=oe.idOrden and oma.idOrden=om.idOrden and oma.idOrdenMuestra = om.idOrdenMuestra     
 and oe.idOrdenExamen = oma.idOrdenExamen and oma.idOrdenExamen=oeom.idOrdenExamen and oma.idOrdenExamen=ora.idOrdenExamen and oeom.idOrdenMuestra=oma.idOrdenMuestra    
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=oma.idOrden and omr.idOrden=om.idOrden    
 and omr.idOrden=oe.idOrden      
 inner join ListaDetalle uni (nolock) on uni.idLista=2 and uni.idDetalleLista=a.idListaUnidad    
 left join AnalitoValorNormal av (nolock) on av.idAnalito=a.idAnalito and     
 ((a.tipo = 1 and av.grupoGenero = @GeneroPaciente) or (a.tipo = 3))    
-- ((a.tipo = 1 and av.grupoGenero = @GeneroPaciente and @EdadPaciente <= edadSuperior and @EdadPaciente >= edadInferior) or (a.tipo = 3))    
 inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen      
 inner join AreaProcesamiento ap (nolock) on ap.idAreaProcesamiento = ape.idAreaProcesamiento     
 inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra    
 inner join Material m (nolock) on m.idMaterial = oma.idMaterial     
 inner join Presentacion pre (nolock) on pre.idPresentacion = m.idPresentacion     
 inner join Reactivo r (nolock) on r.idReactivo = m.idReactivo    
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod    
 INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino    
 where a.estado=1 and enf.estado=1 and ora.estado = 1 and omr.estatus = 3 and omr.estado = 1 and ea.estado=1 and om.estado=1 and oma.estado=1     
 and omr.conformeP = 1   
 AND ((@IdLaboratorioUsuario=991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento where idLaboratorio = 1) or (OMR.idLaboratorioDestino = @IdLaboratorioUsuario)))   
 and oe.idOrden = @IdOrden
 and oe.idordenExamen = @IdOrdenExamen and ape.idAreaProcesamiento = @IdAreaProcesamiento and oe.estado = 1 and om.estado = 1     
 order by ea.ordenAnalito    
END



--------------------------


pNLU_OrdenMuestraRecepcionValidarMasivo
select * from establecimiento where nombre like %VTS%
select * from usuario where login = macuna
declare @w varchar(250)
Exec pNLU_OrdenMuestraRecepcionValidarMasivo 111,123999AAAKR,996,0,@w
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
Declare @TempOrdenValidacion table (idOrdenMuestraRecepcion uniqueidentifier, codificacion varchar(50),idExamen uniqueidentifier, idPaciente uniqueidentifier, codigoLineal varchar(12))  
Insert into @TempOrdenValidacion  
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
   and omr.idOrdenMaterial = oma.idOrdenMaterial AND   omr.estado = 1 and omr.estatusP=5  and conformeR = 1 and omr.idLaboratorioDestino = @idEstablecimiento     
    where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)  
 --    
 if Exists(select 1 from @TempOrdenValidacion)          
 Begin          
 --        
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50) , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier       
 , @ccodificacionlineal varchar(12)    
 DECLARE cMuestras CURSOR FOR          
 select idOrdenMuestraRecepcion,    
  codificacion ,    
  idexamen,    
  idPaciente ,    
  codigoLineal    
 from @TempOrdenValidacion  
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null      
  Begin      
  print 10   
 if @metodoKit > 0  
    insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)      
    values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())      
  End      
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
 set  @Resultado = (SELECT STUFF((           select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre
 + ,  + @Estado  + ,  + isNull(@HistPacienteExamen,)          
 from Orden o inner join OrdenMuestra om on o.idOrden = om.idOrden        
 inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1        
 inner join Paciente p on o.idPaciente = p.idPaciente        
 inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento        
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)  FOR XML PATH()),1,1, ))         
        
 if @Resultado is null        
  set @Resultado = ,+@codificacion+,,,,Muestra no existe        
        
select @Resultado         
End





pNLU_OrdenMuestraRecepcionyValidacionMasivo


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
Declare @TempOrdenRecepcionyValidacion table (idOrdenMuestraRecepcion uniqueidentifier, codificacion varchar(50),idExamen uniqueidentifier, idPaciente uniqueidentifier, codigoLineal varchar(12))  
Insert into @TempOrdenRecepcionyValidacion  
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
 ----      
 if Exists(select 1 from @TempOrdenRecepcionyValidacion )         
 Begin          
 --        
 print 1    
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50)    , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier   , @ccodificacionlineal varchar(12)    
 DECLARE cMuestras CURSOR FOR          
 select  idOrdenMuestraRecepcion, codificacion , idexamen, idPaciente , codigoLineal    
  from @TempOrdenRecepcionyValidacion  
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
   SET    fechaRecepcionP     = GETDATE(),          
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null    
  Begin    
  print 4    
  print @ccodificacionlineal    
  print @Estado   
  if @metodoKit > 0  
   insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)    
   values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())    
  End    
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
 from Orden o (nolock) 
 inner join OrdenMuestra om (nolock) on o.idOrden = om.idOrden        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1        
 inner join Paciente p (nolock) on o.idPaciente = p.idPaciente        
 inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento        
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END) FOR XML PATH() ),1,1, ))        
     print @Resultado    
 print @Resultado    
 if @Resultado is null     
  set @Resultado = ,+@codificacion+,,,,,Muestra no existe        
        
 select @Resultado          
End 

208514

pNLU_OrdenMuestraRecepcionValidarMasivo
declare @l varchar(200)
Exec pNLU_OrdenMuestraRecepcionyValidacionMasivo 1957,208594,995,5,@l
select * from OrdenExamenMASED
select * from usuario where login = plope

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
Declare @TempOrdenRecepcionyValidacion table (idOrdenMuestraRecepcion uniqueidentifier, codificacion varchar(50),idExamen uniqueidentifier, idPaciente uniqueidentifier, codigoLineal varchar(12))    
Insert into @TempOrdenRecepcionyValidacion    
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
 ----        
 if Exists(select 1 from @TempOrdenRecepcionyValidacion )           
 Begin            
 --          
 print 1      
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50)    , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier   , @ccodificacionlineal varchar(12)      
 DECLARE cMuestras CURSOR FOR            
 select  idOrdenMuestraRecepcion, codificacion , idexamen, idPaciente , codigoLineal from @TempOrdenRecepcionyValidacion    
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
   SET    fechaRecepcionP     = GETDATE(),            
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null      
  Begin      
  print 4      
  print @ccodificacionlineal      
  print @Estado     
	  --if @metodoKit > 0    
	  -- insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)      
	  -- values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())      
  End      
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
and o.fecharegistro = (Select Max(fechaRegistro) from Orden (nolock) where idpaciente = @idPaciente and estado = 1)        
and (select count(1) from orden (nolock) where idpaciente = @idPaciente and estado = 1) > 1    
 --        
 print estado:      
 print @Estado      
 print @HistPacienteExamen      
 print @HistPacienteExamen      
 set  @Resultado = (SELECT STUFF((            
 select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado + ,  + isNull(@HistPacienteExamen,)        
 from Orden o (nolock)   
 inner join OrdenMuestra om (nolock) on o.idOrden = om.idOrden          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1          
 inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
 inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento          
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END) FOR XML PATH() ),1,1, ))          
     print @Resultado      
 print @Resultado      
 if @Resultado is null       
  set @Resultado = ,+@codificacion+,,,,,Muestra no existe          
          
 select @Resultado            
End   
Go
/*******************************************************************************                    
Descripcion: Registra la validacion de la muestra en Labortorio de manera masiva            
Creado por: Juan Muga            
Fecha Creacion: 13/08/2019            
*******************************************************************************/          
Alter Procedure pNLU_OrdenMuestraRecepcionValidarMasivo                      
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
Declare @TempOrdenValidacion table (idOrdenMuestraRecepcion uniqueidentifier, codificacion varchar(50),idExamen uniqueidentifier, idPaciente uniqueidentifier, codigoLineal varchar(12))    
Insert into @TempOrdenValidacion    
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
   and omr.idOrdenMaterial = oma.idOrdenMaterial AND   omr.estado = 1 and omr.estatusP=5  and conformeR = 1 and omr.idLaboratorioDestino = @idEstablecimiento       
    where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)    
 --      
 if Exists(select 1 from @TempOrdenValidacion)            
 Begin            
 --          
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50) , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier         
 , @ccodificacionlineal varchar(12)      
 DECLARE cMuestras CURSOR FOR            
 select idOrdenMuestraRecepcion,      
  codificacion ,      
  idexamen,      
  idPaciente ,      
  codigoLineal      
 from @TempOrdenValidacion    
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null        
  Begin        
  print 10     
	  --if @metodoKit > 0    
		--insert into OrdenExamenMASED (codigoLineal,tipoMetodo,estado,idUsuarioRegistro,fechaRegistro)        
		--values (@ccodificacionlineal,cast(@metodoKit as int),1,@idUsuario,getdate())        
  End        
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
and o.fecharegistro = (Select Max(fechaRegistro) from Orden (nolock) where idpaciente = @idPaciente and estado = 1)       
and (select count(1) from orden (nolock) where idpaciente = @idPaciente and estado = 1) > 1      
----      
--select * from paciente where nroDocumento = 33404840      
--select * from orden where idpaciente = ABA6D8CD-5500-43A5-BD49-D1A34E1C3494      
--Select Max(fechaRegistro) from Orden where idpaciente = ABA6D8CD-5500-43A5-BD49-D1A34E1C3494 and estado = 1      
--      
 set  @Resultado = (SELECT STUFF((select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado  + ,  + isNull(@HistPacienteExamen,)            
 from Orden o (nolock)
 inner join OrdenMuestra om (nolock) on o.idOrden = om.idOrden          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1          
 inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
 inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento          
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)  FOR XML PATH()),1,1, ))           
          
 if @Resultado is null          
  set @Resultado = ,+@codificacion+,,,,Muestra no existe          
          
select @Resultado           
End

select * from OrdenExamenMASED

select * from establecimiento where nombre like %la libertad%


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
Declare @TempOrdenRecepcionyValidacion table (idOrdenMuestraRecepcion uniqueidentifier, codificacion varchar(50),idExamen uniqueidentifier, idPaciente uniqueidentifier, codigoLineal varchar(12))        
Insert into @TempOrdenRecepcionyValidacion        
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
 ----            
 if Exists(select 1 from @TempOrdenRecepcionyValidacion )               
 Begin                
 --              
 print 1          
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50)    , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier   , @ccodificacionlineal varchar(12)          
 DECLARE cMuestras CURSOR FOR                
 select  idOrdenMuestraRecepcion, codificacion , idexamen, idPaciente , codigoLineal from @TempOrdenRecepcionyValidacion        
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
   SET    fechaRecepcionP     = GETDATE(),                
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null          
  Begin          
	print 4          
	print @ccodificacionlineal          
	print @Estado         
    if @metodoKit > 0        
		insert into OrdenExamenMASED (codigoLineal,tipoMetodo,idUsuarioRegistro,fechaRegistro,estado)          
		values (@ccodificacionlineal,cast(@metodoKit as int),@idUsuario,getdate(),1)          
  End          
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
and o.fecharegistro = (Select Max(fechaRegistro) from Orden (nolock) where idpaciente = @idPaciente and estado = 1)            
and (select count(1) from orden (nolock) where idpaciente = @idPaciente and estado = 1) > 1        
 --            
 print estado:          
 print @Estado          
 print @HistPacienteExamen          
 print @HistPacienteExamen          
 set  @Resultado = (SELECT STUFF((                
 select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado + ,  + isNull(@HistPacienteExamen,)            
 from Orden o (nolock)       
 inner join OrdenMuestra om (nolock) on o.idOrden = om.idOrden              
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1              
 inner join Paciente p (nolock) on o.idPaciente = p.idPaciente              
 inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento              
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END) FOR XML PATH() ),1,1, ))              
     print @Resultado          
 print @Resultado          
 if @Resultado is null           
  set @Resultado = ,+@codificacion+,,,,,Muestra no existe              
              
 select @Resultado                
End 



---
---


/*******************************************************************************                        
Descripcion: Registra la validacion de la muestra en Labortorio de manera masiva                
Creado por: Juan Muga                
Fecha Creacion: 13/08/2019                
*******************************************************************************/              
Alter Procedure pNLU_OrdenMuestraRecepcionValidarMasivo                          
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
Declare @TempOrdenValidacion table (idOrdenMuestraRecepcion uniqueidentifier, codificacion varchar(50),idExamen uniqueidentifier, idPaciente uniqueidentifier, codigoLineal varchar(12))        
Insert into @TempOrdenValidacion        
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
   and omr.idOrdenMaterial = oma.idOrdenMaterial AND   omr.estado = 1 and omr.estatusP=5  and conformeR = 1 and omr.idLaboratorioDestino = @idEstablecimiento           
    where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)        
 --          
 if Exists(select 1 from @TempOrdenValidacion)                
 Begin                
 --              
 DECLARE @cidOrdenMuestraRecepcion uniqueidentifier, @ccodificacion varchar(50) , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier             
 , @ccodificacionlineal varchar(12)          
 DECLARE cMuestras CURSOR FOR                
 select idOrdenMuestraRecepcion,          
  codificacion ,          
  idexamen,          
  idPaciente ,          
  codigoLineal          
 from @TempOrdenValidacion        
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
  if LEN(ISNULL(@metodoKit, )) > 0 and @ccodificacionlineal is not null            
  Begin            
  print 10         
  if @metodoKit > 0        
	  insert into OrdenExamenMASED (codigoLineal,tipoMetodo,idUsuarioRegistro,fechaRegistro,estado)            
	  values (@ccodificacionlineal,cast(@metodoKit as int),@idUsuario,getdate(),1)            
  End            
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
and o.fecharegistro = (Select Max(fechaRegistro) from Orden (nolock) where idpaciente = @idPaciente and estado = 1)           
and (select count(1) from orden (nolock) where idpaciente = @idPaciente and estado = 1) > 1          
----          
--select * from paciente where nroDocumento = 33404840          
--select * from orden where idpaciente = ABA6D8CD-5500-43A5-BD49-D1A34E1C3494          
--Select Max(fechaRegistro) from Orden where idpaciente = ABA6D8CD-5500-43A5-BD49-D1A34E1C3494 and estado = 1          
--          
 set  @Resultado = (SELECT STUFF((select | + isnull(codigoLineal,) + ,  + mc.codificacion + ,  + (isnull(p.apellidoPaterno,) +   + isnull(p.apellidoMaterno,) +   + isnull(p.nombres,)) + ,  + p.nroDocumento + ,  + e.nombre + ,  + @Estado  + ,  + isNull(@HistPacienteExamen,)                
 from Orden o (nolock)    
 inner join OrdenMuestra om (nolock) on o.idOrden = om.idOrden              
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1              
 inner join Paciente p (nolock) on o.idPaciente = p.idPaciente              
 inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento              
 where mc.codificacion = @codificacion or mc.codigoLineal = (CASE WHEN ISNUMERIC(@codificacion + .e0) = 1 THEN Convert(int,@codificacion) END)  FOR XML PATH()),1,1, ))               
              
 if @Resultado is null              
  set @Resultado = ,+@codificacion+,,,,Muestra no existe              
              
select @Resultado               
End
----------------------------
/*
Inicio de pruebas produccion.
*/

exec pNLS_MuestrasPendientesMASED 1
pNLU_EstadoOrdenExamenMASED

ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesMASED             
@Estado int            
AS            
BEGIN            
SET NOCOUNT ON            
            
SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,            
  sNombres = p.nombres,             
  cCodMuestr = mased.codigoLineal   ,        
  cCodpacien = p.idPaciente   ,      
  cCodPrueba = oe.idExamen    ,mased.fechaRegistro,
  kit = mased.tipoMetodo
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE mased.Estado = @Estado-- and mased.codigoLineal = 000000213078  
order by mased.fechaRegistro desc  
END

SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,            
  sNombres = p.nombres,             
  cCodMuestr = mased.codigoLineal   ,        
  cCodpacien = p.idPaciente   ,      
  cCodPrueba = oe.idExamen    ,mased.fechaRegistro,
  kit = mased.tipoMetodo, oe.estatusE
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE mased.Estado = 1 
and oe.estatusE = 7 
and mased.codigoLineal = 218972 

SELECT Apellidos = p.apellidoMaterno + + p.apellidoPaterno,            
  sNombres = p.nombres,             
  cCodMuestr = mased.codigoLineal   ,        
  cCodpacien = p.idPaciente   ,      
  cCodPrueba = oe.idExamen    ,mased.fechaRegistro  
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE mased.Estado = 1    --and mased.codigoLineal = 218972 
and oe.estatusE = 7  
and mased.kit
order by mased.fechaRegistro desc  

Update OrdenExamenMASED
set tipoMetodo = '5'
where codigoLineal = '000000012767'
select * from OrdenExamenMASED 
where --tipoMetodo = 0
codigoLineal = 217759
estado = 1
Insert into OrdenExamenMASED
select '000000216406','5',2431,getdate(),1,null

Insert into OrdenExamenMASED
select '000000216407','5',2431,getdate(),1,null

Insert into OrdenExamenMASED
select '000000216408','5',2431,getdate(),1,null

Insert into OrdenExamenMASED
select '000000216409','5',2431,getdate(),1,null

Insert into OrdenExamenMASED
select '000000216410','5',2431,getdate(),1,null

Insert into OrdenExamenMASED
select '000000216520','5',2431,getdate(),1,null

Insert into OrdenExamenMASED
select '000000270282','4',2431,getdate(),1,null

select * from OrdenResultadoAnalito where observacion = 'MASED'
Update OrdenExamen set estatusE = 7 where idORdenExamen = 68338C6A-3375-4940-A4C9-EDFA86B49202
Update OrdenResultadoAnalito set resultado = null,convResultado = null where idordenResultadoAnalito = E53AB93D-D5A5-4DDF-8F95-C19DD5336B3E
pNLS_TramaOrdenAnalitoResultadobyCodigoExamen

/*******************************************************************************                          
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                  
Creado por: Juan Muga.                
Fecha Creacion: 28/06/2019                    
*******************************************************************************/                
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamen         000000213078,C5F591F3-C858-42CA-8CC8-32B42972F13B      
drop Procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamen]                
@codigoExamen VARCHAR(100)    ,      
@idExamen varchar(100)        
AS                          
BEGIN                  
--               
select oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado     
from ordenexamen (nolock) oe              
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen                
inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden    
inner join OrdenExamenOrdenMuestra (nolock) oexom on oe.idOrdenExamen = oexom.idOrdenExamen  
inner join OrdenMuestra (nolock) om on om.idOrdenMuestra = oexom.idOrdenMuestra          
inner join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod         
where oe.codigoExamen = @codigoExamen    and oe.idExamen = @idExamen        
and ora.estado = 1           
and ora.resultado is null    
and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)    
--and (omr.idUsuarioValidarMuestra in (111,1299,1300))    
and ora.fechaRegistro = (select max(ora2.fechaRegistro) from ordenexamen (nolock) oe2              
      inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen             
      inner join OrdenExamenOrdenMuestra (nolock) oexom2 on oe2.idOrdenExamen = oexom2.idOrdenExamen          
      inner join OrdenMuestra (nolock) om2 on om2.idOrdenMuestra = oexom2.idOrdenMuestra          
      inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod           
      where oe.codigoExamen = @codigoExamen and oe2.idExamen = @idExamen)      
End

2020-07-16 15:22:30.027
2020-07-16 15:22:30.027
2020-07-16 15:22:30.027

/*******************************************************************************                          
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                  
Creado por: Juan Muga.                
Fecha Creacion: 28/06/2019                    
*******************************************************************************/                
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamen         000000000003,D4FB24CD-8A2E-4BB5-BEA3-6DE8A30E22EE      
CREATE Procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamen]                
@codigoExamen VARCHAR(100)    ,      
@idExamen varchar(100)        
AS                          
BEGIN                  
--               
select oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado         
from ordenexamen (nolock) oe              
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen                
inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden    
where oe.codigoExamen = @codigoExamen    and oe.idExamen = @idExamen          
and ora.estado = 1           
and ora.resultado is null    
and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)    
--and (omr.idUsuarioValidarMuestra in (111,1299,1300))    
and ora.fechaRegistro = (select max(ora2.fechaRegistro) from ordenexamen (nolock) oe2              
      inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen             
      inner join OrdenExamenOrdenMuestra (nolock) oexom2 on oe2.idOrdenExamen = oexom2.idOrdenExamen          
      inner join OrdenMuestra (nolock) om2 on om2.idOrdenMuestra = oexom2.idOrdenMuestra          
      inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod           
      where oe2.codigoExamen = @codigoExamen and oe2.idexamen = @idExamen )      
End



/*******************************************************************************    
Descripcion: actualiza estados informacion de las muestras pendientes de ejecución.    
Creado por: Terceros    
Fecha Creacion: 26/08/2019    
Modificacion: Se agegaron comentarios    
*******************************************************************************/    
CREATE PROCEDURE pNLU_EstadoOrdenExamenMASED  
@codigoLineal varchar(12),    
@Estado int    
AS    
BEGIN    
SET NOCOUNT ON    
    
UPDATE OrdenExamenMASED  
SET estado = @Estado,    
 fechaEdicion = Getdate()    
where codigoLineal = @codigoLineal    
    
END 

Alter table OrdenExamenMased add fechaEdicion datetime


select * from OrdenExamenMased where estado = 1
order by fechaRegistro desc

Update OrdenExamenMased
set estado = -1
where codigoLineal in (
select 
mased.codigoLineal
from 
OrdenExamenMASED mased
inner join ordenexamen oe on oe.codigoExamen = mased.codigoLineal
where oe.EstatusE = 11
and mased.estado = 1)

select * from examen where idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D')
select * from ordenexamen where codigoExamen = '000000262417'
select * from OrdenExamenMASED where codigoLineal = '000000262417'
select 
mased.*, oe.estatusE
from 
OrdenExamenMASED mased
inner join ordenexamen oe on oe.codigoExamen = mased.codigoLineal
where mased.codigoLineal in ('000000262417')

select * from OrdenExamen where codigoExamen = 262658
select 
mased.*, oe.estatusE
from 
OrdenExamenCOBAS mased
inner join ordenexamen oe on oe.codigoExamen = mased.IdOrdenExamenCOBAS
where oe.estatusE = 7
and mased.estado = 1
and not exists()
--and fechaactualizacion <= getdate()-20
order by fechaCreacion desc


select getdate()-20

Update OrdenExamenCobas
set estado = -1
Where idOrdenExamenCOBAS in (
select 
mased.idOrdenExamenCOBAS
from 
OrdenExamenCOBAS mased
inner join ordenexamen oe on oe.codigoExamen = mased.IdOrdenExamenCOBAS
where oe.estatusE = 7
and mased.estado = 1
and fechaactualizacion <= getdate()-20)





select 
mased.idOrdenExamenCOBAS,mased.estado,oe.*
from 
OrdenExamenCOBAS mased
inner join ordenexamen oe on oe.codigoExamen = mased.IdOrdenExamenCOBAS
where oe.estatusE = 11
and mased.estado = 1
and fechaactualizacion <= getdate()-20

select * from ordenExamenMased where codigoLineal = '000000191183'

Update OrdenExamenMASED set estado = -1 where codigoLineal in (
select codigoExamen from 
OrdenExamen where
codigoExamen in (
select codigoLineal from OrdenExamenMAsed where estado = 1
)
and estatusE in(9,10,11))
pNLS_MuestrasPendientesMASED

select * 
from 
OrdenExamen where
codigoExamen in (select codigoLineal from OrdenExamenMAsed where estado = 1)
and estatusE in(9,10,11)

exec pNLS_MuestrasPendientesMASED 1
ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesMASED             
@Estado int            
AS            
BEGIN            
SET NOCOUNT ON            
            
SELECT Apellidos = p.apellidoMaterno + ' ' + p.apellidoPaterno,            
  sNombres = p.nombres,             
  cCodMuestr = mased.codigoLineal   ,        
  cCodpacien = p.idPaciente   ,      
  cCodPrueba = oe.idExamen    ,kit	= mased.tipoMetodo
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE mased.Estado = @Estado
and oe.estatusE = 7  
--and mased.codigolineal = 217740
order by mased.codigoLineal desc  
END

select * from ordenexamenmased where codigolineal in('000000429617',
'000000429619','000000429621','000000429622','000000429623','000000429625','000000429629','000000429630','000000429631','000000429634','000000429635',
'000000429637','000000429640','000000429641','000000429643','000000429644','000000429645','000000429648','000000429649','000000429651','000000429652',
'000000429653','000000429655','000000429657','000000429659','000000429660','000000429661','000000429662','000000429663','000000429664','000000429665','000000429667',
'000000429668','000000429670','000000429671','000000429672','000000429673','000000429676','000000429677','000000429678','000000429679','000000429680','000000429681','000000429682',
'000000429683','000000429684','000000429686','000000429688','000000429689','000000429690','000000429692','000000429694','000000429696','000000429697','000000429698','000000429699',
'000000429700','000000429701','000000429702','000000429703','000000429705','000000429707','000000429708','000000429709','000000429710','000000429711','000000429712','000000429821',
'000000429824','000000429825','000000429827','000000429829','000000429832','000000429835','000000429836','000000429838','000000429839','000000429841','000000429842','000000429843','000000429847',
'000000429848','000000429851','000000429854','000000429855','000000429856','000000429858','000000429860','000000429863','000000429864','000000429867')

Update ordenexamenmased set estado = 1 where codigolineal in('000000429617',
'000000429619','000000429621','000000429622','000000429623','000000429625','000000429629','000000429630','000000429631','000000429634','000000429635',
'000000429637','000000429640','000000429641','000000429643','000000429644','000000429645','000000429648','000000429649','000000429651','000000429652',
'000000429653','000000429655','000000429657','000000429659','000000429660','000000429661','000000429662','000000429663','000000429664','000000429665','000000429667',
'000000429668','000000429670','000000429671','000000429672','000000429673','000000429676','000000429677','000000429678','000000429679','000000429680','000000429681','000000429682',
'000000429683','000000429684','000000429686','000000429688','000000429689','000000429690','000000429692','000000429694','000000429696','000000429697','000000429698','000000429699',
'000000429700','000000429701','000000429702','000000429703','000000429705','000000429707','000000429708','000000429709','000000429710','000000429711','000000429712','000000429821',
'000000429824','000000429825','000000429827','000000429829','000000429832','000000429835','000000429836','000000429838','000000429839','000000429841','000000429842','000000429843','000000429847',
'000000429848','000000429851','000000429854','000000429855','000000429856','000000429858','000000429860','000000429863','000000429864','000000429867')

select * from ordenExamenMASED where codigoLineal in (
334170,334171,334172,334173,334174,334175,334176,334177,334178,334179,334180,334535,334182,334183,334184,333799,333800,333801,333802,333803,333804,
333805,333806,333807,333808,333809,333810,333811,333812,333813,333814,333815,333816,333817,333818,333945,333946,333947,333948,333949,333950,333951,
333952,333953,333954,333955,333956,333957,333958,333959,333960,333961,333962,333963,333964,333965,333966,333967,333968,333969,333970,333971,333972,
333973,333974,334009,334010,334011,334012,334046,334047,334048,334049,334050,334051,334052,334053,334054,334055,334056,334057,334058,334059,334060,
334061,334062,334063,334064,334065,334066,334067)

Update OrdenExamenMased set estado = 1 where codigoLineal in (429858)

select * from  OrdenExamenMased  where codigoLineal in (334982)
select * from ordenExamen where codigoExamen in (334982)
pNLU_OrdenResultadoAnalitoResultadoInterfaz

/*******************************************************************************                
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                
Creado por: Juan Muga                
Fecha Creacion: 02/09/2020  
*******************************************************************************/                
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfaz]                
@IdOrdenResultadoAnalito uniqueidentifier,                
@Resultado varchar(max),       
@idExamenMetodo int,                 
@Observacion varchar(1000),                
@CodigoOpcion varchar(10),        
@convResultado varchar(max),        
@interpretacion varchar(max)=null,      
@RegistraryFinalizar int= null  
AS                
BEGIN                
 declare @idOrdenExamen varchar(36)   
 declare @estadoE int                
 declare @IdUsuario int        
 --  
 select @idOrdenExamen=idOrdenExamen from OrdenResultadoAnalito where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito          
 Select @IdUsuario = idUsuarioRegistro from  Protocolo where codigoLineal = (Select codigoExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen)  
 select @estadoE=estatusE from OrdenExamen where idOrdenExamen = @idOrdenExamen              
 --  
 if Exists (Select '1' from  Protocolo where codigoLineal = (Select codigoExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen))  
 Begin  
  if @estadoE=7                
  begin                
   update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=GETDATE(),idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo   
   where idOrdenExamen=@idOrdenExamen          
   --                   
   Update OrdenResultadoAnalito                 
   set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = GETDATE(),   
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion              
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito           
   --      
  end      
 End  
END 


pNLS_MuestrasPendientesMASED
--05 09

ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesMASED               
@Estado int              
AS              
BEGIN              
SET NOCOUNT ON              
              
SELECT Apellidos = p.apellidoMaterno + ' ' + p.apellidoPaterno,              
  sNombres = p.nombres,               
  cCodMuestr = mased.codigoLineal   ,          
  cCodpacien = p.idPaciente   ,        
  cCodPrueba = oe.idExamen    ,kit = mased.tipoMetodo  
FROM OrdenExamen oe (nolock)             
inner join             
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal            
inner join orden o(nolock) on o.idOrden = oe.idOrden            
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente            
WHERE mased.Estado = 1  
and oe.estatusE = 7    
--and mased.codigolineal = 294995  
and not exists(select '1' from ordenmuestrarecepcion omr inner join ordenmuestrarecepcionrechazo omrr on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion
where omr.idOrden = o.idOrden)
and not exists(select '1' from ordenmuestrarecepcion omr inner join OrdenMuestraResultadoRechazo omrr on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion
where omr.idOrden = o.idOrden)
order by mased.codigoLineal desc    
END
000000293356
select * from ordenmuestrarecepcionrechazo
select * from OrdenMuestraResultadoRechazo



pNLU_OrdenResultadoAnalitoResultadoInterfaz

  
/*******************************************************************************                  
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                  
Creado por: Juan Muga                  
Fecha Creacion: 02/09/2020    
*******************************************************************************/                  
CREATE PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfaz]                  
@IdOrdenResultadoAnalito uniqueidentifier,                  
@Resultado varchar(max),         
@idExamenMetodo int,                   
@Observacion varchar(1000),                  
@CodigoOpcion varchar(10),          
@convResultado varchar(max),          
@interpretacion varchar(max)=null,        
@RegistraryFinalizar int= null    
AS                  
BEGIN                  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 declare @idOrdenExamen varchar(36)     
 declare @estadoE int                  
 declare @IdUsuario int          
 --    
 select @idOrdenExamen=idOrdenExamen from OrdenResultadoAnalito where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito            
 select @IdUsuario = idUsuarioRegistro from  Protocolo where codigoLineal = (Select codigoExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen)    
 select @estadoE=estatusE from OrdenExamen where idOrdenExamen = @idOrdenExamen                
 --    
 if Exists (Select '1' from  Protocolo where codigoLineal = (Select codigoExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen))    
 Begin    
  if @estadoE=7                  
  begin                  
  --
   Update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo     
   where idOrdenExamen=@idOrdenExamen            
   --                     
   Update OrdenResultadoAnalito                   
   set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = @GETDATE,     
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado, interpretacion = @interpretacion                
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito             
  --        
  end        
 End    
END   
select distinct * from ResultadoMasedCT where codigo = '000000276723'

select * from ResultadoMasedCT where codigo = '000000300933'
22
21574

Delete ResultadoMasedCT where IdResultadoMasedCT = 11072

select idResultadoMasedCT,* 
from ResultadoMasedCT
where codigo in (SELECT distinct codigo
				FROM ResultadoMasedCT
				GROUP BY codigo
				HAVING COUNT(*) > 1) 
order by codigo
and idResultadoMasedCT = 


select* from usuario where login = 'asalazar'
Update usuario set contrasenia = pwdencrypt('123')  where login = 'asalazar'







SELECT codigo--, COUNT(*)
FROM ResultadoMasedCT
GROUP BY codigo
HAVING COUNT(*) > 1


ALTER TABLE ResultadoMasedCT
ADD PRIMARY KEY (codigo);

Alter Table ResultadoMasedCT
Add IdResultadoMasedCT Int Identity(1, 1)

ALTER TABLE
  ResultadoMasedCT
ALTER COLUMN
  codigo
    VARCHAR(12) NOT NULL;


select * from usuario where idUsuario in (
select idUsuario from usuarioestablecimiento where idestablecimiento in(
select idEstablecimiento from establecimiento where codigoUnico = '00005965'))





select * from ResultadoMasedCT where IdResultadoMasedCT in(
2673,15511,17426,20618,22078,18870,13387,5490,10221,26024,6638,9687,2503,5708,17188,14491,16009,6289,1277,1741,1752,3964,26430,8938,14881,5626,20659,7764,19340,25035,25553,7476,9656,
7871,25568,10525,14662,12325,17315,12595,22244,10903,6038,9032,18608,20731,18134,19613,11872,14704,15183,16709,25599,12978,1950,3790,23158,3564,11865,16373,17092,6710,21441,15076,4182,
5103,5150,21214,18019,24069,23015,16880,8596,9741,14298,7749,25382,7942,9881,12297,18473,22790,13336,4514,16657,9075,26372,5198,15269,17312,17827,5917,15990,26800,2051,24185,22327,1127,
41,10586,20090,349,1976,2898,2089,11400,15945,9714,8204,15448,24900,10388,21411,953,24598,22986,25955,25231,670,12863,10767,191,26182,12469,8067,14323,8434,5408,7113,7798,666,791,1928,
16315,6628,9006,7308,17250,5207,15017,3561,17862,13478,23331,15205,251,17768,14746,1372,869,16260,1998,410,23732,17016,5039,5598,24740,26107,6853,609,25011,5783,26558,317,12768,4910,
1340,6327,23608,18986,2565,20254,8746,16137,3666,18290,24787,21337,7053,9413,17739,6420,14900,10800,5439,14729,8354,12555,1344,8149,12196,9911,12311,16259,9547,10135,22151,5916,2234,
6977,1117,12033,12355,19839,7933,25615,3582,22902,13217,2402,24063,17017,7123,22886,8237,25062,6480,4506,20105,6494,11438,18725,8257,25530,3721,17709,19950,1177,6804,18644,5122,18302,8112,
12264,13345,22591,23498,13303,5221,1059,10662,15347,566,4022,366,25220,10979,18803,25524,9732,11381,25338,4151,7117,597,16240,12945,21556,12112,13863,17116,16558,12069,308,18319,19159,
26655,20968,3285,577,23578,3466,6791,3219,19842,18562,15863,1418,7168,17992,17536,23053,2501,6148,667,6347,124,6180,16443,11724,11337,10173,15780,2456,20930,17266,8265,14301,5455,16418,
17506,8403,10449,5753,8713,3409,445,21006,22181,8453,8014,16063,20729,4229,10546,2735,19722,15156,6696,22477,11969,20520,11055,15804,24332,3864,8857,14827,4664,26338,24018,11600,21842,
6050,4372,21867,15991,19647,26313,7410,19091,19959,12682,6033,3688,22,3318,6515,20764,11491,16422,22560,4886,5433,21184,23367,17940,16805,14994,13081,22341,457,20581,11340,21904,7575,
9035,11961,407,1593,10994,6207,23455,6200,6450,11212,18689,1268,13224,1257,16767,20285,20666,8019,19727,26847,6802,2743,8282,25313,26536,18975,21443,290,26813,10242,8893,13045,22493,25938,
14739,5804,16783,23113,14453,8487,5137,17393,14738,4004,11811,8448,1896,13323,26833,3711,15206,11378,13624,18367,20829,26482,7739,23813,25086,25171,2026,13241,14273,2770,15291,10492,8062,
23873,26805,10170,3139,7187,1594,17834,1249,21869,5934,26575,11410,6353,19790,3019,13270,1097,8418,14379,10049,14304,11006,22561,26386,4750,836,23824,19418,25898,1772,3497,21320,18688,16583,
10379,14616,13338,16178,11437,20475,17199,24357,5371,13229,22508,219,20487,15419,14309,10993,10506,19269,17571,21261,2787,6648,8007,7475,10621,23121,16438,11091,13009,22577,7361,7948,2002,
21600,18200,10151,9522,16143,15199,19192,10711,15904,636,12592,7260,12351,16991,18836,11109,6370,21828,18447,9266,10760,16811,10999)
order by codigo


Delete ResultadoMasedCT where IdResultadoMasedCT in(
2673,15511,17426,20618,22078,18870,13387,5490,10221,26024,6638,9687,2503,5708,17188,14491,16009,6289,1277,1741,1752,3964,26430,8938,14881,5626,20659,7764,19340,25035,25553,7476,9656,
7871,25568,10525,14662,12325,17315,12595,22244,10903,6038,9032,18608,20731,18134,19613,11872,14704,15183,16709,25599,12978,1950,3790,23158,3564,11865,16373,17092,6710,21441,15076,4182,
5103,5150,21214,18019,24069,23015,16880,8596,9741,14298,7749,25382,7942,9881,12297,18473,22790,13336,4514,16657,9075,26372,5198,15269,17312,17827,5917,15990,26800,2051,24185,22327,1127,
41,10586,20090,349,1976,2898,2089,11400,15945,9714,8204,15448,24900,10388,21411,953,24598,22986,25955,25231,670,12863,10767,191,26182,12469,8067,14323,8434,5408,7113,7798,666,791,1928,
16315,6628,9006,7308,17250,5207,15017,3561,17862,13478,23331,15205,251,17768,14746,1372,869,16260,1998,410,23732,17016,5039,5598,24740,26107,6853,609,25011,5783,26558,317,12768,4910,
1340,6327,23608,18986,2565,20254,8746,16137,3666,18290,24787,21337,7053,9413,17739,6420,14900,10800,5439,14729,8354,12555,1344,8149,12196,9911,12311,16259,9547,10135,22151,5916,2234,
6977,1117,12033,12355,19839,7933,25615,3582,22902,13217,2402,24063,17017,7123,22886,8237,25062,6480,4506,20105,6494,11438,18725,8257,25530,3721,17709,19950,1177,6804,18644,5122,18302,8112,
12264,13345,22591,23498,13303,5221,1059,10662,15347,566,4022,366,25220,10979,18803,25524,9732,11381,25338,4151,7117,597,16240,12945,21556,12112,13863,17116,16558,12069,308,18319,19159,
26655,20968,3285,577,23578,3466,6791,3219,19842,18562,15863,1418,7168,17992,17536,23053,2501,6148,667,6347,124,6180,16443,11724,11337,10173,15780,2456,20930,17266,8265,14301,5455,16418,
17506,8403,10449,5753,8713,3409,445,21006,22181,8453,8014,16063,20729,4229,10546,2735,19722,15156,6696,22477,11969,20520,11055,15804,24332,3864,8857,14827,4664,26338,24018,11600,21842,
6050,4372,21867,15991,19647,26313,7410,19091,19959,12682,6033,3688,22,3318,6515,20764,11491,16422,22560,4886,5433,21184,23367,17940,16805,14994,13081,22341,457,20581,11340,21904,7575,
9035,11961,407,1593,10994,6207,23455,6200,6450,11212,18689,1268,13224,1257,16767,20285,20666,8019,19727,26847,6802,2743,8282,25313,26536,18975,21443,290,26813,10242,8893,13045,22493,25938,
14739,5804,16783,23113,14453,8487,5137,17393,14738,4004,11811,8448,1896,13323,26833,3711,15206,11378,13624,18367,20829,26482,7739,23813,25086,25171,2026,13241,14273,2770,15291,10492,8062,
23873,26805,10170,3139,7187,1594,17834,1249,21869,5934,26575,11410,6353,19790,3019,13270,1097,8418,14379,10049,14304,11006,22561,26386,4750,836,23824,19418,25898,1772,3497,21320,18688,16583,
10379,14616,13338,16178,11437,20475,17199,24357,5371,13229,22508,219,20487,15419,14309,10993,10506,19269,17571,21261,2787,6648,8007,7475,10621,23121,16438,11091,13009,22577,7361,7948,2002,
21600,18200,10151,9522,16143,15199,19192,10711,15904,636,12592,7260,12351,16991,18836,11109,6370,21828,18447,9266,10760,16811,10999)

-- =============================================
-- Author:      Juan Muga
-- Create Date: 21-10-2020
-- Description: Registro de CT 
-- =============================================
Create Procedure pNLI_ResultadoMasedCT
(
@codigo	varchar(12),
@FAM	varchar(10),
@Cy5	varchar(10),
@Quasar_705	varchar(10),
@Cal_Red_610	varchar(10),
@HEX	varchar(10),
@Texas_Red	varchar(10),
@SYBR	varchar(10),
@TET	varchar(10),
@CALORANGE_560	varchar(10),
@CALGOLD_540	varchar(10),
@VIC	varchar(10),
@ROX	varchar(10),
@TEX615	varchar(10),
@QUASAR_670	varchar(10),
@Cy5_5	varchar(10)
)
AS
Begin
--
SET NOCOUNT ON
--
if Not Exists(select '1' from ResultadoMasedCT where codigo = @codigo)
Begin
	Insert into ResultadoMasedCT
	(codigo,FAM,Cy5,Quasar_705,Cal_Red_610,HEX,Texas_Red,SYBR,TET,CALORANGE_560,CALGOLD_540,VIC,ROX,TEX615,QUASAR_670,Cy5_5)
	values(	@codigo,
			@FAM,
			@Cy5,
			@Quasar_705,
			@Cal_Red_610,
			@HEX,
			@Texas_Red,
			@SYBR,
			@TET,
			@CALORANGE_560,
			@CALGOLD_540,
			@VIC,
			@ROX,
			@TEX615,
			@QUASAR_670,
			@Cy5_5)
End
--
End
--
pNLS_MuestrasPendientesMASED

CREATE PROCEDURE [dbo].pNLS_MuestrasPendientesMASED                 
@Estado int                
AS                
BEGIN                
SET NOCOUNT ON                
                
SELECT Apellidos = p.apellidoMaterno + ' ' + p.apellidoPaterno,                
  sNombres = p.nombres,                 
  cCodMuestr = mased.codigoLineal   ,            
  cCodpacien = p.idPaciente   ,          
  cCodPrueba = oe.idExamen    ,kit = mased.tipoMetodo    
FROM OrdenExamen oe (nolock)               
inner join               
 OrdenExamenMASED mased (nolock) on oe.codigoExamen = mased.codigoLineal              
inner join orden o(nolock) on o.idOrden = oe.idOrden              
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente              
WHERE mased.Estado = @Estado    
and oe.estatusE = 7      
--and mased.codigolineal = 294995    
and not exists(select '1' from ordenmuestrarecepcion omr inner join ordenmuestrarecepcionrechazo omrr on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion  
where omr.idOrden = o.idOrden)  
and not exists(select '1' from ordenmuestrarecepcion omr inner join OrdenMuestraResultadoRechazo omrr on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion  
where omr.idOrden = o.idOrden)  
order by mased.codigoLineal desc      
END



-------




-- =============================================  
-- Author:      Juan Muga  
-- Create Date: 21-10-2020  
-- Description: Registro de CT   
-- =============================================  
CREATE Procedure pNLI_ResultadoMasedCT  
(  
@codigo varchar(12),  
@FAM varchar(10),  
@Cy5 varchar(10),  
@Quasar_705 varchar(10),  
@Cal_Red_610 varchar(10),  
@HEX varchar(10),  
@Texas_Red varchar(10),  
@SYBR varchar(10),  
@TET varchar(10),  
@CALORANGE_560 varchar(10),  
@CALGOLD_540 varchar(10),  
@VIC varchar(10),  
@ROX varchar(10),  
@TEX615 varchar(10),  
@QUASAR_670 varchar(10),  
@Cy5_5 varchar(10)  
)  
AS  
Begin  
--  
SET NOCOUNT ON  
--  
if Not Exists(select '1' from ResultadoMasedCT where codigo = @codigo)  
Begin  
 Insert into ResultadoMasedCT  
 (codigo,FAM,Cy5,Quasar_705,Cal_Red_610,HEX,Texas_Red,SYBR,TET,CALORANGE_560,CALGOLD_540,VIC,ROX,TEX615,QUASAR_670,Cy5_5)  
 values( @codigo,  
   @FAM,  
   @Cy5,  
   @Quasar_705,  
   @Cal_Red_610,  
   @HEX,  
   @Texas_Red,  
   @SYBR,  
   @TET,  
   @CALORANGE_560,  
   @CALGOLD_540,  
   @VIC,  
   @ROX,  
   @TEX615,  
   @QUASAR_670,  
   @Cy5_5)  
End  
--  
End



pNLS_MuestrasPendientesCOBAS


/*******************************************************************************                
Descripcion: Obtener informacion de las muestras pendientes de ejecución.                
Creado por: SOtero                
Fecha Creacion: 26/08/2019                
Modificacion: Se agegaron comentarios                
*******************************************************************************/                
CREATE PROCEDURE [dbo].pNLS_MuestrasPendientesCOBAS                 
@Estado int                
AS                
BEGIN                
SET NOCOUNT ON                
                
SELECT Apellidos = p.apellidoMaterno + ' ' + p.apellidoPaterno, o.idorden,               
  sNombres = p.nombres,                 
  cCodMuestr = IdOrdenExamenCOBAS  ,        
  iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,           
  cCodPrueba = oe.idExamen ,            
  cCodpacien = p.idPaciente   ,cobas.fechaCreacion  ,oe.estatusE   
FROM OrdenExamen oe (nolock)               
inner join               
 OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS              
inner join orden o(nolock) on o.idOrden = oe.idOrden              
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente              
WHERE cobas.Estado = 1 and oe.estatusE = 7  
 and cobas.IdOrdenExamenCOBAS = '000000486876'
 and oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B',--SARS  
      '8B5823DE-6DED-42A0-A0BA-44241DA4E40B',--COVID  
      '2499D3AC-49B2-466A-ADC3-482AEF35A069',--COVID  
      '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667',--COVID  
      '3DF3C0C8-3579-4F63-AB32-D8D24F92BA90',--COVID  
      '0F35E2E1-41D6-4423-8458-F20DCE9C62BD',--COVID  
      '5A4A5684-6FF5-48BC-AD05-79C12B66490D')--Carga Viral  
and cobas.fechaCreacion > getdate()-35   
--and Exists ()  
order by cobas.IdOrdenExamenCOBAS DESC    
END 



select * from ResultadoMasedCT where codigo in (select codigolineal from protocolo where nroProtocolo = 'pc1862' AND idusuarioRegistro = 1957)                            


pNLI_OrdenExamenLineal

select * from OrdenExamenCOBAS

pNLI_CodigoLinealProtocoloMASED


CREATE PROCEDURE pNLI_OrdenExamenLineal    
@idOrdenExamen uniqueidentifier,      
@idOrdenMuestra uniqueidentifier    
As     
Begin    
    declare @idExamen uniqueidentifier, @codigoExamen varchar(12)    , @codigoQR varchar(12)   
 if Exists(select 's' from ordenExamen where idexamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','952FAB63-2A4D-4561-AE80-0A9491E8C4C2') and idordenExamen = @idOrdenExamen)--cd4 y carga viral    
 Begin    
   select @codigoExamen = codigoLineal,@codigoQR = codificacion 
   from muestraCodificacion where codificacion in (select distinct codificacion from muestracodificacion mc inner join ordenMuestra om on mc.idMuestraCod = om.idMuestraCod where idordenmuestra = @idOrdenMuestra)    
    
   select distinct @idExamen = idExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen    
  UPDATE OrdenExamen          
   SET codigoExamen  = @codigoExamen    
  WHERE idOrdenExamen   = @IdOrdenExamen      
          
   if @codigoExamen is not null    
   begin    
    if @idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' or @idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'--'5A4A5684-6FF5-48BC-AD05-79C12B66490D'            
    Begin      
		Insert Into [OrdenExamenCOBAS]              
		(IdOrdenExamenCOBAS,              
		Estado,              
		fechaCreacion    
		)              
		Select         
		@codigoExamen,              
		0,              
		Getdate()         
		End      
   End   
   -- 
 End    
End  


drop Table OrdenExamenMASED
IdOrdenExamenMASED varchar(50),
Estado	int,
fechaCreacion	datetime,
fechaActualizacion	datetime


select * from Examen where idexamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','C5F591F3-C858-42CA-8CC8-32B42972F13B','952FAB63-2A4D-4561-AE80-0A9491E8C4C2')

CREATE Procedure pNLI_CodigoLinealProtocoloMASED  
@tipoMetodo int,  
@codigoLineal varchar(12),  
@idUsuarioRegistro int,  
@observacion varchar(200),  
@nroProtocolo varchar(5)  
AS  
--  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
IF @observacion = '' or @observacion is null  
Begin  
 if Exists(select '1' from OrdenExamenMASED where codigoLineal = @codigoLineal)  
 Begin   
  Update OrdenExamenMASED set tipoMetodo = @tipoMetodo  where  codigoLineal = @codigoLineal  
 End  
 else  
 Begin  
  Insert into OrdenExamenMASED  
  select @codigoLineal,@tipoMetodo,@idUsuarioRegistro,@GETDATE,1,null  
 End  
 --  31,6 34,36
 if Exists(select '1' from protocolo where nroProtocolo = @nroProtocolo and codigoLineal = @codigoLineal)  
 Begin   
   Update protocolo set idmetodoKit = @tipoMetodo  where nroProtocolo = @nroProtocolo and codigoLineal = @codigoLineal  
 End  
 Else  
 Begin  
  Insert into protocolo  
  select @codigoLineal,@tipoMetodo,@nroProtocolo,@observacion,'MASED',@idUsuarioRegistro,@GETDATE  
 End  
 --  
End  
  
  select * from muestraCodificacion
  select * from ResultadoMasedCT
  SELECT * FROM OrdenExamenMASED
  select * from protocolo where nroProtocolo like 'PC20%'

  insert into protocolo 
  select '000000505643',10,'PC1992',null,'MASED',72,getdate()
  insert into OrdenExamenMASED
  select '000000505643',10,1,72,getdate(),null




  pNLI_CodigoLinealProtocoloMASED



Alter Procedure pNLI_CodigoLinealProtocoloMASED  
@tipoMetodo int,  
@codigoLineal varchar(12),  
@idUsuarioRegistro int,  
@observacion varchar(200),  
@nroProtocolo varchar(10)  
AS  
--  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
IF @observacion = '' or @observacion is null  
Begin  
 if Exists(select '1' from OrdenExamenMASED where codigoLineal = @codigoLineal)  
 Begin   
  Update OrdenExamenMASED set tipoMetodo = @tipoMetodo  where  codigoLineal = @codigoLineal  
 End  
 else  
 Begin  
  Insert into OrdenExamenMASED  
  select @codigoLineal,@tipoMetodo,1,@idUsuarioRegistro,@GETDATE,null  
 End  
 --  
 if Exists(select '1' from protocolo where nroProtocolo = @nroProtocolo and codigoLineal = @codigoLineal)  
 Begin   
   Update protocolo set idmetodoKit = @tipoMetodo  where nroProtocolo = @nroProtocolo and codigoLineal = @codigoLineal  
 End  
 Else  
 Begin  
  Insert into protocolo  
  select @codigoLineal,@tipoMetodo,@nroProtocolo,@observacion,'MASED',@idUsuarioRegistro,@GETDATE  
 End  
 --  
End  
  select * from protocolo where nroProtocolo = 'PC2011'
  SELECT * FROM ordenexamenmased where codigolineal in(select codigoLineal from protocolo where nroProtocolo = 'PC2011')  
  select * from ResultadoMasedCT where codigo in (select codigoLineal from protocolo where nroProtocolo = 'PC2011')

  select * from plataforma
  
  Insert into plataforma
  values ('VAZYME',1,getdate(),72,null,null)