

pNLI_Paciente


  
--alter table Paciente add mcaDatoTutor int NULL  
--gO  
/*******************************************************************************      
Descripcion: Registra la información del paciente.      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
*******************************************************************************/      
CREATE PROCEDURE [dbo].[pNLI_Paciente]      
@apellidoPaterno varchar(500),      
@apellidoMaterno varchar(500),      
@nombres varchar(500),      
@genero int,      
@fechaNacimiento date,      
@tipoDocumento int,      
@nroDocumento varchar(50),      
@idUbigeoReniec varchar(10),      
@direccionReniec varchar(2000),      
@idUbigeoActual varchar(10),      
@direccionActual varchar(2000),      
@telefonoFijo varchar(20),      
@celular1 varchar(20),      
@celular2 varchar(20),      
@correoElectronico varchar(500),      
@ocupacion varchar(500),      
@tipoSeguroSalud int,      
@otroSeguroSalud  varchar(500),         
@estatus int,               
@idUsuarioRegistro int,      
@mcaDatoTutor int,      
@newIdPaciente uniqueidentifier OUTPUT      
AS      
BEGIN      
      
SET NOCOUNT ON      
SET @NewIdPaciente = NEWID()    
  
INSERT INTO Paciente      
(idPaciente,apellidoPaterno,apellidoMaterno,nombres,genero,fechaNacimiento,tipoDocumento,nroDocumento,      
idUbigeoReniec,direccionReniec,idUbigeoActual,direccionActual,telefonoFijo,celular1,celular2,correoElectronico,      
ocupacion,tipoSeguroSalud,otroSeguroSalud,estatus,estado,idUsuarioRegistro,FECHAREGISTRO,mcaDatoTutor)      
VALUES      
(@NewIdPaciente,UPPER(rtrim(ltrim(@apellidoPaterno))),UPPER(rtrim(ltrim(@apellidoMaterno))),UPPER(rtrim(ltrim(@nombres))),      
@genero,@fechaNacimiento,@tipoDocumento,rtrim(ltrim(@nroDocumento)),@idUbigeoReniec,@direccionReniec,@idUbigeoActual,      
rtrim(ltrim(@direccionActual)),@telefonoFijo,@celular1,@celular2,UPPER(rtrim(ltrim(@correoElectronico))),      
UPPER(rtrim(ltrim(@ocupacion))),@tipoSeguroSalud,UPPER(rtrim(ltrim(@otroSeguroSalud))), @estatus,0,@idUsuarioRegistro,GETDATE(),@mcaDatoTutor)      
END  

  
/*******************************************************************************            
Descripcion: Registra información de la Orden y obtiene/actualiza la tabla de establecimientos frecuentes.            
Creado por: Terceros            
Fecha Creacion: 01/01/2017            
Modificacion: Se agegaron comentarios            
*******************************************************************************/            
Alter PROCEDURE [dbo].[pNLI_OrdenPaciente]            
@observacion varchar(2000),            
@nroOficio varchar(50),            
@idUsuarioRegistro int,            
@idEstablecimiento int,            
@idEstablecimientoEnvio int,            
@idProyecto int,            
@idPaciente uniqueidentifier,            
@solicitante varchar(200),            
@fechaSolicitud datetime,            
@fechaRecepcionRomINS datetime,            
@fechaReevaluacionFicha datetime,            
@estatus int,        
@ficha varbinary(max)=NULL,                 
@codigoOrden varchar(20),  
--@fechaRergistro1 varchar(20),          
@newIdOrden uniqueidentifier OUTPUT,            
@newCodigoOrden varchar(15) OUTPUT,            
@nombreEstablecimiento varchar(255) OUTPUT,            
@nombreProyecto varchar(500) OUTPUT,            
@fechaRegistro dateTime OUTPUT            
AS            
BEGIN            
            
SET NOCOUNT ON  
 select @codigoOrden            
  SET @newIdOrden = NEWID()            
  SET @fechaRegistro = GETDATE()            
 SELECT top 1 @nombreEstablecimiento=nombre 
 FROM Establecimiento WHERE idEstablecimiento = @idEstablecimiento             
            
 SELECT top 1 @nombreProyecto=nombre FROM Proyecto WHERE idProyecto = @idProyecto  
         
 INSERT INTO Orden  
 (idOrden,idEstablecimiento,observacion,nroOficio,solicitante,codigoOrden,idPaciente,idProyecto,idUsuarioRegistro,estatus,fechaSolicitud,idEstablecimientoEnvio,fechaRecepcionRomINS,fechaReevaluacionFicha,Ficha)            
 VALUES            
 (@newIdOrden,@idEstablecimiento,UPPER(@observacion),UPPER(@nroOficio),    
 UPPER(@solicitante),@codigoOrden,@idPaciente,1,@idUsuarioRegistro,@estatus,@fechaSolicitud,@idEstablecimientoEnvio,@fechaRecepcionRomINS,@fechaReevaluacionFicha,@ficha)        
    
END

Create Procedure pINTI_Orden
 @idEstablecimiento int ,
 @codigoOrden varchar(12),
 @idPaciente uniqueidentifier,
 @idProyecto int,
 @idUsuarioRegistro int,
 @fechaSolicitud datetime,
 @idSolicitante int
As
Begin

Declare @newIdOrden uniqueidentifier = NEWID();

INSERT INTO Orden  
 (idOrden,idEstablecimiento,codigoOrden,idPaciente,idProyecto,idUsuarioRegistro,fechaSolicitud,idSolicitante,estado)            
 VALUES            
 (@newIdOrden,@idEstablecimiento,
 @codigoOrden,@idPaciente,@idProyecto,@idUsuarioRegistro,@fechaSolicitud,@idSolicitante,1)     
--
select @newIdOrden
End

