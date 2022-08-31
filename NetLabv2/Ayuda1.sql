
select * from usuario where login = 'jhuarote'
select * from usuario where apellidopaterno like '%oscanoa%'
llllr

select * from muestracodificacion  where codificacion = 10605AAAAV
select * from muestracodificacion  where codificacion = 00R16AAKJD
select * from ordenmuestra where idmuestracod = CABAE82E-694B-45F0-B71E-009F3CE28A80
select * from orden where idOrden = 83EA7471-60D8-4909-A1EC-67FC872349CA

--Update muestracodificacion set estado = 0  where codificacion = 00R16AAKJD
--Update OrdenMuestra set idMuestraCod = CABAE82E-694B-45F0-B71E-009F3CE28A80 where idOrden = 2EBC7048-DA54-4614-919A-3B8F1F9B48A7
--Update OrdenExamen set codigoExamen = 000000034800 where idOrden = 2EBC7048-DA54-4614-919A-3B8F1F9B48A7

00r16aatss
00r16aatst
00r16aatsu
00r16aatsv

select * from orden
where idUsuarioRegistro = 310
and convert(datetime, fecharegistro,108) >=  18/04/2020

select * from PruebaRapidaKobo where nroDocumento = '74953481'
select * from examen where idexamen = c5f591f3-c858-42ca-8cc8-32b42972f13b
select * from orden where codigoOrden in(13937AAA147,07637AAA108,07637AAA110,07637AAA111,07637AAA112,07637AAA113,07637AAA110,07637AAA114,07637AAA110)
select * from Establecimiento where idEstablecimiento = 15536

--Update orden set idestablecimiento = 15536 where codigoOrden in(07637AAA108,07637AAA110,07637AAA111,07637AAA112,07637AAA113,07637AAA110,07637AAA114,07637AAA110)

SElect * from ordenexamen where convert(int,codigoexamen) in (38093)

select * from orden where idPaciente = 'FBF58374-6CC3-4304-90FA-330D9242770B'

select * from OrdenMuestraRecepcion where idOrden in(
SElect idOrden from ordenexamen where convert(int,codigoexamen) in(76016))

select * from OrdenMuestraResultadoRechazo where idOrdenMuestraRecepcion = 6E025654-5EE1-42C3-A8C4-E1476B71460D
--Update OrdenMuestraResultadoRechazo set estado = 0, observacion = Cambio a pedido de Wilber Coordinador ROM INS where idOrdenMuestraRecepcion = 6E025654-5EE1-42C3-A8C4-E1476B71460D
select * from OrdenMuestraRecepcion where idOrden in(
Select idOrden from ordenexamen where convert(int,codigoexamen) in
(63943))

select * from MuestraCodificacion where codigoLineal in (73664)

select * from MuestraCodificacion where codigoLineal in
(31304,31416,31340,31327,31916,31308,31399,31369,31364,31325,34663,31412,31329,31368,34664,31314,31315,31445,31433,31330,31323,31394,31328,31321,31402,31386,31286,31346,31441,
34665,31427,31359,31385,31396,31393)
--Update Recepcion y validacion emilio
Update OrdenMuestraRecepcion set idUsuarioValidarMuestra = 1330, idUsuarioRecepcionP = 1300
where idOrdenMuestraRecepcion in (
select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
SElect idOrden from ordenexamen where convert(int,codigoexamen) in
(67526,67527,67398,67399,67400,67403,67404,67405)))

select * from orden where codigoORden = 00461AAR015

pNLS_DatosPacienteByNroDocumento
select * from Paciente
where nroDocumento in('46542195')


47199647,09937062,10680526,40229354,80016640,09727069,10015090,43776753,43333898,73061077,08596255,46871394,45426504,46724252,28300760,41474675,
40676385,10379513,76395619,01544099,06896412,46955293,45017225,10752166,42606021,32950191,09771796,10407566,44531108,25754827,42531970,46827502,
40042663,80680612,41868604,41609676,15864980,41048529,40157789,74168036,00120433,08135755,09717254,10108036,10203316,09802189,25845076,41811321,
41773649,10486257,71256534,43636921,71710961,47768239,08930543,15998468,002475196,25894707,47643349,46133159,25541955,25894707,40325954,42759565)

select * from paciente where apellidoPaterno like '%cespedes%'
order by 4,5
select * from pacienteKobo
--bussqueda por nro de documento del pacietn
select oe.idOrden,fechaInicio = (select valor from OrdenDatoClinico where idOrden = o.idOrden and iddato = 527),
p.nroDocumento,o.codigoOrden,o.fecharegistro,om.fechaColeccion,convert(varchar(10),oe.fechavalidado,103), mc.codificacion, codigoLineal ,o.estado, o.estatus, oe.codigoExamen, o.observacion
, ora.convResultado, oe.estatusE, OE.estatusSol, mc.idMuestraCod,oe.idOrdenExamen, mc.estado
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where p.nroDocumento in('28291882')--947344831  nroDocumento in('41206256','41155667')
ORDER BY p.nroDocumento 
select * from usuario where idusuario = 130
select * from MuestraCodificacion where codigolineal = 422935 codificacion = 'RISLSAAJUN'
select * from paciente where nroDocumento in('08216941')
Update PAciente set apellidoMaterno = 'DE VON HILDEBRAND' where idPaciente = '6B82E610-F37A-4947-943E-5C4FAF5D13A2'
--Update OrdenMuestra set idMuestraCod = 983CA0A6-755D-4435-B036-6FDE6790B295 where idOrden = 61A71710-F070-4A29-B26C-0BBF4474204A
--Update OrdenExamen set codigoExamen = 000000073663 where idOrdenExamen = 231EB7B7-307C-483A-86D2-BA13AC7D811C
--Update MuestraCodificacion set estado = 1 where idMuestraCod = 983CA0A6-755D-4435-B036-6FDE6790B295
--Update MuestraCodificacion set estado = 0 where idMuestraCod = 6FD621A6-6500-4A71-B08B-3FBC17248B9B
select * from OrdenMuestraRecepcion where idorden = D90764CD-D16A-4E36-AEAD-4B16C937FBEA

Select * from PruebaRapidaKobo where Nombres like '%saccsaquispe%' order by 5,6
select * from proyecto

SE
select * from paciente where nroDocumento in ('00328750')
SELECT * FROM ORDEN where IDPACIENTE = 'C196900D-2FE2-48B4-8D67-8F1D7E584A58'


--Update Orden Set estado = -1,estatus = -1 where idOrden = 'AF246752-5574-415C-A465-CEE300BE0D2C'
--Update OrdenExamen Set estado = -1 where idOrden = 'AF246752-5574-415C-A465-CEE300BE0D2C'
--Update PAciente set estado = -1 where IDPACIENTE = '19F4FF01-EB2E-4F7E-B980-CB84F7D87E63'
select * from paciente where nroDocumento like '%23812716%'
select * from orden where idpaciente = '5C0B3F40-6939-4E0C-ACFA-F71B464E3F62'
Jorge Luis Gonzales Gutiérrez 
select * from paciente where apellidoPaterno like '%aguirre%' order by 4
select len(respuestanetlabv2);
select * from pruebarapidakobo where nrodocumento = '40486795'
select * from establecimiento where idestablecimiento in(23710)	
select * from establecimiento where nombre like %cusco%
select * from informe where numeroINforme = 73985 
select * from usuario where idusuario in (2605)
--Update OrdenMAterial set idlaboratorio = 23638 where idOrdenMaterial = 6009BA1E-98E4-4141-B335-27C20BCBF1C3
--Update PAciente set apellidoPaterno = BRUZUAL Where nroDocumento = 000001947113
--Update orden set idPaciente = 4008F35A-5BB3-4C1F-A7EF-F3F270C5CB72 where idorden = ACDBC835-9475-4F40-9F7B-D7398D45100C
select * from paciente where idpaciente = 98E2E75C-8228-4AA3-AC74-7A935B62CE35
--Se solicita corregir los siguientes datos en el Informe de Resultado:
--1.- DICE:  MERINO SALCEDO DE JIMENEZ, BALTAZAR 
--DEBE DECIR:  MERINO SAUCEDO DE JIMENEZ BALTAZARA ESTHER. 
--Los cusma
select nroDocumento,ora.convresultado,om.fechacoleccion,oe.fechaIngEdicion,
oe.fechaIngreso, p.celular3,oe.estatusE,ora.convresultado, oe.fechaValidado, p.nroDocumento, p.apellidoPaterno,p.apellidoMaterno, p.nombres, o.codigoOrden, o.idEstablecimiento, o.observacion , om.idMuestraCod, oe.codigoExamen, om.idOrdenMuestra,
oe.idOrdenExamen,mc.codigoLineal,o.fechaRegistro, o.fechaRecepcionRomINS
from orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
left join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where nroDocumento in ( '40348450',
'40069244','10371172','42772334','43330833','45193281','40287286','70431896','07870271','40292256','09648152','29287161',
'29669473','08798257','44174117','43281898','48103971','42658664','06613768','43719738','43487532','10248851','09992793',
'43463186','09591337','43263509','46638077','10418400','41480852','45387616','08946904','43906748','10136738','47351490',
'21262108','42134532','40461550','40196201','41543597','09914217','40052183','09803295')
--
select distinct nroDocumento,ora.convresultado,om.fechacoleccion
from orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
left join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where nroDocumento in ('23812716')

select distinct p.celular1, o.estado,oe.estado, oe.estatusE,ora.convresultado,ora.fechaRegistro,
ora.idUsuarioRegistro, p.nroDocumento, p.apellidoPaterno,p.apellidoMaterno, p.nombres, o.codigoOrden, o.idEstablecimiento, o.observacion , om.idMuestraCod, oe.codigoExamen, om.idOrdenMuestra,
oe.idOrdenExamen,mc.codigoLineal,o.fechaRegistro, oe.fechaValidado,oe.fechaEdicion, oe.idUsuarioEdicion
from orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
--left join informe i on i.idOrden = oe.idOrden and i.idordenexamen = oe.idordenexamen
inner join OrdenMuestra om on o.idOrden = om.idOrden
left join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where nroDocumento  = '32764363'

and o.observacion is not null
order by o.codigoOrden
--
select * from informe where numeroInforme = 334869
select * from orden where idPaciente = '793FC0EC-3FB1-44D3-B4BA-00361A70AB85'
select * from paciente where idPaciente = '793FC0EC-3FB1-44D3-B4BA-00361A70AB85'
--Update Paciente set apellidoPAterno = 'CHUI' where idPAciente = '1AD98D05-7874-4541-8647-8ABF99BC0CD0'
--
select * from PruebaRapidaKobo where nroDocumento in('23812716')
order by nroDocumento
00R16AAK332 999 973 141
select * from examen where idexamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
Update PruebaRapidaKobo set celular = 999973141 where idPruebaRapidaKobo = 11340
SET IDENTITY_INSERT PruebaRapidaKobo OFF
select * from Solicitante where ApePat like %solari% 2397
--Update Solicitante set idEstablecimiento = 991 where IdSolicitnte = 2397
select * from establecimiento where nombre like '%Arequipa%'
select * from MuestraCodificacion where codigolineal = 233157
Update MuestraCodificacion set estado = 0 where codigolineal = 222078
select len(187871)
select * from orden where idEstablecimiento = 1991 order by 7
select * from orden where codigoOrden like '%04254AAA023%' order by 7
	select oe.idExamenMetodo, oe.idOrdenexamen,o.idorden,mc.idmuestracod, p.nombres, p.apellidoPaterno,p.apellidoMaterno, p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,o.estado, o.estatus, oe.codigoExamen, o.observacion,oe.idexamen
	from Orden o
	inner join OrdenExamen oe on o.idOrden = oe.idOrden
	inner join OrdenMuestra om on o.idOrden = om.idOrden 
	inner join paciente p on o.idPaciente = p.idPaciente
	inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
	where mc.codigoLineal in (531631)
--
select * from examenmetodo where idexamenmetodo = 600
select * from establecimiento where codigoUnico = '00005644'
select * from muestracodificacion where codificacion IN('16852AAA007','ISLNOAAB164')
select * from ordenexamen where codigoExamen in ('000000514686','000000514687')
select * from ordenexamencobas where IdOrdenExamenCOBAS in ('000000514686','000000514687')
Update MuestraCodificacion set estado = 1 where codigoLineal in (310215,310216,310217,310218,310219,310220,310221)
--
select * from ordenexamencobas where IdOrdenExamenCobas= 126207
Update ordenexamencobas set estado = 1 where IdOrdenExamenCobas= 142040
----
--Update muestracodificacion set codigoLineal = '000000514687' where idMuestraCod = 'DCAB5C27-32ED-46B3-BEE5-EED4CA233993'
--Update muestracodificacion set codigoLineal = '000000514686' where idMuestraCod = '2DF740FC-26E4-438D-9EF8-48F8410DF5FF'
----
--Update ordenexamen set codigoExamen = '000000514687' where idOrdenExamen in('70AAA31F-5ED6-43D3-BED9-182AA6ADF365','C118A884-60AA-47B5-905C-DCC0880130C9')
--Update ordenexamen set codigoExamen = '000000514686' where idOrdenExamen in('33BE04E5-23FD-4AFD-B530-CAE99EA37B7C','58136BBE-CEE3-474B-BBF6-E571ED3A723C')
--
select * from ordenexamen where codigoExamen = 439502
--
select convert(datetime,2020-06-30,108) - 36
select getdate()-(360*36)
--
Update ordenexamen set codigoExamen = '000000444841' where idOrdenExamen = 'C47A2DC0-F2D0-4AD5-BD72-6A55611BB123'
--
select * from paciente where nroDOcumento = '23812716'
select * from orden where idpaciente = 'B510327B-E9F4-4517-990E-6C2B7F95AE40'
--Update Paciente set apellidoPaterno = 'MURAYARI', apellidoMaterno = 'DAVILA' where idPAciente = '595092DB-E903-4038-992C-9F1D92CD36E7'
select o.nroOficio, oe.fechaIngreso, omr.idLaboratorioDestino , om.idordenmuestra,om.fechacoleccion, oe.idOrdenExamen,ora.convresultado, OE.estatuse, o.idorden,mc.idmuestracod, p.nombres, p.apellidoPaterno,p.apellidoMaterno, p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,o.estado, o.estatus, oe.codigoExamen, o.observacion
,oe.idexamen,oe.estatusE,omr.idLaboratorioDestino,oe.idUsuarioIngreso, oe.idusuariovalidado
from Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
left join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen
inner join ordenmuestrarecepcion omr on o.idorden = omr.idorden
where mc.codificacion in('00003AABDZ')
AND oe.estatusE = 10
or mc.codigoLineal in (492920)
--Update OrdenMuestraRecepcion set conformeP= null, fechavalidarmuestra = null where idOrdenMuestraREcepcion = '381132BC-BB80-4EE5-A550-9BEAADF3F23D'
--Update MuestraCodificacion set codigoLineal = '000000376980' where idmuestracod = '54533F34-119A-4B92-8953-5E9D04365D87'
--Update MuestraCodificacion set codigoLineal = '000000376978' where idmuestracod = '3F9F3A81-7CF6-47A0-9ED3-A05237D9ED6A'
--Update MuestraCodificacion set codigoLineal = '000000376979' where idmuestracod = '79EE5F6D-336E-4706-A48C-D7D77A9F1490'
--Update OrdenExamen set codigoExamen = '000000376980' where idOrdenExamen = '6710F66F-EF39-4A07-90AE-DBC37CD871BC'
--Update OrdenExamen set codigoExamen = '000000376978' where idOrdenExamen = 'C707A88C-0AC3-4BDA-A3BD-946A876582B2'
--Update OrdenExamen set codigoExamen = '000000376979' where idOrdenExamen = '811EAB38-3F48-475B-817B-4A2BF2F3A914'
-- Update OrdenMuestra set fechacoleccion = '2020-09-29' where idOrdenMuestra = '811EAB38-3F48-475B-817B-4A2BF2F3A914'
select * from muestracodificacion where codificacion = '08720ABPKC'
select * from OrdenExamenCobas where IdOrdenExamenCOBAS in (133970,133982,133963,133987)
select * from ordenexamen where CODIGOeXAMEN = 000000197585
select * from establecimiento where nombre like '%hipolito%' and estado = 1
select * from examen where nombre like '%sars%'
select * from orden where idPaciente = '98943568-C0EC-4941-83E6-DDDC384CEC44' codigoOrden = '09988AAG194'

'B7E50025-02E0-4DA4-916A-9BEC47F4ABD7'
select o.codigoOrden,omt.idLaboratorio, oe.estatusE,ora.convresultado,omr.*
from Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join ordenmaterial omt on o.idorden = omt.idorden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
left join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen
inner join ordenmuestrarecepcion omr on o.idorden = omr.idorden
where oe.idexamen = 'AC902142-398F-4FF3-8D29-B353329F73F4' and o.codigoOrden = '05946ABD814'
and omr.idLaboratorioDestino = 2169 and oe.estatuse > 11
--and idordenmuestrarecepcion = '622B8C8C-9C40-4F61-9E76-4DFF602E8E2E'
--Update ordenexamen set codigoExamen = 000000133982 where idOrdenExamen = 0E0D6938-C51A-44EB-B9F5-1317A87BB62D
--Update ordenexamen set codigoExamen = 000000133987 where idOrdenExamen = D94AE0CD-40AD-4377-8C21-C46CC32D7881
--Update ordenexamen set codigoExamen = 000000133970 where idOrdenExamen = 88820755-6A2D-4620-BC37-D13090A49660
--Update ordenexamen set codigoExamen = 000000133963 where idOrdenExamen = AE87D529-57E9-4D62-A7E5-D66E79AFCD52
--Update ordenmuestrarecepcion set idLaboratorioDestino = 2060 where idordenmuestrarecepcion in('6653A53E-C9CE-4C2E-BBA6-1CCB0883AE59'),
--'F2DBEE30-F426-4FEA-823D-01B4AB9FB064',
--'3E2525E9-767D-4F37-8B82-3A77CD1861D5',
--'48A48153-7261-4436-BC7B-2D97CDF5CDA0',
--'8A4B8088-BBAC-4B13-A517-4D6141D9B67C',
--'CFB44A0A-4FDB-4041-9F6C-9AD5A5F48E5F',
--'06813509-C88F-46DF-89E3-FC0814B5083A',
--'A08BC867-3C0E-4A66-A7C2-9515AA73CAA1',
--'F401D551-A012-4931-AF81-D769C24F06D5',
--'62FE763F-DFFC-4E21-9E9D-B3DA97D33B50',
--'EABA513A-21BE-4EAC-8938-CD60D67FA87C',
--'E4EC693E-C92C-4BCA-A9FD-FCAA3BC7B676',
--'67CBA0AA-F136-4799-A3FE-3F21F536F2D3')
--Update muestracodificacion set codigoLineal = 000000106005  where idmuestracod = 1CCC496B-D73F-4697-AEC7-2FC326BA2EBD
--Update ordenexamen set codigoExamen = 000000106005 where idorden = A382A567-0B7B-4060-B9A0-11B29CC55BF
--
--Busqueda por codigo lineal
select oe.idordenexamen,mc.idMuestraCod,ora.convresultado,o.estado , om.idordenmuestra, oe.idExamen, o.idOrden, p.nombres, p.apellidoPaterno,p.apellidoMaterno, p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,oe.estatusE,o.estado,          o.estatus, oe.codigoExamen, o.observacion,om.fechaColeccion,oe.idOrdenExamen,o.fechaRegistro, o.fechaRecepcionRomINS, o.idUsuarioRegistro,oe.idOrdenExamen,
oe.idExamenMetodo
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
left join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen
where mc.codigoLineal in (510611)
--
 Determinación de Concentración de Linfocitos -  
 CD4 celulas/ul. : 24 -  
 CD8 celulas/ul. : 44 -  
 CD3 celulas/ul. : 66 -  
 CD4/CD8 : 0.55 -  
 CD4/CD3 : 0.36 -  
 CD8/CD3 : 0.66 - 

  Determinación de Concentración de Linfocitos -  
  CD4 celulas/ul. : 466 -  
  CD8 celulas/ul. : 745 -  
  CD3 celulas/ul. : 1219 -  
  CD4/CD8 : 0.63 -  
  CD4/CD3 : 0.38 - 
  CD8/CD3 : 0.61 - 


