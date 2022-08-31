use Netlab_Nuevo
--
Declare @CodigoOrden varchar(20)
declare @IdOrden       uniqueidentifier
declare @IdOrdenExamen uniqueidentifier 
Set @CodigoOrden ='00R16ACI882' --'10459AAM413'
					
/*00R16AAA987 
23159AAS134 2022-04-21 12:51:18.307
23159AAR862 2022-03-07 16:25:33.693
23159AAT065 2022-07-25 20:11:44.553
43633603
,'23159AAXKE','23159AAXKF','08656AABSI'
COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RIFAMPICINA [SUSCEPTIBILIDAD] POR METODO DE AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN SIMULTÁNEA DE LA TUBERCULOSIS
Descripción	Tipo	Eliminar
COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RIFAMPICINA [SUSCEPTIBILIDAD] POR METODO DE AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN SIMULTÁNEA DE LA TUBERCULOSIS
s
select o.codigoOrden
from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod where codificacion in ('00R16AECZK')


select o.codigoOrden
from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod where codigolineal in ('00R16AECOV')


Update OrdenMuestraRecepcion set idLaboratorioDestino = 995, idLaboratorioOrigen = 995, conformeR= 1,  estatusR=3, estatusP=6, estatus = 3 where idOrden = 'CEBD60E9-FE73-4256-866E-DD64719F5637'



SELECT * FROM PACIENTE	where nroDocumento = '71551569'
select * from orden where idPaciente = '9BD408DE-656A-469B-A5B5-3BFB87B1DBBF'

select * from muestracodificacion where codificacion in ('07948AAANR','08265AAXSU','08265AAXSV','08265AAXSW','08265AAXSX','18306AAOBW','08564AAEYY','07948AAANS','08265AAXSZ','08671AAEIH','08265AAXSY')
select * from paciente where nroDocumento = '09798279'
select * from orden where idOrden = '309C30A3-F14B-4483-9A4D-510B7813608D'
select * from hisorden where idPaciente = '9991E028-7457-4A63-B26D-873FC24142E1'
- 
uPDATE Orden set idPaciente  = '8D5DD151-D97B-46B7-B15A-95B4E20973C8' where idOrden = 'DCA31459-B763-42E5-AB23-3720CC28CA62'
--
SELECT * FROM ORDEN WHERE idPaciente = '9991E028-7457-4A63-B26D-873FC24142E1'
UPdate Orden set estado = 100 where codigoORden = '00R16ACH666'
uPDATE ORDENexamen set estado = 100 WHERE IDORDEN = '93CCC5A2-0736-499A-B36E-2B111361EE04'
select  distinct codigoOrden
 select * from OrdenResultadoAnalito
uPDATE oRDEN set fechasolicitud = '2022-07-07' where codigoOrden in ('01291AAE829','01291AAE830','01291AAE831','01291AAE832','01291AAE833','01291AAE834','01291AAE835','01291AAE836','01291AAE837')
Update OrdenExamen set estatusE = 11 where idOrdenExamen = '2D70E297-486D-48E4-91BB-A3160DB7557B'
Update OrdenResultadoAnalito set convResultado = 'POSITIVO -  POSITIVO : Fluoroforo -  ROX -  POSITIVO : CT -  27.76', resultado = '[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"2d70e297-486d-48e4-91bb-a3160db7557b","IdOrdenResultadoAnalito":"bc363ed9-f28c-4884-bb89-679e6b099814","Tipo":"combo"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"2d70e297-486d-48e4-91bb-a3160db7557b","IdOrdenResultadoAnalito":"bc363ed9-f28c-4884-bb89-679e6b099814","Tipo":"checkbox"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"2d70e297-486d-48e4-91bb-a3160db7557b","IdOrdenResultadoAnalito":"bc363ed9-f28c-4884-bb89-679e6b099814","Tipo":"checkbox"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2667","IdOrdenExamen":"2d70e297-486d-48e4-91bb-a3160db7557b","IdOrdenResultadoAnalito":"bc363ed9-f28c-4884-bb89-679e6b099814","Tipo":"combo"},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"27.76","IdOrdenExamen":"2d70e297-486d-48e4-91bb-a3160db7557b","IdOrdenResultadoAnalito":"bc363ed9-f28c-4884-bb89-679e6b099814","Tipo":"inputtext"}]' where idOrdenREsultadoAnalito = 'BC363ED9-F28C-4884-BB89-679E6B099814'


Update OrdenExamen set idUsuarioValidado = 112 where idOrdenExamen = 'B07E42BE-8FAB-47A2-887D-360533F8A85A'
Update OrdenExamenLiberacionResultado set estado = 0 where idOrdenExamen = '21CA1E73-FCCA-494E-9C8E-61296B54D2F0'


Update OrdenResultadoAnalito set convResultado = '', resultado = '' where idOrdenREsultadoAnalito = 'BC363ED9-F28C-4884-BB89-679E6B099814'
--
Ocultar Resultado Mono
select  distinct codigoOrden, ora.convResultado, ora.resultado, oe.idOrdenExamen, idOrdenResultadoAnalito
from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod 
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenResultadoAnalito ora on ora.idOrdenExamen = oe.idOrdenExamen
where codificacion in ('09251ACNGF','05200AADBC','15230AASXI')
--
codigoOrden	convResultado	resultado
05200AAC160	 POSITIVO - 	[{"AnalitoId":"e81ec304-8908-456a-916f-b47597bab716","Id":"E81EC304-8908-456A-916F-B47597BAB716","Value":"3388","IdOrdenExamen":"afeffa89-474e-4f19-b2fa-86b375f34120","IdOrdenResultadoAnalito":"43d2d6f9-51b2-4422-ad99-a94ce47be8ac","Tipo":"combo","visible":0}]

09251ABS965	 POSITIVO - 	[{"AnalitoId":"e81ec304-8908-456a-916f-b47597bab716","Id":"E81EC304-8908-456A-916F-B47597BAB716","Value":"3388","IdOrdenExamen":"6a259f68-27df-4712-b0c6-f5c5ee47068a","IdOrdenResultadoAnalito":"45842e58-63fd-4abc-8e87-ab4da37aed7a","Tipo":"combo","visible":0}]
15230AAN236	 POSITIVO - 	[{"AnalitoId":"e81ec304-8908-456a-916f-b47597bab716","Id":"E81EC304-8908-456A-916F-B47597BAB716","Value":"3388","IdOrdenExamen":"b0d5084c-6181-4495-a192-38f4437f1cf0","IdOrdenResultadoAnalito":"a68cd7ee-ad63-4f56-9694-9a56f6a5a3b8","Tipo":"combo","visible":0}]

Update Orden set estado = 2 where codigoOrden in ('05200AAC160','09251ABS965','15230AAN236')
Update OrdenExamen set estatusE = 11 where idOrden in (select idOrden from Orden where codigoOrden in ('05200AAC160','09251ABS965','15230AAN236'))
Update OrdenResultadoAnalito set convResultado = 'POSITIVO', resultado = '[{"AnalitoId":"e81ec304-8908-456a-916f-b47597bab716","Id":"E81EC304-8908-456A-916F-B47597BAB716","Value":"3388","IdOrdenExamen":"afeffa89-474e-4f19-b2fa-86b375f34120","IdOrdenResultadoAnalito":"43d2d6f9-51b2-4422-ad99-a94ce47be8ac","Tipo":"combo","visible":0}]' where idOrdenREsultadoAnalito in ('43D2D6F9-51B2-4422-AD99-A94CE47BE8AC')
Update OrdenResultadoAnalito set convResultado = 'POSITIVO', resultado = '[{"AnalitoId":"e81ec304-8908-456a-916f-b47597bab716","Id":"E81EC304-8908-456A-916F-B47597BAB716","Value":"3388","IdOrdenExamen":"6a259f68-27df-4712-b0c6-f5c5ee47068a","IdOrdenResultadoAnalito":"45842e58-63fd-4abc-8e87-ab4da37aed7a","Tipo":"combo","visible":0}]' where idOrdenREsultadoAnalito in ('45842E58-63FD-4ABC-8E87-AB4DA37AED7A')
Update OrdenResultadoAnalito set convResultado = 'POSITIVO', resultado = '[{"AnalitoId":"e81ec304-8908-456a-916f-b47597bab716","Id":"E81EC304-8908-456A-916F-B47597BAB716","Value":"3388","IdOrdenExamen":"b0d5084c-6181-4495-a192-38f4437f1cf0","IdOrdenResultadoAnalito":"a68cd7ee-ad63-4f56-9694-9a56f6a5a3b8","Tipo":"combo","visible":0}]' where idOrdenREsultadoAnalito in ('A68CD7EE-AD63-4F56-9694-9A56F6A5A3B8')

--
Ocultar Resultado COVID 
POSITIVO
[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"2ebd7a5f-75df-4998-8374-6c8435703891","IdOrdenResultadoAnalito":"4986829d-76e7-4b39-94e9-453bb16f0f00","Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2667","IdOrdenExamen":"2ebd7a5f-75df-4998-8374-6c8435703891","IdOrdenResultadoAnalito":"4986829d-76e7-4b39-94e9-453bb16f0f00","Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"2ebd7a5f-75df-4998-8374-6c8435703891","IdOrdenResultadoAnalito":"4986829d-76e7-4b39-94e9-453bb16f0f00","Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"2ebd7a5f-75df-4998-8374-6c8435703891","IdOrdenResultadoAnalito":"4986829d-76e7-4b39-94e9-453bb16f0f00","Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"25'61","IdOrdenExamen":"2ebd7a5f-75df-4998-8374-6c8435703891","IdOrdenResultadoAnalito":"4986829d-76e7-4b39-94e9-453bb16f0f00","Tipo":"inputtext","visible":0}]


Update Orden set estado = 100 where codigoOrden in ('05200AAC160','09251ABS965','15230AAN236')
Update OrdenExamen set estatusE = 100 where idOrdenExamen in ('AFEFFA89-474E-4F19-B2FA-86B375F34120','6A259F68-27DF-4712-B0C6-F5C5EE47068A','B0D5084C-6181-4495-A192-38F4437F1CF0')
Update OrdenResultadoAnalito set convResultado = '', resultado = '' where idOrdenREsultadoAnalito in ('43D2D6F9-51B2-4422-AD99-A94CE47BE8AC','45842E58-63FD-4ABC-8E87-AB4DA37AED7A','A68CD7EE-AD63-4F56-9694-9A56F6A5A3B8')
--


select * from usuario where documentoIdentidad = '71551569'
*/