/*******************************************************************************              
Descripcion: Registra información de la Orden y obtiene/actualiza la tabla de establecimientos frecuentes.              
Creado por: Terceros              
Fecha Creacion: 01/01/2017              
Modificacion: Se agegaron comentarios              
*******************************************************************************/              
CREATE PROCEDURE [dbo].[pINTI_Orden]    
@idUsuarioRegistro int,    
@idEstablecimiento int,            
@idProyecto int,              
@idPaciente uniqueidentifier,              
@idsolicitante varchar(10),              
@fechaSolicitud datetime,              
@codigoOrden varchar(20)  
AS              
BEGIN              
--  
SET NOCOUNT ON   
declare @newIdOrden uniqueidentifier = NewId();  
INSERT INTO Orden    
(idOrden,idEstablecimiento,solicitante,codigoOrden,idPaciente,idProyecto,idUsuarioRegistro,estatus,fechaSolicitud,idEstablecimientoEnvio,estado)           
VALUES              
(@newIdOrden,@idEstablecimiento,  
 @idsolicitante,@codigoOrden,@idPaciente,@idProyecto,@idUsuarioRegistro,2,@fechaSolicitud,@idEstablecimiento,1)          
--  
select @newIdOrden  
--  
END
/*******************************************************************************      
Descripcion: Registra la información del paciente DESDE INTERFAZ CON SIMED.      
Creado por: JUAN MUGA
Fecha Creacion:      
*******************************************************************************/      
CREATE PROCEDURE [dbo].[pINTI_Paciente]      
@apellidoPaterno varchar(500),      
@apellidoMaterno varchar(500),      
@nombres varchar(500),      
@genero int,      
@fechaNacimiento date,      
@tipoDocumento int,      
@nroDocumento varchar(50),         
@idUbigeoActual varchar(10),      
@direccionActual varchar(2000),      
@celular1 varchar(20),      
@celular2 varchar(20),       
@ocupacion varchar(500),      
@tipoSeguroSalud int,      
@otroSeguroSalud  varchar(500),         
@estatus int,               
@idUsuarioRegistro int
      
AS      
BEGIN      
      
SET NOCOUNT ON 
declare @NewIdPaciente uniqueidentifier
SET @NewIdPaciente = NEWID()    
  
INSERT INTO Paciente      
(idPaciente,apellidoPaterno,apellidoMaterno,nombres,genero,fechaNacimiento,tipoDocumento,nroDocumento,      
idUbigeoActual,direccionActual,celular1,celular2,correoElectronico,      
ocupacion,tipoSeguroSalud,otroSeguroSalud,estatus,estado,idUsuarioRegistro,FECHAREGISTRO)      
VALUES      
(@NewIdPaciente,UPPER(rtrim(ltrim(@apellidoPaterno))),UPPER(rtrim(ltrim(@apellidoMaterno))),UPPER(rtrim(ltrim(@nombres))),      
@genero,@fechaNacimiento,@tipoDocumento,rtrim(ltrim(@nroDocumento)),@idUbigeoActual,      
rtrim(ltrim(@direccionActual)),@celular1,@celular2,      
UPPER(rtrim(ltrim(@ocupacion))),@tipoSeguroSalud,UPPER(rtrim(ltrim(@otroSeguroSalud))), @estatus,0,@idUsuarioRegistro,GETDATE())      
END  
pNLS_PacientesByDocumento


/*******************************************************************************      
Descripcion: Lista todos los pacientes por tipo de documento y nro de documento, RETORNANDO TODA LA INFORMACION DEL PACIENTE.    
Creado por: JUAN MUGA
Fecha Creacion:
*******************************************************************************/      
ALTER PROCEDURE pINTS_Paciente
@nroDocumento varchar(20) 
AS      
BEGIN      
      
SET NOCOUNT ON      
      
SELECT idPaciente  
FROM Paciente        
WHERE 
nroDocumento  = @nroDocumento

END 

pNLM_MantenedorSolicitante

CREATE PROCEDURE pINTS_Solicitante
@nroDocumento varchar(20)
As  
Begin  
 select distinct IdSolicitnte
 from Solicitante
 where numeroDNI = @nroDocumento   
End




  
/*******************************************************************************            
Descripcion: Registra información de la Orden y obtiene/actualiza la tabla de establecimientos frecuentes.            
Creado por: Terceros            
Fecha Creacion: 01/01/2017            
Modificacion: Se agegaron comentarios            
*******************************************************************************/            
CREATE PROCEDURE [dbo].[pINTI_Orden]  
@idUsuarioRegistro int,  
@idEstablecimiento int,          
@idProyecto int,            
@idPaciente uniqueidentifier,            
@idsolicitante varchar(10),            
@fechaSolicitud datetime,            
@codigoOrden varchar(20)
AS            
BEGIN            
--
SET NOCOUNT ON 
declare @newIdOrden uniqueidentifier = NewId();
INSERT INTO Orden  
(idOrden,idEstablecimiento,solicitante,codigoOrden,idPaciente,idProyecto,idUsuarioRegistro,estatus,fechaSolicitud,idEstablecimientoEnvio,estado)         
VALUES            
(@newIdOrden,@idEstablecimiento,
 @idsolicitante,@codigoOrden,@idPaciente,@idProyecto,@idUsuarioRegistro,2,@fechaSolicitud,@idEstablecimiento,1)        
--
select @newIdOrden
--
END

select * from orden 


GenerarCodigoOrdenPorEstablecimiento

Text

Alter Procedure pINT_GenerarCodigoOrdenPorEstablecimiento  
@idEstablecimiento int
as  
begin  
declare
@nuevocodigoorden varchar(20)
 set @nuevocodigoorden = dbo.[Fn_GenerarCodigoPorEstablecimiento](@idEstablecimiento)  
   
 WHILE exists (select 1 from OrdenEstablecimientoCodigo(nolock) where idEstablecimiento = @idEstablecimiento and codigoOrden = @nuevocodigoorden)--(@nuevocodigoorden is null)  
   or  
   exists (select 1 from Orden(nolock) where idEstablecimiento = @idEstablecimiento and codigoOrden = @nuevocodigoorden)  
 begin  
  declare @codigoordensub varchar(5)  
  declare @codigoordensegunda varchar(6)  
  set @codigoordensub = (select SUBSTRING(@nuevocodigoorden, 0,6))  
  set @codigoordensegunda = (select SUBSTRING(@nuevocodigoorden, 6,6))  
  
  set @nuevocodigoorden = @codigoordensub + dbo.[fNLS_GeneraCodigoOrden](@codigoordensegunda)  
 end  
  
 insert into OrdenEstablecimientoCodigo(idestablecimiento, codigoOrden)  
 select @idEstablecimiento, @nuevocodigoorden  
  
 select @nuevocodigoorden  
end

