use Netlab_Nuevo
-- Revisar muestras
-- MYCOBACTERIUM CM -  MYCOBACTERIUM CM : BACTERIA GRAM-POSITIVA CON ALTO CONTENIDO EN G+C - 
/*
[{"AnalitoId":"e3b114c8-de8b-4455-8e88-f6461686636b","Id":"E3B114C8-DE8B-4455-8E88-F6461686636B","Value":"1438","IdOrdenExamen":"7d2fc81e-e8ba-4558-b400-b10138e0e7bc","IdOrdenResultadoAnalito":"df4d7878-009a-4c36-a5d3-6e29d63bb4cb","Tipo":"combo","visible":0},{"AnalitoId":"e3b114c8-de8b-4455-8e88-f6461686636b","Id":"1475","Value":"on","IdOrdenExamen":"7d2fc81e-e8ba-4558-b400-b10138e0e7bc","IdOrdenResultadoAnalito":"df4d7878-009a-4c36-a5d3-6e29d63bb4cb","Tipo":"checkbox","visible":0}]
uPDATE ORDENEXamEN SET estatusE= 11 WHERE IDORDENEXAMEN = '1BA75A19-880E-4A64-80C7-01C86EA1B6AC'
select * from examen where nombre like '%ARN%'
Update OrdenREsultadoAnalito set idAnalito = 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B' where idOrdenResultadoAnalito = '9E11A03E-D6F0-46D3-A3FB-9377C1395DF8' 
select * from ExamenMetodo where idExamen  = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'
select * from ExamenAnalito where idExamen = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE' --F2A69469-D3A1-4F06-9E89-7060B1CFDD2B
select * from ExamenAnalito where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
select * from establecimiento where nombre = 'LRN DE METAXENICAS Y ZOONOSIS VIRALES'
*/
-- Update Usuario set contrasenia = PWDENCRYPT('123') where idUsuario = 72

Declare @CodigoOrden varchar(20)
declare @IdOrden       uniqueidentifier
declare @IdOrdenExamen uniqueidentifier 
Set @CodigoOrden = '06204ANG587'
--23638ACH755
--11833AAJ567 
					
/*
1840CC7E-6171-4693-9808-D6722DC5C2EA
Update OrdenMuestraResultadoRechazo set idOrdenMuestraRecepcion = '00A914BF-663F-4A51-93FF-0174F0754850' where idOrdenMuestraRecepcion = '8855A86C-88DC-4FE8-80AD-FCDB46A3DB51'


Update OrdenMuestraRecepcion set conformeP = 0 , fechaValidarMuestra = getdate(), idUsuarioValidarMuestra= 3922, estatusP = 6 
where idOrdenMuestraRecepcion = '00A914BF-663F-4A51-93FF-0174F0754850'

322 idMaterial
217 hispado
Edicion de Examen y tipo de Muestra
Update OrdenExamen   set idTipoMuestra = 46, idExamen = '65359FC8-B5D2-4ED0-97B5-4F51E451C6A2' where idOrdenExamen = '178AC3D8-A2BC-423A-8E22-B58AD010FD86'
Update OrdenMuestra  set idTipoMuestra = 46 where idOrdenMuestra  = '5DC23ABA-984C-4983-8DDF-649C19CFD244'
Update OrdenMaterial set idMaterial =  154   where idOrdenMaterial = '501178F7-F6D1-4C33-BF96-3D27FBC5C685'

Update OrdenMuestraRecepcion set idLaboratorioOrigen = 24022 , idLaboratorioDestino=24022  where idOrdenMuestraRecepcion = 'FA431E13-34C1-46A7-9F7B-4B4F35B36A8D'
select * from ExamenEstablecimiento where idEstablecimiento = 2168 and idExamen = '03961B5B-CDAC-4D82-A6C5-CA0C81B6993E'
insert into ExamenEstablecimiento 
select '7756BBFF-3D16-495D-94E8-458D662ED3A7',2168,45,45,1,getdate(),72,null,null
select * from material With(nolock) where idtipomuestra = 217 and estado = 1
select * from tipomuestra With(nolock) where idtipomuestra = 217 and estado = 1
select top 10 * from orden order by fechaREgistro de
select * from solicitante where idSolicitnte in (143,28830)

select o.codigoOrden, OM.fechaColeccion , om.idOrdenMuestra
from Orden o 
inner join ordenmuestra om on o.idOrden= om.idOrden 
inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod 
where codificacion in ('ESACAADGHD','ESACAADGHC','ESACAADGGZ','ESACAADGGV','ESACAADGGR','ESACAADGGP','ESACAADGGM','ESACAADGGL','ESACAADGGK')

update ordenmuestra set fechaColeccion = '2022-12-07' where idOrdenMuestra in (
select distinct om.idOrdenMuestra
from Orden o 
inner join ordenmuestra om on o.idOrden= om.idOrden 
inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod 
where codificacion in ('ESACAADGHD','ESACAADGHC','ESACAADGGZ','ESACAADGGV','ESACAADGGR','ESACAADGGP','ESACAADGGM','ESACAADGGL','ESACAADGGK'))

SELECT * FROM MUESTRACODIFICACION WHERE codificacion = 'ISLCEBBXRG'

UPDATE ORDENEXAMEN SET ESTATUSE = -100 WHERE IDORDENEXAMEN = '1BA75A19-880E-4A64-80C7-01C86EA1B6AC'
UPDATE ORDEN SET ESTATUS  = -100,estado = -100 WHERE IDoRDEN = '409FC9FD-D40A-4BCE-81D8-262146F85948'
select * from paciente where nroDocumento = '42035307'
select * from orden where idPaciente = 'DADE36C5-CD66-43F3-A142-DD2BF870E33B' order by fecharegistro desc
Update OrdenMuestraRecepcion set ESTATUSp = 4, conformeP = null, fechaValidarMuestra = null,idUsuarioValidarMuestra = null where idOrdenMuestraRecepcion = '0933680E-1D47-41B5-8F0E-74404EEDA4E9'
Delete From OrdenMuestraResultadoRechazo where idOrdenMuestraRecepcion = '0933680E-1D47-41B5-8F0E-74404EEDA4E9'

Update OrdenMAterial set idLaboratorio = 991 where idOrdenMAterial in('9FB8AB02-D701-4D58-A236-D4BCF81EC9D0','B6C131D5-45F3-43E1-B446-9D8C22797C18','5C48C4F0-457E-4187-B9B0-BE1E8AE50FB3','B1F75DDD-06F4-4C26-A739-AB9042E64FF2')
Update OrdenMuestraREcepcion set idLaboratorioOrigen = 991,idLaboratorioDestino = 991 where idOrdenMuestraRecepcion in('22095F41-7CAC-4C4B-9FCF-A2C261E1169F','DB6A040B-4BA2-485C-8B2A-1788081A0A4C','5D1D57C0-9263-4C0C-A99D-9FAEE6DDAF9B','7709D979-62AB-4C69-9F98-FCA680DD1C42')
*/

select @IdOrden = idOrden from Orden  witrh (nolock) where codigoorden = @CodigoOrden
select * from usuario where idUsuario IN (5905,439)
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

select * from OrdenMuestraRecepcionRechazo  with (nolock) where idOrdenMuestraRecepcion in (select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idorden in(select idOrden from Orden where codigoorden = @CodigoOrden) )
