/*  
select * from analito  where idAnalito = '658DD06A-9D49-4539-A43B-5B72354041EA'      
select * from examen where idExamen  = 'AC902142-398F-4FF3-8D29-B353329F73F4'  
select * from examenAnalito where idExamen  = 'AC902142-398F-4FF3-8D29-B353329F73F4'  

select * from examen where nombre like '%ARN%'
Datos Clinicos      
select * from establecimiento where nombre like '%ISKAY%'  
select * from dato where idDato >= 557 and idDato <= 571  and visible = 1  
select * from dato where prefijo ='Fecha de Inicio de Sintomas'  
select * from dato where idDato = 527  
select * from dato where idDato = 736  
select * from categoriaDato where nombre = 'Datos Clinicos Epidemiologicos - F200'  
select * from datocategoriadato where idCategoriaDato = 174  
557 Tos  
562 Malestar general  
564 Nauseas/Vomitos  
565 Cefalea  
select * from ListaDato where idListaDato = 80  
select * from Lista where idListaDato = 78  
SELECT * FROM OpcionDato where idListaDato = 78  
select top 10 * from ordendatoclinico where idEnfermedad = 1005680 and idcategoriadato = 184  and iddato = 681 and valor is not null     
select * from dato where idDato = 681    
select * from ordenDAtoCLinico where idDato = 595 idOrden = '1D191F86-3905-4FE3-ACD5-63CDA9F43269'  
--  
--Select * from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc    
--  Select distinct(solicitante) from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc    
--61750 - ROBERTO GENARO J. LI REYES    
  
Declare @PersonalSalud varchar (1),@ContactoCovid varchar (1)  
  
set  @PersonalSalud = '1'  
set  @ContactoCovid = '2'  
  
declare @vPersonalSalud varchar(2) = ''  
declare @vContactoCovid varchar(2) = ''  
  
select  @vPersonalSalud = Case When @PersonalSalud = '1' then'SI' ELSE  'NO' END,  
  @vContactoCovid = Case When @ContactoCovid = '1' then'SI' ELSE  'NO' END  
select @vPersonalSalud ,@vContactoCovid  
  
ALTER Procedure [dbo].[pNLI_MuestraRecepcionPuntoCovid]        
@idPaciente uniqueidentifier,        
@codificacion varchar(10),        
@idUsuario int,        
@idEstablecimientoOrigen int,      
@idEstablecimientoEnvio int,      
@fechaRecepcionRomINS varchar(10),      
@fechaObtencion varchar(10),      
@fechaIniSintomas varchar(10),      
@nroOficio varchar(100),      
@observacion varchar(200),      
@idTipoMuestra int  ,    
@fechasolicitud varchar(10)  ,  
@PersonalSalud varchar (1),  
@ContactoCovid varchar (1),  
@Tos varchar (1),  
@MalGeneral varchar (1),  
@Cefalea varchar (1),  
@DolorPecho varchar (1),  
@DolorGarganta varchar (1),  
@DificultadResp varchar (1),  
@IrritConfusion varchar (1),  
@DolorArticular varchar (1),  
@CongNasal varchar (1),  
@DolorMuscular varchar (1),  
@NauseasVomito varchar (1),  
@Diarrea varchar (1),  
@DolorAbdominal varchar (1),  
@Fiebre varchar (1),  
@Solicitante int,  
@LugarMuestra varchar(100)  
as        
--        
Declare @idMuestraCod uniqueidentifier,         
        @idEstablecimiento int,        
        @fechaHoy datetime = getdate(),        
        @horaEnvio time = (select convert(time,getDate(),108)),        
        @idOrden uniqueidentifier = newid(),        
        @idOrdenExamen uniqueidentifier = newid(),        
        @idOrdenMuestra uniqueidentifier = newid(),        
        @idOrdenMaterial uniqueidentifier = newid(),        
        @idOrdenMuestraRecepcion uniqueidentifier = newid(),        
        @idOrdenResultadoAnalito uniqueidentifier = newid(),        
        @conformeR int = 1,          
        @estado int = 1,        
        @estatus int = 2,      
        @idSolicitante int = @Solicitante,      
        @codigoOrden varchar(15)      
--        
select @idMuestraCod = idMuestraCod,       
       @idEstablecimiento = @idEstablecimientoOrigen       
from MuestraCodificacion (nolock)      
where codificacion = @codificacion and estado = 0        
--       
/*  
select  idMuestraCod,       
        idEstablecimiento  
from MuestraCodificacion (nolock)      
where codificacion = '00R16ADAQF' and estado = 0    

Update Orden set idSolicitante = 143 where idOrden ='9E5D8619-525B-4678-9813-B5FE1C232D9A'
*/  
--declare @fecahReg datetime = (Select Max(fecharegistro) from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen)      
-- Select * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante > 0  order by fechaRegistro desc        
-- Select DISTINCT * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante = '0 - PRUEBAS NATCLAR HUANCAYO'  order by fechaRegistro desc  
-- Update Orden set solicitante = 0 where idOrden = '1E455961-233C-4EFA-8848-7B42EE92F356'  
  