/*******************************************************************************            
Descripcion:           
Creado por:          
*******************************************************************************/            
CREATE PROCEDURE pINTI_OrdenExamen2
@idOrden  uniqueidentifier ,     
@idTipoMuestra int,            
@idUsuarioRegistro int,            
@estatus int,    
@idExamen uniqueidentifier,
@idMetodo int
AS            
BEGIN            
SET NOCOUNT ON            
 BEGIN            
 declare @newIdOrdenExamen uniqueidentifier = NEWID();
 --
  INSERT INTO OrdenExamen            
  (idOrdenExamen,idOrden,idExamen,idUsuarioRegistro,idEnfermedad,idTipoMuestra,estatus,estatusE,idExamenMetodo)            
  VALUES            
  (@newIdOrdenExamen,@idOrden,  @idExamen,  @idUsuarioRegistro,  1005676 ,   @idTipoMuestra,2,7,@idMetodo)        
 --           
 END     
--
select @newIdOrdenExamen
--
END 

select * from Establecimiento where idestablecimiento = 23796
select * from establecimiento where codigoUnico = '00026663'
select * from Material where idTipoMuestra = 144

select * from ExamenMetodo where idExamen in (
select idExamen from examen where nombre like '%sars%')

select * from examen where nombre like '%sars%'

select * from ExamenTipoMuestra where idExamen in (
select idExamen from examen where nombre like '%sars%')

select * from Enfermedad

pNLI_OrdenMuestra


Text
/*******************************************************************************    
Descripcion: Registra informacion de la Orden y obtiene el Codigo de la muestra y de la orden .    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Modificacion: Se agegaron comentarios    
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLI_OrdenMuestra]    
@idOrdenMuestra uniqueidentifier,    
@idOrden uniqueidentifier,    
@idTipoMuestra int,    
@idProyecto int,    
@fechaColeccion datetime,    
@horaColeccion varchar(5),    
@numero int,    
@seriado int,    
@codificacion varchar(50),    
@estado int,    
@idUsuarioRegistro int,    
@idEstablecimiento int,    
@estatus int,    
@newIdMuestraCod uniqueidentifier OUTPUT,    
@newIdOrdenMuestra uniqueidentifier OUTPUT,    
@codificacionGenerada varchar(50) OUTPUT     
AS    
BEGIN    
SET NOCOUNT ON    
SET @newIdOrdenMuestra = NEWID()    
SET @newIdMuestraCod = NULL    
DECLARE @muestraCode uniqueidentifier    
 --  
 IF (@estatus = 1 OR @estatus = 2 OR @estatus = 3)     
 BEGIN     
  IF(@codificacion IS NOT NULL OR @codificacion <> '')     
  BEGIN      
   SELECT TOP 1 @muestraCode = idMuestraCod, @codificacionGenerada = codificacion      
   FROM [dbo].[MuestraCodificacion] (nolock)    
   where idEstablecimiento = @idEstablecimiento and estado = 0 AND codificacion = @codificacion     
   order by codificacion asc     
  END    
      
  IF (NOT @muestraCode is null)     
  BEGIN    
   set @newIdMuestraCod = @muestraCode     
       
   UPDATE [MuestraCodificacion]    
   set estado = 1     
   where idMuestraCod = @muestraCode    
  END      
 END    
    
 IF EXISTS(SELECT 1 FROM OrdenMuestra (nolock) WHERE IdOrdenMuestra = @idOrdenMuestra and idorden = @idOrden)    
 BEGIN    
  UPDATE OrdenMuestra SET idMuestraCod = @newIdMuestraCod,estatus = @estatus WHERE IdOrdenMuestra = @idOrdenMuestra    
  SET @newIdOrdenMuestra = @idOrdenMuestra    
 END    
 ELSE    
 BEGIN   
  SET @newIdMuestraCod = (SELECT idMuestraCod FROM MuestraCodificacion WHERE codificacion = @codificacion AND idEstablecimiento = @idEstablecimiento)  
    
  INSERT INTO OrdenMuestra    
  ([idOrdenMuestra],[idOrden],[idTipoMuestra],[idProyecto],[idMuestraCod],[fechaColeccion],[horaColeccion],[numero],[seriado],[idUsuarioRegistro],[estatus])    
  VALUES    
  (@newIdOrdenMuestra,@idOrden,@idTipoMuestra,@idProyecto,@newIdMuestraCod,@fechaColeccion,@horaColeccion,@numero,@seriado,@idUsuarioRegistro,@estatus)    
 END    
END   
/*******************************************************************************  
Descripcion: Registra y genera el nuevo codigo de muesta para un establecimiento.  
Creado por: 
*******************************************************************************/  
ALTER PROCEDURE [dbo].[pINTI_ordenMuestra]  
@idOrden uniqueidentifier,    
@idTipoMuestra int,    
@idProyecto int,    
@idMuestraCod varchar(50),    
@fechaColeccion datetime,    
@horaColeccion varchar(5),    
@numero int,    
@seriado int,   
@idUsuarioRegistro int,    
@estatus int
AS  
BEGIN 
declare @newIdOrdenMuestra uniqueidentifier = NEWID();
INSERT INTO OrdenMuestra    
  ([idOrdenMuestra],[idOrden],[idTipoMuestra],[idProyecto],[idMuestraCod],[fechaColeccion],[horaColeccion],[numero],[seriado],[idUsuarioRegistro],[estatus],estado)    
  VALUES    
  (@newIdOrdenMuestra,@idOrden,@idTipoMuestra,@idProyecto,@idMuestraCod,@fechaColeccion,@horaColeccion,@numero,@seriado,@idUsuarioRegistro,@estatus,1)
--
select @newIdOrdenMuestra
--
End
pNLI_GenerarCodigosMuestra
/*******************************************************************************  
Descripcion: Registra y genera el nuevo codigo de muesta para un establecimiento.  
Creado por: 
*******************************************************************************/  
ALTER PROCEDURE [dbo].[pINTI_GenerarCodigosMuestra]  
@idEstablecimiento  int
AS  
BEGIN  
  
SET NOCOUNT ON  
  
declare @cod varchar(10)  
DECLARE @CodMuestraActual varchar(5)  
DECLARE @CodMuestraNew varchar(5)  
DECLARE @CodUnico varchar(5)  
  