48622E1C-E998-4C69-8487-5B1F64419980
--55
--Update ORdenExamen set idExamenMetodo = 555 where idordenexamen in(
--4C3B3ED0-2B3F-44CD-9C4B-8F676F04F03F),
--0AD97083-A3EB-4C94-9E89-65E5F49D7448,
--B442E3EE-BDBD-4DF2-A18F-8EE48B58560D)
negativo para A859DD9B-0B36-475D-BA7B-71FAEC596778 guzman villanueva
A382A567-0B7B-4060-B9A0-11B29CC55BF1 pendiente de resultado flores pacha cambiar codigolineal
select * from establecimiento where idestablecimiento = 995
select * from examen where idexamen = C5F591F3-C858-42CA-8CC8-32B42972F13B
select * from examenMetodo where idexamen = 5A4A5684-6FF5-48BC-AD05-79C12B66490D
-- Viviana
654EF951-C98A-4DAB-B97C-D9124F49F313	4F47C7FA-E012-468E-A137-53D007C362F0
select * from muestracodificacion where codigoLineal in (106810,106808)
select * from ordenmuestra where idMuestraCod in ('1586C4CB-908B-4818-81BB-2C0961A20142','60A7F292-D5CF-4A09-B0A0-54709213DDBB')
select * from ordenexamen where idorden = 'A859DD9B-0B36-475D-BA7B-71FAEC596778'
select * from ordenresultadoanalito where idordenexamen  = 83953984-1973-4220-BE3E-BF25E600BF8F
--Update ordenresultadoanalito set convResultado = null, resultado = null where idOrdenREsultadoAnalito = D2D5A916-79F5-4B44-9B85-B3AFF682DD69
--Update OrdenExamen set 
--idExamenMetodo = null,conforme= null,motivoNoconforme = null,ingresado = null,fechaingreso = null,idusuarioingreso = null,fechaIngEdicion = null, idUsuarioIngEdicion= null,validado = null,
--fechaValidado = null,idUsuarioValidado = null,fechaValEdicion = null,idUsuarioValEdicion= null,estatusE = 7 where idORdeneXamen = 83953984-1973-4220-BE3E-BF25E600BF8F
--
--
--Update OrdenExamen set codigoExamen = 000000089383 where idOrdenExamen = 2213F52C-40E3-4EAE-ABED-0CF6AEEEEF1C
--Update OrdenExamen set codigoExamen = 000000089384 where idOrdenExamen = 8A288393-1620-44A9-9146-11603F4D4CEF
--Update OrdenExamen set codigoExamen = 000000089377 where idOrdenExamen = 885AF003-A47C-43C7-89C6-2A502EC50966
--Update OrdenExamen set codigoExamen = 000000089385 where idOrdenExamen = 2EB9A33B-5561-47C4-A3E0-3070066A802C
--Update OrdenExamen set codigoExamen = 000000089376 where idOrdenExamen = 06CDFC2E-8E79-4E07-A4C4-3CD494919AAD
--Update OrdenExamen set codigoExamen = 000000089378 where idOrdenExamen = 4561F7A6-1C34-41C6-9509-9CDB2795AEF0
--Update OrdenExamen set codigoExamen = 000000089375 where idOrdenExamen = B05C4DED-99DA-45DC-A86C-A34878C6332F
--Update OrdenExamen set codigoExamen = 000000089380 where idOrdenExamen = 29C497ED-A629-4723-8CB1-AB64CEB24F61
--Update OrdenExamen set codigoExamen = 000000089379 where idOrdenExamen = FF210C39-ECA8-4672-8FF5-B1CC13A42368
--Update OrdenExamen set codigoExamen = 000000089382 where idOrdenExamen = 9252461E-301B-4334-BFC8-BF24B1574079
--Update OrdenExamen set codigoExamen = 000000089381 where idOrdenExamen = 35AA7B0B-1510-4FF7-B3B2-D82E5E94E43E
--
--Update OrdenMuestra set fechaColeccion = 20/05/2020 where idOrdenMuestra= B7EC963F-2348-49D9-8042-E49AEFFF09A2
--Update OrdenMuestraREcepcion set estatusP= 4 where idOrdenMuestraREcepcion = C83DE68E-76ED-4375-94FC-6914F78C7069
--Update OrdenExamen set codigoExamen = 000000078878 where idordenExamen = 0D52C828-6871-458A-BA0F-7D211F8C2520
select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS in (113355)

select * from MuestraCodificacion where codificacion = '05946ACDLD'
select * from paciente where nroDocumento  = '45901885'
select * from MuestraCodificacion where codigoLineal in (446542)
--Update MuestraCodificacion set estado = 1 where idMuestraCod = 985E74C5-60D1-4CC9-8096-C0B9EDEEA893
--Update OrdenExamen set codigoExamen = 000000137965 where idOrdenExamen = 654EF951-C98A-4DAB-B97C-D9124F49F313
select Max(codigoLineal) +1  from MuestraCodificacion where codigoLineal in (81667)
select * from paciente where nroDOcumento like %06246697%
select * from listadetalle
Select * from OrdenExamen where codigoExamen in (222078)
select * from examen where idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B
select * from OrdenMuestra where idmuestracod= CEAFB067-075E-4DB5-AB48-C065355A9926
select * from orden where idPAciente= 'BC428F26-EB29-49CE-B946-E57EAF3D6448'
select * from orden where idOrden = '3C51AFAA-CDEE-4175-8FFD-CB2B25E3523B'
--Update OrdenExamen set codigoExamen = 000000081702 where idOrden = 22BD8752-DAF6-4583-B1E8-C92DE248DB5A
--Update OrdenResultadoAnalito set  idAnalito = 658DD06A-9D49-4539-A43B-5B72354041EA where idORdenREsultadoAnalito = AD9C92E5-2AAC-4FEB-86A5-CFCE9FC85B4A
--Update OrdenExamen set codigoExamen = 000000082851 where idOrdenExamen = 1B9332B0-3DFD-4D31-B917-C0BA6EA79526
--uPDATE Orden set estado = 1 where idOrden = 8DEF29C9-0072-4B29-B9F4-3FF2CC605C23
select * from ExamenAnalito where idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B
--
select * from MuestraCodificacion where codigoLineal in (73679)
--
select * from usuario where idUsuario = 2483
--
select * from paciente where tipoDocumento = 7
select * from ListaDetalle where idLista = 7
--
select * from Solicitante where ApePat like %sin medico%
select * from Solicitante where ApeMat like %sin medico%
select * from Solicitante where Nombres like %prueba%
5390
--Update Solicitante set idEstablecimiento = null where IdSolicitnte = 5390
--
select  * from OrdenMuestraRecepcion where idorden in (
select o.idOrden
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where mc.codigoLineal in (222078)
)
select  * from OrdenResultadoAnalito where idordenExamen in (
select oe.idOrdenExamen
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where mc.codigoLineal in (66233,66232,66237,66231,66236,66238)
)

select * from analito where idAnalito = 658DD06A-9D49-4539-A43B-5B72354041EA
select * from AnalitoOpcionResultado where idAnalito = 658DD06A-9D49-4539-A43B-5B72354041EA

select * from MuestraCodificacion where idMuestraCod in(
select om.idMuestraCod from orden o 
inner join OrdenMuestra om on o.idOrden = om.idOrden
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%)


select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS in(
select codigoLineal from MuestraCodificacion where idMuestraCod in(
select om.idMuestraCod from orden o 
inner join OrdenMuestra om on o.idOrden = om.idOrden
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%))
--and IdOrdenExamenCOBAS = 000000063968
--and estado = 1
order by estado asc


select ora.*
from orden o 
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenResultadoAnalito ora on ora.idOrdenExamen = oe.idOrdenExamen
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%

--Update OrdenResultadoAnalito set resultado =
--[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"b2b513aa-9d4a-4e31-a7d8-04a0d129ee06","IdOrdenResultadoAnalito":"581b4bb2-0d71-43e6-83e6-32e0023bf238","Tipo":"combo"}]
--Where idOrdenResultadoAnalito = 581B4BB2-0D71-43E6-83E6-32E0023BF238
--Update OrdenResultadoAnalito set resultado =
--[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"aa98a7dd-bcdf-4829-b070-ffe07cb17969","IdOrdenResultadoAnalito":"1086df42-259d-4158-bc95-ed5458a9b350","Tipo":"combo"}]
--Where idOrdenResultadoAnalito = 1086DF42-259D-4158-BC95-ED5458A9B350
select 


select oe.*
from orden o 
inner join OrdenExamen oe on o.idOrden = oe.idOrden
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%

select * from orden o 
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%

select * from OrdenExamen where codigoExamen = 000000063949 and Convert(datetime,fechaRegistro ,108) >= 07/05/2020 
select * from OrdenExamen where idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667and estatusE = 10

select * from OrdenExamen where idExamen = c5f591f3-c858-42ca-8cc8-32b42972f13b and Convert(datetime,fechaRegistro ,108) >= 08/05/2020
and estatusE = 10 and idExamenMetodo = 593

--Update ordenExamen set idExamenMetodo = 600 where
--idExamen = c5f591f3-c858-42ca-8cc8-32b42972f13b and Convert(datetime,fechaRegistro ,108) >= 08/05/2020
--and estatusE = 10 and idExamenMetodo = 593



select * from OrdenResultadoAnalito where idOrdenExamen in(
select idOrdenExamen from OrdenExamen where idExamen in(1B2BEC28-772C-49DF-BCC2-85E0C5CCA667,c5f591f3-c858-42ca-8cc8-32b42972f13b) )
and Resultado is not null and idUsuarioRegistro = 1299
order by convResultado


select * from OrdenExamen where idExamen in(1B2BEC28-772C-49DF-BCC2-85E0C5CCA667,c5f591f3-c858-42ca-8cc8-32b42972f13b) )
and idUsuarioRegistro = 1299
order by convResultado

--Update OrdenExamen set idExamenMEtodo = 600 where idOrdenExamen in(
--select idOrdenExamen from OrdenExamen where idExamen = c5f591f3-c858-42ca-8cc8-32b42972f13b and Convert(datetime,fechaRegistro ,108) >= 08/05/2020
--and estatusE = 11 and idExamenMetodo = 593)
--Update OrdenExamen set idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B
--where idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667 and Convert(datetime,fechaRegistro ,108) >= 08/05/2020
--and estatusE = 7

Select * from orden where idOrden = E58AFF71-50EF-4947-99BB-DB034ADAB8C2
000000063968
000000063968
000000063968


Update OrdenMuestraRecepcion set idUsuarioRecepcionP = 1300, idUsuarioValidarMuestra = 1300
where idOrdenMuestraREcepcion in(
select idOrdenMuestraREcepcion from OrdenMuestraRecepcion where idOrden in (
select idORden
from orden o 
where nrooficio like %2602020GRLGRDSDIRESALIMADEISLRRSP%))

000000066096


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

/*******************************************************************************            
Descripcion: Obtener informacion de las muestras pendientes de ejecución.            
Creado por: SOtero            
Fecha Creacion: 26/08/2019            
Modificacion: Se agegaron comentarios            
*******************************************************************************/            
ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesCOBAS             
@Estado int            
AS            
BEGIN            
SET NOCOUNT ON            
            
SELECT Apellidos = p.apellidoMaterno +   + p.apellidoPaterno, o.idorden,           
  sNombres = p.nombres,             
  cCodMuestr = IdOrdenExamenCOBAS  ,    
  iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,       
  cCodPrueba = oe.idExamen ,        
  cCodpacien = p.idPaciente    
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE cobas.Estado = 1  
and cobas.IdOrdenExamenCOBAS in (83836)  
order by cobas.fechaCreacion desc
END 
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
              
SELECT Apellidos = p.apellidoMaterno +   + p.apellidoPaterno, o.idorden,             
  sNombres = p.nombres,               
  cCodMuestr = IdOrdenExamenCOBAS  ,      
  iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,         
  cCodPrueba = oe.idExamen ,          
  cCodpacien = p.idPaciente      
FROM OrdenExamen oe (nolock)             
inner join             
 OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS            
inner join orden o(nolock) on o.idOrden = oe.idOrden            
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente            
WHERE cobas.Estado = @Estado    
--and cobas.IdOrdenExamenCOBAS in (000000010671,000000010670)    
order by cobas.fechaCreacion desc  
END 

SELECT Apellidos = p.apellidoMaterno +   + p.apellidoPaterno, o.idorden,           
  sNombres = p.nombres,             
  cCodMuestr = IdOrdenExamenCOBAS  ,    
  iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,       
  cCodPrueba = oe.idExamen ,        
  cCodpacien = p.idPaciente    
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE cobas.Estado = 1  
and cobas.IdOrdenExamenCOBAS in (000000066096)  
select lower(C5F591F3-C858-42CA-8CC8-32B42972F13B  )
pNLS_MuestrasPendientesCOBAS
/*******************************************************************************                        
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                
Creado por: Juan Muga.              
Fecha Creacion: 28/06/2019                  
*******************************************************************************/              
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamen         000000066096,c5f591f3-c858-42ca-8cc8-32b42972f13b    
Alter Procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamen]              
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
						where oe2.codigoExamen = @codigoExamen and oe2.idexamen = @idExamen)    
End


select o.fecharegistro,p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,o.estado, o.estatus, oe.codigoExamen, o.observacion
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where o.idUsuarioRegistro = 310 and convert(datetime, o.fecharegistro,108) >=  18/04/2020
/*
23042020
*/

select* from PruebaRapidaKobo where nroDocumento like %40486795%
select* from PruebaRapidaKobo_bk
select* from PruebaRapidaKoboBackup01

select * from establecimiento where codigoUnico = 00013778
select * from EstablecimientoInfoCache where Nombre like %diris%


Update Establecimiento set tipo = 2 where idestablecimiento = 6927
--Update Establecimiento set Nombre = DIRIS LIMA SUR
--where idEstablecimiento = 22533

select * from MuestraCodificacion where codificacion = 00R16AAD428
SELECT * FROM paciente where idPaciente = AF72EDF2-826F-4870-974A-8E4B67414E69
SELECT * FROM orden where idPaciente = AF72EDF2-826F-4870-974A-8E4B67414E69


select * from OrdenMuestra where idMuestraCod in(
sELECT idMuestraCod from MuestraCodificacion  where codificacion in (09251AACUW,09251AACUX,09251AACUY,09251AACUZ))


--Update Orden set estado =-1 where idorden in
--(73ECE12B-8372-4401-866C-F383070F0FE6,
--6A0BD842-5558-4CBF-8359-218062AF103D,
--3A279D39-835E-4A0E-AC94-87D9D93770B1,
--8C802D89-4FB8-4960-9554-A5CA75008704)

--select * from paciente where apellidoMaterno = SIN DATOS
--Update paciente set apellidoMaterno =  where apellidoMaterno = SIN DATOS

/*24/04/2020*/
--Marzo
select p.apellidoPaterno,p.apellidoMaterno,p.nombres, o.codigoOrden, u.login, o.fechaRegistro,o.fechaRecepcionRomINS,o.observacion,oe.estatusE, omr.estatusR, omr.estatus, omr.estatusP--, ora.resultado 
from Orden  o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestraRecepcion omr on o.idOrden = omr.idOrden
inner join usuario u on o.idUsuarioRegistro = u.idUsuario
inner join Paciente p on o.idPaciente = p.idPaciente
where o.codigoOrden in (00R16AAD513,00R16AAE513)
(
select idOrden from OrdenMuestra where idMuestraCod in(
select idMuestraCod from MuestraCodificacion where codificacion in 
(00R16AAE513)))
--
select * from Orden
select * from orden where nroOficio = 412020QUALABCSPH





[{"AnalitoId":"e8cadd3e-2d8b-4f52-a883-c0c3196df2a4","Id":"E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4","Value":"2581","IdOrdenExamen":"2045dddf-e300-43c7-941d-f72f365fcadb","IdOrdenResultadoAnalito":"b7c046d1-97be-4666-b5e2-b1921a583e8a","Tipo":"combo"}]
--
select * from analito where idanalito = e8cadd3e-2d8b-4f52-a883-c0c3196df2a4
select * from AnalitoOpcionResultado where idanalito = e8cadd3e-2d8b-4f52-a883-c0c3196df2a4
---
select * from MuestraCodificacion where codificacion in (00R16AAD513,00R16AAE513)
--
select * from OrdenResultadoAnalito
where idOrdenExamen in (
select oe.idOrdenExamen
from Orden  o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
where o.idOrden in (
select idOrden from OrdenMuestra where idMuestraCod in(
select idMuestraCod from MuestraCodificacion where codificacion in 
(12671AAAEH ))))
select * from examen where idexamen = 3DF3C0C8-3579-4F63-AB32-D8D24F92BA90
select * from OrdenExamen where idOrdenExamen = 4A7A0E15-3A0A-4BC3-9EC0-842393882E04
select * from MuestraCodificacion where codificacion in 
(06216aAAWV)
select * from OrdenMuestraRecepcion
where idOrden in (
select oe.idOrden
from Orden  o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
where o.idOrden in (
select idOrden from OrdenMuestra where idMuestraCod in(
select idMuestraCod from MuestraCodificacion where codigoLineal in 
( 66235))))

