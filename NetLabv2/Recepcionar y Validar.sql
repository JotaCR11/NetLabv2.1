--Update OrdenMuestraRecepcion set idUsuarioValidarMuestra = 1300, idUsuarioRecepcionP = 1300, fechaRecepcionP = getdate(), fechaValidarMuestra = getdate(),conformeP = 1,
--horaRecepcionP = '22:00',estatusP = 6
--where idOrdenMuestraRecepcion in (
--select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
--SElect idOrden from ordenexamen where convert(int,codigoexamen) in
--(34912,34913,34914,34915,34916,34917,34918,34919,34920,34921)))
----
--Update OrdenMuestraRecepcion set idUsuarioValidarMuestra = 1300, idUsuarioRecepcionP = 1300, fechaRecepcionP = getdate(), fechaValidarMuestra = getdate(),conformeP = 1,
--horaRecepcionP = '22:00',estatusP = 6
--where idOrdenMuestraRecepcion in (
--select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
--SElect idOrden from ordenexamen where convert(int,codigoexamen) in
--(34922,34923,34924,34925,34926,34927,34928,34929,34930,34931,34932,34933,34934,34935,34936,34937,34938,34939,34940,34941,34942,34943,34944,34945,34946,34947,34948,34949,34950,
--34951,34952,34953,34954,34955,34956,34957,34958,34959,34960,34961,34962,34963,34964,34965,34966,34967,34968,34969,34970,34971,34972,34973,34974,34975,34976,34977,34978,34979,
--34980,34981,34982,34983,34984,34985,34986,34987,34988,34989,34990,34991,34992,34993,34994,34995,34996,34997,34998)))
----
--Update OrdenMuestraRecepcion set idUsuarioValidarMuestra = 1300, idUsuarioRecepcionP = 1300, fechaRecepcionP = getdate(), fechaValidarMuestra = getdate(),conformeP = 1,
--horaRecepcionP = '22:00',estatusP = 6
--where idOrdenMuestraRecepcion in (
--select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
--SElect idOrden from ordenexamen where convert(int,codigoexamen) in
--(34862,34863,34864,34865,34866,34867,34868,34869,34870,34871,34872,34873,34874,34875,34876,34877,34878,34879,34880,34881,34882,34883,34884,34885,34886,34887,34888,34889,34890,
--34891,34892,34893,34894,34895,34896,34897,34898,34899,34900,34901,34902,34903,34904,34905,34906,34907,34908,34909,34910,34911,34912,34913,34914,34915,34916,34917,34918,34919,
--34920,34921)))

select getdate()-0.6
select * from OrdenMuestraRecepcion

--Update OrdenMuestraRecepcion set idUsuarioValidarMuestra = 1300, idUsuarioRecepcionP = 1300, fechaRecepcionP = getdate()-0.6, fechaValidarMuestra = getdate()-0.6,conformeP = 1,
--horaRecepcionP = '02:00',estatusP = 6
--where idOrdenMuestraRecepcion in (
--select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
--SElect idOrden from ordenexamen where convert(int,codigoexamen) in
--(36136,36137,36138,36139,36140,36141,36142,36143,36144,36145,36146,36147,36148,36149,36150,36151,36152,36153,36154,36155,36156,36157,36228,36229,36230,36231,36232,36233,36234,36235,
--36236,36237,36238,36239,36240,36241,36242,36243,36244,36245,36246,36247,36248,36249,36971,36972,36973,36974,36975,36976,36977,36978,36979,36980,36981,36982,36983,36984,36985,36986,
--36987,36988,36989,36990,36991,36992,36993,36994,36995,36996,36997,36998,36999,37000,37001,37002,37003,37004,37005,37006,37007,37008,37091,37092,37127,37204,37205,37206,37208,37209,
--37207,37212,37210,37211)))