SELECT @cod = MAX(codificacion) FROM MuestraCodificacion (nolock) WHERE idestablecimiento=@idEstablecimiento  
  
if @cod is null  
BEGIN  
 SET @CodUnico=(SELECT substring(codigoUnico,4,5) FROM Establecimiento (nolock) WHERE idestablecimiento=@idestablecimiento)  
 SET @CodMuestraNew='AAAAA'  
END  
ELSE  
BEGIN  
 SET @CodUnico=SUBSTRING(@cod,1,5)  
 SET @CodMuestraActual=SUBSTRING(@cod,6,5)   
 exec @CodMuestraNew = dbo.fNLS_GeneraCodigoMuestra @CodMuestraActual  
END  
  
select @CodUnico + @CodMuestraNew  
  
END


SELECT @cod=MAX(codificacion) FROM MuestraCodificacion (nolock) WHERE idestablecimiento=@idestablecimiento  
  
if @cod is null  
BEGIN  
 SET @CodUnico=(SELECT substring(codigoUnico,4,5) FROM Establecimiento (nolock) WHERE idestablecimiento=@idestablecimiento)  
 SET @CodMuestraNew='AAAAA'  
END  
ELSE  
BEGIN  
 SET @CodUnico=SUBSTRING(@cod,1,5)  
 SET @CodMuestraActual=SUBSTRING(@cod,6,5)   
 exec @CodMuestraNew = dbo.fNLS_GeneraCodigoMuestra @CodMuestraActual  
END  
  
SET @codificacion = @CodUnico + @CodMuestraNew  

declare @codificacion varchar(50)
exec pNLI_GenerarCodigosMuestra 1500, @codificacion
select @codificacion

select * from Establecimiento where idEstablecimiento in (19493,19496,19498)

select * from MuestraCodificacion where idEstablecimiento in (19493,19496,19498)


pNLI_MuestraCodificacion


/*******************************************************************************        
Descripcion: Registra el nuevo codigo de muesta para un establecimiento.        
Creado por: 
*******************************************************************************/        
ALTER PROCEDURE [dbo].[pINTI_MuestraCodificacion]        
@idEstablecimiento  int,        
@codificacion varchar(50),        
@idUsuarioRegistro int
AS        
BEGIN        
--      
--declare @codigoLineal varchar(12)      
--if @icodigoLineal = 1      
--Begin      
--Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)      
--from MuestraCodificacion      
--End      
--else      
--set @codigoLineal = null      
declare @idMuestraCod uniqueidentifier = NEWID();      
--      
 IF NOT EXISTS(SELECT '1' FROM MuestraCodificacion where codificacion = @codificacion)        
 BEGIN        
  INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro)        
  VALUES(@idMuestraCod,@idEstablecimiento, @codificacion, 1, GETDATE(), @idUsuarioRegistro);        
 END        

select @idMuestraCod        
        
END

select * from MuestraCodificacion where codificacion = '24367AAABF'
Update MuestraCodificacion set estado = 1 where codificacion = '24367AAABF'

pINTI_OrdenExamenOrdenMuestra

pNLI_OrdenExamenOrdenMuestra


/*******************************************************************************  
Descripcion: Realiza el mantenimiento de los examenes que se registran para una orden - muestra.  
    Verifican, si existe un examen lo actualizan caso contrario lo insertan.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLI_OrdenExamenOrdenMuestra]  
@idOrdenExamen uniqueidentifier,  
@idOrdenMuestra uniqueidentifier,  
@idUsuarioRegistro int,  
@estatus int  
AS  
BEGIN  
  
IF EXISTS(SELECT 1 FROM OrdenExamenOrdenMuestra (nolock) WHERE IdOrdenExamen = @idOrdenExamen AND IdOrdenMuestra = @idOrdenMuestra)  
BEGIN  
 UPDATE OrdenExamenOrdenMuestra SET estatus = @estatus  
 WHERE IdOrdenExamen = @idOrdenExamen AND IdOrdenMuestra = @idOrdenMuestra  
END  
ELSE  
BEGIN  
 INSERT INTO OrdenExamenOrdenMuestra  
 ([idOrdenExamen],[idOrdenMuestra],[idUsuarioRegistro],[estatus])  
 VALUES  
 (@idOrdenExamen,@idOrdenMuestra,@idUsuarioRegistro,@estatus)  
 END  
END  
  
  
  pNLI_OrdenMaterial
  
select * from ExamenTipoMuestra where idExamen in (
select idExamen from examen where nombre like '%sars%')
select * from Establecimiento	 where nombre like '%syn%'

select * from material
/**************************************************************************************************************************
Descripcion: 
Creado por:   
Fecha Creacion: 
**************************************************************************************************************************/  
CREATE PROCEDURE [dbo].[pINTI_OrdenMaterial2]  
@idOrden uniqueidentifier,
@idMaterial int,  --252
@idLaboratorio int,  
@idUsuarioRegistro int,  
@idOrdenMuestra uniqueidentifier,
@idOrdenExamen uniqueidentifier
AS  
BEGIN    
SET NOCOUNT ON  
--
DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier , @newIdOrdenMaterial  uniqueidentifier, @fechaActual datetime
--
set @fechaActual = getdate();
--
SET @newIdOrdenMaterial = NEWID()  
--
INSERT INTO OrdenMaterial  
(idOrdenMaterial,idOrden,idMaterial,cantidad,idUsuarioRegistro,estatus,idOrdenMuestra,volumenMuestraColectada,  
noPrecisaVolumen,fechaEnvio,horaEnvio,idOrdenExamen,tipo,idlaboratorio)  
VALUES  
(@newIdOrdenMaterial,@idOrden,@idMaterial,1,@idUsuarioRegistro,2,@idOrdenMuestra,1,1,@fechaActual,@fechaActual,@idOrdenExamen,1,@idlaboratorio)

--
INSERT INTO OrdenExamenOrdenMuestra  
 ([idOrdenExamen],[idOrdenMuestra],[idUsuarioRegistro],[estatus])  
 VALUES  
 (@idOrdenExamen,@idOrdenMuestra,@idUsuarioRegistro,2)  
--
END  

