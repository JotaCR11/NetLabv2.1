Declare @CodigoOrden varchar(20)
declare @IdOrden uniqueidentifier
declare @IdOrdenExamen uniqueidentifier
declare @idOrdenMuestra uniqueidentifier
declare @newIdOrdenMaterial uniqueidentifier
declare @newIdOrdenMuestraRecepcion uniqueidentifier
declare @idUsuarioRegistro int
declare @estatus int = 1
Set @CodigoOrden = '06204ACD734'
set @idOrdenExamen = newid()
set @newIdOrdenMaterial = newid()
--
select @IdOrden = idOrden, @idUsuarioRegistro = idUsuarioRegistro from orden where codigoorden = @CodigoOrden
select @idOrdenMuestra = idOrdenMuestra from OrdenMuestra where idorden = @IdOrden
--
INSERT INTO OrdenExamen          
(idOrdenExamen,idOrden,idExamen,idUsuarioRegistro,idEnfermedad,idTipoMuestra,estatus,estatusE)          
VALUES          
(@idOrdenExamen,@IdOrden,'C5F591F3-C858-42CA-8CC8-32B42972F13B',@idUsuarioRegistro,1005680,217,@estatus,7)
--
INSERT INTO OrdenExamenOrdenMuestra
([idOrdenExamen],[idOrdenMuestra],[idUsuarioRegistro],[estatus])
VALUES
(@idOrdenExamen,@idOrdenMuestra,@idUsuarioRegistro,@estatus)
--
INSERT INTO OrdenMaterial
(idOrdenMaterial,idOrden,idMaterial,cantidad,idUsuarioRegistro,estatus,idOrdenMuestra,volumenMuestraColectada,
noPrecisaVolumen,fechaEnvio,horaEnvio,idOrdenExamen,tipo,idlaboratorio)
VALUES
(@newIdOrdenMaterial,@idOrden,322,1,@idUsuarioRegistro,@estatus,@idOrdenMuestra,1,1,getdate(),getdate(),@idOrdenExamen,1,23686)
--
SET @newIdOrdenMuestraRecepcion = NEWID()
--
INSERT INTO OrdenMuestraRecepcion
(idOrdenMuestraRecepcion,idOrdenMaterial,idOrden,fechaRecepcion,horaRecepcion,idUsuarioRegistro,idLaboratorioDestino,estatus,fechaEnvio,horaEnvio, idlaboratorioOrigen,estatusR)
VALUES
(@newIdOrdenMuestraRecepcion,@newIdOrdenMaterial,@idOrden,GETDATE(),GETDATE(),@idUsuarioRegistro,23686,@estatus,getdate(),getdate(),23686,2)