--Update OrdenMuestraRecepcion set idUsuarioValidarMuestra = 1300, idUsuarioRecepcionP = 1300, fechaRecepcionP = getdate()-0.6, fechaValidarMuestra = getdate()-0.6,conformeP = 1,
--horaRecepcionP = '02:00',estatusP = 6
--where idOrdenMuestraRecepcion in (
--select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
--SElect idOrden from ordenexamen where convert(int,codigoexamen) in
--(37265,37266,37267,37268,37269,37270,37271,37272,37273,37274,37275,37276,37277,37278,37279,37280,37281,37282,37283,37284,37285,37286,37287,37288,37289,37290,37291,37293,37294,37295,
--37296,37297,37298,37299,37300,37301,37302,37303,37304,37305,37306,37307,37308,37309,37310,37311,37312,37313,37314,37315,37316,37317,37318,37319,37320,37321,37322,37323,37324,37325,
--37326,37327,37328,37329,37330,37331,37332,37333,37718,37719,37720,37721,37722,37723,37724,37725,37726,37727,37728,37729,37730,37748,37749,37750,37751,37752,37753,37754,37755,37791,
--37792,37793,37794,38005)))


select * from muestracodificacion where codigolineal =  26441
select * from ordenmuestra where idmuestracod= '4740FA27-5C2A-4680-9198-637488FA9125'
select * from informe where idorden= 'B10592D1-D5C8-4E2A-992A-E5A3DC025048'
select * from usuario where idusuario in (1957,2320,818,2319)
select * from ordenmuestrarecepcion 
where idOrdenMuestraRecepcion in (
select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idOrden in(
SElect idOrden from ordenexamen where convert(int,codigoexamen) in
(32486)))

SElect * from ordenexamen where convert(int,codigoexamen) in
(32486)

select * from orden where codigoOrden = '05987AAB770' idpaciente = '7F30DDDA-5B34-4C53-B058-E4A050D11E6B' idorden = 'B34A6ADA-F17B-49F8-AA41-91FF36BBC941'
select * from paciente where idpaciente = '7F30DDDA-5B34-4C53-B058-E4A050D11E6B'
select * from paciente where nrodocumento = '07366494'
select * from paciente where apellidoPaterno like '%castro%' and apellidoMaterno like '%rufino%'
select * from OrdenMuestraRecepcion where idOrden in (
SElect idOrden from ordenexamen where convert(int,codigoexamen) in (32486))

--Update Orden set estado = -1 where idOrden = '3EC5219B-07D5-4BEF-BDD7-779FB2BEDD1F' in ('3EC5219B-07D5-4BEF-BDD7-779FB2BEDD1F','B34A6ADA-F17B-49F8-AA41-91FF36BBC941')
select * from informe where idOrden  = '3EC5219B-07D5-4BEF-BDD7-779FB2BEDD1F'
in ('3EC5219B-07D5-4BEF-BDD7-779FB2BEDD1F','B34A6ADA-F17B-49F8-AA41-91FF36BBC941')
select * from Usuario where idusuario = 111

select * from usuario where idUsuario = 1300
select * from menu

--insert into menu 
--select 80,'Recpecion COVID19','Recpecion COVID19','/RecepcionMuestraKobo/Index',10,1,1,getdate(),null,null,null,null


select * from OrdenExamenCOBAS  where Convert(int,idOrdenExamenCOBAS) in (34912,34913,34914,34915,34916,34917,34918,34919,34920,34921)
select * from OrdenExamenCOBAS  where Convert(int,idOrdenExamenCOBAS) in (34922,34923,34924,34925,34926,34927,34928,34929,34930,34931,34932,34933,34934,34935,34936,34937,34938,34939,34940,34941,34942,34943,34944,34945,34946,34947,34948,34949,34950,
34951,34952,34953,34954,34955,34956,34957,34958,34959,34960,34961,34962,34963,34964,34965,34966,34967,34968,34969,34970,34971,34972,34973,34974,34975,34976,34977,34978,34979,
34980,34981,34982,34983,34984,34985,34986,34987,34988,34989,34990,34991,34992,34993,34994,34995,34996,34997,34998)