Alter Procedure pINTI_OrdenResultadoAnalito
@idOrdenResultadoAnalito uniqueidentifier, 
@resultado varchar(300),
@convResultado varchar(300),
@idAnalito varchar(100),
@idUsuarioRegistro int,
@idOrdenExamen varchar(100)
as
declare @fechaActual datetime = getdate();
--registro OrdenResultadoAnalito
Insert into OrdenResultadoAnalito(
idOrdenResultadoAnalito,
idOrdenExamen,
idAnalito,
idSecuen,
orden,
codigoOpcion,
resultado,
estado,
fechaRegistro,
idUsuarioRegistro,
convResultado)
Values(
@idOrdenResultadoAnalito,
@idOrdenExamen,
@idAnalito,
1,
1,
null,
@resultado,
1,
@fechaActual,
@idUsuarioRegistro,
@convResultado
)

---
  
/*******************************************************************************      
Descripcion: Registra la información del paciente.      
Creado por: 
*******************************************************************************/      
ALTER PROCEDURE [dbo].pINTI_Paciente      
@apellidoPaterno varchar(500),      
@apellidoMaterno varchar(500),      
@nombres varchar(500),      
@genero int,      
@fechaNacimiento date,      
@tipoDocumento int,      
@nroDocumento varchar(50),      
@idUbigeoActual varchar(10),      
@direccionActual varchar(2000),  
@celular1 varchar(20),      
@correoElectronico varchar(500),    
@idUsuarioRegistro int
AS      
BEGIN      
      
SET NOCOUNT ON      
Declare @newIdPaciente uniqueidentifier = NEWID();
declare @fechaActual datetime = GETDATE();  
INSERT INTO Paciente      
(idPaciente,apellidoPaterno,apellidoMaterno,nombres,genero,fechaNacimiento,tipoDocumento,nroDocumento,      
idUbigeoActual,direccionActual,celular1,correoElectronico,      
estatus,estado,idUsuarioRegistro,FECHAREGISTRO)      
VALUES      
(@NewIdPaciente,UPPER(rtrim(ltrim(@apellidoPaterno))),UPPER(rtrim(ltrim(@apellidoMaterno))),UPPER(rtrim(ltrim(@nombres))),      
@genero,@fechaNacimiento,@tipoDocumento,rtrim(ltrim(@nroDocumento)),@idUbigeoActual,      
rtrim(ltrim(@direccionActual)),@celular1,UPPER(rtrim(ltrim(@correoElectronico))),      
0,0,@idUsuarioRegistro,@fechaActual);
--
Select @newIdPaciente
--
END  

--
select * from Solicitante where IdSolicitnte = 9464


CREATE PROCEDURE [dbo].[pINTI_Solicitante]   
 @codigoColegio int,  
 @ApeMat varchar(100),  
 @ApePat varchar(100),  
 @Nombres varchar(100),  
 @Correo varchar(100),  
 @idEstablecimiento int,  
 @numeroDni varchar(8),  
 @profesion int,  
 @telefono varchar(20),  
 @idUsuario int   
AS  
BEGIN  
Declare @valor int;
 INSERT INTO Solicitante ( CodigoColegio,  
        Nombres,  
        ApePat,  
        ApeMat,  
        Correo,  
        idEstablecimiento,  
        numeroDNI,  
        idProfesion,  
        Telefono,  
        idUsuarioRegistro  
  
       )  
 VALUES  
 ( @CodigoColegio,  
  UPPER(LTRIM(RTRIM(@Nombres))),  
  UPPER(LTRIM(RTRIM(@ApePat))),  
  UPPER(LTRIM(RTRIM(@ApeMat))),  
  LOWER(@Correo),  
  @idEstablecimiento,  
  @numeroDni,  
  @profesion,  
  @telefono,  
  @idUsuario  
 ) ;

Select @valor  
END  

select * from Solicitante where numeroDNI = '12345678'



-------

/*******************************************************************************          
Descripcion: Obtiene informacion de la Orden y el detalle de datos principales del paciente.          
Creado por: Terceros          
Fecha Creacion: 01/01/2017          
Modificacion: 1. Se agegaron comentarios          
     2. Se cambio el contenido del campo solicitante por el Colegio y NOmbre del Solicitante - Marcos Mejia 23/04/2018          
     3. Se adiciona el numero de Informe unico para la impresión de Reportes - Marcos Mejia 30-04-2018          
     4. Se quita de el valor "ldtd.glosa+' - '+" (DNI)         
     5. Se agrega @nrosecuenia para obtener el ultimo resultado ingresado - Jmuga - 09/08/2018        
     6. Se agregó la variable @sigla para el reporte pdf - Marcos Mejia 26/12/2018        
EXEC pNLS_ReportexOrden_DatosOrden 'c578332a-db94-43bf-bab4-72769e8e50d2',19493,'029a970e-f8a2-4f57-b2ac-0ec9b24d9487',72           
        
*******************************************************************************/          
CREATE PROCEDURE [dbo].[pNLS_ReportexOrden_DatosOrden]          
@idOrden uniqueidentifier,          
@idLaboratorioDestino int,          
@idOrdenExamen varchar(1000),        
@idUsuario int,        
@localIP varchar(50) =null         
AS          
BEGIN          
--Inicio Juan Muag        
Declare @nrosecuenia int        
Select @nrosecuenia = IsNull(max(idSecuen),1)        
From Orden o        
inner join OrdenExamen oe on o.idorden = oe.idorden        
inner join OrdenResultadoAnalito ora on ora.idordenexamen = oe.idordenexamen        
Where o.idorden = @idOrden        
and ora.idOrdenExamen = @idOrdenExamen;        
--Fin        
PRINT @nrosecuenia        
declare  @tablaTemp table (numeroInforme INT)          
INSERT INTO @tablaTemp           
EXEC pNLI_RegistroInforme @idOrden,@idOrdenExamen,@nrosecuenia,@idUsuario,@localIP          
        
DECLARE @numeroInforme INT          
        
SELECT @numeroInforme = numeroInforme FROM @tablaTemp          
print @numeroInforme        
        
DECLARE @idProfesion int = (select s.idProfesion from Orden o inner join Solicitante s on o.solicitante = s.IdSolicitnte        
         where idOrden = @idOrden)        