select * from OrdenResultadoAnalito
where idOrdenexamen in (
select oe.idOrdenexamen
from Orden  o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
where o.idOrden in (
select idOrden from OrdenMuestra where idMuestraCod in(
select idMuestraCod from MuestraCodificacion where codigoLineal in 
( 63943))))
select * from analito where idAnalito =  E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4
select * from ExamenAnalito where idAnalito =  E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4
select * from AnalitoOpcionResultado where idAnalito =  E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4
select * from examen where idexamen in(
select idexamen
from ExamenAnalito where idAnalito =  E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4)
Update OrdenResultadoAnalito set resultado = [{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2581","IdOrdenExamen":"2f3d4767-8478-44e6-954c-36ef1fa0aea6","IdOrdenResultadoAnalito":"95d58b03-01c8-4982-ac8d-f0bbd35b9b7e","Tipo":"combo"}]  , convResultado = NEGATIVO     where idOrdenResultado = 95D58B03-01C8-4982-AC8D-F0BBD35B9B7E,

Update OrdenResultadoAnalito set resultado = [{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"b2b513aa-9d4a-4e31-a7d8-04a0d129ee06","IdOrdenResultadoAnalito":"581b4bb2-0d71-43e6-83e6-32e0023bf238","Tipo":"combo"}]  , convResultado = POSITIVO     where idOrdenResultado = 581B4BB2-0D71-43E6-83E6-32E0023BF238




Select * from OrdenResultadoAnalito where resultado like %"Value":"2581"% and idOrdenExamen in(
select idOrdenExamen from OrdenExamen where idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667)
order by fechaRegistro desc


Select * from OrdenResultadoAnalito where resultado like %"Value":"2582"% and idOrdenExamen in(
select idOrdenExamen from OrdenExamen where idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667)
order by fechaRegistro desc

select * from Analito where idanalito = E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4
select * from ExamenAnalito where idExamen in (C5F591F3-C858-42CA-8CC8-32B42972F13B,9D454F39-ED5F-4C4A-8A1A-BD4E298534FE)
select * from examen where nombre like %sars%


select * from OrdenExamenCobas where IdOrdenExamenCOBAS in (
Select  codigoExamen from OrdenExamen where idOrdenExamen in (
B24DB893-8B7A-4ECE-A197-E9DEF8906F36,77179531-45CC-43ED-B0FD-5CE44764E049,160009F3-FF80-4C22-877E-9DEA34D12079,59479BF4-4F29-47AE-8ED7-AA718753C5C5,122A7554-0B27-439F-A4DA-6B7755CD6277,
1CB13AD1-D086-455F-BEA4-23FFCCEA5031,A9A78847-38EC-476E-A302-7D7AF8C7589F,E49A0FA1-09C6-4BAC-9CC5-DFFF39F32228,89BD24E7-185C-4012-B991-116F5790FE32,486D557C-F08A-4838-A9E3-BECF74200F99,
2615A709-8491-4229-9CD7-FD5F477F158B,7E50B5FC-3826-4A15-A09D-1B99B7F522FF,901ADEF0-B4DB-4F13-8200-513791D73A7D,C8F32026-E355-4D95-A9D4-4EFFC9BEC87D,38E4F6C7-6C35-41BF-8FAC-6D524E5F3F61,
87DAAD31-ABB8-4F9A-99B0-0A771118E0F8,8875E83B-CF4C-41A9-B6B1-B8D89B72B901,26C00656-6D2C-4089-95EE-15C962CFACC1,9F7C6041-20DB-4304-AEF5-6A3034B261D2,75DA8985-DF40-47C7-849C-F1377504ADC2,
DB11250D-F484-4B40-B60B-88CF2CA92239,C06C0FE7-FF34-4F20-BA30-7B3736982954,C68A26A4-5EB0-4E98-A107-5976C1CC8074,B877E795-DCEB-46FA-9E33-FA729873EF26,ADC11868-FD7F-45D5-8BBF-817721888122,
0183DF4F-9CF0-4170-8C1E-AEBBEB19FBB2,46C9DA26-BCD4-43B9-90CB-BE51283B8852,B4697439-1818-40A4-81EA-29F1936C305C,9A4FDE20-B65D-4265-9E01-31DC8C155049,9AB994FE-F714-4928-A3A0-05D2C6D9A5B6,
C69482A7-9DE1-4A4C-B0E0-30190562F690,75E7C58F-2A4C-4D7B-8FBA-2B84CF8C2A54,A84AB834-6016-4D5F-958D-064661BF2EF3,98CA4333-83D4-46B0-A7F0-2C4421A60E19,377BB87F-ECBE-49D3-BE83-85DC56E18EA4,
7D8346FD-EFE0-4F0D-BACF-4FC61DB31F46,FC1BD94E-A817-4B59-847A-990FD4F14AFA,C2C6A132-8B60-4C26-9103-98E874E30879,A764908E-C4E9-404F-B5DD-118D24902AA3,827AE9FA-0749-4CF2-8D30-CE41CFC3D740,
A1E3C548-EB22-4DB8-A1F3-2996940E32CE,26A080AD-3C06-4CDE-B64B-3DB99BAF5E09,29C64A8C-1B7B-4F8C-BCEA-AE9D733CB0CA,6F6F0058-A40C-4EA4-BE9E-713C25760BF3,537FDE14-007C-4C9A-9919-BEDE30D554D0,
4D6D7ECA-E234-473C-8244-21E08202F0D9,070944C8-0D96-40FC-8FB8-80E20F77B65F,7201B2A2-2841-49DF-8323-E9F4E6078C5A))

Update OrdenExamenCOBAS set estado = 1 where IdOrdenExamenCOBAS in (
Select  codigoExamen from OrdenExamen where idOrdenExamen in (
B24DB893-8B7A-4ECE-A197-E9DEF8906F36,77179531-45CC-43ED-B0FD-5CE44764E049,160009F3-FF80-4C22-877E-9DEA34D12079,59479BF4-4F29-47AE-8ED7-AA718753C5C5,122A7554-0B27-439F-A4DA-6B7755CD6277,
1CB13AD1-D086-455F-BEA4-23FFCCEA5031,A9A78847-38EC-476E-A302-7D7AF8C7589F,E49A0FA1-09C6-4BAC-9CC5-DFFF39F32228,89BD24E7-185C-4012-B991-116F5790FE32,486D557C-F08A-4838-A9E3-BECF74200F99,
2615A709-8491-4229-9CD7-FD5F477F158B,7E50B5FC-3826-4A15-A09D-1B99B7F522FF,901ADEF0-B4DB-4F13-8200-513791D73A7D,C8F32026-E355-4D95-A9D4-4EFFC9BEC87D,38E4F6C7-6C35-41BF-8FAC-6D524E5F3F61,
87DAAD31-ABB8-4F9A-99B0-0A771118E0F8,8875E83B-CF4C-41A9-B6B1-B8D89B72B901,26C00656-6D2C-4089-95EE-15C962CFACC1,9F7C6041-20DB-4304-AEF5-6A3034B261D2,75DA8985-DF40-47C7-849C-F1377504ADC2,
DB11250D-F484-4B40-B60B-88CF2CA92239,C06C0FE7-FF34-4F20-BA30-7B3736982954,C68A26A4-5EB0-4E98-A107-5976C1CC8074,B877E795-DCEB-46FA-9E33-FA729873EF26,ADC11868-FD7F-45D5-8BBF-817721888122,
0183DF4F-9CF0-4170-8C1E-AEBBEB19FBB2,46C9DA26-BCD4-43B9-90CB-BE51283B8852,B4697439-1818-40A4-81EA-29F1936C305C,9A4FDE20-B65D-4265-9E01-31DC8C155049,9AB994FE-F714-4928-A3A0-05D2C6D9A5B6,
C69482A7-9DE1-4A4C-B0E0-30190562F690,75E7C58F-2A4C-4D7B-8FBA-2B84CF8C2A54,A84AB834-6016-4D5F-958D-064661BF2EF3,98CA4333-83D4-46B0-A7F0-2C4421A60E19,377BB87F-ECBE-49D3-BE83-85DC56E18EA4,
7D8346FD-EFE0-4F0D-BACF-4FC61DB31F46,FC1BD94E-A817-4B59-847A-990FD4F14AFA,C2C6A132-8B60-4C26-9103-98E874E30879,A764908E-C4E9-404F-B5DD-118D24902AA3,827AE9FA-0749-4CF2-8D30-CE41CFC3D740,
A1E3C548-EB22-4DB8-A1F3-2996940E32CE,26A080AD-3C06-4CDE-B64B-3DB99BAF5E09,29C64A8C-1B7B-4F8C-BCEA-AE9D733CB0CA,6F6F0058-A40C-4EA4-BE9E-713C25760BF3,537FDE14-007C-4C9A-9919-BEDE30D554D0,
4D6D7ECA-E234-473C-8244-21E08202F0D9,070944C8-0D96-40FC-8FB8-80E20F77B65F,7201B2A2-2841-49DF-8323-E9F4E6078C5A))





select * from examen where idexamen = c5f591f3-c858-42ca-8cc8-32b42972f13b
pNLS_TramaOrdenAnalitoResultadobyCodigoExamen

select * from ordenexamen where idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667
and idExamenMetodo = 600
593;


--Update OrdenExamen set idExamenMetodo = 593  where idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667
--and idExamenMetodo = 600 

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
and (omr.idUsuarioValidarMuestra in (111,1299,1300))  
and ora.fechaRegistro = (select max(ora2.fechaRegistro) from ordenexamen (nolock) oe2            
      inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen           
      inner join OrdenExamenOrdenMuestra (nolock) oexom2 on oe2.idOrdenExamen = oexom2.idOrdenExamen        
      inner join OrdenMuestra (nolock) om2 on om2.idOrdenMuestra = oexom2.idOrdenMuestra        
      inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod         
      where oe2.codigoExamen = @codigoExamen and oe2.idexamen = @idExamen )    
End






Update OrdenMuestraRecepcion set idUsuarioRecepcionP = 1300, idUsuarioValidarMuestra = 1300
where idOrdenMuestraRecepcion in (
select idOrdenMuestraRecepcion from OrdenMuestraRecepcion
where idOrden in (
select oe.idOrden
from Orden  o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
where o.idOrden in (
select idOrden from OrdenMuestra where idMuestraCod in(
select idMuestraCod from MuestraCodificacion where codigoLineal in 
(66352,66353,66132)))))

select * from OrdenMuestraRecepcion
where idOrdenMuestraRecepcion in (
select idOrdenMuestraRecepcion from OrdenMuestraRecepcion
where idOrden in (
select oe.idOrden
from Orden  o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
where o.idOrden in (
select idOrden from OrdenMuestra where idMuestraCod in(
select idMuestraCod from MuestraCodificacion where codigoLineal in 
(66352,66353,66132)))))

000000065780


pNLS_GetResultadoKobosId

/*******************************************************************************  
Descripcion: Registrar las muestras que han sido rechazadas, solo se registra si no existe.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE  [dbo].[pNLI_OrdenMuestraRechazo]  
@idOrdenMuestraRecepcion uniqueidentifier,  
@idCriterioRechazo int,  
@idUsuario int  
AS  
BEGIN  
 IF NOT EXISTS(SELECT 1 FROM OrdenMuestraRecepcionRechazo WHERE idOrdenMuestraRecepcion=@idOrdenMuestraRecepcion AND idCriterioRechazo=@idCriterioRechazo)  
 BEGIN  
  INSERT INTO [dbo].[OrdenMuestraRecepcionRechazo]  
   (idOrdenMuestraRecepcion,idCriterioRechazo,idUsuarioRegistro)  
   VALUES  
  (@idOrdenMuestraRecepcion,@idCriterioRechazo,@idUsuario)  
 END  
END  
  

  select * from orden where idOrden = 631BA67D-F0AD-4712-8107-3FCA197DD638
  select * from OrdenExamen where idOrden = 631BA67D-F0AD-4712-8107-3FCA197DD638
  EXEC pNLS_GetResultadoKobosId 23631,72
ALTER PROCEDURE pNLS_GetResultadoKobosId  
@idPruebaRapidaKobo int,  
@idUsuario int  
as  
  
Declare @numeroInforme int   
if not exists (select idUsuario from Informe where idPruebaRapidaKobo= @idPruebaRapidaKobo and idUsuario =@idUsuario)  
begin  
 set @numeroInforme  = (select max(numeroInforme) + 1 from Informe)  
 INSERT INTO Informe VALUES(newid(),,@numeroInforme,GETDATE(),@idUsuario, 1,@idPruebaRapidaKobo)  
end  
Else  
Begin  
 set @numeroInforme = (select numeroInforme from Informe where idPruebaRapidaKobo = @idPruebaRapidaKobo and idUsuario = @idUsuario)  
End  
  
select idPruebaRapidaKobo,tipoDocumento,nroDocumento,Nombres,apellidoPaterno,apellidoMaterno,direccion,
isnull(fechaNacimiento,) fechaNacimiento,  
ejecutorPrueba,establecimientoEjecutor,isnull(fechaObtencion,) fechaObtencion,isnull(FechaResultado,) FechaResultado,Resultado,  
case when fechaNacimiento != null AND fechaObtencion != NULL then
(cast(datediff(dd,fechaNacimiento,fechaObtencion) / 365.25 as int)) 
else  end edad,
@numeroInforme as nroInforme  
from PruebaRapidaKobo where idPruebaRapidaKobo = @idPruebaRapidaKobo



NEGATIVO
select 
* 
from PruebaRapidaKobo
where idPruebaRapidaKobo = 23631
Update PruebaRapidaKobo set Resultado = NEGATIVO
where idPruebaRapidaKobo = 23631

pNLU_RecepcionarOrdenMuestra

/****************************************************************************************************************    
*                            *    
*   Variante de SP pNLS_BuscarHistorialPaciente para buscar por Tipo de Acceso de Usuario Logueado  *    
*                            *    
*****************************************************************************************************************/    
--exec pNLS_BuscarHistorialPacientePorUsuario 1,31668134,,,,366    
CREATE PROCEDURE [dbo].[pNLS_BuscarHistorialPacientePorUsuario]    
@tipoDocumento int,      
@nroDocumento varchar(12),    
@apePaterno varchar(50),    
@apeMaterno varchar(50),    
@nombre varchar (50)    
,@idUsuario int    
AS      
BEGIN      
 SET NOCOUNT ON      
 Declare @idPacienteKobo uniqueidentifier = newid()  
 declare @idTipoUsuario int    
 Declare @Institucion int, @idDisa varchar(4), @idRed varchar(4), @idMicroRed varchar(4)    
 Declare @ubigeo varchar(6)    
    
 set @ubigeo = (    
      Select  top 1 SUBSTRING(ubigeo,1,2)     
      from Establecimiento     
      where    
       idEstablecimiento in (    
              select idestablecimiento     
              from usuarioestablecimiento     
              where idusuario = @IdUsuario    
             )    
     )    
 set @idTipoUsuario = (    
        Select idTipoAcceso     
        from Usuario     
        where     
         idUsuario = @idUsuario    
       )    
    
 select top 1 @Institucion = codigoInstitucion, @idDisa = idDISA, @idRed = idRed, @idMicroRed = idMicroRed     
 from UsuarioEstablecimiento     
 where     
  idUsuario = @IdUsuario     
  and estado = 1    
   
 Select * from (    
 SELECT        
  DISTINCT p.idPaciente,       
  p.apellidoPaterno,      
  p.apellidoMaterno,      
  p.nombres,      
  p.fechaNacimiento,      
  p.tipoDocumento,      
  p.nroDocumento,      
  ld.glosa glosaTipoDocumento      
 FROM Paciente p      
 INNER JOIN dbo.ListaDetalle ld      
  ON p.tipoDocumento = ld.idDetalleLista     
 --LEFT JOIN PruebaRapidaKobo prk on p.nroDocumento = prk.nroDocumento   
 --inicio cambio abril07    
 --LEFT join Orden o    
  --On p.idPaciente = o.idPaciente    
 --fin cambio abril07    
 WHERE     
  ld.idLista = 7      
  AND (@nroDocumento is null or p.nroDocumento LIKE %+@nroDocumento +%   )    
  AND (@apePaterno is null or p.apellidoPaterno LIKE %+@apePaterno +% )    
  AND (@apeMaterno is null or p.apellidoMaterno LIKE %+@apeMaterno +% )    
  AND (@nombre is null or p.nombres LIKE %+@nombre +% )    
  AND (@tipoDocumento = 0 or     
    @tipoDocumento is null or     
    p.tipoDocumento = @tipoDocumento)    
    
--AND    
-- (    
--  (@idTipoUsuario = 1 and o.idEstablecimiento in (select idEstablecimiento from UsuarioEstablecimiento where estado = 1 and idusuario = @idUsuario)) or    
--  (@idTipoUsuario = 2 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idDisa = @idDisa and idRed = @idRed and idMicroRed = @idMicroRed)) or    
--  (@idTipoUsuario = 3 and @Institucion != 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idDisa = @idDisa and idRed = @idRed)) or    
--  (@idTipoUsuario = 3 and @Institucion = 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idRed = @idRed)) or    
--  (@idTipoUsuario = 4 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idDisa = @idDisa)) or    
--  (@idTipoUsuario = 5 and @Institucion != 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where ubigeo LIKE @ubigeo + %)) or    
--  (@idTipoUsuario = 5 and @Institucion = 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where codigoInstitucion = 13 and ubigeo LIKE @ubigeo + %)) or    
--  (@idTipoUsuario = 6 ) or    
--    (@idTipoUsuario = 7 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where codigoInstitucion = @Institucion))    
--   )    
  
 union 
 
 select distinct @idPacienteKobo idPaciente, apellidoPaterno,apellidoMaterno, nombres,01/01/0001 fechaNacimiento, tipoDocumento,nroDocumento,tipoDocumento glosaTipoDocumento 
 from PruebaRapidaKobo prk  
  where apellidoPaterno is not null  
  AND (@nroDocumento is null or prk.nroDocumento LIKE %+@nroDocumento +%   )    
  AND (@apePaterno is null or prk.apellidoPaterno LIKE %+@apePaterno +% )    
  AND (@apeMaterno is null or prk.apellidoMaterno LIKE %+@apeMaterno +% )    
  AND (@nombre is null or prk.nombres LIKE %+@nombre +% )    
  AND (@tipoDocumento != -1 or @tipoDocumento is null ) ) p  
   order by 2,3    
END 




select * from ordenmuestrarecepcion where idorden in(
select idOrden from orden where nroOficio like %OFICION00572020GRJDRSJDGDLSP%)

INSERT INTO OrdenMuestraRecepcionRechazo
(idOrdenMuestraRecepcion,idCriterioRechazo,idUsuarioRegistro)  
VALUES  
(@idOrdenMuestraRecepcion,@idCriterioRechazo,@idUsuario)

UPDATE OrdenMuestraRecepcion     
 SET conformeR = 0
 --fechaLlegada = GETDATE(), horaLlegada = convert(varchar(10), GETDATE(), 108),          

 WHERE idOrdenMuestraRecepcion in(
 select idOrdenMuestraRecepcion from ordenmuestrarecepcion where idorden in(
select idOrden from orden where nroOficio like %OFICION00572020GRJDRSJDGDLSP%)
 )


 select * from RegistroFallidoCovid
 select * from PruebaRapidaKobo
select * from orden where codigoOrden in (12671AAA105,12671AAA107,12671AAA106,12671AAA109,12671AAA108) order by codigoOrden
select codigoorden,count(codigoOrden) from orden 
group by codigoOrden
having COUNT(codigoOrden) >1

select  * from establecimiento where idEstablecimiento = 1613
select  * from establecimiento where codigoUnico = 00007639
select  * from EstablecimientoInfoCache where codigoUnico = 00007639

select * from orden where idorden = 0EC965E3-4A85-480A-8378-B3E90592CDA1
select * from orden where nroOficio = 22632020LRSPOLSPDMYGSDIRISLC
select * from OrdenExamen where idorden in (
select idorden from orden where observacion = REGISTRO Y RECEPCION MUESTRA COVID19.)


Update OrdenMuestraRecepcion set idUsuarioValidarMuestra = 1300, idUsuarioRecepcionP = 1300
where idOrdenMuestraRecepcion in (
select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
SElect idOrden from ordenexamen where convert(int,codigoexamen) in
(63570)))

Update OrdenExamenCOBAS set estado  = 1 where IdOrdenExamenCOBAS in (
select codigoExamen from OrdenExamen where idOrden in (
select idOrden from orden where nroOficio =4052020GRADIRESRSPSD))

select * from orden where codigoOrden = 08720AAF754

Select * from  OrdenExamenCOBAS where IdOrdenExamenCOBAS in(000000066231)
select * from Orden where idOrden in (
select idorden from ordenexamen  where codigoExamen in(000000064230,000000064231,000000064232,000000064233,000000064234,000000064235,000000064236,000000064237,000000064238,000000064239,000000064240,000000064241,
000000064242,000000064243,000000064244,000000064245,000000064246,000000064247,000000064248,000000064249,000000064250,000000064251))

Update OrdenExamenCOBAS set estado = 1 where IdOrdenExamenCOBAS in(
000000064230,000000064231,000000064232,000000064233,000000064234,000000064235,000000064236,000000064237,000000064238,000000064239,000000064240,000000064241,
000000064242,000000064243,000000064244,000000064245,000000064246,000000064247,000000064248,000000064249,000000064250,000000064251)

select * from OrdenMuestraRecepcion
where idOrdenMuestraRecepcion in (
select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
SElect idOrden from ordenexamen where convert(int,codigoexamen) in
(47409,47410,47411,47413,47415,47416,47417,47418,47419,47420,47421,47422,47423,47424,47425,47426,47427,47428,47429,47430,47431,47432,
47433,47434,47435,47436,47437,47438,47439,47414,47414,47412,47642,47643,47644,47645,47646,47647,47648,47649,47650,47651,48048,48049,
48050,48051,48052,48053,48054,48055,48056,48057,48058,48059,48060,48061,48062,48063,48064,48065,48066,48067,48068,48069,48070,48071,
48072,48073,48074,48075,48076,48077,48078,47545,48080,48081,48082,48083,48084,47652,47653,47654,47655,47714,47715,47718,47719,47720,
47721,47722,47724,47725,47726)))

SElect * from ordenexamen where convert(int,codigoexamen) in
(47410,47726)

select * from OrdenMuestraRecepcion where idorden in (246911F5-CB79-4A81-873B-C9DDF419E872,E7DC3276-981F-42E2-BDA5-D6F8F028B0B1)

SElect idOrden,codigoExamen,estatusE from ordenexamen where convert(int,codigoexamen) in
(65021),47409,47410,47411,47413,47415,47416,47417,47418,47419,47420,47421,47422,47423,47424,47425,47426,47427,47428,47429,47430,47431,47432,
47433,47434,47435,47436,47437,47438,47439,47414,47414,47412,47642,47643,47644,47645,47646,47647,47648,47649,47650,47651,48048,48049,
48050,48051,48052,48053,48054,48055,48056,48057,48058,48059,48060,48061,48062,48063,48064,48065,48066,48067,48068,48069,48070,48071,
48072,48073,48074,48075,48076,48077,48078,47545,48080,48081,48082,48083,48084,47652,47653,47654,47655,47714,47715,47718,47719,47720,
47721,47722,47724,47725,47726)
order by codigoexamen

select * from Orden where idOrden in (
select idordenexamen from ordenexamen  where codigoExamen in(000000064230,000000064231,000000064232,000000064233,000000064234,000000064235,000000064236,000000064237,000000064238,000000064239,000000064240,000000064241,
000000064242,000000064243,000000064244,000000064245,000000064246,000000064247,000000064248,000000064249,000000064250,000000064251))


select * from ordenexamen where codigoExamen = 50665
select * from MuestraCodificacion where codificacion= 05919AAplt OR codigoLineal = 46895
--Update MuestraCodificacion set codigoLineal = NULL where codificacion= 05919AALPT
--Update MuestraCodificacion set codigoLineal = 000000046895 where codificacion= 05919AAPLT
--Update OrdenExamen set codigoExamen = 000000046895 where idOrdenExamen = 92BBC2BC-988F-4F9C-A82A-014ADC6ACE17
select * from orden where idOrden = 646FF66A-303D-45AC-8D24-AF4969B9ABB2
--uPDATE oRDENMUESTRA SET idMuestraCod = 016B89C7-9220-488C-9021-0EB2AC4A27EB where idOrden = 9D000EB4-E514-4AAB-BACB-F185EF09B23B

pNLS_OrdenesParaResultados
/*******************************************************************************            
Descripcion: Funcion retorna y verifica si una Muestra ya tiene resultados.            
Creado por: Terceros            
Fecha Creacion: 01/01/2017            
Modificacion: - Se agegaron comentarios            
     - Se agrega campo idExamen NombreExamen - Jmuga - 13/11/2018            
*******************************************************************************/         
CREATE PROCEDURE [dbo].[pNLS_OrdenesParaResultados]                     
@Tipo int,                      
@IdEstablecimientoLogin int,                      
@IdUsuario int,                       
@NroDocumento varchar(50),                       
@FechaDesde date,                       
@FechaHasta date,                      
@NroOficio varchar(50),                      
@CodigoOrden varchar(50),                      
@CodigoMuestra varchar(50),                      
@Estatus int,              
@idEnfermedad int,              
@idExamen uniqueidentifier                    
AS                      
BEGIN                      
 if @NroDocumento is null                      
  set @NroDocumento=                      
                      
 if @NroOficio is null                      
  set @NroOficio=                      
                      
 if @CodigoOrden is null                      
  set @CodigoOrden=                      
                      
 if @CodigoMuestra is null                      
  set @CodigoMuestra=                      
                        
SET NOCOUNT ON                      
                 