select * from OrdenExamenCOBAS  where Convert(int,idOrdenExamenCOBAS) in (34862,34863,34864,34865,34866,34867,34868,34869,34870,34871,34872,34873,34874,34875,34876,34877,34878,34879,34880,34881,34882,34883,34884,34885,34886,34887,34888,34889,34890,
34891,34892,34893,34894,34895,34896,34897,34898,34899,34900,34901,34902,34903,34904,34905,34906,34907,34908,34909,34910,34911,34912,34913,34914,34915,34916,34917,34918,34919,
34920,34921,31338)

select * from OrdenExamenCOBAS where idOrdenExamenCOBAS = 31339
--
select * from MuestraCodificacion where codigoLineal = 31339
SElect * from ordenexamen where convert(int,codigoexamen) in(31339)
select * from 
(34912,34913,34914,34915,34916,34917,34918,34919,34920,34921)

select * from listadetalle

select * from MuestraCodificacion where codigoLineal in(34949,31339)
select * from OrdenMuestra where idMuestraCod = 'FBA21F4C-5F30-4939-B452-80FBC1DFB1FC'
13/04/2020

pNLS_EstablecimientoById
pNLI_OrdenMaterial
pNLI_OrdenResultadoAnalito

/*******************************************************************************  
Descripcion: Obtiene informacion de las resultados ingresados por componente.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLS_ValidarAnalitos]  
@idOrdenExamen varchar(1000)  
AS  
BEGIN  
  SET NOCOUNT ON  
  
 Select DISTINCT OE.idOrden, oe.IdExamen,ora.idAnalito, e.nombre Examen, A.nombre Analito, ORA.resultado Resultado,   
 LD.glosa Unidad, AVN.glosa ValorReferencia, ORA.observacion,ora.orden,isnull(oe.estatusE,0) as estatusE,a.tipo,  
 p.celular1,s.Telefono, o.codigoOrden  
 select * 
 from OrdenResultadoAnalito ORA (nolock)  
 inner join OrdenExamen OE (nolock) on ORA.idOrdenExamen = OE.idOrdenExamen  
 inner join Orden o on o.idorden=oe.idorden
 inner join Solicitante s on s.IdSolicitnte = o.solicitante    where OE.idOrdenExamen = '9377CCCD-AD61-40B8-85F6-9EC31C6C5B57'
 inner join Paciente p on p.idpaciente=o.idpaciente  
 inner join Examen e (nolock) on oe.idExamen = e.idExamen  
 inner join Analito A (nolock) on ORA.idAnalito = A.idAnalito  
 inner join ListaDetalle LD (nolock) on A.idListaUnidad = LD.idDetalleLista and LD.idLista = 2  
 left join AnalitoValorNormal AVN (nolock) on A.idAnalito = AVN.idAnalito   
 and ((a.tipo = 1 and AVN.grupoGenero = p.genero) or (a.tipo = 3)) and avn.estado=1  
 where OE.idOrdenExamen = '9377CCCD-AD61-40B8-85F6-9EC31C6C5B57' o.estado=1 and oe.estado=1 and ora.estado=1 and a.estado=1  
 and 
 order by ora.orden  
END  

select * from orden where solicitante = 0
select * from solicitante where Nombres like '%prueba%'

--Update Orden set solicitante  = 31  where solicitante = 0

pNLI_OrdenMaterialODK
  
/*******************************************************************************  
Descripcion: Realiza el mantenimiento de la tabla OrdenMaterial y OrdenMuestraRecepcion, registra si no existe caso contrario actualiza la información.  
Creado por: Terceros  
Fecha Creacion: 14/04/2020  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLI_OrdenMaterialkobo]  
@idOrden uniqueidentifier,  
@idMaterial int,  
@cantidad int,  
@idLaboratorio int,  
@idUsuarioRegistro int,  
@idOrdenMuestra uniqueidentifier,  
@estatus int,  
@volumenMuestraColectada decimal(9,2),  
@noPrecisaVolumen int,  
@fechaEnvio datetime,  
@horaEnvio varchar(5),  
@idOrdenExamen uniqueidentifier,  
@tipo int,  
@estatusOrdenMuestraRecepcion int,  
@insertarOrdenMuestraRecepcion int,  
@newIdOrdenMaterial uniqueidentifier OUTPUT  
AS  
BEGIN  
  
DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier  
DECLARE @contador int  
  
SET NOCOUNT ON  
SET @newIdOrdenMaterial = NEWID()  
SET @contador = 0  
  
if not exists(select 1 from OrdenMaterial where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial   
           and idLaboratorio=995 and tipo=@tipo)  
BEGIN  
 INSERT INTO OrdenMaterial  
 (idOrdenMaterial,idOrden,idMaterial,cantidad,idUsuarioRegistro,estatus,idOrdenMuestra,volumenMuestraColectada,  
  noPrecisaVolumen,fechaEnvio,horaEnvio,idOrdenExamen,tipo,idlaboratorio)  
 VALUES  
 (@newIdOrdenMaterial,@idOrden,@idMaterial,@cantidad,@idUsuarioRegistro,@estatus,@idOrdenMuestra,@volumenMuestraColectada,  
 @noPrecisaVolumen,@fechaEnvio,@horaEnvio,@idOrdenExamen,@tipo,995)  
  
 IF @insertarOrdenMuestraRecepcion > 0   
 BEGIN  
  WHILE  @contador  < @cantidad  
  BEGIN  
   SET @newIdOrdenMuestraRecepcion = NEWID()  
   INSERT INTO OrdenMuestraRecepcion  
    (  
     idOrdenMuestraRecepcion  ,idOrdenMaterial  ,idOrden    ,fechaRecepcion ,horaRecepcion,  
     idLaboratorioOrigen   ,idUsuarioRegistro  ,idLaboratorioDestino ,estatusR  ,estatus  ,estatusP
     ,fechaEnvio     ,horaEnvio    ,conformeP    ,conformeR  ,fechaLlegada  
     ,horaLlegada    ,fechaRecepcionP  ,horaRecepcionP   ,fechaValidarMuestra  
    )  
   VALUES  
    (  
     @newIdOrdenMuestraRecepcion ,@newIdOrdenMaterial ,@idOrden    ,GETDATE() ,GETDATE(),  
     995    ,@idUsuarioRegistro  ,995     ,3   ,3 , 4
     ,@fechaEnvio    ,@horaEnvio    ,1      ,1   ,@fechaEnvio      
     ,@horaEnvio     ,@fechaEnvio   ,@horaEnvio    ,@fechaEnvio  
    )  
   SET @contador = @contador +1;  
   --CONTINUE  
  END  
 END  
END  
ELSE  
BEGIN  
 select @newIdOrdenMaterial=IdOrdenMaterial from OrdenMaterial   
 where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial and idLaboratorio=@idLaboratorio and tipo=@tipo  
  
 UPDATE OrdenMaterial SET fechaedicion=GETDATE(),idUsuarioEdicion=@idUsuarioRegistro,fechaEnvio=@fechaEnvio,horaEnvio=@horaEnvio,  
 cantidad=@cantidad,volumenMuestraColectada=@volumenMuestraColectada,noPrecisaVolumen=@noPrecisaVolumen,estatus=@estatus  
 where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial and idLaboratorio=@idLaboratorio and tipo=@tipo  
   
 UPDATE OrdenMuestraRecepcion  
 SET fechaRecepcion=GETDATE(),horaRecepcion=GETDATE(),idLaboratorioOrigen=@idLaboratorio,idUsuarioRegistro=@idUsuarioRegistro,  
 idLaboratorioDestino=991,fechaEnvio=@fechaEnvio,horaEnvio=@horaEnvio,Estatus=@estatusOrdenMuestraRecepcion  
 WHERE idOrden=@idOrden and idOrdenMaterial=@newIdOrdenMaterial  
END  
END  


/*******************************************************************************  
Descripcion: Realiza el mantenimiento de la tabla OrdenMaterial y OrdenMuestraRecepcion, registra si no existe caso contrario actualiza la información.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLI_OrdenMaterial]  
@idOrden uniqueidentifier,  
@idMaterial int,  
@cantidad int,  
@idLaboratorio int,  
@idUsuarioRegistro int,  
@idOrdenMuestra uniqueidentifier,  
@estatus int,  
@volumenMuestraColectada decimal(9,2),  
@noPrecisaVolumen int,  
@fechaEnvio datetime,  
@horaEnvio varchar(5),  
@idOrdenExamen uniqueidentifier,  
@tipo int,  
@estatusOrdenMuestraRecepcion int,  
@insertarOrdenMuestraRecepcion int,  
@newIdOrdenMaterial uniqueidentifier OUTPUT  
AS  
BEGIN  
  
DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier  
DECLARE @contador int  
  
SET NOCOUNT ON  
SET @newIdOrdenMaterial = NEWID()  
SET @contador = 0  
  
if not exists(select 1 from OrdenMaterial where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial   
           and idLaboratorio=@idLaboratorio and tipo=@tipo)  
BEGIN  
 INSERT INTO OrdenMaterial  
 (idOrdenMaterial,idOrden,idMaterial,cantidad,idUsuarioRegistro,estatus,idOrdenMuestra,volumenMuestraColectada,  
  noPrecisaVolumen,fechaEnvio,horaEnvio,idOrdenExamen,tipo,idlaboratorio)  
 VALUES  
 (@newIdOrdenMaterial,@idOrden,@idMaterial,@cantidad,@idUsuarioRegistro,@estatus,@idOrdenMuestra,@volumenMuestraColectada,  
 @noPrecisaVolumen,@fechaEnvio,@horaEnvio,@idOrdenExamen,@tipo,@idlaboratorio)  
  
 IF @insertarOrdenMuestraRecepcion > 0   
 BEGIN  
  WHILE  @contador  < @cantidad  
  BEGIN  
   SET @newIdOrdenMuestraRecepcion = NEWID()  
   INSERT INTO OrdenMuestraRecepcion  
   (idOrdenMuestraRecepcion,idOrdenMaterial,idOrden,fechaRecepcion,horaRecepcion,  
    idLaboratorioOrigen,idUsuarioRegistro,idLaboratorioDestino,estatusR,estatus,fechaEnvio,horaEnvio)  
   VALUES  
   (@newIdOrdenMuestraRecepcion,@newIdOrdenMaterial,@idOrden,GETDATE(),GETDATE(),  
   @idLaboratorio,@idUsuarioRegistro,@idLaboratorio,2,@estatusOrdenMuestraRecepcion,@fechaEnvio,@horaEnvio)  
   SET @contador = @contador +1;  
   --CONTINUE  
  END  
 END  
END  
ELSE  
BEGIN  
 select @newIdOrdenMaterial=IdOrdenMaterial from OrdenMaterial   
 where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial and idLaboratorio=@idLaboratorio and tipo=@tipo  
  
 UPDATE OrdenMaterial SET fechaedicion=GETDATE(),idUsuarioEdicion=@idUsuarioRegistro,fechaEnvio=@fechaEnvio,horaEnvio=@horaEnvio,  
 cantidad=@cantidad,volumenMuestraColectada=@volumenMuestraColectada,noPrecisaVolumen=@noPrecisaVolumen,estatus=@estatus  
 where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial and idLaboratorio=@idLaboratorio and tipo=@tipo  
   
 UPDATE OrdenMuestraRecepcion  
 SET fechaRecepcion=GETDATE(),horaRecepcion=GETDATE(),idLaboratorioOrigen=@idLaboratorio,idUsuarioRegistro=@idUsuarioRegistro,  
 idLaboratorioDestino=@idLaboratorio,fechaEnvio=@fechaEnvio,horaEnvio=@horaEnvio,Estatus=@estatusOrdenMuestraRecepcion  
 WHERE idOrden=@idOrden and idOrdenMaterial=@newIdOrdenMaterial  
END  
END  
  


/*******************************************************************************      
Descripcion: Registra la información del resultado en la tabla OrdenResultadoAnalito      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
*******************************************************************************/      
CREATE PROCEDURE  [dbo].[pNLI_OrdenResultadoAnalito]      
@IdOrden uniqueidentifier      
AS      
BEGIN      
 INSERT INTO OrdenResultadoAnalito (idOrdenExamen,idAnalito,orden,idSecuen)       
 SELECT distinct oe.idOrdenExamen, ea.idAnalito,ea.ordenAnalito,1     
 FROM ExamenAnalito ea      
 INNER JOIN Examen e ON e.idExamen = ea.idExamen      
 INNER JOIN OrdenExamen oe ON oe.idExamen = e.idExamen and oe.idExamen=ea.idExamen      
 INNER JOIN OrdenMaterial omat ON omat.idOrdenExamen = oe.idOrdenExamen and oe.idOrden=omat.idOrden      
 INNER JOIN OrdenMuestraRecepcion omtre ON omtre.idOrdenMaterial = omat.idOrdenMaterial and omtre.idOrden=omat.idOrden and omtre.idOrden=oe.idOrden and conformeR = 1     
 WHERE ea.estado=1 and e.estado=1 and oe.estado = 1  and omtre.estado = 1 and omat.estado=1 and oe.idOrden =@IdOrden       
 AND omtre.estatus = 3 and oe.idOrdenExamen not in       
 (select x1.idOrdenExamen from OrdenResultadoAnalito x1 inner join OrdenExamen x2 on x2.idOrdenExamen=x1.idOrdenExamen     
  where x2.idOrden=@IdOrden)      