DECLARE @sigla VARCHAR(10) = (CASE         
        WHEN @idProfesion = 1 THEN 'C.M.P.'        
        WHEN @idProfesion = 2 THEN 'C.O.P.'        
        WHEN @idProfesion = 3 THEN 'C.B.P.'        
        WHEN @idProfesion = 6 THEN 'C.E.P.'        
        ELSE '' END)        
        
 select distinct o.idOrden, o.idEstablecimiento,convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,(@sigla + ' ' + s.CodigoColegio +           
 ' - ' + s.Nombres + ' ' + s.ApePat + ' ' + s.ApeMat) as Solicitante,          
 s.numeroDNI as DniSolicitante,        
 o.codigoOrden,o.nroOficio,         
 --e.codigoUnico+' - '+e.nombre as EstablecimientoSolicitante,        
 EstablecimientoSolicitante = (Select codigoUnico+' - '+nombre from Establecimiento where idEstablecimiento = s.idEstablecimiento),        
 p.nroDocumento as DocIdentidad,           
 convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento, (isnull(p.apellidoPaterno,'')+' '+isnull(p.apellidoMaterno,'')+', '+isnull(p.nombres,'')) as nombrePaciente,          
 dbo.FUN_CALCULAR_EDAD_MESES(p.fechaNacimiento,o.fechasolicitud)as Edad,ld.glosa Sexo,ed.nombre as EESS_LAB_Destino,          
 (isnull(p.telefonoFijo,p.celular1)) as Telefono,  
 isnull(p.direccionActual,p.direccionReniec)+' - '+           
 (SELECT descripcion FROM UbigeoPaciente where idUbigeo = p.idUbigeoActual ) Direccion,          
 e.direccion +' - '+ (SELECT descripcion FROM Ubigeo where idUbigeo = e.ubigeo) as DireccionEESSOrigen,          
 u2.apellidoPaterno+' '+u2.apellidoMaterno+', '+u2.nombres as validador,          
 u2.cargo cargoValidador,          
 u2.codigoColegio colegioValidador,          
 u2.firmadigital firmaValidador,          
 @numeroInforme AS numeroInforme,        
 SolDireccionEESS = (Select Direccion from Establecimiento where idEstablecimiento = s.idEstablecimiento),        
 ora.observacion,        
 establecimiento = (Select codigoUnico+' - '+nombre from Establecimiento where idEstablecimiento = o.idEstablecimiento),       
 direccionActual = (Select Direccion from Establecimiento where idEstablecimiento = o.idEstablecimiento),        
 convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) fechaRecepcionRomINS,        
 Case When omr.idLaboratorioDestino in (983,995,996) and oe. fechaValidado >= '15-09-2020' Then 1 else 0 end as Inacal  ,      
 TipoDocumento = ldtd.glosa
 


 select *
 from Orden o (nolock)          
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad          
 left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo          
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen           
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito          
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1         
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial           
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden          
 inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
 JOIN dbo.Usuario u (NOLOCK) ON oe.idUsuarioIngreso = u.idUsuario          
 JOIN dbo.Usuario u2 (NOLOCK) ON isnull(oe.idUsuarioValEdicion, oe.idUsuarioValidado) = u2.idUsuario          
 left join Paciente p (nolock) on p.idPaciente = o.idPaciente           
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito          
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))          
 left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7           
 left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4            
 inner join Solicitante s on s.IdSolicitnte = o.solicitante          
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1         
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6     
 and oe.validado = 1               and o.idOrden = 'c578332a-db94-43bf-bab4-72769e8e50d2' 
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))        
 and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))          
 and ora.idsecuen = @nrosecuenia        
END




--Update OrdenMuestra set estado = 1 where idOrden = 'c578332a-db94-43bf-bab4-72769e8e50d2'  
select * from AnalitoOpcionResultado where idanalito = 'c45ac95d-1c76-4389-a832-888a3253c057'
select * from OrdenResultadoAnalito where idOrdenExamen = '029a970e-f8a2-4f57-b2ac-0ec9b24d9487'
Update OrdenResultadoAnalito set Resultado = '[{"AnalitoId":"c45ac95d-1c76-4389-a832-888a3253c057","idOrdenExamen":"029a970e-f8a2-4f57-b2ac-0ec9b24d9487","idOrdenResultadoAnalito":"40229361-0036-4c9f-b90a-0be5134a57e1","Id":"C45AC95D-1C76-4389-A832-888A3253C057","Value":"4065","Tipo":"combo"}]'
 where idOrdenExamen = '029a970e-f8a2-4f57-b2ac-0ec9b24d9487'
pNLS_ReportexOrden_DatosExamenes


/*******************************************************************************            
Descripcion: Obtiene informacion de la orden y los datos de las pruebas.            
Creado por: Terceros            
Fecha Creacion: 01/01/2017            
Modificacion: Se agegaron comentarios         
     Se visualiza la muestra primaria del examen - Marcos Mejia 04-11-2019          
EXEC pNLS_ReportexOrden_DatosExamenes 'c578332a-db94-43bf-bab4-72769e8e50d2',19493,'029a970e-f8a2-4f57-b2ac-0ec9b24d9487'      
*******************************************************************************/            
CREATE PROCEDURE [dbo].[pNLS_ReportexOrden_DatosExamenes]            
@idOrden uniqueidentifier,            
@idLaboratorioDestino int,            
@idOrdenExamen varchar(1000)            
AS            
BEGIN          
      
