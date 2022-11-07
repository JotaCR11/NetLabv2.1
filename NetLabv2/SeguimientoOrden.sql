use Netlab_Nuevo
-- Revisar muestras
-- MYCOBACTERIUM CM -  MYCOBACTERIUM CM : BACTERIA GRAM-POSITIVA CON ALTO CONTENIDO EN G+C - 
/*
[{"AnalitoId":"e3b114c8-de8b-4455-8e88-f6461686636b","Id":"E3B114C8-DE8B-4455-8E88-F6461686636B","Value":"1438","IdOrdenExamen":"7d2fc81e-e8ba-4558-b400-b10138e0e7bc","IdOrdenResultadoAnalito":"df4d7878-009a-4c36-a5d3-6e29d63bb4cb","Tipo":"combo","visible":0},{"AnalitoId":"e3b114c8-de8b-4455-8e88-f6461686636b","Id":"1475","Value":"on","IdOrdenExamen":"7d2fc81e-e8ba-4558-b400-b10138e0e7bc","IdOrdenResultadoAnalito":"df4d7878-009a-4c36-a5d3-6e29d63bb4cb","Tipo":"checkbox","visible":0}]
*/
 -- Update Usuario set contrasenia = PWDENCRYPT('123') where idUsuario = 72

Declare @CodigoOrden varchar(20)
declare @IdOrden       uniqueidentifier
declare @IdOrdenExamen uniqueidentifier 
Set @CodigoOrden = '05987ABK419'
					
/*
select o.codigoOrden from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod where codificacion in ('07126AAGVY')
*/

select @IdOrden = idOrden from Orden  witrh (nolock) where codigoorden = @CodigoOrden
select * from Orden  with (nolock) where codigoorden = @CodigoOrden
select * from HisOrden  with (nolock) where codigoorden = @CodigoOrden
select * from OrdenEjecutorPruebaRapida  with (nolock) where idorden = @idOrden
select * from Informe  with (nolock) where idOrden = @IdOrden
select * from paciente  with (nolock) where idpaciente in (select idPaciente from Orden where codigoorden = @CodigoOrden)
select * from Establecimiento  with (nolock)  where idEstablecimiento in (select idEstablecimiento from Orden where codigoorden = @CodigoOrden)
select * from OrdenExamen  with (nolock) where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) order by idExamen
select * from HisOrdenExamen  with (nolock) where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden)
select * from TipoMuestra  with (nolock) where idTipoMuestra in (select idTipoMuestra from OrdenExamen where idorden = @IdOrden)
select * from ordenmuestra  with (nolock) where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) 
select * from HisOrdenMuestra  with (nolock) where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) 
select * from MuestraCodificacion  with (nolock) where idMuestraCod in (select idMuestraCod from ordenmuestra where idorden = @IdOrden)
select * from OrdenMaterial  with (nolock) where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) 
select * from OrdenExamenOrdenMuestra  with (nolock) where idOrdenExamen in (select idOrdenExamen from ordenexamen where idorden = @IdOrden)
select * from OrdenMuestraRecepcion  with (nolock) where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) 
SELECT * FROM HisOrdenMuestraRecepcion where idOrdenMuestraRecepcion in (select idOrdenMuestraRecepcion from OrdenMuestraRecepcion  with (nolock) where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden))
select * from OrdenResultadoAnalito  with (nolock) where idOrdenExamen in (select idOrdenExamen from ordenexamen where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden))
select * from ordendatoclinico  with (nolock) where idorden = @Idorden
select * from OrdenMuestraResultadoRechazo  with (nolock) where idOrdenMuestraRecepcion in (select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idorden = @IdOrden)
select * from examen  with (nolock) where idExamen in (select idExamen from ordenexamen where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) )

select * from OrdenMuestraResultadoRechazo  with (nolock) where idOrdenMuestraRecepcion in (select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) )
select * from OrdenMuestraRecepcionRechazo  with (nolock) where idOrdenMuestraRecepcion in (select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) )