--02864AAI617 02864AAI618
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

select * from usuario where login = 'sespetia'
SELECT * FROM CriterioRechazo WHERE idCriterioRechazo = 109
SELECT* FROM Establecimiento where idEstablecimiento = 994
select * from TipoMuestra where idTipoMuestra in (271,274,281)
select * from OrdenExamenLiberacionResultado where IdOrdenExamen = '21ca1e73-fcca-494e-9c8e-61296b54d2f0'
SELECT * FROM ESTABLECIMIENTO where idEstablecimiento = 994
/*select * from orden where nroOficio = '2122022DPCAPHCH2022'
select * from hisOrdenResultadoAnalito
select * from examentipomuestra where idExamen = '8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7'
select * from material where idTipoMuestra = 281
nombre like '%monke%'/

Update OrdenResultadoAnalito set Observacion = 'Este informer corregido reemplaza al informe de resultados N° 3104356, donde se modificó la fecha de toma de muestra y el nombre del paciente.' where idOrdenResultadoAnalito = '794455B2-918B-4E3B-9F19-32728145B1EB'
Update Paciente set nombres = 'STEFANO FRANCISCO' where idPaciente = '34E71F4B-ADDE-41D1-9ECD-A2E83D93FA56'

Update OrdenExamen set idTipoMuestra = 281,idExamen = '8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7' where idOrdenExamen = '422183DA-7E0A-4801-B81F-879FFB6E989C'
Update OrdenMuestra set idTipoMuestra = 281 where idOrdenMuestra = '30A8344D-0D5E-4DE9-B3E2-9AFE9F2711C2'
Update OrdenMaterial set idMaterial = 387 where idOrdenMaterial = 'FF850B87-74B7-4627-A547-5164DBFDEFF4'

--rselect getdate()+0.33
--select * from usuario where IDUSUARIO IN (432)
--SELECT * FROM PLATAFORMA WHERE IDPLATAFORMA = 12
hg
07633ABD272
07633ABD274
07633ABD275
07633ABD273

[{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"F12BFF4D-DA43-429A-BA11-199AE69BD6A5","Value":"2464","IdOrdenExamen":"720a5a79-c26a-4e89-9942-2665006d1db7","IdOrdenResultadoAnalito":"d0db30b6-e378-439e-a222-83b1550693d1","Tipo":"combo","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1616","Value":"0","IdOrdenExamen":"720a5a79-c26a-4e89-9942-2665006d1db7","IdOrdenResultadoAnalito":"d0db30b6-e378-439e-a222-83b1550693d1","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1617","Value":"36","IdOrdenExamen":"720a5a79-c26a-4e89-9942-2665006d1db7","IdOrdenResultadoAnalito":"d0db30b6-e378-439e-a222-83b1550693d1","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1618","Value":"40","IdOrdenExamen":"720a5a79-c26a-4e89-9942-2665006d1db7","IdOrdenResultadoAnalito":"d0db30b6-e378-439e-a222-83b1550693d1","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1619","Value":"0.01","IdOrdenExamen":"720a5a79-c26a-4e89-9942-2665006d1db7","IdOrdenResultadoAnalito":"d0db30b6-e378-439e-a222-83b1550693d1","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1620","Value":"0.01","IdOrdenExamen":"720a5a79-c26a-4e89-9942-2665006d1db7","IdOrdenResultadoAnalito":"d0db30b6-e378-439e-a222-83b1550693d1","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1621","Value":"0.90","IdOrdenExamen":"720a5a79-c26a-4e89-9942-2665006d1db7","IdOrdenResultadoAnalito":"d0db30b6-e378-439e-a222-83b1550693d1","Tipo":"inputtext","visible":0}]


Update Orden set estatus = 2 where idOrden = '9EF4529C-2C17-4781-ABC3-48A7AC79F46F'
select distinct o.codigoOrden, mc.idmuestracod, mc.codificacion
from orden o
inner join OrdenExamen oe on o.idorden = oe.idOrden
inner join OrdenMuestra om on oe.idOrden = om.idOrden
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where  --oe.codigoExamen = '000001718705'
mc.codificacion in ('02817AACKT')
06207AAV965
06207AAV968
 Mycobacterium Tuberculosis Detectado -  Mycobacterium Tuberculosis Detectado : Trazas -  Resistencia a Rifampicina Indeterminada - 

 Update OrdenExamen set LRComentarioAdicional = 'Error Humano' where idOrdenExamen in( '25016A60-31DE-4267-8D39-7C8F8EAA89CB')

UPdate OrdenExamen set LRComentarioAdicional = '' where idORdenExamen = '38969D13-EDBD-4949-B351-434C21A360D1'

select * from establecimiento where idEstablecimiento = 6635
Update ordenresultadoAnalito set resultado = null, convresultado = null where idOrdenResultadoAnalito = 'DB84791E-81B2-4699-A7BC-A937488C5B5D'
Update Orden set estatus = 2 where idOrden = '25DCAF1C-FE30-494D-A258-90FF366E3330'
Update OrdenExamen set idExamenMetodo = null where idOrdenexamen = 'EB0C6300-1A87-40CC-919B-7E67CA2EBBBB'
Update OrdenResultadoAnalito set resultado = '[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2581","IdOrdenExamen":"8982B38F-0F19-467B-BF43-ADB3CE16C4EE","IdOrdenResultadoAnalito":"4953D363-F279-4402-8E5F-B09290F716B1","Tipo":"combo","visible":"0"}]' 
where idOrdenResultadoAnalito = '4953D363-F279-4402-8E5F-B09290F716B1'

	Update OrdenExamen set estatusSol = 0 , fechaSol = null, idUsuarioSol = null where idOrdenExamen = 'BD019E2A-FAA1-4CAF-8670-37936CDCB050'
uPDATE OrdenMuestraRecepcion set fechaRecepcion = '2022-01-19' where idOrdenMuestraRecepcion =  'BC6941A6-B034-4A93-A899-FD7F1AA2779C' 
Update OrdenmUESTRA set FechaColeccion= '2021-02-22' where idOrdenMuestra = '66153F5F-750A-4A08-96DA-7A21B748486C'
Update Orden set idEstablecimientoEnvio = 22538 where idOrden = '07D39374-8AAC-4E33-A0B9-8726418E9D7D'
select * from paciente where nroDocumento = '447553612'
uPDATE 
select * from orden where idorden = 'E27E5531-0B7F-4F14-8E97-3F6D9FF4FE20'
Update orden set idPAciente = 'E15C7334-1612-403C-9852-C29915749B2D' where idorden = 'E27E5531-0B7F-4F14-8E97-3F6D9FF4FE20'

Select * from paciente where nroDocumento = '09514991'


Update OrdenMuestra set idMuestraCod = 'EEF35A50-E204-4D42-975A-CE7EC16FA73F' where idOrden = 'FAF44CB4-B42E-4A9C-A66D-FE5015961CB7'
Update OrdenExamen set codigoExamen = 'ESACAACXBE' where idOrden = 'FAF44CB4-B42E-4A9C-A66D-FE5015961CB7'
Update MuestraCodificacion set estado = 1 where idMuestraCod = 'EEF35A50-E204-4D42-975A-CE7EC16FA73F'


Update MuestraCodificacion set estado = 1 where idMuestraCod = '0E63C319-6BE2-449B-A6A7-AC8A26E7CBE6'


Update usuario set contrasenia = PWDEncrypt('123') where login = 'evalencia'
select * from usuario where login = 'evalencia'
select count(mc.idMuestracod) total,mc.fecharegistro,e.nombre
from muestracodificacion mc (nolock) 
inner join establecimiento e (nolock) on mc.idestablecimiento = e.idEstablecimiento
where Convert(date,mc.fecharegistro) = '13/01/2022' 
group by e.nombre,mc.fecharegistro 
order by 2

Select * from OrdenMuestra where  idMuestraCod  = '024D8E5B-A841-490B-B1FD-B31FBEBB4EEB'

Update OrdenMuestra set idMuestraCod = 'A16787FE-CB03-4D5F-90CD-74658738A9FB' where idordenMuestra = '2DA21B3D-A2E7-49BA-8E57-C595D7B97C73'
Update MuestraCodificacion set estado = 1 where idMuestraCod = 'A16787FE-CB03-4D5F-90CD-74658738A9FB'
Update MuestraCodificacion set estado = 0 where idMuestraCod = '2D5B8192-365C-41E2-B5C6-31E02D9C3988'

18011AAFCY
A16787FE-CB03-4D5F-90CD-74658738A9FB

18011AAFCZ
2D5B8192-365C-41E2-B5C6-31E02D9C3988


select * from muestracodificacion where Convert(date,fecharegistro) = '13/01/2022' and idestablecimiento = 17321
select * from Establecimiento where  idestablecimiento = 13309
select * from muestracodificacion where codigoLineal = '' 000010350311'
select * from muestracodificacion where codificacion IN  ('06081AAAJQ')
Select * from muestracodificacion where idEstablecimiento = 18314 and estado = 0 order by codificacion
select * from establecimiento where codigoUnico = '00015118'
select * from establecimiento where NOMBRE LIKE '%DIRIS LIMA CENTRO%'
Insert into MuestraCodificacion 
select newId(),18314, null,'ESACAACXBF',0,getdate(),72,null,null,null
Update OrdenMuestraRecepcion set idLaboratorioDestino = 995 where idOrdenMuestraREcepcion = 'BC6941A6-B034-4A93-A899-FD7F1AA2779C'
Update OrdenMuestraRecepcion set idLaboratorioOrigen = 21465, idLaboratorioDestino = 991 where idOrdenMuestraREcepcion = 'E5A68CEE-9529-4657-AF29-B07348406DCC'
SELECT * FROM USUARIO WHERE idusuario =4993
Update PAciente set apellidoMaterno = 'ROJAS DE TORRES' WHERE IDpaCIENTE = '40C2780B-226E-4A1C-A3F2-AFCE8B4F2A26'
Update PAciente set nombres = 'RUSSY DANIELA' WHERE IDpaCIENTE = '7DEC4942-BB52-41EC-8E56-5E26B23ABC13'
Update Orden set estatus= 2 where idOrden= 'CA8960B9-0E5D-4659-B5FD-C2E1F21CE28B'
CD4 celulas/ul.: 292 -  CD8 celulas/ul.: 1138 -  CD3 celulas/ul.: 1475 -  CD4/CD8: 0.26 -  CD4/CD3: 0.20 
insert into OrdenDatocLinico
Select newid(),'F53009B3-6254-4FB4-967F-8091F379B9C0',1005680,172,554,0,'NO PRECISA',null,1,0,getdate(),null,null,null,'NO PRECISA'

SELECT idOrdenDatoClinico FROM OrdenDAtocLinico where idDato = 554 and valor is null and valorDatoClinico is null AND YEAR(fechaRegistro) = 2021  AND mONTH(fechaRegistro) = 12 and estado in (0,1)

Update ORden set estado = 1 where idOrden= '6492D020-3A88-4681-B664-832D66370777'
Update ORdenExamen set estado = 1 where idOrden= '6492D020-3A88-4681-B664-832D66370777'
Update ORdenMuestra set estado = 1 where idOrden= '6492D020-3A88-4681-B664-832D66370777'
Update ORdenMaterial set estado = 1 where idOrden= '6492D020-3A88-4681-B664-832D66370777'
Update OrdenMuestraRecepcion set estado = 1 where idOrden= '6492D020-3A88-4681-B664-832D66370777'


Update OrdenMuestraREcepcion set idlaboratorioOrigen = 991 , idlaboratorioDEstino = 991 where idOrdenMuestraRecepcion= 'F7163D1C-6E87-403F-A474-9F358B41575C'
Update ORdenMaterial set idlaboratorio = 991 where idOrdenMaterial = 'EFB16CDC-4DE3-4F04-A023-C652B6FD6BC4'

Update ORdenMaterial set idlaboratorio = 991 where idOrden in (select idOrden from Orden where codigoOrden in ('09251ABN062','09251ABN068','09251ABN069','09251ABN071','09251ABN075','09251ABN076'))
Update OrdenMuestraREcepcion set idlaboratorioOrigen = 991 , idlaboratorioDestino = 991 where idOrden in (select idOrden from Orden where codigoOrden in ('09251ABN062','09251ABN068','09251ABN069','09251ABN071','09251ABN075','09251ABN076'))


SELECT * FROM OrdenDAtocLinico where idDato = 554 and
idOrden in (select o.idORden frOM Orden o 
			inner join ordenmuestra om on o.idOrden = om.idorden 
			inner join MuestraCodificacion mc on om.idmuestracod = mc.idmuestracod where 
mc.codificacion in ('04342aaczc','04329aacya','11126aansi','04317aaiwb','04370aaczw','04370aaczi'))


Update OrdenDatoClinico set
noPrecisa= 1, valor = 'NO PRECISA', VALORDATOCLINICO= 'NO PRECISA'
Where idOrdenDatoClinico in (
SELECT idOrdenDatoClinico FROM OrdenDAtocLinico where idDato = 554 and
idOrden in (select o.idORden frOM Orden o 
			inner join ordenmuestra om on o.idOrden = om.idorden 
			inner join MuestraCodificacion mc on om.idmuestracod = mc.idmuestracod where 
			mc.codificacion in ('04342aaczc','04329aacya','11126aansi','04317aaiwb','04370aaczw','04370aaczi')))

Update OrdenDAtocLinico set noPrecisa = 1, valor = 'NO PRECISA', VALORDATOCLINICO= 'NO PRECISA' 
where idDato = 554 and valor is null and valorDatoClinico is null AND YEAR(fechaRegistro) = 2021  AND mONTH(fechaRegistro) = 12 and estado in (0,1)


SELECT count(1) from ordendatoclinico where idDato = 554 and valor is null and valorDatoClinico is null AND YEAR(fechaRegistro) = 2021  AND mONTH(fechaRegistro) = 11 and estado in (0,1)--426608
SELECT count(1) from ordendatoclinico where idDato = 554 and valor is null and valorDatoClinico is null AND YEAR(fechaRegistro) = 2021  AND mONTH(fechaRegistro) = 10 and estado in (0,1)--374307
SELECT count(1) from ordendatoclinico where idDato = 554 and valor is null and valorDatoClinico is null AND YEAR(fechaRegistro) = 2021  AND mONTH(fechaRegistro) = 9  and estado in (0,1)--337885
SELECT count(1) from ordendatoclinico where idDato = 554 and valor is null and valorDatoClinico is null AND YEAR(fechaRegistro) = 2021  AND mONTH(fechaRegistro) = 8  and estado in (0,1)--331057
SELECT count(1) from ordendatoclinico where idDato = 554 and valor is null and valorDatoClinico is null AND YEAR(fechaRegistro) = 2021  AND mONTH(fechaRegistro) = 7  and estado in (0,1)--320083

Update ORdenExamen set idUsuarioIngreso = 3468 where idOrdenExamen in ('1AFDD527-3553-4412-9CD1-FA9F7387F4E1')
Update Orden set IDeSTABLECIMIENTO= 2128, idUsuarioRegistro =  2430, SOLICITANTE = 8712 where idOrden = 'C1420AB4-3D62-46CB-AF72-CE66E22319DF'
Update OrdenExamen set idUsuarioRegistro =  2430, idUsuarioEdicion = 1957,idUsuarioIngreso = 1957,idUsuarioIngEdicion=1957 , fechaValidado = getdate()+0.33, idUsuarioValidado= 2659 where idOrden = 'C1420AB4-3D62-46CB-AF72-CE66E22319DF'
Update OrdenMuestra set horaColeccion = '14:30', idUsuarioRegistro = 2430  where idOrden = 'C1420AB4-3D62-46CB-AF72-CE66E22319DF'
Update OrdenMaterial set  horaEnvio = '14:30', idUsuarioRegistro = 2430  where idOrden = '249BC2E5-24B5-4149-85FE-893C43855086'
Update OrdenMuestraRecepcion set  idUsuarioRegistro =  2430 where idOrden = '249BC2E5-24B5-4149-85FE-893C43855086'


[{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Value":"2464","IdOrdenExamen":"df381ed7-b564-4001-8698-ab5454271ecb","IdOrdenResultadoAnalito":"b82c0c60-041a-4c59-9aae-186453ad6420","Tipo":"combo"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1616","Value":"292","IdOrdenExamen":"df381ed7-b564-4001-8698-ab5454271ecb","IdOrdenResultadoAnalito":"b82c0c60-041a-4c59-9aae-186453ad6420","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1617","Value":"1138","IdOrdenExamen":"df381ed7-b564-4001-8698-ab5454271ecb","IdOrdenResultadoAnalito":"b82c0c60-041a-4c59-9aae-186453ad6420","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1618","Value":"1475","IdOrdenExamen":"df381ed7-b564-4001-8698-ab5454271ecb","IdOrdenResultadoAnalito":"b82c0c60-041a-4c59-9aae-186453ad6420","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1619","Value":"0.26","IdOrdenExamen":"df381ed7-b564-4001-8698-ab5454271ecb","IdOrdenResultadoAnalito":"b82c0c60-041a-4c59-9aae-186453ad6420","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1620","Value":"0.20","IdOrdenExamen":"df381ed7-b564-4001-8698-ab5454271ecb","IdOrdenResultadoAnalito":"b82c0c60-041a-4c59-9aae-186453ad6420","Tipo":"inputtext"}]

CD4 celulas/ul.: 292 -  CD8 celulas/ul.: 1138 -  CD3 celulas/ul.: 1475 -  CD4/CD8: 0.26 -  CD4/CD3: 0.20 


Update OrdenExamen set estatusE= 7,ingresado = null,fechaIngreso = null,idUsuarioIngreso = null  where idOrdenExamen = 'DF381ED7-B564-4001-8698-AB5454271ECB'
Update OrdenResultadoAnalito set convResultado = null,resultado = null where idOrdenResultadoAnalito = 'B82C0C60-041A-4C59-9AAE-186453AD6420'

select @IdOrden = idOrden from orden where codigoorden = @CodigoOrden
SELECT * FROM USUARIO WHERE  idUsuario in (2758	)

uPDATE oRDENEXAMEN SET estatusE= -1 where idOrdenExamen = 'A8CB53E1-C00F-4F71-9460-4AC5BC85E3B0'
uPDATE oRDENEXAMEN SET codigoExamen = '000001216564' where idOrdenExamen = 'F89AE700-8372-441E-BBF2-83078F87167D'
Update OrdenMuestraRecepcion set idLaboratorioDestino = 1784 where idOrdenMuestraRecepcion = '12A69216-555E-4A29-82BE-5D95DC42ABF5'
Update Orden set estatus = 2, estado = 1 where idOrden = '28C116BA-CBAB-40AA-BB70-47E39762D418'
SELECT * FROM CriterioRechazo WHERE idCriterioRechazo = 68
SELECT * FROM Establecimiento where idEstablecimiento in(115)
02289AAF427
05426AAA147
Update Orden set estatus = 2 where idOrden = 'C13013CF-D1CB-48EE-A3B6-37E1562B83C6'
Update OrdenExamen set estatus  =2 where idOrdenExamen = 'AF844778-5515-4C48-92D6-C28D2DFD4B4A'
 POSITIVO -  POSITIVO : Fluoroforo -  Cal Red 610 -  POSITIVO : CT -  22.84 -  POSITIVO : Quasar 705 -  0 - 


select * from ordenexamen where codigoExamen = '000001263739'
select * from MuestraCodificacion where codigoLineal like '00001263739'


uPDATE ORDENMUESTRARECEPCION set estatusP = 6 where idOrdenMuestraREcepcion = 'BDE80753-A38C-41EA-9EBE-56E1C5AF82AF'

SELECT Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)
		FROM 
		DBO.fNLS_ResultadosJson('[{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"6CDFC111-0882-46E2-85E3-16F9A167688D","Value":"2649","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"2638","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"2643","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"2646","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2673","Value":"2679","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"2647","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"combo","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"on","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"on","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"on","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2673","Value":"on","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2674","Value":"on","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"on","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"checkbox","visible":0},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2690","Value":"32.78","IdOrdenExamen":"73df690c-7f6f-468c-9a4c-5c4eb346361f","IdOrdenResultadoAnalito":"e0f49ca3-2a2d-4a69-bc62-a36390866c74","Tipo":"inputtext","visible":0}]')
		where tipo = 'combo'
		and value != '2649'


 Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  POSITIVO -  Fluoroforo -  HEX -  CT -  32.78 -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 
 Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  POSITIVO -  Fluoroforo -  CT -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 
 
 Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  POSITIVO -  Fluoroforo -  CT -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 
 Linaje B.1.621 - 

 [{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"fce11bf5-5e67-4a31-b46b-bf2fca26cd5d","IdOrdenResultadoAnalito":"6ca0e91a-864c-4dd3-990c-684c96942718","Tipo":"combo","visible":0}]

 [{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"6CDFC111-0882-46E2-85E3-16F9A167688D","Value":"2649","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"2646","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2673","Value":"on","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2674","Value":"on","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2673","Value":"2679","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2690","Value":"9.51","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"inputtext"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"2638","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"2643","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"2647","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"on","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"on","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"on","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"on","IdOrdenExamen":"bb23ace1-2477-4167-b9ef-06b15b34d654","IdOrdenResultadoAnalito":"ea472334-c3bc-4fda-a753-0cbc176fa30d","Tipo":"checkbox"}]

  Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  NEGATIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  POSITIVO -  Fluoroforo -  CT -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO - 
  [{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"6CDFC111-0882-46E2-85E3-16F9A167688D","Value":"2649","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"2646","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2673","Value":"on","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2674","Value":"on","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2673","Value":"2679","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2690","Value":"23.26","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"inputtext"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"2638","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"2643","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"2647","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"on","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"on","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"on","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"on","IdOrdenExamen":"ecf3138f-5044-4812-a11f-f78693d2a89f","IdOrdenResultadoAnalito":"efe02d95-b0e2-46fa-bd7c-48f81e8c5d5a","Tipo":"checkbox"}]

Update Orden set nroOficio = '1392021GOREICADIRESALRR' where idOrden = 'D1866E5C-30D0-4B64-AFB3-5C1370D46604'
select * from muestracodificacion mc where mc.codificacion in ('ISLNOAXUT')
Update OrdenMuestraRecepcion set  idLaboratorioDestino = 995 where idOrdenMuestraRecepcion = 'EACBC5CA-09B2-45EC-9D56-E0F368E9D1DF'
Update ORdenMaterial set idLaboratorio = 991 where idOrdenMaterial = 'BE81E8C8-EE75-4E1E-86B1-94D9F4268F15'

Update OrdenResultadoAnalito set ConvResultado = 'Linaje C.37' where idOrdenREsultadoAnalito = '3ADA022E-16DE-4BAC-8D71-73B728BB7C92'

Update OrdenExamen set fechaIngreso = getdate()-191, fechaingEdicion= getdate()-191, fechaValidado = getdate()-191 where idOrdenExamen = 'FE2A1525-8B82-4836-AE64-865EF2F8F3D7'
Update Orden set nroOficio = '17752021GRAMAZONASDRSADEPGSDLRSP' where idOrden = '129E36F6-1468-46E4-A97E-E886DB61D483'
select getdate()-191
25461
SELECT * FROM SOLICITANTE where numeroDNI = '00499624'
Update 
SOLICITANTE set nOMBRES = 'GINA' where numeroDNI = '00499624'
select * from orden where Solicitante = 25461
09123AAI527
16922
*/