if @Tipo = -1    
Begin    
IF @Estatus=0                      
 BEGIN                      
  select  o.idOrden, o.idEstablecimiento, e.nombre, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
    o.fechaRegistro as fechaRegistro, o.idPaciente, oe.codigoExamen,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
     NombreGenero,           
    o.estatus,omr.estatusP,oe.validado,                      
    p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
    dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,  ex.Nombre as Examen, ea.tipoExamen,    
    oe.idExamen , oe.estatusE, omr.conformeP  ,          
    isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  ,       
    oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario       
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)            
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen   and ape.estado = 1                 
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento    and apu.estado = 1                   
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento  and e.estado = 1            
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
            and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
                    and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino      
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1                   
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)  
   where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                      
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                 
            
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)              
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %)  
   or (LTRIM(RTRIM(mc.codigoLineal)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
   --and((o.fechaSolicitud between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra = ))          
   -- or (o.fechaSolicitud between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
                
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,      
   oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE  , omr.conformeP   ,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion,(u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
  order by fechaSolicitud, oe.codigoExamen , o.codigoOrden asc                       
 END                 
                   
 if @Estatus = 7            
   BEGIN                  
      select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
      o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
       NombreGenero,           
      o.estatus,omr.estatusP, oe.validado,                     
      p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
      dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
      ex.Nombre as Examen, ea.tipoExamen, oe.idExamen , oe.estatusE, omr.conformeP,          
      isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente   , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion ,  
   (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario      
      from Orden o (nolock)                      
      inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
      inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)             
      inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
      inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen    and ape.estado = 1         
      inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1                    
      inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento      and e.estado = 1                 
      inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
      inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
      inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
        and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
      inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
             and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
      left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
      left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
      left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
      INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino       
   left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1   
   left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                     
      where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3 AND OE.conforme=0 AND OE.validado=0 --omr.estatusP=@Estatus                      
       and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1              
    and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
       and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                      
       and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
       and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
       and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
       or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
       and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
  --     and((o.fechaSolicitud between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra =  and @Estatus = 7))          
  --or (o.fechaSolicitud between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <>  or @Estatus = 7))          
                    
      group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
    o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa,           
    o.estatus,omr.estatusP,fechaNacimiento,oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE, omr.conformeP,          
    isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)   , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
      order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
   END                 
 ELSE                   
 BEGIN                  
  select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
      o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
   NombreGenero,           
      o.estatus,omr.estatusP, oe.validado,                     
      p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
      dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
      ex.Nombre as Examen, ea.tipoExamen, oe.idExamen , oe.estatusE, omr.conformeP  ,          
      isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  ,       
      oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario        
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)                       
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen   and ape.estado = 1                     
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento   and apu.estado = 1                    
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento      and e.estado = 1              
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
          and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
          and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino       
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1   
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                     
  where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3     
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                    
   --and  oe.validado is null--Jmuga               
   AND (@Estatus is null or @Estatus > 6 or omr.estatusP= @Estatus)    
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)              
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin            
   --O.FECHASOLICITUD CASE                            
   --and((o.fechaSolicitud between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra =  and @Estatus <= 6))          
   -- or (o.fechaSolicitud between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
             
               
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,           
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa,             
   ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE   , omr.conformeP,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion,(u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
  order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
 END        
End    
    
if @Tipo = 1      
BEGIN                      
 IF @Estatus=0                      
 BEGIN                      
  select  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
    o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
     NombreGenero,           
    o.estatus,omr.estatusP,oe.validado,                      
    p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
    dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,  ex.Nombre as Examen, ea.tipoExamen,      
    oe.idExamen , oe.estatusE, omr.conformeP  ,          
    isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  ,       
    oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion , (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario      
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)             
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen   and ape.estado = 1                 
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento    and apu.estado = 1                   
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento  and e.estado = 1            
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
            and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
                    and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino            
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1  
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                 
   where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                      
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                 
            
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)              
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
   and((o.fechaSolicitud between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra = ))          
    or (o.fechaSolicitud between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
                
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,      
   oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE  , omr.conformeP   ,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)        
  order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
 END        
                   
 if @Estatus = 7            
   BEGIN                  
      select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
      o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
       NombreGenero,           
      o.estatus,omr.estatusP, oe.validado,                     
      p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
      dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
      ex.Nombre as Examen, ea.tipoExamen, oe.idExamen , oe.estatusE, omr.conformeP,          
      isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente   , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion  
   , (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario        
      from Orden o (nolock)                      
      inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
      inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)             
      inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
      inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen    and ape.estado = 1                    
      inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1                    
      inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento      and e.estado = 1                 
      inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
      inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
      inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
             and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
      inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
             and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
      left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
      left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
      left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
      INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino     
   left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1    
   left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                      
      where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3 AND OE.conforme=0 AND OE.validado=0 --omr.estatusP=@Estatus            
       and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1              
    and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
       and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                      
       and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
       and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
       and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
       or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
       and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
       and((o.fechaSolicitud between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra =  and @Estatus = 7))          
  or (o.fechaSolicitud between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <>  or @Estatus = 7))          
                    
      group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
    o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa,           
    o.estatus,omr.estatusP,fechaNacimiento,oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE, omr.conformeP,          
    isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)   , oe.idOrdenExamen , FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)        
      order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
   END                 
 ELSE                   
 BEGIN                  
  select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
      o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
       NombreGenero,           
      o.estatus,omr.estatusP, oe.validado,                     
      p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
      dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
      ex.Nombre as Examen, ea.tipoExamen, oe.idExamen , oe.estatusE, omr.conformeP  ,          
      isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  ,       
      oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario        
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)                       
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen   and ape.estado = 1                     
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento   and apu.estado = 1                    
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento      and e.estado = 1              
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
          and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
          and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino        
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1  
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                     
  where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3     
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                    
   --and  oe.validado is null--Jmuga               
   AND (@Estatus is null or @Estatus > 6 or omr.estatusP= @Estatus)    
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)              
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin            
   --O.FECHASOLICITUD CASE                            
   and((o.fechaSolicitud between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra =  and @Estatus <= 6))          
    or (o.fechaSolicitud between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
             
               
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,           
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa,             
   ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE   , omr.conformeP,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
  order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
 END                      
ENd         
    
if @Tipo= 2                      
BEGIN                      
 IF @Estatus=0                      
 BEGIN                      
  select  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
    o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
     NombreGenero,           
    o.estatus,omr.estatusP,oe.validado,                      
    p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
    dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,  ex.Nombre as Examen, ea.tipoExamen,       
    oe.idExamen , oe.estatusE, omr.conformeP  ,          
    isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  ,       
    oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario        
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)             
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen   and ape.estado = 1                 
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento    and apu.estado = 1                   
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento  and e.estado = 1            
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
            and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
                    and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino       
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1   
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                     
   where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                      
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1       
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)              
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
       
   and((omr.fechaRecepcion between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra = ))          
    or (omr.fechaRecepcion between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
                
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,      
   oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE  , omr.conformeP   ,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion,(u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
  order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
 END                 
                   
 if @Estatus = 7            
   BEGIN                  
      select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
      o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
       NombreGenero,           
      o.estatus,omr.estatusP, oe.validado,                     
      p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
      dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
      ex.Nombre as Examen, ea.tipoExamen, oe.idExamen , oe.estatusE, omr.conformeP,          
      isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente   , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion   
   , (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario       
      from Orden o (nolock)                      
      inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
      inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)            
      inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
      inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen    and ape.estado = 1                    
      inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1                    
      inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento      and e.estado = 1                 
      inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
      inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
      inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
             and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                     
      inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
             and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
      left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
      left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
      left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
      INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino            
   left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1   
   left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                
      where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3 AND OE.conforme=0 AND OE.validado=0 --omr.estatusP=@Estatus                      
       and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1          
    and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
       and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                      
       and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
       and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
       and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
       or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
       and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
       and((omr.fechaRecepcion between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra =  and @Estatus = 7))          
  or (omr.fechaRecepcion between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <>  or @Estatus = 7))          
                    
      group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
    o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa,           
    o.estatus,omr.estatusP,fechaNacimiento,oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE, omr.conformeP,          
    isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)   , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
      order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
   END                 
 ELSE                   
 BEGIN                  
  select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
      o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
       NombreGenero,           
      o.estatus,omr.estatusP, oe.validado,                     
      p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
      dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
      ex.Nombre as Examen, ea.tipoExamen, oe.idExamen , oe.estatusE, omr.conformeP  ,          
      isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  ,       
      oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario         
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)                       
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen   and ape.estado = 1                
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento   and apu.estado = 1                    
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento      and e.estado = 1              
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen       
          and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
          and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino           
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1   
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                 
  where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3     
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                    
   --and  oe.validado is null--Jmuga               
AND (@Estatus is null or @Estatus > 6 or omr.estatusP= @Estatus)    
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)             
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))              
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin            
   --O.FECHASOLICITUD CASE               
   and((omr.fechaRecepcion between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra =  and @Estatus <= 6))          
    or (omr.fechaRecepcion between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
             
               
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,           
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa,             
   ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE   , omr.conformeP,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion,(u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
  order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
 END                      
ENd         
ELSE                      
BEGIN                      
 IF @Estatus=0                      
 BEGIN                      
  select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
  o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
   NombreGenero,           
  o.estatus,omr.estatusP, oe.validado,                     
  p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,      
  dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
  ex.Nombre as Examen, ea.tipoExamen, oe.idExamen, oe.estatusE, omr.conformeP  ,          
  isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion   
  , (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario        
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)             
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen  and ape.estado = 1                      
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and ape.estado = 1                   
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.estado = 1            
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino     
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1                        
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)  
  where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3 --and (oe.validado = 0 or oe.validado is null)                      
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                   
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                 
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin           
   and((om.fechacoleccion  between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra = ))          
    or (om.fechacoleccion between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
                         
             
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,fechaNacimiento,      
   oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE      , omr.conformeP  ,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)           
  order by fechaRegistro, oe.codigoExamen, o.codigoOrden asc                      
 END                  
 if @Estatus = 7                  
     
   BEGIN                  
      select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
      o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,          
    NombreGenero,           
   o.estatus,omr.estatusP, oe.validado,                     
      p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,            
   ex.Nombre as Examen, ea.tipoExamen, oe.idExamen, oe.estatusE, omr.conformeP  ,          
  isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario        
      from Orden o (nolock)                      
      inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
   inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)             
   inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
    inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen  and ape.estado = 1                      
      inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento  and apu.estado = 1                     
      inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento   and e.estado = 1               
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
      inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
      inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
      inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
      left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
      left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
      left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
      INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino                      
       left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1         
    left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)             
      where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3 AND oe.conforme=0 and oe.validado=0 --omr.estatusP=@Estatus                      
       and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                
    and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
       and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                    
       and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
       and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
       and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
       or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
       and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
       and((om.fechacoleccion  between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra = ))          
  or (om.fechacoleccion between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
            
   group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,      
    o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,      
    oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE  , omr.conformeP      ,          
    isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)   , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)         
      order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                      
   END                    
                         
 ELSE                      
 BEGIN                      
  select distinct o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                       
  o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,           
   NombreGenero,           
  o.estatus,omr.estatusP,                      
  p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,dbo.fNLS_MostrarVentanaResultados(o.idOrden,@IdEstablecimientoLogin)FlagResultado,             
  ex.Nombre as Examen, ea.tipoExamen, oe.idExamen, oe.estatusE, omr.conformeP  ,          
  isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion , (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno) Usuario       
  from Orden o (nolock)                      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join Examen ex (nolock) on oe.idexamen = ex.idexamen and ex.estado in (1,2)                
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario            
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen and ape.estado = 1                       
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1             
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.estado = 1                      
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                       
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                      
  left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
  left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                        
  left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino                      
  left join ExamenAgrupado ea (nolock) on ex.idExamenAgrupado = ea.idExamenAgrupado and ea.estado = 1  
  left join Usuario u (nolock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                    
  where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3 AND omr.estatusP=@Estatus                      
   and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oma.estado=1                      
   --and  oe.validado is null--Jmuga           
   and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)              
   and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)              
   and (@NroOficio is null or @NroOficio =  or (LTRIM(RTRIM(o.nroOficio)) LIKE %+ LTRIM(RTRIM(@NroOficio)) + %))                      
   and (@NroDocumento is null or @NroDocumento =  or (LTRIM(RTRIM(p.nroDocumento)) LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)  )                    
   and (@CodigoMuestra is null or @CodigoMuestra =  or ((LTRIM(RTRIM(mc.codificacion)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %) )                     
   or (LTRIM(RTRIM(o.codigoOrden)) LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %))                      
   and omr.idLaboratorioDestino =@IdEstablecimientoLogin                       
   and((om.fechacoleccion  between @FechaDesde AND @FechaHasta and (@NroOficio =  and @NroDocumento =  and @CodigoMuestra = ))          
    or (om.fechacoleccion between @FechaDesde AND @FechaHasta or @NroOficio <>  or @NroDocumento <>  or @CodigoMuestra <> ))          
  group by  o.idOrden, o.idEstablecimiento, e.nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,       
   o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,fechaNacimiento ,      
   oe.validado,ex.Nombre , ea.tipoExamen, oe.idExamen, oe.estatusE , omr.conformeP ,          
   isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,)  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres +   + u.apellidoPaterno +   + u.apellidoMaterno)        
  order by fechaSolicitud, oe.codigoExamen, o.codigoOrden asc                       
 END                      
END                      
END   
  
  
  
  
  


  pNLS_ValidarOrdenExamenPorOrden


    