--Select top 1 @idSolicitante = solicitante from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen  and solicitante > 0  order by fechaRegistro desc    
--select * from tipoMuestra where nombre like '%Tejido%'  
--select * from material With(nolock) where idtipomuestra = 79  
Declare @idMaterial int = (select idMaterial from material With(nolock) where idtipomuestra = @idTipoMuestra and estado = 1)      
--      
Declare @vAnioMes int      
Set @vAnioMes = substring(convert(varchar,@fechaHoy,112),1,6)      
--      
print @idMaterial      
print @idMuestraCod      
print @idEstablecimiento      
--print @fecahReg      
print @idSolicitante      
print @vAnioMes      
--      
      
--      
Begin try      
--       
 BEGIN TRANSACTION;       
 --      
 declare @vfechaRecepcionRomINS date = (select convert(date,@fechaRecepcionRomINS))      
 declare @vfechaObtencion date = (select convert(date,@fechaObtencion))      
 declare @vfechaIniSintomas date = (select convert(date,@fechaIniSintomas))      
 declare @vfechaSolicitud date = (select convert(date,@fechasolicitud))    
 declare @vPersonalSalud varchar(2) = ''  
 declare @vContactoCovid varchar(2) = ''  
  
 declare @vTos varchar(2) = ''  
 declare @vMalGeneral varchar(2) = ''  
 declare @vCefalea varchar(2) = ''  
 declare @vDolorPecho varchar(2) = ''  
 declare @vDolorGarganta varchar(2) = ''  
 declare @vDificultadResp varchar(2) = ''  
 declare @vIrritConfusion varchar(2) = ''  
 declare @vDolorArticular varchar(2) = ''  
 declare @vCongNasal varchar(2) = ''  
 declare @vDolorMuscular varchar(2) = ''  
 declare @vNauseasVomito varchar(2) = ''  
 declare @vDiarrea varchar(2) = ''  
 declare @vDolorAbdominal varchar(2) = ''  
 declare @vFiebre varchar(2) = ''  
 --      
 If @idMuestraCod is null         
 Begin          
  select '0'      
 End        
 Else        
 Begin        
  set @codigoOrden = dbo.[Fn_GenerarCodigoPorEstablecimiento](@idEstablecimiento)      
  if @codigoOrden is not null      
  Begin      
  --      
  print 1      
    Insert into Orden(idOrden,idEstablecimiento,idProyecto,idPaciente,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,estatus,estado,fechaRegistro,idUsuarioRegistro,tipoO,idEstablecimientoEnvio, fechaRecepcionRomINS,horaRecepcionINS)         
    values(@idOrden,@idEstablecimientoOrigen,1,@idPaciente,@codigoOrden,@nroOficio,@Solicitante,@observacion,@vfechaSolicitud,@estatus,@estado,@fechaHoy,@idUsuario,0,@idEstablecimientoOrigen,@vfechaRecepcionRomINS,@horaEnvio)   
 print 2           
    Insert into OrdenExamen(idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)         
    values(@idOrdenExamen,@idOrden,1005680,@idTipoMuestra,'AC902142-398F-4FF3-8D29-B353329F73F4',7,@estatus,@estado,@fechaHoy,0,0,@codificacion,1)        
  print 3      
    Insert into OrdenMuestra values(@idOrdenMuestra,@idOrden,@idTipoMuestra,1,@idMuestraCod,@vfechaObtencion,@horaEnvio,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)          
  print 4      
    Insert into OrdenExamenOrdenMuestra values(@idOrdenExamen,@idOrdenMuestra,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)        
  print 5        
    Insert into OrdenMaterial values(@idOrdenMaterial,@idOrden,@idOrdenMuestra,@idOrdenExamen,@idMaterial,23804,1,@vfechaSolicitud,@horaEnvio,1,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)        
  print 6      
    Insert into OrdenMuestraRecepcion values(@idOrdenMuestraRecepcion,@idOrden,@idOrdenMaterial,@conformeR,@fechaSolicitud,@horaEnvio,23804,23804,@fechaSolicitud,@horaEnvio,        
             null,null,null,null,null,null,3,4,3,@estado,@fechaHoy,@idUsuario,null,null,null,0,null,null,null,null)        
  print 7        
    update MuestraCodificacion set estado = 1 where idMuestraCod = @idMuestraCod        
    print 8      
    Insert into OrdenResultadoAnalito values(@idOrdenResultadoAnalito,@idOrdenExamen,'658DD06A-9D49-4539-A43B-5B72354041EA',1,1,null,null,null,@estado,@fechaHoy,null,null,null,null,null)       
    print 9      
 select  @vPersonalSalud = Case When @PersonalSalud = '1' then'SI' ELSE  'NO' END,  
   @vContactoCovid = Case When @ContactoCovid = '1' then'SI' ELSE  'NO' END,  
  
   @vTos            = Case When @Tos = '1' then'SI' ELSE 'NO' END,  
   @vMalGeneral     = Case When @MalGeneral = '1' then'SI' ELSE 'NO' END,  
   @vCefalea        = Case When @Cefalea = '1' then'SI' ELSE 'NO' END,  
   @vDolorPecho     = Case When @DolorPecho = '1' then'SI' ELSE 'NO' END,  
   @vDolorGarganta  = Case When @DolorGarganta = '1' then'SI' ELSE 'NO' END,  
   @vDificultadResp = Case When @DificultadResp = '1' then'SI' ELSE 'NO' END,  
   @vIrritConfusion = Case When @IrritConfusion = '1' then'SI' ELSE 'NO' END,  
   @vDolorArticular = Case When @DolorArticular = '1' then'SI' ELSE 'NO' END,  
   @vCongNasal      = Case When @CongNasal = '1' then'SI' ELSE 'NO' END,  
   @vDolorMuscular  = Case When @DolorMuscular = '1' then'SI' ELSE 'NO' END,  
   @vNauseasVomito  = Case When @NauseasVomito = '1' then'SI' ELSE 'NO' END,  
   @vDiarrea        = Case When @Diarrea = '1' then'SI' ELSE 'NO' END,  
   @vDolorAbdominal = Case When @DolorAbdominal = '1' then'SI' ELSE 'NO' END,   
   @vFiebre         = Case When @Fiebre = '1' then'SI' ELSE 'NO' END  
 ------  
      Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,165,527,1,@vfechaIniSintomas,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaIniSintomas,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,704,0,@PersonalSalud    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vPersonalSalud  ,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,595,0,@ContactoCovid    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vContactoCovid  ,@vAnioMes)       
  
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,557,0,@Tos              ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vTos            ,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,562,0,@MalGeneral       ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vMalGeneral     ,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,565,0,@Cefalea          ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCefalea        ,@vAnioMes)       
   
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,569,0,@DolorPecho,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorPecho,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,558,0,@DolorGarganta,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorGarganta,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,560,0,@DificultadResp,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDificultadResp,@vAnioMes)    
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,561,0,@Fiebre,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vFiebre,@vAnioMes)        
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,566,0,@IrritConfusion,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vIrritConfusion,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,570,0,@DolorArticular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorArticular,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,559,0,@CongNasal,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCongNasal,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,567,0,@DolorMuscular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorMuscular,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,564,0,@NauseasVomito,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vNauseasVomito,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,563,0,@Diarrea,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDiarrea,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,568,0,@DolorAbdominal ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorAbdominal ,@vAnioMes)       
  Commit Transaction;      
  --      
  End      
 End      
 --      
  select '1'      
