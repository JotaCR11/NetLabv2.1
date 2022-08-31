----Eliminar una sola orden commit
Declare @CodigoOrden varchar(20)
declare @IdOrden uniqueidentifier
declare @IdOrdenExamen uniqueidentifier
Set @CodigoOrden = '00R16ACG792'
--
/*
*/

select @IdOrden = idOrden from orden where codigoorden = @CodigoOrden
select @IdOrdenExamen = idOrdenExamen from ordenexamen where idorden = @IdOrden
--
Delete from Orden where codigoorden = @CodigoOrden
Delete from OrdenExamen where idorden = @IdOrden
Delete from ordenmuestra where idorden = @IdOrden
Delete from OrdenMaterial where idorden = @IdOrden
Delete from OrdenExamenOrdenMuestra where idOrdenExamen in (select idOrdenExamen from ordenexamen where idorden = @IdOrden)
Delete from OrdenMuestraRecepcion where idorden = @IdOrden
Delete from OrdenResultadoAnalito where idOrdenExamen in (select idOrdenExamen from ordenexamen where idorden = @IdOrden)
Delete from OrdenDatoClinico where idorden = @IdOrden

delete from MuestraCodificacion where codificacion = '28356ABLRZ'
--
Update MuestraCodificacion set estado = 0 where idMuestraCod = '49BA76D5-2AAA-46B1-A589-60DB9377972F'
select * from MuestraCodificacion where idMuestraCod = '818D695F-A780-42CB-84B7-C25BBD169599'
------

select * from ordenexamen with (nolock) where idorden = '8c5fe551-29e6-4f33-8268-185f0f706348'
select * from orden with (nolock) where idorden = '8c5fe551-29e6-4f33-8268-185f0f706348'
select * from examen where nombre like '%sars%'
select * from paciente where nroDocumento = '75113273'
select * from orden where idPaciente= '2AD83402-54F7-4D08-92C4-8A5D97D6D0DE'
idExamen = '1414FB09-2E09-47F5-B8F2-826643A2348B'
select * from establecimiento where idEstablecimiento = 23736

pINTI_OrdenExamen2