/*******************************************************************************    
Descripcion: Validar si una orden tiene un examen creado  
Creado por: Jose Chavez  
Fecha Creacion: 04/14/2020    
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLS_ValidarOrdenExamenPorOrden]    
@IdOrden uniqueidentifier,  
@IdExamen uniqueidentifier  
AS    
BEGIN  
 select 1 from OrdenExamen(nolock)  
 where  
  idOrden = @IdOrden--4E148A3C-82B6-4440-A884-0699E0A0061C--79D8EA20-2FC1-4B21-85BA-0121F097A7D2  
  and  
  idExamen = @IdExamen--CE4DC7E1-1D85-4065-8C49-2B833D4CEEF9  
  
--  
END





update OrdenExamen 
set idExamenMetodo = null,conforme = null,
motivoNoConforme = null,
ingresado = null,
fechaIngreso = null,
idUsuarioIngreso = null,
fechaIngEdicion = null,
idUsuarioIngEdicion = null,
validado = null,
fechaValidado = null,
idUsuarioValidado = null,
fechaValEdicion = null,
idUsuarioValEdicion = null,
estatusE = 7,
fechaEdicion = null,
idUsuarioEdicion = null
where idOrden in (select idOrden from Orden where idOrden in (select idorden from ordenexamen  where codigoExamen in(000000064230,000000064231,000000064232,000000064233,000000064234,000000064235,000000064236,000000064237,000000064238,000000064239,000000064240,000000064241,
000000064242,000000064243,000000064244,000000064245,000000064246,000000064247,000000064248,000000064249,000000064250,000000064251)and idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667)and idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667)

update OrdenResultadoAnalito
set resultado=null,
observacion=null,
idUsuarioRegistro=null,
fechaEdicion=null,
idUsuarioEdicion=null,
convResultado=null,
interpretacion=null
where idOrdenExamen in
(select idOrdenExamen from OrdenExamen where idordenexamen in (select idordenexamen from ordenexamen  where codigoExamen in(000000064230,000000064231,000000064232,000000064233,000000064234,000000064235,000000064236,000000064237,000000064238,000000064239,000000064240,000000064241,
000000064242,000000064243,000000064244,000000064245,000000064246,000000064247,000000064248,000000064249,000000064250,000000064251)and idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667))

delete OrdenResultadoAnalitoDetalle where idOrdenResultadoAnalito = 24506339-8FF5-4B0F-9BEC-FCFB0132C110

select * from OrdenExamenCOBAS 

delete TempOrden
delete TempOrdenMuestra
delete TempOrdenDatoClinico


select distinct OE.idOrdenExamen, oe.codigoExamen,mc.codigoLineal,o.fechaRegistro from Orden o inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden 
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where mc.codigoLineal is not null and codigoExamen is null and o.idUsuarioRegistro in (select idusuario from UsuarioEstablecimiento where idEstablecimiento = 991 and estado = 1)

select * 
from ordenexamen 
where idexamen = C5F591F3-C858-42CA-8CC8-32B42972F13B
and idOrden in (select idorden from ORden where   idUsuarioRegistro in (select idUsuario from Usuario where idEstablecimiento = 991))
and estatusE = 7
 and Convert(datetime,fechaRegistro,108) >= 05/05/2020

select * from OrdenMuestraRecepcion where idOrden in(select idOrden from  OrdenExamen where codigoExamen in (65120))
select * from OrdenResultadoAnalito where idOrdenExamen in (select idOrdenExamen from  OrdenExamen where codigoExamen in (65120))
select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS in (65120)
select * from OrdenExamen where codigoExamen in (65120)
select * from usuario where idusuario = 2554
select * from tipomuestra where idTipoMuestra = 217

Update OrdenMuestraRecepcion set idUsuarioRecepcionP = 1300, idUsuarioValidarMuestra = 1300 
where idOrdenMuestraRecepcion in(select idOrdenMuestraRecepcion  from OrdenMuestraRecepcion where idOrden in(select idOrden from  OrdenExamen where codigoExamen in (64921,64922,64923,64924,64925,64926,64927,64928,64928,64929,64929,64930,64931,64932,64933,64934,64935,64928,64936,64929,64937,64938,64939,64940,64941,64942,64943,64944,64945,64946,64947,64948)))

Update OrdenMuestraRecepcion set conformeP = 1
where idOrdenMuestraRecepcion in
(246C6C94-0D2C-439B-BDA9-9A03F37B38DE,1974809B-6D38-47B7-893B-8D78F88A4CAD)

--insert into OrdenExamenCOBAS 
--select 000000064855, 1, getdate(), null

--Update OrdenExamenCOBAS  set estado= 0 where IdOrdenExamenCOBAS = 000000064855


select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS = 000000096220
select * from ordenexamen where codigoExamen = 71737
select * from OrdenResultadoAnalito where idOrdenExamen = 57F15B01-776A-4DB9-BECD-47041DFB14F6



select * from OrdenExamenCOBAS 
where IdOrdenExamenCOBAS in (
select codigoExamen 
from OrdenExamen 
where idOrden in (select idOrden from orden where observacion = REGISTRO Y RECEPCION MUESTRA COVID19.))
order by estado desc

pNLS_CorreccionCodigoOrden



select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS in (
select codigoExamen 
from OrdenExamen 
where idOrden in (select idOrden from orden where observacion = REGISTRO Y RECEPCION MUESTRA COVID19.))
order by estado desc

select len(000000096220)
select * from enfermedad where idenfermedad = 1005680
select * from examen where idExamen = c5f591f3-c858-42ca-8cc8-32b42972f13b
pNLS_MuestrasPendientesCOBAS
--Registro COBAS 6800
insert into OrdenExamenCOBAS 
select codigoExamen ,0,getdate(),null
from OrdenExamen 
where codigoExamen not in (select IdOrdenExamenCOBAS from OrdenExamenCOBAS)
and idexamen = C5F591F3-C858-42CA-8CC8-32B42972F13B

select *
from OrdenExamenCOBAS
where IdOrdenExamenCOBAS = 104247

select *
from OrdenExamen 
where codigoExamen = 104247

select * from muestracodificacion where codigolineal = 104247

select oe.codigoExamen,mc.idmuestracod,mc.codigoLineal,oe.idordenexamen
from 
OrdenMuestra om 
inner join ordenexamen oe on om.idorden = oe.idorden
inner join muestracodificacion mc on om.idmuestracod = mc.idmuestracod
where idexamen =  C5F591F3-C858-42CA-8CC8-32B42972F13B
and (codigoExamen is null and mc.codigolineal is not null)
and estatusE= 7
order by oe.fecharegistro desc
--Fin


select * from orden where idOrden = 7338B9E6-F9F1-41D4-9302-C99F9D7571B4
select * from muestracodificacion where idmuestracod = D9DD856F-3F8D-4856-8110-00100B11CE38

select * from examen where idexamen =  C5F591F3-C858-42CA-8CC8-32B42972F13B


select * from OrdenResultadoAnalito where idOrdenExamen in
(
select idOrdenExamen 
from ordenexamen 
where idexamen = C5F591F3-C858-42CA-8CC8-32B42972F13B
and idOrden in (select idorden from ORden where   idUsuarioRegistro in (select idUsuario from Usuario where idEstablecimiento = 991))
--and estatusE = 7
 and Convert(datetime,fechaRegistro,108) >= 07/05/2020
)
and convResultado is null
order by fechaRegistro desc

64996 Pendiente.
pNLS_MuestrasPendientesCOBAS

SELECT Apellidos = p.apellidoMaterno +   + p.apellidoPaterno, o.idorden,           
  sNombres = p.nombres,             
  cCodMuestr = IdOrdenExamenCOBAS  ,    
  iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,       
  cCodPrueba = oe.idExamen ,        
  cCodpacien = p.idPaciente    
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE cobas.Estado = @Estado  
--and cobas.IdOrdenExamenCOBAS in (000000010671,000000010670)  


update OrdenExamen 
set idExamenMetodo = null,conforme = null,
motivoNoConforme = null,
ingresado = null,
fechaIngreso = null,
idUsuarioIngreso = null,
fechaIngEdicion = null,
idUsuarioIngEdicion = null,
validado = null,
fechaValidado = null,
idUsuarioValidado = null,
fechaValEdicion = null,
idUsuarioValEdicion = null,
estatusE = 7,
fechaEdicion = null,
idUsuarioEdicion = null
where idOrden in (select idOrden from Orden where idOrden in (select idorden from ordenexamen  where codigoExamen in(000000064230,000000064231,000000064232,000000064233,000000064234,000000064235,000000064236,000000064237,000000064238,000000064239,000000064240,000000064241,
000000064242,000000064243,000000064244,000000064245,000000064246,000000064247,000000064248,000000064249,000000064250,000000064251)and idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667)and idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667)
--
Select  codigoExamen from OrdenExamen where idOrdenExamen in (
B24DB893-8B7A-4ECE-A197-E9DEF8906F36,77179531-45CC-43ED-B0FD-5CE44764E049,160009F3-FF80-4C22-877E-9DEA34D12079,59479BF4-4F29-47AE-8ED7-AA718753C5C5,122A7554-0B27-439F-A4DA-6B7755CD6277,
1CB13AD1-D086-455F-BEA4-23FFCCEA5031,A9A78847-38EC-476E-A302-7D7AF8C7589F,E49A0FA1-09C6-4BAC-9CC5-DFFF39F32228,89BD24E7-185C-4012-B991-116F5790FE32,486D557C-F08A-4838-A9E3-BECF74200F99,
2615A709-8491-4229-9CD7-FD5F477F158B,7E50B5FC-3826-4A15-A09D-1B99B7F522FF,901ADEF0-B4DB-4F13-8200-513791D73A7D,C8F32026-E355-4D95-A9D4-4EFFC9BEC87D,38E4F6C7-6C35-41BF-8FAC-6D524E5F3F61,
87DAAD31-ABB8-4F9A-99B0-0A771118E0F8,8875E83B-CF4C-41A9-B6B1-B8D89B72B901,26C00656-6D2C-4089-95EE-15C962CFACC1,9F7C6041-20DB-4304-AEF5-6A3034B261D2,75DA8985-DF40-47C7-849C-F1377504ADC2,
DB11250D-F484-4B40-B60B-88CF2CA92239,C06C0FE7-FF34-4F20-BA30-7B3736982954,C68A26A4-5EB0-4E98-A107-5976C1CC8074,B877E795-DCEB-46FA-9E33-FA729873EF26,ADC11868-FD7F-45D5-8BBF-817721888122,
0183DF4F-9CF0-4170-8C1E-AEBBEB19FBB2,46C9DA26-BCD4-43B9-90CB-BE51283B8852,B4697439-1818-40A4-81EA-29F1936C305C,9A4FDE20-B65D-4265-9E01-31DC8C155049,9AB994FE-F714-4928-A3A0-05D2C6D9A5B6,
C69482A7-9DE1-4A4C-B0E0-30190562F690,75E7C58F-2A4C-4D7B-8FBA-2B84CF8C2A54,A84AB834-6016-4D5F-958D-064661BF2EF3,98CA4333-83D4-46B0-A7F0-2C4421A60E19,377BB87F-ECBE-49D3-BE83-85DC56E18EA4,
7D8346FD-EFE0-4F0D-BACF-4FC61DB31F46,FC1BD94E-A817-4B59-847A-990FD4F14AFA,C2C6A132-8B60-4C26-9103-98E874E30879,A764908E-C4E9-404F-B5DD-118D24902AA3,827AE9FA-0749-4CF2-8D30-CE41CFC3D740,
A1E3C548-EB22-4DB8-A1F3-2996940E32CE,26A080AD-3C06-4CDE-B64B-3DB99BAF5E09,29C64A8C-1B7B-4F8C-BCEA-AE9D733CB0CA,6F6F0058-A40C-4EA4-BE9E-713C25760BF3,537FDE14-007C-4C9A-9919-BEDE30D554D0,
4D6D7ECA-E234-473C-8244-21E08202F0D9,070944C8-0D96-40FC-8FB8-80E20F77B65F,7201B2A2-2841-49DF-8323-E9F4E6078C5A)

Update OrdenExamenCOBAS set estado = 1 where IdOrdenExamenCOBAS in (
Select  codigoExamen from OrdenExamen where idOrdenExamen in (
B24DB893-8B7A-4ECE-A197-E9DEF8906F36,77179531-45CC-43ED-B0FD-5CE44764E049,160009F3-FF80-4C22-877E-9DEA34D12079,59479BF4-4F29-47AE-8ED7-AA718753C5C5,122A7554-0B27-439F-A4DA-6B7755CD6277,
1CB13AD1-D086-455F-BEA4-23FFCCEA5031,A9A78847-38EC-476E-A302-7D7AF8C7589F,E49A0FA1-09C6-4BAC-9CC5-DFFF39F32228,89BD24E7-185C-4012-B991-116F5790FE32,486D557C-F08A-4838-A9E3-BECF74200F99,
2615A709-8491-4229-9CD7-FD5F477F158B,7E50B5FC-3826-4A15-A09D-1B99B7F522FF,901ADEF0-B4DB-4F13-8200-513791D73A7D,C8F32026-E355-4D95-A9D4-4EFFC9BEC87D,38E4F6C7-6C35-41BF-8FAC-6D524E5F3F61,
87DAAD31-ABB8-4F9A-99B0-0A771118E0F8,8875E83B-CF4C-41A9-B6B1-B8D89B72B901,26C00656-6D2C-4089-95EE-15C962CFACC1,9F7C6041-20DB-4304-AEF5-6A3034B261D2,75DA8985-DF40-47C7-849C-F1377504ADC2,
DB11250D-F484-4B40-B60B-88CF2CA92239,C06C0FE7-FF34-4F20-BA30-7B3736982954,C68A26A4-5EB0-4E98-A107-5976C1CC8074,B877E795-DCEB-46FA-9E33-FA729873EF26,ADC11868-FD7F-45D5-8BBF-817721888122,
0183DF4F-9CF0-4170-8C1E-AEBBEB19FBB2,46C9DA26-BCD4-43B9-90CB-BE51283B8852,B4697439-1818-40A4-81EA-29F1936C305C,9A4FDE20-B65D-4265-9E01-31DC8C155049,9AB994FE-F714-4928-A3A0-05D2C6D9A5B6,
C69482A7-9DE1-4A4C-B0E0-30190562F690,75E7C58F-2A4C-4D7B-8FBA-2B84CF8C2A54,A84AB834-6016-4D5F-958D-064661BF2EF3,98CA4333-83D4-46B0-A7F0-2C4421A60E19,377BB87F-ECBE-49D3-BE83-85DC56E18EA4,
7D8346FD-EFE0-4F0D-BACF-4FC61DB31F46,FC1BD94E-A817-4B59-847A-990FD4F14AFA,C2C6A132-8B60-4C26-9103-98E874E30879,A764908E-C4E9-404F-B5DD-118D24902AA3,827AE9FA-0749-4CF2-8D30-CE41CFC3D740,
A1E3C548-EB22-4DB8-A1F3-2996940E32CE,26A080AD-3C06-4CDE-B64B-3DB99BAF5E09,29C64A8C-1B7B-4F8C-BCEA-AE9D733CB0CA,6F6F0058-A40C-4EA4-BE9E-713C25760BF3,537FDE14-007C-4C9A-9919-BEDE30D554D0,
4D6D7ECA-E234-473C-8244-21E08202F0D9,070944C8-0D96-40FC-8FB8-80E20F77B65F,7201B2A2-2841-49DF-8323-E9F4E6078C5A))
--
update OrdenResultadoAnalito
set resultado=null,
observacion=null,
idUsuarioRegistro=null,
fechaEdicion=null,
idUsuarioEdicion=null,
convResultado=null,
interpretacion=null
where idOrdenExamen in (9E044AF5-2B7D-41EE-B6D3-91C0A2AF5A9C,3023F7F7-92A7-438D-8843-C5C56422C8A7,092C183A-BBC4-40B3-A75A-B10D6E6BCCB6,A03DF10D-D4DF-4FC4-879F-96560B120550,AE266F87-8B37-4304-B20F-0BA7357663FF,
C54EA42E-3A8A-4A2D-97F8-E4050CD41870,81523929-E809-4550-98F3-0EB8308C6BAB,EDF409CC-842B-4199-AA25-188C59FFD41C,22027AEB-509C-4FA8-ABF1-611DF341787C,23F488D3-98E5-4BF2-B696-3A6FBB4DAC4B,
A8773520-BEF7-4FD4-A264-B7ED897A356D,DA88CACE-7446-49E7-8BAE-E3A7B6856680,F7E4EE53-4CDF-49D5-A085-6A0AD9A78D5E,7DD8E513-871F-4EB4-8722-C334AA69E20D,EB0D8746-5B60-4046-A72C-648B0BC7A197,
20775304-4A05-4340-83F4-35DFD42D9E8D,2881F740-1401-4DCD-89D0-36639F4DD169,CBF66CE4-C7A0-40AC-B829-4CA546A4E8B9,A100D74A-C153-48FF-9261-A31B4949354B,C8FC59C7-62A1-445A-8068-E2CA57A8D5A2)
--


Update OrdenExamenCOBAS set estado = 1 where IdOrdenExamenCOBAS in (
Select  codigoExamen from OrdenExamen where idOrdenExamen in (
9E044AF5-2B7D-41EE-B6D3-91C0A2AF5A9C,3023F7F7-92A7-438D-8843-C5C56422C8A7,092C183A-BBC4-40B3-A75A-B10D6E6BCCB6,A03DF10D-D4DF-4FC4-879F-96560B120550,AE266F87-8B37-4304-B20F-0BA7357663FF,
C54EA42E-3A8A-4A2D-97F8-E4050CD41870,81523929-E809-4550-98F3-0EB8308C6BAB,EDF409CC-842B-4199-AA25-188C59FFD41C,22027AEB-509C-4FA8-ABF1-611DF341787C,23F488D3-98E5-4BF2-B696-3A6FBB4DAC4B,
A8773520-BEF7-4FD4-A264-B7ED897A356D,DA88CACE-7446-49E7-8BAE-E3A7B6856680,F7E4EE53-4CDF-49D5-A085-6A0AD9A78D5E,7DD8E513-871F-4EB4-8722-C334AA69E20D,EB0D8746-5B60-4046-A72C-648B0BC7A197,
20775304-4A05-4340-83F4-35DFD42D9E8D,2881F740-1401-4DCD-89D0-36639F4DD169,CBF66CE4-C7A0-40AC-B829-4CA546A4E8B9,A100D74A-C153-48FF-9261-A31B4949354B,C8FC59C7-62A1-445A-8068-E2CA57A8D5A2))

update OrdenResultadoAnalito
set resultado=null,
observacion=null,
idUsuarioRegistro=null,
fechaEdicion=null,
idUsuarioEdicion=null,
convResultado=null,
interpretacion=null
where idOrdenExamen in (9E044AF5-2B7D-41EE-B6D3-91C0A2AF5A9C,3023F7F7-92A7-438D-8843-C5C56422C8A7,092C183A-BBC4-40B3-A75A-B10D6E6BCCB6,A03DF10D-D4DF-4FC4-879F-96560B120550,AE266F87-8B37-4304-B20F-0BA7357663FF,
C54EA42E-3A8A-4A2D-97F8-E4050CD41870,81523929-E809-4550-98F3-0EB8308C6BAB,EDF409CC-842B-4199-AA25-188C59FFD41C,22027AEB-509C-4FA8-ABF1-611DF341787C,23F488D3-98E5-4BF2-B696-3A6FBB4DAC4B,
A8773520-BEF7-4FD4-A264-B7ED897A356D,DA88CACE-7446-49E7-8BAE-E3A7B6856680,F7E4EE53-4CDF-49D5-A085-6A0AD9A78D5E,7DD8E513-871F-4EB4-8722-C334AA69E20D,EB0D8746-5B60-4046-A72C-648B0BC7A197,
20775304-4A05-4340-83F4-35DFD42D9E8D,2881F740-1401-4DCD-89D0-36639F4DD169,CBF66CE4-C7A0-40AC-B829-4CA546A4E8B9,A100D74A-C153-48FF-9261-A31B4949354B,C8FC59C7-62A1-445A-8068-E2CA57A8D5A2)



update OrdenExamen 
set idExamenMetodo = null,conforme = null,
motivoNoConforme = null,
ingresado = null,
fechaIngreso = null,
idUsuarioIngreso = null,
fechaIngEdicion = null,
idUsuarioIngEdicion = null,
validado = null,
fechaValidado = null,
idUsuarioValidado = null,
fechaValEdicion = null,
idUsuarioValEdicion = null,
estatusE = 7,
fechaEdicion = null,
idUsuarioEdicion = null
where idOrdenExamen in (9E044AF5-2B7D-41EE-B6D3-91C0A2AF5A9C,3023F7F7-92A7-438D-8843-C5C56422C8A7,092C183A-BBC4-40B3-A75A-B10D6E6BCCB6,A03DF10D-D4DF-4FC4-879F-96560B120550,AE266F87-8B37-4304-B20F-0BA7357663FF,
C54EA42E-3A8A-4A2D-97F8-E4050CD41870,81523929-E809-4550-98F3-0EB8308C6BAB,EDF409CC-842B-4199-AA25-188C59FFD41C,22027AEB-509C-4FA8-ABF1-611DF341787C,23F488D3-98E5-4BF2-B696-3A6FBB4DAC4B,
A8773520-BEF7-4FD4-A264-B7ED897A356D,DA88CACE-7446-49E7-8BAE-E3A7B6856680,F7E4EE53-4CDF-49D5-A085-6A0AD9A78D5E,7DD8E513-871F-4EB4-8722-C334AA69E20D,EB0D8746-5B60-4046-A72C-648B0BC7A197,
20775304-4A05-4340-83F4-35DFD42D9E8D,2881F740-1401-4DCD-89D0-36639F4DD169,CBF66CE4-C7A0-40AC-B829-4CA546A4E8B9,A100D74A-C153-48FF-9261-A31B4949354B,C8FC59C7-62A1-445A-8068-E2CA57A8D5A2)
and idExamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667



select * from OrdenExamenCOBAS
where IdOrdenExamenCOBAS in (
Select  codigoExamen from OrdenExamen where idOrdenExamen in (
9E044AF5-2B7D-41EE-B6D3-91C0A2AF5A9C,3023F7F7-92A7-438D-8843-C5C56422C8A7,092C183A-BBC4-40B3-A75A-B10D6E6BCCB6,A03DF10D-D4DF-4FC4-879F-96560B120550,AE266F87-8B37-4304-B20F-0BA7357663FF,
C54EA42E-3A8A-4A2D-97F8-E4050CD41870,81523929-E809-4550-98F3-0EB8308C6BAB,EDF409CC-842B-4199-AA25-188C59FFD41C,22027AEB-509C-4FA8-ABF1-611DF341787C,23F488D3-98E5-4BF2-B696-3A6FBB4DAC4B,
A8773520-BEF7-4FD4-A264-B7ED897A356D,DA88CACE-7446-49E7-8BAE-E3A7B6856680,F7E4EE53-4CDF-49D5-A085-6A0AD9A78D5E,7DD8E513-871F-4EB4-8722-C334AA69E20D,EB0D8746-5B60-4046-A72C-648B0BC7A197,
20775304-4A05-4340-83F4-35DFD42D9E8D,2881F740-1401-4DCD-89D0-36639F4DD169,CBF66CE4-C7A0-40AC-B829-4CA546A4E8B9,A100D74A-C153-48FF-9261-A31B4949354B,C8FC59C7-62A1-445A-8068-E2CA57A8D5A2))


select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS = 83389


select * from examen where idExamen = c5f591f3-c858-42ca-8cc8-32b42972f13b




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
            
SELECT Apellidos = p.apellidoMaterno +   + p.apellidoPaterno, o.idorden,           
  sNombres = p.nombres,             
  cCodMuestr = IdOrdenExamenCOBAS  ,    
  iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,       
  cCodPrueba = oe.idExamen ,        
  cCodpacien = p.idPaciente    
FROM OrdenExamen oe (nolock)           
inner join           
 OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS          
inner join orden o(nolock) on o.idOrden = oe.idOrden          
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente          
WHERE cobas.Estado = @Estado  
--and cobas.IdOrdenExamenCOBAS in (000000010671,000000010670)  
END 

64896


            public const int POSITIVO = 2573;
            public const int NEGATIVO = 2574;
			
            public const int POSITIVO = 2582;
            public const int NEGATIVO = 2581;


select * from orden where nroOficio = 22832020LRSPOLSPDMYGSDIRISLC

select * from OrdenResultadoAnalito where idOrdenExamen in(
select idOrdenExamen from OrdenExamen where codigoExamen = 66231 )
and Resultado is not null
--and idUsuarioRegistro = 1299
order by convResultado


select * from MuestraCodificacion where idMuestraCod in(
select om.idMuestraCod from orden o 
inner join OrdenMuestra om on o.idOrden = om.idOrden
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%)


select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS in(
select codigoLineal from MuestraCodificacion where idMuestraCod in(
select om.idMuestraCod from orden o 
inner join OrdenMuestra om on o.idOrden = om.idOrden
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%))
--and IdOrdenExamenCOBAS = 000000063968
--and estado = 1
order by estado asc


select oe.*
from orden o 
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenResultadoAnalito ora on ora.idOrdenExamen = oe.idOrdenExamen
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%

select ora.*
from orden o 
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenResultadoAnalito ora on ora.idOrdenExamen = oe.idOrdenExamen


select * from ValidateInputIfRequiredByConfig
where nrooficio like %22832020LRSPOLSPDMYGSDIRISLC%



/*******************************************************************************            
Descripcion: Obtiene información de las ordenes y muestras con resutlado de un paciente.          
Creado por: Juan Muga            
Fecha Creacion: 01/10/2017            
Modificacion: Se agegaron comentarios           
exec pNLS_DatosPacienteByNroDocumento 43699165,190          
*******************************************************************************/            
ALTER PROCEDURE [dbo].[pNLS_DatosPacienteByNroDocumento]            
@nroDocumento varchar(50),    
@idUsuario int        
AS            
BEGIN         
INSERT INTO LogConsultaOnline VALUES(@idUsuario,GETDATE(),@nroDocumento)     
select distinct           
  idPaciente = p.idPaciente,          
  IdOrden = o.idOrden,          
  FechaSolicitud = o.fechaSolicitud,          
  FechaObtencion = om.fechaColeccion,          
  FechaValidado = convert(varchar(10),oe.fechaValidado,103),          
  Orden = o.codigoOrden,          
  NroOficio = o.nroOficio,          
  EstablecimientoOrigen = e.codigoUnico+ - +e.nombre,            
  EstablecimientoDestino = e2.codigoUnico+ - +e2.nombre,               
  ID_Muestra = mc.codificacion,          
  Enfermedad = enf.nombre ,          
  idExamen = oe.idOrdenExamen,--ex.idExamen,          
  Examen = ex.nombre,          
  Componente = (Select Nombre from Analito where idAnalito = ora.idAnalito),           
  Resultado = Case       
     When (Select Count(1)           
        from OrdenMuestraResultadoRechazo d           
        where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0 OR           
        oe.estatusE = 9 or oe.estatusE = 10 or estatusSol > 0       
                 Then  else ora.convResultado end,       
  --Resultado = convResultado,            
  oe.ingresado,           
  oe.validado,          
  oe.EstatusE,          
  omr.idLaboratorioDestino,          
  EstatusResultado = (Case            
   When (Select Count(1)           
          from OrdenMuestraResultadoRechazo d           
          where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and           
          oe.estatusE = 9  then Resultado Rechazado por Verificador          
        
         When (Select Count(1)           
          from OrdenMuestraResultadoRechazo d           
          where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and           
          oe.estatusE = 10  then Pendiente Verificación          
         When  (Select Count(1)           
             from OrdenMuestraResultadoRechazo d           
             where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and           
             oe.estatusE = 11 Then            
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
   --When oe.estatusSol = 1 Then Resultado en Edicion      
            Else Pendiente Resultado          
       End),                 
  CriterioRechazo = ((Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                
       inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                
        WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0            
        Then            
        (SELECT cr.Glosa +, AS data() FROM OrdenMuestraRecepcionRechazo omr2                
       inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                
        WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH())            
        else            
        (SELECT cr.Glosa +, AS data() FROM OrdenMuestraResultadoRechazo omr2                
       inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                
        WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH())            
        end)),  
  ex.iPruebaRapida          
from Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and oe.estado = 1              
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen and oe.estatusSol in (0,2)               
inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad                 
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo                 
left  join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)              
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                  
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                 
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                 
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                 
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
left join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                 
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden     and omr.estatus != 5       
inner join Establecimiento e2 (nolock) on e2.idEstablecimiento = omr.idLaboratorioDestino           
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                     
where LTRIM(RTRIM(p.nroDocumento)) = @nroDocumento AND codigoOrden NOT IN (00R16AAC674,00R16AAH129,00R16AAH127,00R16AAH130)  
and o.estado > 0 and oe.estado > 0
order by om.fechaColeccion desc   
         
select idPruebaRapidaKobo,tipoDocumento,nroDocumento,Nombres,apellidoPaterno,apellidoMaterno,direccion,fechaNacimiento,  
ejecutorPrueba,establecimientoEjecutor,fechaObtencion,FechaResultado,Resultado,INFECCIONES RESPIRATORIAS Enfermedad,  
PRUEBA RÁPIDA PARA LA DETECCIÓN CUALITATIVA DE ANTICUERPOS IgM e IgG DE COVID-19, MEDIANTE MÉTODO INMUNOCROMATOGRÁFICO Examen,  
COVID-19 AC IGM & IGG Componente, Resultado Verificado EstatusResultado   
from PruebaRapidaKobo where nroDocumento = @nroDocumento  
End


SELECT * FROM Solicitante WHERE ApePat like %prueba%
--Update Solicitante set nombres = -,ApePat = -,ApeMat = -, idEstablecimiento = null,numeroDNI = null where IdSolicitnte = 31



select * from ordenExamen where idOrden in (
select idOrden from orden where codigoOrden in (
00R16AAK494,00R16AAK495,00R16AAK496,00R16AAK497,00R16AAK498,00R16AAK499,00R16AAK500,00R16AAK501,00R16AAK502,00R16AAK503,00R16AAK504,00R16AAK505,00R16AAK506,00R16AAK507,00R16AAK508,
00R16AAK509,00R16AAK510,00R16AAK511,00R16AAK512,00R16AAK513,00R16AAK514,00R16AAK515,00R16AAK516,00R16AAK517,00R16AAK518,00R16AAK519,00R16AAK520,00R16AAK521,00R16AAK522,00R16AAK523,
00R16AAK524,00R16AAK525,00R16AAK526,00R16AAK527,00R16AAK528,00R16AAK529,00R16AAK530,00R16AAK531,00R16AAK532,00R16AAK533,00R16AAK534,00R16AAK535,00R16AAK536,00R16AAK537,00R16AAK538,
00R16AAK539,00R16AAK540,00R16AAK541,00R16AAK542,00R16AAK543))

Update Orden set estado = -1 where codigoOrden  in (
00R16AAK494,00R16AAK495,00R16AAK496,00R16AAK497,00R16AAK498,00R16AAK499,00R16AAK500,00R16AAK501,00R16AAK502,00R16AAK503,00R16AAK504,00R16AAK505,00R16AAK506,00R16AAK507,00R16AAK508,
00R16AAK509,00R16AAK510,00R16AAK511,00R16AAK512,00R16AAK513,00R16AAK514,00R16AAK515,00R16AAK516,00R16AAK517,00R16AAK518,00R16AAK519,00R16AAK520,00R16AAK521,00R16AAK522,00R16AAK523,
00R16AAK524,00R16AAK525,00R16AAK526,00R16AAK527,00R16AAK528,00R16AAK529,00R16AAK530,00R16AAK531,00R16AAK532,00R16AAK533,00R16AAK534,00R16AAK535,00R16AAK536,00R16AAK537,00R16AAK538,
00R16AAK539,00R16AAK540,00R16AAK541,00R16AAK542,00R16AAK543)

))
00R16AAWMS
--Update orden set estado = -1 where codigoOrden in (00R16AAK494,00R16AAK496,00R16AAK534,00R16AAK512,00R16AAK508,00R16AAK516,00R16AAK527,00R16AAK533,00R16AAK538,00R16AAK495)
--Update orden set estado = -1 where codigoOrden in (00R16AAP033,00R16AAP044,00R16AAP051,00R16AAP061)
--Update orden set estado = -1 where codigoOrden in (
--00R16AAO427,
--00R16AAO467,
--00R16AAO505)

select oe.idExamen, o.idOrden, p.nombres, p.apellidoPaterno,p.apellidoMaterno, p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,oe.estatusE,o.estado, o.estatus, oe.codigoExamen, o.observacion,
oe.idOrdenExamen,o.fechaRegistro, o.idUsuarioRegistro
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where MC.codigoLineal in (83154)

select oe.idExamen, o.idOrden, p.nombres, p.apellidoPaterno,p.apellidoMaterno, p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,oe.estatusE,o.estado, o.estatus, oe.codigoExamen, o.observacion,
oe.idOrdenExamen,o.fechaRegistro, o.idUsuarioRegistro
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where o.codigoOrden in  (
00R16AAK494,00R16AAK495,00R16AAK496,00R16AAK497,00R16AAK498,00R16AAK499,00R16AAK500,00R16AAK501,00R16AAK502,00R16AAK503,00R16AAK504,00R16AAK505,00R16AAK506,00R16AAK507,00R16AAK508,
00R16AAK509,00R16AAK510,00R16AAK511,00R16AAK512,00R16AAK513,00R16AAK514,00R16AAK515,00R16AAK516,00R16AAK517,00R16AAK518,00R16AAK519,00R16AAK520,00R16AAK521,00R16AAK522,00R16AAK523,
00R16AAK524,00R16AAK525,00R16AAK526,00R16AAK527,00R16AAK528,00R16AAK529,00R16AAK530,00R16AAK531,00R16AAK532,00R16AAK533,00R16AAK534,00R16AAK535,00R16AAK536,00R16AAK537,00R16AAK538,
00R16AAK539,00R16AAK540,00R16AAK541,00R16AAK542,00R16AAK543)
and estatusE= 11

--Update Orden set estado =-1 where codigoOrden in (00R16AAK533)
--Update Orden set estado = 1 where codigoOrden in (00R16AAK527,00R16AAK496,00R16AAK533,00R16AAK508,00R16AAK512,00R16AAK495,00R16AAK534,00R16AAK538,00R16AAK516,00R16AAK494)
--Update Orden set estado = 1 where codigoOrden in (
--00R16AAK494,00R16AAK495,00R16AAK496,00R16AAK497,00R16AAK498,00R16AAK499,00R16AAK500,00R16AAK501,00R16AAK502,00R16AAK503,00R16AAK504,00R16AAK505,00R16AAK506,00R16AAK507,00R16AAK508,
--00R16AAK509,00R16AAK510,00R16AAK511,00R16AAK512,00R16AAK513,00R16AAK514,00R16AAK515,00R16AAK516,00R16AAK517,00R16AAK518,00R16AAK519,00R16AAK520,00R16AAK521,00R16AAK522,00R16AAK523,
--00R16AAK524,00R16AAK525,00R16AAK526,00R16AAK527,00R16AAK528,00R16AAK529,00R16AAK530,00R16AAK531,00R16AAK532,00R16AAK533,00R16AAK534,00R16AAK535,00R16AAK536,00R16AAK537,00R16AAK538,
--00R16AAK539,00R16AAK540,00R16AAK541,00R16AAK542,00R16AAK543)



select codigoLineal,count(codigoLineal) 
from MuestraCodificacion 
group by codigoLineal
having COUNT(codigoLineal) >1

select oe.idExamen, o.idOrden, p.nombres, p.apellidoPaterno,p.apellidoMaterno, p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,oe.estatusE,o.estado, o.estatus, oe.codigoExamen, o.observacion,
oe.idOrdenExamen,o.fechaRegistro, o.idUsuarioRegistro,oe.idOrdenExamen
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where mc.codigoLineal in (61874,81556,82875,23822,82025,28069,57958,28071,81669,81056,61873,23821,57957,23825,23823,75644,81557)
and o.estado >= 0
order by oe.codigoExamen

select Max(codigoLineal) + 1 from MuestraCodificacion 

--Update OrdenExamen set codigoExamen = 000000083797 where idordenexamen = 0321B791-2039-4C6A-8F57-F8115BAFCD33
--Update OrdenExamen set codigoExamen = 000000083798 where idordenexamen = E520653C-41CD-4C22-AF33-339582E74964
--Update OrdenExamen set codigoExamen = 000000083799 where idordenexamen = 6685B690-3FD7-4902-BE1C-758D7156623A
--Update OrdenExamen set codigoExamen = 000000083800 where idordenexamen = 90DB2AE3-EA30-4247-9E3B-089CBBF83DEF
--Update OrdenExamen set codigoExamen = 000000083801 where idordenexamen = 2D9E5A8A-8D98-4D3C-B324-9CDAD11C4B31
--Update OrdenExamen set codigoExamen = 000000083802 where idordenexamen = 878951ED-B6B2-46DB-886D-8A1998CD9A11
--Update OrdenExamen set codigoExamen = 000000083803 where idordenexamen = 7D01B13F-5195-4038-A8D3-90A3A251D8FD


--Update MuestraCodificacion set codigoLineal = 000000083797 where codificacion = 09886AAGHX
--Update MuestraCodificacion set codigoLineal = 000000083798 where codificacion = 09886AAGHW
--Update MuestraCodificacion set codigoLineal = 000000083799 where codificacion = 07633AAEKH
--Update MuestraCodificacion set codigoLineal = 000000083800 where codificacion = 09989AABAP
--Update MuestraCodificacion set codigoLineal = 000000083801 where codificacion = 09989AABAQ
--Update MuestraCodificacion set codigoLineal = 000000083802 where codificacion = 09090AAABT
--Update MuestraCodificacion set codigoLineal = 000000083803 where codificacion = 06218AAAYY

select * from menu where url like %PacienteCoronavirus%
--Orden Temporal
--
select * from Paciente where nroDocumento = 07976549
select * from Paciente where apellidoPaterno like %valerio% and apellidoMaterno like %abad%
select * from Paciente where apellidoMaterno like %abad%
select * from orden where idPaciente in(34566700-0A48-4989-A293-5291E2F02C8E,BE34B972-766B-4587-85BF-A6C807F0C794)
--delete Paciente  where idPaciente =11B12005-2785-4A02-948E-6E7C820EEBAF
--Update Paciente set apellidoMaterno = MORALES where nroDocumento = 04009614
--Update Orden set idPaciente = BE34B972-766B-4587-85BF-A6C807F0C794 where idorden in (FE3B50E4-4D9E-4F3B-9307-F6F8EBA0DD1B,39AD451C-515E-4BA1-BC00-7D948B110A65)
--Delete Paciente where idPaciente = 34566700-0A48-4989-A293-5291E2F02C8E
SELECT * FROM TEMPoRDEN where idUsuarioRegistro = 2461
SELECT * FROM TempOrdenDatoClinico where idUsuarioRegistro = 2461
SELECT * FROM TempOrdenMuestra where idUsuarioRegistro = 2461


SELECT distinct idUsuarioRegistro FROM TEMPoRDEN
select * from usuario where login = eperalta
select * from usuario where idUsuario in (310,2363,2364,2459)

---


select * from orden where idUsuarioRegistro = 709 and
convert(datetime,fechaRegistro,103)  >= 19-05-2020
order by fechaRegistro desc
select CODIGO_ORDEN,CODIGO_MUESTRA,CODIGO_LINEAL,Nro_Documento,APEPAT,APEMAT,NOMBRE

select CODIGO_ORDEN = o.codigoOrden,CODIGO_MUESTRA = mc.codificacion, CODIGO_LINEAL = codigoLineal, Nro_Documento=p.nroDocumento ,NOMBRE = p.nombres, APEPAT = p.apellidoPaterno,APEMAT=p.apellidoMaterno
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where observacion = 9E452151-F9D9-4120-827A-A239617F821A
o.idUsuarioRegistro = 709 and
convert(datetime,o.fechaRegistro,103)  >= 19-05-2020
and o.nroOficio = VIGILANCIA
order by o.fechaRegistro desc



p.nroDocumento in(42254009,46035701,08393608,70425223,16012313,08941213,41482620,08943978,48920263,
09418249,10307705,46244313,26629186,42840791,42558471,43071972,47485385,09162403,03860286)
and o.observacion is not null
order by o.codigoOrden

---Inactivar Orden
Update Orden set estado = -1 where codigoOrden in (
08720AAH167,09251AAD261,08720AAH170,08720AAH172,08720AAH174,08720AAH176,08720AAH178,08720AAH180,08720AAH181,08720AAH183,08720AAH185,08720AAH187,08720AAH189,08720AAH191,
08720AAH193,08720AAH195,08720AAH197,08720AAH199,08720AAH201,08720AAH203,08720AAH205,08720AAH207,08720AAH209,08720AAH211,08720AAH213,08720AAH215,08720AAH217,08720AAH219,
08720AAH221,08720AAH223,08720AAH225,08720AAH227,08720AAH229,08720AAH231,08720AAH233,08720AAH235,08720AAH107,08720AAH108,08720AAH109,08720AAH110,08720AAH111,08720AAH112,
08720AAH113,08720AAH114,08720AAH115,08720AAH116,08720AAH117,08720AAH118,08720AAH119,08720AAH120,08720AAH121,08720AAH122,08720AAH123,08720AAH124,08720AAH126,08720AAH127,
08720AAH129,08720AAH131,08720AAH133,08720AAH135,08720AAH137,08720AAH139,08720AAH141,08720AAH143,08720AAH145,08720AAH147,08720AAH149,08720AAH151,08720AAH153,08720AAH155,
08720AAH157)

--

select * from orden where idorden = fa71d3f2-91f2-455f-9bb8-09e398feb94c


GenerarCodigoOrdenPorEstablecimiento
select * from orden where codigoOrden = 00016AAA384
exec pNLS_CorreccionCodigoOrden B5A4DE30-F457-40F2-A387-B03B10762364,995
ALTER Procedure pNLS_CorreccionCodigoOrden  
@idOrden uniqueidentifier,  
@idEstablecimiento int     
as  
Begin  
SET NOCOUNT ON     
 declare @idordenguid uniqueidentifier  
 declare @codigoorden varchar(20)  
 declare @newCodigoOrden varchar(20)  
 declare @cOrden int    
 DECLARE @orderCode varchar(10)     
  
 set @idordenguid = CONVERT(uniqueidentifier, @idOrden)  
 set @codigoorden = (select codigoorden from Orden(nolock) where idOrden = @idOrden)  
 ----  

 --set @codigoOrden = ETROPAAA008  
 --set @idEstablecimiento = 23666  

 --select @cOrden = count(codigoOrden) from orden(nolock) 
 --where codigoOrden = @codigoOrden and idOrden <> @idOrden 
 --group by codigoOrden 
 --having count(codigoOrden) >  0  
  
 if(@cOrden > 0)  
 begin  
 SELECT top 1 @orderCode = (  
         select TOP 1 SUBSTRING(codigoOrden,6,6)  
         FROM Orden (nolock)   
         WHERE idEstablecimiento = 995    
           and fechaRegistro = (SELECT MAX(fechaRegistro) FROM Orden (nolock) WHERE idEstablecimiento = 995 )  
         order by codigoOrden desc   
        )  
 end  
      
  SELECT top 1 @orderCode = (  
         select TOP 1 SUBSTRING(codigoOrden,6,6)  
         FROM Orden (nolock)   
         WHERE idEstablecimiento = 1991    
           --and fechaRegistro = (SELECT MAX(fechaRegistro) FROM Orden (nolock) WHERE idEstablecimiento = @idEstablecimiento )  
         order by codigoOrden desc   
        )  
 PRINt @orderCode
 set @orderCode = dbo.[fNLS_GeneraCodigoOrden](@orderCode);  
 --set @orderCode = @orderCode  
  PRINt @orderCode
 SELECT top 1  @newCodigoOrden = SUBSTRING(codigoUnico,4,5)+@orderCode           
 FROM Establecimiento (nolock) 
 WHERE idEstablecimiento = @idEstablecimiento  
  
 --if(@newCodigoOrden is not null and @newCodigoOrden != )  
 --begin  
 -- update orden set codigoOrden = @newCodigoOrden where idOrden = @idOrden  
 --end  
  
 select @newCodigoOrden  
End



UPDATE Orden 
SET   idEstablecimiento = @idEstablecimiento,
	  codigoOrden = @codigoOrden,
      idUsuarioEdicion = @idUsuarioEdicion, 
      fechaEdicion = GETDATE()                            
 WHERE idOrden = @idOrden;      




 CREATE procedure GenerarCodigoOrdenPorEstablecimiento  
@idEstablecimiento int,  
@nuevocodigoorden varchar(20) OUTPUT  
as  
begin  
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
  
 --select @nuevocodigoorden  
end


pNLU_OrdenMaterial
pNLU_OrdenMuestraRechazo
/*******************************************************************************            
Descripcion: Registra los resultados rechazados por mal ingreso de Fecha en Rom        
Creado por: Juan Muga            
Fecha Creacion: 29/01/2020     
*******************************************************************************/          
CREATE Procedure pNLU_OrdenMaterial      
@idUsuario int,        
@idOrdenMaterial uniqueidentifier,      
@idLaboratorio int  
As        
Begin      
  Insert into HisOrdenMaterial     
  Select  idOrdenMaterial,idorden,idordenmuestra,idOrdenExamen,idMaterial,idLaboratorio,tipo,fechaenvio,horaEnvio,cantidad,volumenMuestraColectada,noPrecisaVolumen,estatus,estado,fechaRegistro,  
    getdate(),    --fecha registro del cambio - 16/01/2020      
    @idUsuario   --usuario de registro del cambio - 16/01/2020          
  From OrdenMaterial    
  Where idOrdenMaterial = @idOrdenMaterial;       
    --Fin Historial     
  Update OrdenMaterial set     
    idLaboratorio    = @idLaboratorio ,   
    idUsuarioEdicion = @idUsuario,    
    fechaEdicion     = getdate()    
  Where idOrdenMaterial   = @idOrdenMaterial    
  --    select * from HisOrdenMuestraRecepcion  
  Insert into HisOrdenMuestraRecepcion  
  select    idOrdenMuestraRecepcion  
           ,idOrden  
           ,idOrdenMaterial  
           ,conformeR  
           ,fechaRecepcion  
           ,horaRecepcion  
           ,idLaboratorioOrigen  
           ,idLaboratorioDestino  
           ,fechaEnvio  
           ,horaEnvio  
           ,fechaRecepcionP  
           ,horaRecepcionP  
           ,idUsuarioRecepcionP  
           ,conformeP  
           ,fechaValidarMuestra  
           ,idUsuarioValidarMuestra  
           ,estatusR  
           ,estatusP  
           ,estatus  
           ,estado  
           ,fechaRegistro  
           ,idUsuarioRegistro             
           ,getdate(),@idUsuario  
           ,idOrdenMuestraRecepcionAnterior  
           ,secuenObtencion  
           ,fechaLlegada  
           ,horaLlegada  
           ,usuarioLlegada  
           ,usuarioRom  
  from OrdenMuestraRecepcion  
  where idOrdenMaterial = @idOrdenMaterial  
  --  
  Update OrdenMuestraRecepcion  
  set idLaboratorioOrigen = @idLaboratorio,  
   idLaboratorioDestino = @idLaboratorio,  
   idUsuarioEdicion = @idUsuario,    
      fechaEdicion     = getdate()   
  where idOrdenMaterial = @idOrdenMaterial  
 --End      
End  


/*******************************************************************************          
Descripcion: Registra los resultados rechazados por mal ingreso de Fecha en Rom      
Creado por: Juan Muga          
Fecha Creacion: 29/01/2020   
*******************************************************************************/        
CREATE Procedure pNLU_OrdenMuestra
@idOrdenMuestra uniqueidentifier,    
@fechaColeccion varchar(10),    
@idtipoMuestra int,
@idMuestraCod uniqueidentifier
As      
Begin    
 Update OrdenMuestra set   
    fechaColeccion  = @fechaColeccion,  
	idtipoMuestra	= @idtipoMuestra,
	idMuestraCod	= @idMuestraCod
 Where idOrdenMuestra = @idOrdenMuestra  
  --    
End  
pNLI_OrdenMuestraODK


  
  
/*******************************************************************************    
Descripcion: Registra informacion de la Orden y obtiene el Codigo de la muestra y de la orden .    
Creado por: Terceros    
Fecha Creacion: 14/04/2020  
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLI_OrdenMuestraODK]    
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
  
 set @newIdMuestraCod = (select top 1 idMuestraCod from OrdenMuestra (nolock) where idOrden = @idOrden)  
 INSERT INTO OrdenMuestra    
 ([idOrdenMuestra],[idOrden],[idTipoMuestra],[idProyecto],[idMuestraCod],[fechaColeccion],[horaColeccion],[numero],[seriado],[idUsuarioRegistro],[estatus])    
 VALUES    
 (@newIdOrdenMuestra,@idOrden,@idTipoMuestra,@idProyecto,@newIdMuestraCod,@fechaColeccion,@horaColeccion,@numero,@seriado,@idUsuarioRegistro,@estatus)    
  
END  
  


  pNLI_MuestraCodificacionKobo


Text
/*******************************************************************************          
Descripcion: Registra el nuevo codigo de muesta para un establecimiento.          
Creado por: Terceros          
Fecha Creacion: 01/01/2017          
Modificacion: Se agegaron comentarios          
*******************************************************************************/          
ALTER PROCEDURE [dbo].[pNLI_MuestraCodificacionKobo]          
@idEstablecimiento  int,          
@codificacion varchar(50),          
@idUsuarioRegistro int,        
@icodigoLineal int   ,    
@newcodigoQR     varchar(10) OUTPUT,    
@newcodigoLineal varchar(12) OUTPUT,  
@idMuestraCod uniqueidentifier OUTPUT  
    
AS          
BEGIN          
--        
declare @codigoLineal varchar(12)  , @idMuestracodin uniqueidentifier     
if @icodigoLineal = 1        
Begin        
Select @codigoLineal = RIGHT(000000000000 + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)        
from MuestraCodificacion        
End        
else        
set @codigoLineal = null        
set @idMuestracodin = NEWID()  
--        
 IF NOT EXISTS(SELECT 1 FROM MuestraCodificacion where codificacion = @codificacion)          
 BEGIN          
  INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro, codigoLineal)          
  VALUES(@idMuestracodin,@idEstablecimiento, @codificacion, 0, GETDATE(), @idUsuarioRegistro,@codigoLineal);          
 END          
  select @newcodigoQR = @codificacion,@newcodigoLineal = @codigoLineal  ,@idMuestraCod = @idMuestracodin  
          