--      
End Try      
Begin Catch      
 rollback transaction;      
 SELECT        
    ERROR_NUMBER()    + ' ' +    
    ERROR_SEVERITY()    + ' ' +    
    ERROR_STATE()      + ' ' +    
    ERROR_PROCEDURE()     + ' ' +    
    ERROR_LINE()      + ' ' +    
    ERROR_MESSAGE() AS ErrorMessage;        
End catch      
--
*/

select * from establecimiento where idEstablecimiento in (23732,23746,995,977)
select top 10 * from establecimiento order by fecharegistro desc

select top 100 * from establecimiento order by fecharegistro desc
sp_helptext pNLS_ConfiguracionResultadoGenomaCovid


select * from examen where nombre like '%Genoma%'
select * from examenAnalito where idexamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'  
select * from examenMetodo where idexamen = '109DC5AF-FAED-4FAE-A47E-2FA9EF405CC5'  
/*******************************************************************************                                        
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                                
Creado por: Juan Muga.                              
Fecha Creacion: 18/12/2022                                  
******************************************************************************                              
exec pNLS_ConfiguracionResultadoGenomaCovid '00R16ACXXR','b.1200.12'  
---          
*/  
Alter Procedure [dbo].[pNLS_ConfiguracionResultadoGenomaCovid]                              
 @codigoMuestra VARCHAR(10) ,  
 @Linaje varchar(200)  ,
 @idExamen uniqueidentifier,
 @idAnalito uniqueidentifier