--2020-12-28 --> 2021-01-28 uPDATE ORDENMuestrarecepcion SET idLaboratorioOrigen = 995 where idordenmuestrarecepcion = 'BD4B605C-3F95-4EA1-B996-589D08B580B7' 2021-03-11 12:40:47.140	0
--uPDATE OrdenMuestra SET idLaboratorio = 995 where idordenmuestrarecepcion = 'BD4B605C-3F95-4EA1-B996-589D08B580B7'
--Update ORden set estatus = 3 where idORden = 'CF5668CB-5F83-40D3-A170-6E7DF6451ECB'
--uPDATE OrdenMuestraRecepcion set conformeR = 1 where idOrdenMuestraREcepcion = '58FBFA81-D6E4-4F31-8110-B41693977F9B'
--Delete from OrdenMuestraRecepcionRechazo where idOrdenMuestraREcepcion = '58FBFA81-D6E4-4F31-8110-B41693977F9B'
--select * from usuario where idusuario in (2107,2739)
/*
Update OrdenMuestraRecepcion set idLaboratorioDestino = 991, conformeR= null, estatusR= 2, estatusP = null, estatus = 1  where idOrdenMuestraRecepcion = '06363899-6874-44CE-A64E-08FEACC5F0A9'
Delete OrdenREsultadoAnalito where idORdenResultadoAnalito = 'C5F31819-BCE0-4E49-96D3-FA9C559A084F'
*/