--Borrar duplicados          
 Delete  from MuestraCodificacion where idMuestraCod in(          
 select top 1 m.idMuestraCod          
 from          
 (select  codificacion = codificacion          
   ,estado = estado          
   ,Total = count(*)           
 from MUESTRACODIFICACION          
 group by codificacion,estado          
 having count(*) >1) x          
 inner join MUESTRACODIFICACION m on x.codificacion = m.codificacion          
 where m.estado = 0 and m.codificacion = @codificacion)          
      
      
 --DUPLICADO CODIGOlINEAL      
 Delete  from MuestraCodificacion where idMuestraCod in(          
 select top 1 m.codigoLineal from          
 (select  codigoLineal = codigoLineal      
   ,Total = count(*)     , fechaRegistro      
 from MUESTRACODIFICACION       
 where codigoLineal is not null and fecharegistro > 17/04/2020      
 group by codigoLineal ,fechaRegistro        
 having count(*) > 1) x          
 inner join MUESTRACODIFICACION m on x.codigoLineal = m.codigoLineal          
 where m.estado = 0 and m.codigoLineal = @codigoLineal)       
      
      
END 

--Para Pase
/*******************************************************************************        
Descripcion: Registra el nuevo codigo de muesta para un establecimiento.        
Creado por: Terceros        
Fecha Creacion: 01/01/2017        
Modificacion: Se agegaron comentarios        
*******************************************************************************/        
ALTER PROCEDURE [dbo].[pNLI_MuestraCodificacionKobo]        
@idEstablecimiento  int,        
@codificacion varchar(50),        
@idUsuarioRegistro int,      
@icodigoLineal int   ,  
@newcodigoQR     varchar(10) OUTPUT,  
@newcodigoLineal varchar(12) OUTPUT,
@idMuestraCod	uniqueidentifier OUTPUT
  