AS                                        
BEGIN                 
Declare @idOrdenExamen uniqueidentifier  
DECLARE @v_fechaRegistro DATETIME          
--  
 SELECT @idOrdenExamen = idOrdenExamen        
 FROM ORDENEXAMEN oe WITH (NOLOCK)        
 INNER JOIN OrdenMuestra om WITH (NOLOCK) ON oe.idorden = om.idOrden        
 INNER JOIN MuestraCodificacion mc WITH (NOLOCK) on om.idMuestraCod = mc.idMuestraCod        
 WHERE mc.codificacion = @codigoMuestra        
 AND oe.idExamen = @idExamen       
 --          
 SELECT @v_fechaRegistro = MAX(ora2.fechaRegistro)        
 FROM ordenexamen oe2  WITH (NOLOCK)        
 INNER JOIN OrdenResultadoAnalito ora2 WITH (NOLOCK) on oe2.idOrdenExamen = ora2.idOrdenExamen          
 INNER JOIN OrdenExamenOrdenMuestra oexom2  WITH (NOLOCK) on oe2.idOrdenExamen = oexom2.idOrdenExamen          
 WHERE  oe2.idOrdenExamen =  @idOrdenExamen          
 ----   
 declare @vidAnalitoOpcionResultado varchar(100)  
 declare @vnroOpcR int  
 --  
 select @vidAnalitoOpcionResultado = idAnalitoOpcionResultado   
 from AnalitoOpcionResultado   
 where idAnalito = @idAnalito  
 and glosa like '%' + @Linaje + ''  
 and estado = 1;  
--  
if len(isnull(@vidAnalitoOpcionResultado,'')) = 0   
Begin  
    --      
    select @vnroOpcR = max(ordenOpcR) + 1          
    from AnalitoOpcionResultado   
    where idAnalito = @idAnalito
    and estado = 1;  
    --  
    Insert into AnalitoOpcionResultado   
    select @idAnalito, 'Linaje ' + @Linaje,@vnroOpcR,1,@v_fechaRegistro,72,null,null,1,@idAnalito,null,1  
    --  
End  
 --  
SELECT DISTINCT  oe.idOrdenExamen,          
                 ora.idOrdenResultadoAnalito,          
                 ora.idAnalito,  
                 @vidAnalitoOpcionResultado as 'idAnalitoOpcionResultado'  