Declare @idTipoMuestra int      
select TOP 1 @idTipoMuestra = tm.idTipoMuestra from OrdenExamen oe inner join OrdenMaterial om on oe.idOrdenExamen = om.idOrdenExamen      
inner join OrdenMuestraRecepcion omr on om.idOrdenMaterial = omr.idOrdenMaterial      
inner join TipoMuestra tm on oe.idTipoMuestra = tm.idTipoMuestra      
where idOrdenMuestraRecepcion in       
   (select omr.idOrdenMuestraRecepcionAnterior from OrdenExamen oe inner join OrdenMaterial om on oe.idOrdenExamen = om.idOrdenExamen      
   inner join OrdenMuestraRecepcion omr on om.idOrdenMaterial = omr.idOrdenMaterial      
   where oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ',')))      
    
 select distinct o.idOrden, o.idEstablecimiento, tm.nombre as TipoMuestra,          
 u.idProfesion,u2.idProfesion,        
 --(select glosa from ListaDetalle where idLista = 12 and idDetalleLista = u.idProfesion),      
 --(select glosa from ListaDetalle where idLista = 12 and idDetalleLista = u2.idProfesion),      
 --' - Nro Colegiatura: ' + Convert(varchar(10),Isnull(u.codigoColegio,'')),      
 --' - Nro Colegiatura: ' + Convert(varchar(10),Isnull(u2.codigoColegio,'')),      
 enf.nombre Enfermedad,     
 Case When ex.idexamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','5A4A5684-6FF5-48BC-AD05-79C12B66490D') Then ex.nombre + ' ' + em.Glosa    
        else ex.nombre End nombreExamen,    
 a.nombre AS Componente,    
 ora.Resultado,    
 AVN.glosa ValorReferencia,            
 (select isnull(glosa2,'') from ListaDetalle where idLista = 12 and idDetalleLista = u.idProfesion) + ' ' + u.nombres + ' ' + u.apellidoPaterno + ' ' + u.apellidoMaterno       
 + ' - '  +   (CASE       
        WHEN u.idProfesion = 1 THEN 'CMP '      
        WHEN u.idProfesion = 2 THEN 'COP '      
        WHEN u.idProfesion = 3 THEN 'CBP '      
        WHEN u.idProfesion = 6 THEN 'CEP '      
        WHEN u.idProfesion = 7 THEN 'CTMP '      
        ELSE '' END) +       
  Convert(varchar(10),Isnull(u.codigoColegio,'')) AS Analista,            
 (select isnull(glosa2,'') from ListaDetalle where idLista = 12 and idDetalleLista = u2.idProfesion)  + ' ' + u2.nombres + ' ' + u2.apellidoPaterno + ' ' + u2.apellidoMaterno       
    + ' - '  +   (CASE       
        WHEN u2.idProfesion = 1 THEN 'CMP '      
        WHEN u2.idProfesion = 2 THEN 'COP '      
        WHEN u2.idProfesion = 3 THEN 'CBP '      
        WHEN u2.idProfesion = 6 THEN 'CEP '      
        WHEN u2.idProfesion = 7 THEN 'CTMP '      
        ELSE '' END) +Convert(varchar(10),Isnull(u2.codigoColegio,'')) AS Verificador,            
            
 CASE            
  WHEN exists (select 's' from OrdenResultadoAnalito where idOrdenExamen = @idOrdenExamen and idSecuen > 1)            
  THEN convert(varchar(10),ora.fechaRegistro,103)+' - '+ convert(varchar(5),ora.fechaRegistro,108)             
  ELSE convert(varchar(10),oe.fechaValidado,103)+' - '+ convert(varchar(5),oe.fechaValidado,108) END as FechaHoraEmision,            
            
 convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion ,          
 ora.idsecuen NroSecuencia, oe.estatusSol,   
 ora.interpretacion,          
 nroInforme = (Select top 1 numeroinforme from Informe where idorden = o.idorden and idordenexamen = oe.idordenexamen and nrosecuencia = ora.idsecuen and numeroinforme is not null),        
 Case When ex.idexamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','5A4A5684-6FF5-48BC-AD05-79C12B66490D') Then '' else em.Glosa end as Metodo ,  
 ex.iPruebaRapida,oepr.nombreEjecutor, plt.Plataforma,  
 Case When ex.idexamen in (select idExamen from ExamenInacal) Then 1 else 0 end as Inacal         
 from Orden o (nolock)            
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden          
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen             
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad             
 left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo             
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen            
 --inner join Informe inf (nolock) on inf.idorden = o.idorden and inf.idordenexamen = ora.idordenexamen          
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito            
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden             
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen            
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial             
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden            
 inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = ISNULL(@idTipoMuestra,OM.idTipoMuestra)            
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino            
 JOIN dbo.Usuario u (NOLOCK) ON isnull(oe.idUsuarioIngEdicion,oe.idUsuarioIngreso) = u.idUsuario            
 JOIN dbo.Usuario u2 (NOLOCK) ON oe.idUsuarioValidado = u2.idUsuario            
 left join Paciente p (nolock) on p.idPaciente = o.idPaciente             
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito            
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))            
 left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7   
 left join OrdenEjecutorPruebaRapida oepr on o.idOrden = oepr.idOrden          
 left join Plataforma plt (nolock) on oe.idPlataforma = plt.idPlataforma  
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1            
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6            
 and oe.validado = 1 and o.idOrden = @idOrden            
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))           
 and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))            
 order by TipoMuestra             
END





select * from DatoCategoriaDato where iddato in (553,507,676,677,680,691,692,694,696,699,701,704,717,728,781,856,857) order by orden
select * from dato where iddato in (553,507,676,677,680,691,692,694,696,699,701,704,717,728,781,856,857)
select * from CategoriaDato


select * from ordendatoclinico where idorden = 'AF8D2E32-1C64-4E4B-88E3-5FBBC223362B'


select NEWID(),idOrden,idEnfermedad,idCategoriaDato,idDato,noPrecisa,valor,null,null,1,getdate(),idUsuarioRegistro,null,null,valorDatoClinico
from #TmpDatoClinico

Alter Proc pINTI_OrdenDatoClinico
(
@idOrden uniqueidentifier = null,
@idDato int,
@idCategoriaDato int,
@valorDatoClinico varchar(100),
@valor varchar(1000),
@idUsuarioRegistro int
)
as
Begin
--
Insert into OrdenDatoClinico
select NEWID(),@idOrden,1005676,@idCategoriaDato,@idDato,0,@valor,null,null,1,getdate(),@idUsuarioRegistro,null,null,@valorDatoClinico
End

---
Create Proc pNLS_GetIdOrden
@codigoOrden varchar(12)
as
Select idOrden from Orden where codigoOrden = @codigoOrden


select * from enfermedad
----

select * from examen where nombre like '%sars%'
select * from ordenexamen	where idexamen = '1414FB09-2E09-47F5-B8F2-826643A2348B'
select * from orden where idorden= '8C1614B4-44D2-49A0-A84F-C689B62A3E3A'
select * from ExamenAnalito  where idexamen = '1414FB09-2E09-47F5-B8F2-826643A2348B'
select * from AnalitoOpcionResultado where idAnalito = 'C45AC95D-1C76-4389-A832-888A3253C057'