/*

SELECT e.nombre,e.descripcion,ee.* 
FROM 
examen e
inner join  ExamenEstablecimiento ee on e.idexamen = ee.idexamen where idEstablecimiento = 8374

select * from his 


--select * from MuestraCodificacion where codigoLineal = 461903
--select * from ordenmuestra where idMuestraCod = 'EF222524-13A1-402E-9D74-ACE6D136F48F'
--select * from orden where idOrden = 'BC30FC02-C256-4027-A7B5-8EB5EEB02AD2'





Update OrdenMuestraResultadoRechazo set idOrdenMuestraRecepcion = 'D0458B31-6775-416F-B80D-EE85B6332079' where idOrdenMuestraRecepcion = '4C36AE60-E8E5-4F4F-8C89-035DE24066A1'
Update OrdenMuestraRecepcion set conformeP = 1 where idOrdenMuestraRecepcion = '4C36AE60-E8E5-4F4F-8C89-035DE24066A1'
Update OrdenMuestraRecepcion set conformeP = 0 where idOrdenMuestraRecepcion = 'D0458B31-6775-416F-B80D-EE85B6332079'

dELETE OrdenMuestraResultadoRechazo where idOrdenMuestraRecepcion = '28F1438C-F8A1-4CEC-8015-24B70F48C2C1'

sELECT * FROM ESTABLECIMIENTO WHERE CODIGOUNICO = '00007634'

Update Paciente set direccionActual = 'Jirón Juno 156 chorrillos' where nroDocumento = '29724584'
Update Orden set fechaRecepcionRomINS = getdate()-1 where idOrden = '50A0F87E-B1B3-4F60-8587-44A0B8670DD7' --2021-08-13 00:00:00.000
Update OrdenMuestra set fechaColeccion = getdate()-2 where idOrdenMuestra = 'AFC31A8D-C1D6-4E09-84BB-BD937C19699F' --2021-08-13
Update OrdenExamen set fechaValidado = getdate() where idOrdenExamen = 'E1B6FD70-4DF1-4DAD-9C54-DBDB4B29A14D'--2021-08-13 19:25:08.810




*/