FROM ordenexamen oe WITH (NOLOCK)        
INNER JOIN OrdenResultadoAnalito ora WITH (NOLOCK) ON oe.idOrdenExamen = ora.idOrdenExamen                              
INNER JOIN OrdenMuestraRecepcion omr WITH (NOLOCK) ON oe.idOrden = omr.idOrden                  
WHERE  oe.idOrdenExamen =  @idOrdenExamen              
AND ora.estado = 1                         
AND ora.resultado is null                  
AND (omr.conformeP is not null AND omr.conformeR is not null AND omr.fechaValidarMuestra is not null)    
and ora.idAnalito = @idAnalito
AND ora.fechaRegistro = @v_fechaRegistro          
END  


sp_helptext pNLU_OrdenResultadoAnalitoResultadoInterfazGenoma



  
/*******************************************************************************                          
Descripcion: Registra los resultados de la prueba ejecutada interfaz Genoma.                          
Creado por: Juan Muga                          
Fecha Creacion: 02/09/2022            
*******************************************************************************/                          
CREATE PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazGenoma]                          
@IdOrdenResultadoAnalito uniqueidentifier,                          
@Resultado varchar(max),                 
@idExamenMetodo int,                           
@Observacion varchar(1000),                
@convResultado varchar(max),              
@login varchar(100),    
@RESPUESTA varchar(100) OUTPUT      
AS                          
BEGIN                          
 DECLARE @GETDATE DATETIME          
 SELECT @GETDATE = GETDATE()          
 declare @idOrdenExamen varchar(36)             
 declare @estadoE int                          
 declare @IdUsuario int                 
 --  
 select @idOrdenExamen = idOrdenExamen   
 from OrdenResultadoAnalito with (nolock)   
 where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                    
 --  
 Select @IdUsuario = idUsuario   
 from Usuario with (nolock)   
 where login = @login      
 --  
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = @idOrdenExamen    
  
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))     
 --         
if @valor = 1    
Begin    
if @estadoE=7                          
begin                          
update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo             
where idOrdenExamen=@idOrdenExamen                    
--                             
Update OrdenResultadoAnalito                           
set resultado = @Resultado,  
    observacion = @Observacion,  
    idUsuarioRegistro = @IdUsuario,  
    fechaRegistro = @GETDATE,        
    convResultado = @convResultado                    
where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                     
--     
set @RESPUESTA = '1'    
--    
End            
End    
else  
set @RESPUESTA = 'Usuario sin acceso'  
END


sp_helptext pNLI_ResultadoGenoma

  select * from ResultadoGenomaTrama
  
Create  Procedure pNLI_ResultadoGenoma  
(  
@codigoMuestra varchar(10),  
@linaje varchar(100),  
@variante varchar(100),  
@usuario varchar(100)  
)  
AS  
Begin  
  
Insert into ResultadoGenomaTrama (codigoMuestra,linaje,variante,usuario,fechaRegistro)  
values ( @codigoMuestra,@linaje,@variante,@usuario,getdate())  
  
End



sp_helptext pNLU_OrdenResultadoAnalitoResultadoInterfazGenoma
/*******************************************************************************                        
Descripcion: Registra los resultados de la prueba ejecutada interfaz Genoma.                        
Creado por: Juan Muga                        
Fecha Creacion: 02/09/2022          
*******************************************************************************/                        
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazGenoma]                        
@IdOrdenResultadoAnalito uniqueidentifier,                        
@Resultado varchar(max),               
@idExamenMetodo int,                         
@Observacion varchar(1000),              
@convResultado varchar(max),            
@login varchar(100),  
@RESPUESTA varchar(100) OUTPUT    
AS                        
BEGIN                        
 DECLARE @GETDATE DATETIME        
 SELECT @GETDATE = GETDATE()        
 declare @idOrdenExamen varchar(36)           
 declare @estadoE int                        
 declare @IdUsuario int               
 --
 select @idOrdenExamen = idOrdenExamen 
 from OrdenResultadoAnalito with (nolock) 
 where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                  
 --
 Select @IdUsuario = idUsuario 
 from Usuario with (nolock) 
 where login = @login    
 --
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = @idOrdenExamen  

Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))   
 --       
if @valor = 1  
Begin  
if @estadoE=7                        
begin                        
update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo           
where idOrdenExamen=@idOrdenExamen                  
--                           
Update OrdenResultadoAnalito                         
set resultado = @Resultado,
    observacion = @Observacion,
    idUsuarioRegistro = @IdUsuario,
    fechaRegistro = @GETDATE,      
    convResultado = @convResultado                  