-----------------
Alter Procedure pINTU_OrdenPacienteExamenResultadoPendiente
(
@idUsuarioRegistro int,    
@codigoOrden varchar(20),  
@fechaRecepcion varchar(10),  
@horaRecepcion varchar(20),  
@idLaboratorioOrigen int ,  
@idLaboratorioDestino int,  
@fechaRecepcionP varchar(10),  
@horaRecepcionP varchar(20),  
@idUsuarioRecepcionP int,  
@fechaValidarMuestra varchar(10),  
@idUsuarioValidarMuestra int ,
@idUsuarioRegistroResultado int,
@FechaValidacion datetime,
@idSolicitante int
) 
--
As
--
Begin

Declare @idOrden Uniqueidentifier
Declare @idPaciente uniqueidentifier
declare @fechaActual datetime = getdate()
--
select @idOrden = idorden, @idPaciente = idPaciente from Orden where codigoOrden = @codigoOrden;
--
Update Orden set idUsuarioRegistro = @idUsuarioRegistro, idSolicitante  = @idSolicitante where idOrden = @idOrden
--
Update Paciente set idUsuarioRegistro = @idUsuarioRegistro where idPaciente = @idPaciente;
--
Update OrdenExamen  set conforme = 1, ingresado = 1, idUsuarioIngreso = @idUsuarioRegistroResultado, validado = 1,fechaValidado = @FechaValidacion, estatusE = 11 where idOrden = @idOrden;
--
Update OrdenMuestra set idUsuarioRegistro = @idUsuarioRegistro where idOrden = @idOrden;
--
Update MuestraCodificacion set idUsuarioRegistro = @idUsuarioRegistro where idMuestraCod in (Select idMuestraCod from OrdenMuestra where idOrden = @idOrden);
--
Update OrdenMaterial set idUsuarioRegistro = @idUsuarioRegistro where idOrden = @idOrden;
--
declare @idOrdenMaterial uniqueidentifier = (Select idOrdenMaterial from OrdenMaterial  where idOrden = @idOrden);
--
INSERT INTO OrdenMuestraRecepcion    
(idOrdenMuestraRecepcion,idOrdenMaterial,idOrden,conformeR  
,fechaRecepcion,horaRecepcion,    
idLaboratorioOrigen,  
idLaboratorioDestino,fechaEnvio,horaEnvio,  
fechaRecepcionP,  
horaRecepcionP,  
idUsuarioRecepcionP,  
conformeP,  
fechaValidarMuestra,  
idUsuarioValidarMuestra,estatusR,estatusP,estatus,estado,fechaRegistro,  
idUsuarioRegistro)    
VALUES    
(NewId(),@idOrdenMaterial,@idOrden,1,  
@fechaRecepcion,@horaRecepcion,    
@idLaboratorioOrigen,  
@idLaboratorioDestino,  
@fechaActual,@fechaActual,  
@fechaRecepcionP,  
@horaRecepcionP,  
@idUsuarioRecepcionP,  
1,  
@fechaValidarMuestra,  
@idUsuarioValidarMuestra,3,6,3,1,  
@fechaActual,@idUsuarioRegistro)    
-- 
select idOrdenExamen from OrdenExamen   where idOrden = @idOrden
--
End

/**************************************************************************************************************************  
Descripcion:   
Creado por:     
Fecha Creacion:   
**************************************************************************************************************************/    
CREATE PROCEDURE [dbo].[pINTI_OrdenMaterial]    
@idOrden varchar(100),  
@idMaterial int,  --252  
@idLaboratorio int,    
@idUsuarioRegistro int,    
@idOrdenMuestra varchar(100),  
@idOrdenExamen varchar(100),  
@fechaRecepcion varchar(10),  
@horaRecepcion varchar(20),  
@idLaboratorioOrigen int ,  
@idLaboratorioDestino int,  
@fechaRecepcionP varchar(10),  
@horaRecepcionP varchar(20),  
@idUsuarioRecepcionP int,  
@fechaValidarMuestra varchar(10),  
@idUsuarioValidarMuestra int  
AS    
BEGIN      
SET NOCOUNT ON    
--  
DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier , @newIdOrdenMaterial  uniqueidentifier, @fechaActual datetime  
--  
set @fechaActual = getdate();  
--  
SET @newIdOrdenMaterial = NEWID()    
SET @newIdOrdenMuestraRecepcion = NEWID()    
--  
INSERT INTO OrdenMaterial    
(idOrdenMaterial,idOrden,idMaterial,cantidad,idUsuarioRegistro,estatus,idOrdenMuestra,volumenMuestraColectada,    
noPrecisaVolumen,fechaEnvio,horaEnvio,idOrdenExamen,tipo,idlaboratorio)    
VALUES    
(@newIdOrdenMaterial,@idOrden,@idMaterial,1,@idUsuarioRegistro,2,@idOrdenMuestra,1,1,@fechaActual,@fechaActual,@idOrdenExamen,1,@idlaboratorio)  
  
--  
INSERT INTO OrdenExamenOrdenMuestra    
 ([idOrdenExamen],[idOrdenMuestra],[idUsuarioRegistro],[estatus])    
 VALUES    
 (@idOrdenExamen,@idOrdenMuestra,@idUsuarioRegistro,2)    
--  
INSERT INTO OrdenMuestraRecepcion    
(idOrdenMuestraRecepcion,idOrdenMaterial,idOrden,conformeR  
,fechaRecepcion,horaRecepcion,    
idLaboratorioOrigen,  
idLaboratorioDestino,fechaEnvio,horaEnvio,  
fechaRecepcionP,  
horaRecepcionP,  
idUsuarioRecepcionP,  
conformeP,  
fechaValidarMuestra,  
idUsuarioValidarMuestra,estatusR,estatusP,estatus,estado,fechaRegistro,  
idUsuarioRegistro)    
VALUES    
(@newIdOrdenMuestraRecepcion,@newIdOrdenMaterial,@idOrden,1,  
@fechaRecepcion,@horaRecepcion,    
@idLaboratorioOrigen,  
@idLaboratorioDestino,  
@fechaActual,@fechaActual,  
@fechaRecepcionP,  
@horaRecepcionP,  
@idUsuarioRecepcionP,  
1,  
@fechaValidarMuestra,  
@idUsuarioValidarMuestra,3,6,3,1,  
@fechaActual,@idUsuarioRegistro)    
--  
select @newIdOrdenMuestraRecepcion  
--  
END 