AS        
BEGIN        
--      
declare @codigoLineal varchar(12)  , @idMuestracodin uniqueidentifier   
if @icodigoLineal = 1      
Begin      
Select @codigoLineal = RIGHT(000000000000 + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)      
from MuestraCodificacion      
End      
else      
set @codigoLineal = null      
set @idMuestracodin = NEWID()
--      
 IF NOT EXISTS(SELECT 1 FROM MuestraCodificacion where codificacion = @codificacion)        
 BEGIN        
  INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro, codigoLineal)        
  VALUES(@idMuestracodin,@idEstablecimiento, @codificacion, 0, GETDATE(), @idUsuarioRegistro,@codigoLineal);        
 END        
  select @newcodigoQR = @codificacion,@newcodigoLineal = @codigoLineal  ,@idMuestraCod = @idMuestracodin
        
--Borrar duplicados        
 Delete  from MuestraCodificacion where idMuestraCod in(        
 select top 1 m.idMuestraCod        
 from        
 (select  codificacion = codificacion        
   ,estado = estado        
   ,Total = count(*)         
 from MUESTRACODIFICACION        
 group by codificacion,estado        
 having count(*) >1) x        
 inner join MUESTRACODIFICACION m on x.codificacion = m.codificacion        
 where m.estado = 0 and m.codificacion = @codificacion)        
    
    
 --DUPLICADO CODIGOlINEAL    
 Delete  from MuestraCodificacion where idMuestraCod in(        
 select top 1 m.codigoLineal from        
 (select  codigoLineal = codigoLineal    
   ,Total = count(*)     , fechaRegistro    
 from MUESTRACODIFICACION     
 where codigoLineal is not null and fecharegistro > 17/04/2020    
 group by codigoLineal ,fechaRegistro      
 having count(*) > 1) x        
 inner join MUESTRACODIFICACION m on x.codigoLineal = m.codigoLineal        
 where m.estado = 0 and m.codigoLineal = @codigoLineal)     
    
    
END  



Alter Procedure pNLU_OrdenCovid
@codigoOrden varchar(20),
@idOrden uniqueidentifier,    
@fechaColeccion varchar(10),    
@idtipoMuestra int,
@idMuestraCod uniqueidentifier,
@idEstablecimiento int,
@nroCelular varchar(10),
@idPaciente uniqueidentifier,
@editaEESS char(1)
AS        
BEGIN 
--
Declare @idtipoMaterial int
Declare @codigoExamen varchar(12)
--
set @idtipoMaterial = (select Top 1 idMaterial from Material where idTipoMuestra = @idtipoMuestra)
set @codigoExamen = (Select Top 1 codigoLineal from MuestraCodificacion where idMuestraCod = @idMuestraCod)
--
If	@editaEESS = S
Begin
	Update Orden set 
	codigoOrden = isnull(@codigoOrden,codigoOrden),
	idEstablecimiento = isnull(@idEstablecimiento,idEstablecimiento)
	Where idOrden = @idOrden
	--
	Update OrdenMuestra set   
	idMuestraCod	= isnull(@idMuestraCod,idMuestraCod)
	Where idOrden = @idOrden
End
--
Update Paciente set celular1 = @nroCelular where idPaciente = @idPaciente
--
Update OrdenExamen set idTipoMuestra = @idtipoMuestra, codigoExamen = @codigoExamen Where idOrden = @idOrden
--
Update OrdenMuestra set   
fechaColeccion  = @fechaColeccion,  
idtipoMuestra	= @idtipoMuestra
Where idOrden = @idOrden
--    
Update OrdenMaterial set idMaterial = @idtipoMaterial where idOrden = @idOrden
--

End


pNLS_DatoByCategoria

/*******************************************************************************      
Descripcion: Registra informacion de la Orden y obtiene el Codigo de la muestra y de la orden .      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
*******************************************************************************/      
CREATE PROCEDURE [dbo].[pNLI_OrdenMuestra_Kobo]      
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
@codificacionGenerada varchar(50) OUTPUT     ,  
@codificacionLinealGenerada varchar(50) OUTPUT   
AS      
BEGIN      
SET NOCOUNT ON      
SET @newIdOrdenMuestra = NEWID()      
SET @newIdMuestraCod = NULL      
DECLARE @muestraCode uniqueidentifier      
 --    
 IF (@estatus = 1 OR @estatus = 2 OR @estatus = 3)       
 BEGIN       
  IF(@codificacion IS NOT NULL OR @codificacion <> )       
  BEGIN        
   SELECT TOP 1 @muestraCode = idMuestraCod, @codificacionGenerada = codificacion ,@codificacionLinealGenerada= codigoLineal       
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
      
 --IF EXISTS(SELECT 1 FROM OrdenMuestra (nolock) WHERE IdOrdenMuestra = @idOrdenMuestra)      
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
Descripcion: Obtiene informacion de los datos clinicos por categoria        
Creado por: Terceros        
Fecha Creacion: 01/01/2017        
Modificacion: Se agegaron comentarios  
exec pNLS_DatoByCategoria 79, 59323416-4a8a-4e14-81cf-4bab4ef9bd41  
exec pNLS_DatoByCategoria 79, ca69c03d-f878-480d-b50f-0e26d018fa06  
exec pNLS_DatoByCategoria 79, mostrartodos  
exec pNLS_DatoByCategoria 79,   
exec pNLS_DatoByCategoria 79, null  
exec pNLS_DatoByCategoria 157,   
*******************************************************************************/        
ALTER PROCEDURE [dbo].[pNLS_DatoByCategoria]        
@idCategoriaDato int,  
@idExamen varchar(40)  
AS        
BEGIN        
        
 SET NOCOUNT ON        
        
 declare @tbl table (  
       iddato int, prefijo varchar(100), sufijo varchar(100), idTipo int,  
       idDatoDependiente int, visible int, obligatorio int, idListaDato int, idGenero int,   
       idProyecto int, Proyecto varchar(1000), IdsExamen varchar(max)  
      )  
  
 insert into @tbl   
 SELECT         
  d.idDato,         
  d.prefijo,         
  d.sufijo,         
  d.idTipo,         
  d.idDatoDependiente,         
  d.visible,         
  d.obligatorio,         
  d.idListaDato,        
  d.idGenero ,      
  d.idProyecto,      
  pry.descripcion as Proyecto,  
  d.idsExamen  
 FROM dbo.Dato d (NOLOCK)        
 INNER JOIN dbo.DatoCategoriaDato dcd (NOLOCK) ON dcd.idDato = d.idDato AND dcd.estado = 1        
 LEFT JOIN dbo.Proyecto pry (NOLOCK) ON pry.idProyecto = d.idProyecto AND pry.estado = 1        
 WHERE         
  dcd.idCategoriaDato = @idCategoriaDato AND        
  d.estado = 1  
  and  
 (  
  @idExamen =   
  or  
  @idExamen is null  
  or  
  @idExamen = mostrartodos  
  or  
  d.idsExamen like %+ @idExamen+%  
 )  
 ORDER BY dcd.orden      
   
 --revisar si la tabla no tiene registros  
 IF(NOT EXISTS(SELECT 1 FROM @tbl))  
 begin  
  SELECT         
   d.idDato,         
   d.prefijo,         
   d.sufijo,         
   d.idTipo,         
   d.idDatoDependiente,         
   d.visible,         
   d.obligatorio,         
   d.idListaDato,        
   d.idGenero ,      
   d.idProyecto,      
   pry.descripcion as Proyecto,  
   d.idsExamen  
  FROM dbo.Dato d (NOLOCK)        
  INNER JOIN dbo.DatoCategoriaDato dcd (NOLOCK) ON dcd.idDato = d.idDato AND dcd.estado = 1        
  LEFT JOIN dbo.Proyecto pry (NOLOCK) ON pry.idProyecto = d.idProyecto AND pry.estado = 1        
  WHERE         
    dcd.idCategoriaDato = @idCategoriaDato AND        
    d.estado = 1  
	and d.idsExamen  is null
  ORDER BY dcd.orden   
 end  
 else  
 begin  
  select * from @tbl  
 end  
END  


Alter table Orden add idOrdenPadreImportado uniqueidentifier

 codigoOrden,
        codigoMuestra,
        codigoLineal,
        dni,
        apepat,
        apemat,
        nombre



Alter Procedure pNLS_GetOrdenExcel  
@dato varchar(100)  
as  
Begin    
select codigoOrden = o.codigoOrden,codigoMuestra = mc.codificacion, codigoLineal = codigoLineal,   
dni=p.nroDocumento ,nombre = p.nombres, apepat = p.apellidoPaterno,apemat=p.apellidoMaterno  
from   
Orden (nolock) o   
inner join OrdenExamen (nolock) oe on o.idOrden = oe.idOrden  
inner join OrdenMuestra (nolock) om on o.idOrden = om.idOrden  
inner join paciente p (nolock) on o.idPaciente = p.idPaciente  
inner join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod  
where   
LTRIM(RTRIM(observacion)) = @dato
and o.estado >= 1
order by o.codigoOrden
End
ALTER PROCEDURE [dbo].[pNLD_TempOrdenbyNroDocumento]          
@NroDocumento varchar(30),        
@idUsuario int            
AS            
BEGIN            
--        
Declare @idOrden uniqueidentifier  
--  
select @idOrden = idOrden from orden where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = @NroDocumento) 
and idusuarioRegistro = @idUsuario
and fechaRegistro = (select Max(fechaRegistro) from orden Where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = @NroDocumento) 
and idusuarioRegistro = @idUsuario)
;  
--  
Update Orden set estado = -1 where idOrden = @idOrden;  
--        
End 
--Update Orden set estado = -1 where codigoOrden in (00R16AAL584,23374AAA003,00R16AAL583)
select * from paciente where nroDocumento = 22998000
select * from orden where codigoOrden = 16094AAB279
--Update orden set idPaciente = 5738A4E6-B2B5-4F0B-BC31-8103C6FE5202 where idOrden = 9BD9006A-0649-443C-A865-81A7EB8A08A3
select * from usuario where idusuario in (2495,
422,
2534,
2369,
2543,
2365)

pNLU_OrdenCovid

select CODIGO_ORDEN = o.codigoOrden,CODIGO_MUESTRA = mc.codificacion, CODIGO_LINEAL = codigoLineal, 
	   Nro_Documento=p.nroDocumento ,NOMBRE = p.nombres, APEPAT = p.apellidoPaterno,APEMAT=p.apellidoMaterno
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where  o.nroOficio = SIN OFICIO INMP 2020
order by o.fechaRegistro desc

--Update Orden set estado = -1 where codigoOrden in (00R16AAL056,00R16AAL057)
select * from usuario where idusuario in (2600,2459,2363,310)
select * from tempOrdendatoclinico
select * from tempOrden

select * from orden where idUsuarioRegistro = 2396 order by fecharegistro desc
--Update Orden set estatus= 2 where idOrden= B9185F9B-9EA1-41AA-8135-7F991FEF3A0F
--Update OrdenExamen set estatus = 2 where idOrden = B9185F9B-9EA1-41AA-8135-7F991FEF3A0F
--Update OrdenMuestra set estatus = 2 where idOrden = B9185F9B-9EA1-41AA-8135-7F991FEF3A0F
--Update OrdenMAterial set estatus = 2 where idOrden = B9185F9B-9EA1-41AA-8135-7F991FEF3A0F
--update ordenmuestrarecepcion    set idlaboratorioOrigen= 995 ,estatusR  = 3,estatusP = 4, estatus = 3 where idordenmuestrarecepcion = 68CE3D21-22FD-4236-91DD-D4BCAF6FCB7C

--insert into OrdenResultadoAnalito(
--idOrdenResultadoAnalito,
--idOrdenExamen,
--idAnalito,
--idSecuen,orden,
--estado,
--fechaRegistro,
--idUsuarioRegistro)
--values(
--newid(),8A2999C9-7123-492C-8F8E-4C9D8F5581A2,
--658DD06A-9D49-4539-A43B-5B72354041EA,1,1,1,getdate(),1959
--)

select * from AnalitoOpcionResultado where idAnalito = e8cadd3e-2d8b-4f52-a883-c0c3196df2a4



CREATE Procedure pNLU_OrdenCovid  
@codigoOrden varchar(20),  
@idOrden uniqueidentifier,      
@fechaColeccion varchar(10),      
@idtipoMuestra int,  
@idMuestraCod uniqueidentifier,  
@idEstablecimiento int,  
@nroCelular varchar(10),  
@idPaciente uniqueidentifier,  
@editaEESS char(1)  
AS          
BEGIN   
--  
Declare @idtipoMaterial int  
Declare @codigoExamen varchar(12)  
--  
set @idtipoMaterial = (select Top 1 idMaterial from Material where idTipoMuestra = @idtipoMuestra)  
set @codigoExamen = (Select Top 1 codigoLineal from MuestraCodificacion where idMuestraCod = @idMuestraCod)  
--  
If @editaEESS = S  
Begin  
 Update Orden set   
 codigoOrden = isnull(@codigoOrden,codigoOrden),  
 idEstablecimiento = isnull(@idEstablecimiento,idEstablecimiento)  
 Where idOrden = @idOrden  
 --  
 Update OrdenMuestra set     
 idMuestraCod = isnull(@idMuestraCod,idMuestraCod)  
 Where idOrden = @idOrden  
End  
--  
Update Paciente set celular1 = @nroCelular where idPaciente = @idPaciente  
--  
Update OrdenExamen set idTipoMuestra = @idtipoMuestra, codigoExamen = @codigoExamen Where idOrden = @idOrden  
--  
Update OrdenMuestra set     
fechaColeccion  = @fechaColeccion,    
idtipoMuestra = @idtipoMuestra  
Where idOrden = @idOrden  
--      
Update OrdenMaterial set idMaterial = @idtipoMaterial where idOrden = @idOrden  
--  
  
End


-----
select * from orden where nroOficio = SIN OFICIO INMP 2020
select * from orden where observacion = 2668D8F1-B054-4B8E-9EE5-9BC17F8538D1
--
09989AAA791
09989AAA792
09989AAA793
09989AAA794
09989AAA795
09989AAA796
09989AAA797
09989AAA798
09989AAA799
09989AAA800
09989AAA801
09989AAA802


select * from orden where codigoOrden in(06208AAA738,06208AAA739)

--Update Orden set estado = 1 where codigoOrden  in(01508AAA026)
--
select * from ordenmuestra where fechacoleccion is null --25
order by fecharegistro

--Update OrdenMuestra set fechaColeccion = 20/05/2020 where idordenmuestra in
--(D7CCF278-6987-4AE4-8D89-73607EF0070C,
--8998BE92-8109-4D40-B84A-E868AD07C7A9,
--4C632D5D-B170-4BE4-A7D9-253E32FD80C8,
--BEF0E3EE-53E3-4EA7-84E8-4F299A862D90)



pNLD_TempOrdenbyNroDocumento

select * from usuario where idusuario = 2553

select idOrden from orden where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = 22422807)   
and idusuarioRegistro = 2553  
and fechaRegistro = (select Max(fechaRegistro) from orden Where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = 22422807)   
and idusuarioRegistro = 2553)  

pNLD_TempOrdenbyNroDocumento

ALTER PROCEDURE [dbo].[pNLD_TempOrdenbyNroDocumento]        
@NroDocumento varchar(30),      
@idUsuario int          
AS          
BEGIN          
--      
Declare @idOrden uniqueidentifier
--
select idOrden from orden where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = 22422807) and idusuarioRegistro = 2553;
--
--Update Orden set estado = -1 where idOrden = @idOrden;
--      
End  
--Update Orden set estado = -1 where codigoOrden = 09886AAG042;
--Update Orden set estado = -1 where codigoOrden in  (
--09886AAF795,
--09886AAF803,
--09886AAF810,
--09886AAF856,
--09886AAF857,
--09886AAF859,
--09886AAF864)



select * from Ordenmuestrarecepcion 
where 
idorden not in (select idOrden from OrdenExamen(nolock) where estatusE = 11 and idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B) and 
estatusp < 6 and 
conformeR = 1 and 
fechaValidarMuestra is not null and 
conformeP = 1
and idUsuarioRecepcionP is not null
and idUsuarioValidarMuestra is not null

--Update OrdenMuestraRecepcion set estatusP = 6 where idOrdenMuestraREcepcion in(

--select idOrdenMuestraREcepcion from Ordenmuestrarecepcion 
--where 
--idorden not in (select idOrden from OrdenExamen(nolock) where estatusE = 10 and idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B) and 
--estatusp < 6 and 
--conformeR = 1 and 
--fechaValidarMuestra is not null and 
--conformeP = 1
--and idUsuarioRecepcionP is not null
--and idUsuarioValidarMuestra is not null)





select * from ordenexamen where idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B  and codigoExamen is null


select om.idordenmuestra, oe.idExamen, o.idOrden, p.nombres, p.apellidoPaterno,p.apellidoMaterno, p.nroDocumento,o.codigoOrden,mc.codificacion, codigoLineal ,oe.estatusE,o.estado,          o.estatus, oe.codigoExamen, o.observacion,om.fechaColeccion,oe.idOrdenExamen,o.fechaRegistro, o.fechaRecepcionRomINS, o.idUsuarioRegistro,oe.idOrdenExamen
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where 
--oe.codigoexamen is null
--and o.idusuarioregistro in (select idusuario from usuarioestablecimiento where idestablecimiento = 991)
--and idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B  
--and o.estado >= 1
 o.codigoORden = 13591AAC082


select idordenexamen,mc.codificacion, codigoLineal ,codigoExamen
from 
Orden o
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join OrdenMuestra om on o.idOrden = om.idOrden
inner join paciente p on o.idPaciente = p.idPaciente
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where oe.codigoexamen is null
and o.idusuarioregistro in (select idusuario from usuarioestablecimiento where idestablecimiento = 991)
and idExamen = C5F591F3-C858-42CA-8CC8-32B42972F13B  
and o.estado >= 1
and o.codigoORden = 13591AAC082