where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                   
--   
set @RESPUESTA = '1'  
--  
End          
End  
else
set @RESPUESTA = 'Usuario sin acceso'
END

Create Table ResultadoGenomaTrama(
codigoMuestra varchar(10) not null,
linaje varchar(100),
variante varchar(100),
usuario varchar(100),
fechaRegistro datetime
)


Create  Procedure pNLI_ResultadoGenoma
(
@codigoMuestra varchar(10),
@linaje varchar(100),
@variante varchar(100),
@usuario varchar(100)
)
AS
Begin

Insert into ResultadoGenomaTrama (codigoMuestra,linaje,variante,usuario,fechaRegistro)
values ( @codigoMuestra,@linaje,@variante,@usuario,getdate())

End

select * from ResultadoGenomaTrama

sp_helptext pNLS_ConfiguracionResultadoGenomaCovid

/*******************************************************************************                                          
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                                  
Creado por: Juan Muga.                                
Fecha Creacion: 18/12/2022                                    
******************************************************************************                                
exec pNLS_ConfiguracionResultadoGenomaCovid '00R16ACXXR','b.1200.12'    
---            
*/    
CREATE Procedure [dbo].[pNLS_ConfiguracionResultadoGenomaCovid]                                
 @codigoMuestra VARCHAR(10) ,    
 @Linaje varchar(200)  ,  
 @idExamen uniqueidentifier,  
 @idAnalito uniqueidentifier  
AS                                          
BEGIN                   
Declare @idOrdenExamen uniqueidentifier    
DECLARE @v_fechaRegistro DATETIME            
--    
 SELECT @idOrdenExamen = idOrdenExamen          
 FROM ORDENEXAMEN oe WITH (NOLOCK)          
 INNER JOIN OrdenMuestra om WITH (NOLOCK) ON oe.idorden = om.idOrden          
 INNER JOIN MuestraCodificacion mc WITH (NOLOCK) on om.idMuestraCod = mc.idMuestraCod          
 WHERE mc.codificacion = @codigoMuestra          
 AND oe.idExamen = @idExamen         
 --            
 SELECT @v_fechaRegistro = MAX(ora2.fechaRegistro)          
 FROM ordenexamen oe2  WITH (NOLOCK)          
 INNER JOIN OrdenResultadoAnalito ora2 WITH (NOLOCK) on oe2.idOrdenExamen = ora2.idOrdenExamen            
 INNER JOIN OrdenExamenOrdenMuestra oexom2  WITH (NOLOCK) on oe2.idOrdenExamen = oexom2.idOrdenExamen            
 WHERE  oe2.idOrdenExamen =  @idOrdenExamen            
 ----     
 declare @vidAnalitoOpcionResultado varchar(100)    
 declare @vnroOpcR int    
 --    
 select @vidAnalitoOpcionResultado = idAnalitoOpcionResultado     
 from AnalitoOpcionResultado     
 where idAnalito = @idAnalito    
 and glosa like '%' + @Linaje + ''    
 and estado = 1;    
--    
if len(isnull(@vidAnalitoOpcionResultado,'')) = 0     
Begin    
    --        
    select @vnroOpcR = max(ordenOpcR) + 1            
    from AnalitoOpcionResultado     
    where idAnalito = @idAnalito  
    and estado = 1;    
    --    
    Insert into AnalitoOpcionResultado     
    select @idAnalito, 'Linaje ' + @Linaje,@vnroOpcR,1,@v_fechaRegistro,72,null,null,1,@idAnalito,null,1    
    --    
End    
 --    
SELECT DISTINCT  oe.idOrdenExamen,            
                 ora.idOrdenResultadoAnalito,            
                 ora.idAnalito,    
                 @vidAnalitoOpcionResultado as 'idAnalitoOpcionResultado'    
FROM ordenexamen oe WITH (NOLOCK)          
INNER JOIN OrdenResultadoAnalito ora WITH (NOLOCK) ON oe.idOrdenExamen = ora.idOrdenExamen                                
INNER JOIN OrdenMuestraRecepcion omr WITH (NOLOCK) ON oe.idOrden = omr.idOrden                    
WHERE  oe.idOrdenExamen =  @idOrdenExamen                
AND ora.estado = 1                           
AND ora.resultado is null                    
AND (omr.conformeP is not null AND omr.conformeR is not null AND omr.fechaValidarMuestra is not null)      
and ora.idAnalito = @idAnalito  
AND ora.fechaRegistro = @v_fechaRegistro            
END 