END  
  


pNLI_OrdenMuestra
select * from muestraCodificacion where 
Text
/*******************************************************************************      
Descripcion: Registra el nuevo codigo de muesta para un establecimiento.      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
*******************************************************************************/      
CREATE PROCEDURE [dbo].[pNLI_MuestraCodificacionKobo]      
@idEstablecimiento  int,      
@codificacion varchar(50),      
@idUsuarioRegistro int,    
@icodigoLineal int   ,
@newcodigoQR     varchar(10) OUTPUT,
@newcodigoLineal varchar(12) OUTPUT 

AS      
BEGIN      
--    
declare @codigoLineal varchar(12)    
if @icodigoLineal = 1    
Begin    
Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)    
from MuestraCodificacion    
End    
else    
set @codigoLineal = null    
    
--    
 IF NOT EXISTS(SELECT '1' FROM MuestraCodificacion where codificacion = @codificacion)      
 BEGIN      
  INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro, codigoLineal)      
  VALUES(NEWID(),@idEstablecimiento, @codificacion, 0, GETDATE(), @idUsuarioRegistro,@codigoLineal);      
 END      
  
  select @newcodigoQR = @codificacion,@newcodigoLineal = @codigoLineal
      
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
 where codigoLineal is not null and fecharegistro > '17/04/2020'  
 group by codigoLineal ,fechaRegistro    
 having count(*) > 1) x      
 inner join MUESTRACODIFICACION m on x.codigoLineal = m.codigoLineal      
 where m.estado = 0 and m.codigoLineal = @codigoLineal)   
  
  
END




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
  IF(@codificacion IS NOT NULL OR @codificacion <> '')     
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



select * from kobo