06207AAC684
select * from usuario where idusuario = 2553 login like %villachi%
select * from orden  where nrooficio = COVID19 ARZOBISPO LOAYZA 24/05/2020
codigoOrden = 06207AAC684
where idUsuarioREgistro = 2459
order by fecharegistro desc
select * from paciente where nrodocumento = 41532407 --1F9219E9-722D-49E8-9891-C9DBAF325539
select * from orden 
1F9219E9-722D-49E8-9891-C9DBAF325539
pNLD_TempOrdenbyNroDocumento
select * from orden where codigoOrden = 01508AAA026
exec pNLD_TempOrdenbyNroDocumento 01508AAA026,2364
--Ocultar Orden
--Update Orden set estado = -1 where idOrden = 299602CA-85CB-400B-B9AD-7094BDBD56C6;        
--Update OrdenExamen set estado = -1 where idOrden = 299602CA-85CB-400B-B9AD-7094BDBD56C6;   
--Update OrdenResultadoAnalito set estado = -1 where idOrdenExamen in (select idOrdenExamen from OrdenExamen where idorden = 299602CA-85CB-400B-B9AD-7094BDBD56C6);  
--Update OrdenMuestra set estado = -1 where idOrden = 299602CA-85CB-400B-B9AD-7094BDBD56C6;   
--Update OrdenMaterial set estado = -1 where idOrden = 299602CA-85CB-400B-B9AD-7094BDBD56C6;   
--Update OrdenMuestraRecepcion set estado = -1 where idOrden = 299602CA-85CB-400B-B9AD-7094BDBD56C6;   
ALTER PROCEDURE [dbo].[pNLD_TempOrdenbyNroDocumento]                
@idOrden uniqueidentifier,              
@idUsuario int                  
AS                  
BEGIN                  
--              
Update Orden set estado = -1 where idOrden = @idOrden;        
Update OrdenExamen set estado = -1 where idOrden = @idOrden;   
Update OrdenResultadoAnalito set estado = -1 where idOrdenExamen in (select idOrdenExamen from OrdenExamen where idorden = @idOrden);  
Update OrdenMuestra set estado = -1 where idOrden = @idOrden;   
Update OrdenMaterial set estado = -1 where idOrden = @idOrden;   
Update OrdenMuestraRecepcion set estado = -1 where idOrden = @idOrden;   
--              
End 
ALTER PROCEDURE [dbo].[pNLD_TempOrdenbyNroDocumento]            
@NroDocumento varchar(30),          
@idUsuario int              
AS              
BEGIN              
--          
Declare @idOrden uniqueidentifier    
--    
select @idOrden = idOrden from orden where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = 10613184)   
and idusuarioRegistro = @idUsuario  
and fechaRegistro = (select Max(fechaRegistro) from orden Where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = @NroDocumento)   
and idusuarioRegistro = @idUsuario)  
--    
Update Orden set estado = -1 where idOrden = @idOrden;    
--          
End 

select estado, idOrden,idusuarioRegistro from orden where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = 10613184)   
and idusuarioRegistro = 2364
and fechaRegistro = (select Max(fechaRegistro) from orden Where idPaciente = (select TOP 1 idPaciente from Paciente where nroDocumento = 10613184)   
and idusuarioRegistro = 2364)  
--    

--Update Orden set estado = -1 where idOrden = 0D094DD8-1550-4771-9199-4862D5AAE82B;  
select * from examen where nombre like %sars%




select 
		p.nrodocumento Nro_Documento, 
		om.fechaColeccion 'fecha obtencion Muestras', 
		o.FechaRecepcionRomINS 'fecha recepcion en rom', 
		eorigen.codigoUnico 'RENIPRES establecimiento origen',
		eenvio.codigoUnico 'RENIPRES establecimiento de envio',
		o.codigoOrden 'Codigo Orden', 
		mc.codigoLineal 'Codigo Lineal', 
		mc.codificacion 'Codigo Muestra' ,NOMBRE = p.nombres, APEPAT = p.apellidoPaterno,APEMAT=p.apellidoMaterno
from MuestraCodificacion mc(nolock)
inner join OrdenMuestra om (nolock) on mc.idMuestraCod = om.idMuestraCod
inner join Orden o (nolock) on om.idOrden = o.idOrden
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente
inner join Establecimiento eorigen (nolock) on o.idEstablecimiento = eorigen.idEstablecimiento
inner join Establecimiento eenvio (nolock) on o.idEstablecimiento = eenvio.idEstablecimiento
where observacion in ('2396---C667AFC2-A192-4F1C-8A20-36ED81046131')
order by mc.fechaRegistro

Update enfermedad set estado = 0 
where idEnfermedad in(
1005641,1005642,1005628,1005629,1005630,1005631,1005637,1005643,1005638,1005640,
1005639,1005627,1005636,1005632,1005633,1005644,1005645,1005646,
1005647,1005648,1005649,1005650,1005651,1005652,1005654,1005662,1005663,1005664,
1005665,1005667,1005668,1005669,1005670,1005671,1005675,1005653,1005660,1005661,
1005672,1005655,1005656,1005657,1005658,1005659,1005666,1005673,1005674,1005676,
1005677,1005678,1005679,1005681)

select * from analito where idanalito  in(E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4,658DD06A-9D49-4539-A43B-5B72354041EA,F2A69469-D3A1-4F06-9E89-7060B1CFDD2B)
--Rechaazar orden recepcion
select idOrden from ORden where codigoOrden in(07637AAA908,07637AAA930,07637AAA932,07637AAA944)
----
update OrdenMuestraRecepcion set conformeR =0 where idOrden in (select idOrden from ORden where codigoOrden in(07637AAA908,07637AAA930,07637AAA932,07637AAA944))

delete ordenresultadoanalito where idOrdenExamen in 
(
5275C3DE-F691-4442-89C2-60A8DF3A7520,
07610116-5C7C-4C9A-A1BD-8FF727F3FC31,
6E1780A7-6B36-472B-BEB7-B6224F3FAA1A,
C47BB8B9-9D25-45D7-95CA-BD6ED3E246F0)
(select idOrdenExamen from ordenexamen where idorden in (select idOrden from ORden where codigoOrden in(07637AAA908,07637AAA930,07637AAA932,07637AAA944)))

insert into OrdenMuestraRecepcionRechazo 
select idOrdenMuestraRecepcion,1,1,getdate(),2461,null,null
from OrdenMuestraRecepcion 
where idOrden in(select idOrden from ORden where codigoOrden in(07637AAA908,07637AAA930,07637AAA932,07637AAA944))
--FinRechazar


pNLS_BuscarHistorialPacientePorUsuario
pNLS_DatosPacienteByNroDocumentoCoronavirus
pNLS_DatosPacienteByNroDocumento
pNLS_OrdenesConsultaExterna

--update ordenmuestrarecepcion set conformeP = 1,idusuariovalidarmuestra =1300, estatusP =6 where idordenmuestrarecepcion = E169BFC0-9E48-41D9-B60F-6966B263E262

--busqueda solicitante
select * from solicitante where codigoColegio like %061036%
select * from solicitante where apepat like %morales% order by 5
--busqueda usuarios
select * from usuario where codigoColegio like  %061036%
select * from usuario where apellidoPaterno like  %morales% order by 7
--

select * from examen where nombre like %sars%
--update examen set estado =1 where idexamen = 9D454F39-ED5F-4C4A-8A1A-BD4E298534FE

select * from usuario where idusuario = 348
--
select * from orden  where idOrden = A7789AEE-7498-4EC7-9193-C836B10C786F
select * from Paciente where idPaciente = 7ABC662A-5C25-42FE-949C-3BD38CF9F470
--Update Paciente
--set apellidoMaterno = ,tipoDOcumento = 1, nroDocumento = 06620404 where idPaciente = 7ABC662A-5C25-42FE-949C-3BD38CF9F470
--Update Usuario set contrasenia = PWDENCRYPT(123) where login = lrojasm
select * from ExamenAnalito where idexamen = 1B2BEC28-772C-49DF-BCC2-85E0C5CCA667
select * from analito where idAnalito = E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4
select * from analitoOpcionresultado where idAnalito = E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4
--Update analitoOpcionresultado set estado = 0 where idAnalitoOpcionResultado = 2588
select codigoOrden,fechaRecepcionRomINS,u.login ,
u.nombres, u.apellidoPaterno
from Orden o
inner join Usuario  u on o.idusuarioregistro = u.idusuario
where codigoOrden in (00R16AAH076,06196AAA402,09053AAA183,23159AAB475,RISLSAAA215,10751AAA326)

select * from Usuario where idUsuario in(
select distinct idusuarioRegistro from Orden
where codigoOrden in (00R16AAH076,06196AAA402,09053AAA183,23159AAB475,RISLSAAA215,10751AAA326))

select * from orden where codigoOrden = 04254AAA023 idOrden = 0330DF49-921D-4E0E-9EF4-B312C70AFFEB
select * from paciente where nroDocumento = 42414705
--Update Orden set idPAciente = 40684B2B-61BC-42C1-B13C-00707E653B28 where idOrden = E4BDF243-4095-4E47-B236-457D28C3BE74

select * from establecimiento where codigoUnico like %%

--Update OrdenExamen set
--idExamen = 9D454F39-ED5F-4C4A-8A1A-BD4E298534FE where idOrdenExamen in (
--select idOrdenExamen from OrdenExamen where idOrden in(
--select idOrden from ordenMuestra where idMuestraCod in (
--select idMuestraCod from MuestraCodificacion where codificacion in (00R16ABEIT,00R16ABEIU,00R16ABEIV,00R16ABEIW,00R16ABEIX,00R16ABEIY,00R16ABEIZ))))


--Update OrdenResultadoAnalito
--set idAnalito = F2A69469-D3A1-4F06-9E89-7060B1CFDD2B
--where idOrdenExamen in (
--select idOrdenExamen from OrdenExamen where idOrden in(
--select idOrden from ordenMuestra where idMuestraCod in (
--select idMuestraCod from MuestraCodificacion where codificacion in (00R16ABEIT,00R16ABEIU,00R16ABEIV,00R16ABEIW,00R16ABEIX,00R16ABEIY,00R16ABEIZ)))
--)
select * from examen where nombre like %sars%

ROE
UNILAB
INBIOMEDIC
select * from usuario where login like %lcontreras%
select * from UsuarioEstablecimiento where idestablecimiento = 2517
select * from establecimiento where nombre like %ROE% and estado = 1 order by 4
select * from paciente where nrodocumento = 46212862
select * from Orden where idpaciente = 90DF6879-CB9E-46F1-BA06-54DFE9A000F5
--Update Orden 
--set idPAciente = 995F7874-64ED-40C4-95A2-CD283471D9CB
--where idOrden = 721FB28F-5F37-4DE8-865C-D21B1F154C53



CREATE PROCEDURE pNLS_ConsultaEstadoReniec  
AS  
Select Activo from EstadoReniec  




pNLS_LaboratorioByTextoBusqueda
select * from usuario where apellidoPaterno like %ocampo%
/*******************************************************************************    
Descripcion: obtiene informacion de los laboratorios filtrados por el Nombre y el codigo unico.    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Modificacion: Se agegaron comentarios    
EXEC pNLS_LaboratorioByTextoBusqueda 00013778,2727  
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLS_LaboratorioByTextoBusqueda]    
@textoBusqueda varchar(50),    
@idUsuario int    
AS    
BEGIN    
 SET NOCOUNT ON    
 DECLARE @Tipo int    
 --SELECT @Tipo=idTipoUsuario from Usuario where idUsuario=@idUsuario    busqu
 set @tipo = @idUsuario     
 --if @Tipo=2---ADMINISTRADOR GENERAL    
 --BEGIN    
  SELECT distinct  e.idEstablecimiento as idLaboratorio,  
      e.nombre direccion,  
      e.NombreEstablecimiento,  as ubigeo,    
       as direccion,e.codigoUnico,e.clasificacion, e.idLaboratorio as idLabIns  
  FROM EstablecimientoInfoCache e (nolock)     
  --inner join Establecimiento el on e.idEstablecimiento = el.idEstablecimiento --and idLaboratorio is null  
  WHERE   
  e.estado = 1     
  AND (LTRIM(RTRIM(e.nombre)) LIKE %+LTRIM(RTRIM(@textoBusqueda))+%     
  OR LTRIM(RTRIM(e.codigoUnico)) like %+LTRIM(RTRIM(@textoBusqueda))+%)    
  and e.idLaboratorio in (0,1,2)  
  order by e.nombre DESC    
 --END    
 --ELSE    
 --BEGIN    
  --SELECT distinct l.idEstablecimiento as idLaboratorio,l.codigoUnico +  - +l.nombre nombre,    
  -- - Departamento: + udepartemento.descripcion    
  -- + - Provincia: + uProvincia.descripcion    
  -- + - Distrito: + uDistrito.descripcion ubigeo,    
  --- Dirección: + l.direccion direccion,l.codigoUnico,l.clasificacion    
  --FROM Establecimiento l (nolock)    
  --INNER JOIN UsuarioEstablecimiento ul (nolock) ON l.idEstablecimiento = ul.idEstablecimiento and ul.idUsuario = @idUsuario    
  --INNER JOIN Ubigeo udepartemento (nolock) ON  udepartemento.idUbigeo = SUBSTRING(l.ubigeo,1,2)+0000    
  --INNER JOIN Ubigeo uProvincia (nolock) ON  uProvincia.idUbigeo = SUBSTRING(l.ubigeo,1,4)+00     
  --INNER JOIN Ubigeo uDistrito (nolock) ON  uDistrito.idUbigeo = l.ubigeo    
  --WHERE l.estado = 1     
  --AND (LTRIM(RTRIM(l.nombre)) LIKE %+LTRIM(RTRIM(@textoBusqueda))+%     
  --OR LTRIM(RTRIM(l.codigoUnico)) like %+LTRIM(RTRIM(@textoBusqueda))+%)    
  --order by nombre ASC    
    
 --END    
END 

select * from ASPStateTempSessions
select * from EStadoReniec
Update EStadoReniec set Activo = 0 

SELECT * from OrdenexamenCOBAS where IdOrdenExamenCOBAS = 000000192931

select * from establecimiento where idestablecimiento = 23652

SELECT * FROM Orden where idusuarioregistro = 2553
and observacion in ('2553---6A2E5B7B-8089-4932-84CD-F372EBCF758E' ,'2553---F93CDDCA-65AC-4B8F-A19F-DC97FEBE60D7')                                                                      
order by fecharegistro desc
select * from usuario where login = 'einca'

select * from paciente where nrodocumento in('71185832','200825045755')
select * from ordenexamen where codigoExamen = 336620
select * from ordenmuestrarecepcion where idOrden  = '2B15A5E5-3F46-4FE5-A5BE-1F2D5524DED2'
select * from ordenmaterial where idOrden  = '2B15A5E5-3F46-4FE5-A5BE-1F2D5524DED2'
select * from ordenmuestraresultadorechazo where idordenmuestrarecepcion in (select idordenmuestrarecepcion from ordenmuestrarecepcion where idOrden  = '2B15A5E5-3F46-4FE5-A5BE-1F2D5524DED2')
select * from criteriorechazo where idcriteriorechazo in(117,7)
select * from orden where idPAciente in ('53C6BA33-DBCF-49F7-B1ED-0055F6253D6C','608AB24A-13DF-42F7-906B-FE6D686CD6E3')
select * from ubigeoPAciente where idubigeo = '140106'

Update Orden set idPaciente = '608AB24A-13DF-42F7-906B-FE6D686CD6E3' where idOrden= '7DEB65C5-8163-438B-8C88-8B91FEA77C01'


select * from SolicitudSalidaMuestra order by nroSecuencia

select * from SolicitudSalidaMuestra where idUsuario = 2363
delete from SolicitudSalidaMuestra


pNLI_RegistroSolicitudSalidaMuestra


ALTER PROCEDURE pNLI_RegistroSolicitudSalidaMuestra    
@codigo varchar(20),    
@nroOficio varchar(50),  
@idUsuario int,    
@idEstablecimiento int    
as    
-- 250 Luis Yovan select * from orden where nroOficio = 'Prueba Solicitud Juan Muga'  
if @nroOficio != ''  
Begin  
print 1  
 If Not Exists (select '1' from SolicitudSalidaMuestra (noLock) where idOrdenMuestra in (select om.idOrdenMuestra from Orden o (noLock) inner join OrdenMuestra om (noLock) on o.idOrden = om.idOrden where o.nroOficio = @nroOficio))    
 Begin    
 print 2  
  If Exists (select '1' from Orden (noLock) where idOrden in (select idOrden from OrdenMuestraRecepcion (noLock)   
                       where conformeR = 1 and estatusP = 4 and idLaboratorioDestino in (995,983,996))   
                   and nroOficio = @nroOficio and fechaRecepcionRomINS is not null)  
  Begin    
  print 3  
   Insert into SolicitudSalidaMuestra   
   Select distinct om.idOrdenMuestra,codificacion,null,@idUsuario,@idEstablecimiento,0,getdate()  
   from Orden o (noLock)   
   inner join OrdenMuestra om (noLock) on o.idOrden = om.idOrden  and o.estatus > 1       
   inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1           
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden     
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial              
   and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and  omr.estado = 1 and conformeR = 1 and estatusP = 4  
   where om.idOrdenMuestra in (select om.idOrdenMuestra from Orden o (noLock) inner join OrdenMuestra om (noLock) on o.idOrden = om.idOrden where o.nroOficio = @nroOficio)  
   and omr.idLaboratorioDestino in (991,995,983,996)  
  --and o.nroOficio = '9982020ETFLABDMYGSDIRISLSMINSA'
   order by o.fechaRegistro
   --  
   print '3.1'  
   SELECT STUFF((     
    Select '|' + convert(varchar(50),om.idOrdenMuestra) + ',' + isnull(o.nroOficio,'')  + ',' + isnull(mc.codigoLineal,'')  + ',' + mc.codificacion  + ',' + e.nombre  + ',' +     
    isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ' ' + isnull(p.nombres,'') + ',' + p.nroDocumento   
    from Orden o   
    inner join OrdenMuestra om (noLock) on o.idOrden = om.idOrden   and o.estatus > 1       
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1              
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden     
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial              
    and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and  omr.estado = 1 and conformeR = 1 and estatusP = 4   
    inner join SolicitudSalidaMuestra ssm (nolock) on om.idOrdenMuestra = ssm.idOrdenMuestra and ssm.estado = 0  
    inner join Paciente p (nolock) on o.idPaciente = p.idPaciente    
    inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento    
    where  om.idOrdenMuestra in (select om.idOrdenMuestra from Orden o (noLock) inner join OrdenMuestra om (noLock) on o.idOrden = om.idOrden where o.nroOficio = @nroOficio)  
    and omr.idLaboratorioDestino in (991,995,983,996)  
    order by o.fechaRegistro
   FOR XML PATH('')        
   ),1,1, '')    
  End    
  Else    
  Begin    
  print 4  
   Select '0'    
  End    
 End    
 Else    
 Begin   
 print 5  
  Select '1'    
 End  
End  
--  
Else  
Begin  
print 6  
 Declare @idOrdenMuestra uniqueidentifier = (select idOrdenMuestra from OrdenMuestra where idMuestraCod in (select idMuestraCod from MuestraCodificacion  where codificacion = @codigo or codigoLineal like '%' + @codigo))   
 Declare @codigoMuestra varchar(12)       = (select codificacion from MuestraCodificacion where codificacion = @codigo or codigoLineal like '%' + @codigo)    
 If not exists (select idordenMuestra from SolicitudSalidaMuestra where idOrdenMuestra = @idOrdenMuestra)    
 Begin    
 print 7  
  If (select fechaRecepcionRomINS from Orden o where idOrden in (select idOrden from OrdenMuestra where idMuestraCod in   
                 (select idMuestraCod from MuestraCodificacion  where codificacion = @codigo or codigoLineal like '%' + @codigo))     
      and idOrden in (select distinct idOrden from OrdenMuestraRecepcion where conformeR= 1 and estatusP = 4 and idLaboratorioDestino in (991,995,983,996))  
     ) IS NOT NULL    
  Begin    
  print 8  
   Insert into SolicitudSalidaMuestra values(@idOrdenMuestra,@codigoMuestra,null,@idUsuario,@idEstablecimiento,0,getdate())    
   --  
   print 9  
   SELECT STUFF((     
    Select '|' + convert(varchar(50),om.idOrdenMuestra) + ',' + isnull(o.nroOficio,'')  + ',' + isnull(mc.codigoLineal,'')  + ',' + mc.codificacion  + ',' + e.nombre  + ',' +     
    isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ' ' + isnull(p.nombres,'') + ',' + p.nroDocumento     
    from Orden o   
    inner join OrdenMuestra om on o.idOrden = om.idOrden and o.estatus > 1    
    inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1    
    inner join SolicitudSalidaMuestra ssm on om.idOrdenMuestra = ssm.idOrdenMuestra and ssm.estado = 0    
    inner join Paciente p on o.idPaciente = p.idPaciente    
    inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento    
    where om.idOrdenMuestra = @idOrdenMuestra   
   FOR XML PATH('')        
   ),1,1, '')    
  End    
  Else    
  Begin    
  print 10  
   Select '0'    
  End    
 End    
 Else    
 Begin   
 print 11  
  Select '1'    
 End  
End


select * from estadoreniec
Update estadoreniec set activo = 1