/*******************************************************************************                                          
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                                  
Creado por: Juan Muga.                                
Fecha Creacion: 18/12/2022                                    
******************************************************************************                                
exec pNLS_ConfiguracionResultadoGenomaCovid '00R16ACXXR','b.1200.12'    
---            
*/    
Create Procedure [dbo].[pNLS_ConfiguracionResultadoGenomaCovid]                                
 @codigoMuestra VARCHAR(10) ,    
 @Linaje varchar(200)  ,  
 @idExamen uniqueidentifier,  
 @idAnalito uniqueidentifier  
AS                                          
BEGIN                   
Declare @idOrdenExamen uniqueidentifier    
DECLARE @v_fechaRegistro DATETIME            
--    
 SELECT @idOrdenExamen = idOrdenExamen          
 FROM ORDENEXAMEN oe WITH (NOLOCK)          
 INNER JOIN OrdenMuestra om WITH (NOLOCK) ON oe.idorden = om.idOrden          
 INNER JOIN MuestraCodificacion mc WITH (NOLOCK) on om.idMuestraCod = mc.idMuestraCod          
 WHERE mc.codificacion = @codigoMuestra          
 AND oe.idExamen = @idExamen         
 --            
 SELECT @v_fechaRegistro = MAX(ora2.fechaRegistro)          
 FROM ordenexamen oe2  WITH (NOLOCK)          
 INNER JOIN OrdenResultadoAnalito ora2 WITH (NOLOCK) on oe2.idOrdenExamen = ora2.idOrdenExamen            
 INNER JOIN OrdenExamenOrdenMuestra oexom2  WITH (NOLOCK) on oe2.idOrdenExamen = oexom2.idOrdenExamen            
 WHERE  oe2.idOrdenExamen =  @idOrdenExamen            
 ----     
 declare @vidAnalitoOpcionResultado varchar(100)    
 declare @vnroOpcR int    
 --    
 select @vidAnalitoOpcionResultado = idAnalitoOpcionResultado     
 from AnalitoOpcionResultado     
 where idAnalito = @idAnalito    
 and glosa like '%' + @Linaje + ''    
 and estado = 1;    
--    
if len(isnull(@vidAnalitoOpcionResultado,'')) = 0     
Begin    
    --        
    select @vnroOpcR = max(ordenOpcR) + 1            
    from AnalitoOpcionResultado     
    where idAnalito = @idAnalito  
    and estado = 1;    
    --    
    Insert into AnalitoOpcionResultado     
    select @idAnalito, 'Linaje ' + @Linaje,@vnroOpcR,1,@v_fechaRegistro,72,null,null,1,@idAnalito,null,1    
    --    
End    
 --    
SELECT DISTINCT  oe.idOrdenExamen,            
                 ora.idOrdenResultadoAnalito,            
                 ora.idAnalito,    
                 @vidAnalitoOpcionResultado as 'idAnalitoOpcionResultado'    
FROM ordenexamen oe WITH (NOLOCK)          
INNER JOIN OrdenResultadoAnalito ora WITH (NOLOCK) ON oe.idOrdenExamen = ora.idOrdenExamen                                
INNER JOIN OrdenMuestraRecepcion omr WITH (NOLOCK) ON oe.idOrden = omr.idOrden                    
WHERE  oe.idOrdenExamen =  @idOrdenExamen                
AND ora.estado = 1                           
AND ora.resultado is null                    
AND (omr.conformeP is not null AND omr.conformeR is not null AND omr.fechaValidarMuestra is not null)      
and ora.idAnalito = @idAnalito  
AND ora.fechaRegistro = @v_fechaRegistro            
END 


select * from establecimiento where nombre like '%Inmensa%'

select * from usuarioestablecimiento where idEstablecimiento = 21816

select * from usuario where idUsuario in (select idUsuario from usuarioestablecimiento where idEstablecimiento = 21816)