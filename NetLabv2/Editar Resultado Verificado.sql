select * from UbigeoPaciente where descripcion = 'SAN MARTIN DE PORRES'
select * from UbigeoPaciente where idUbigeo IN('140629','140630')
select * from UbigeoPaciente where idUbigeo  LIKE  '140137%'
select * from solicitante where CodigoColegio = '66206'
Update solicitante set idEstablecimiento = 991 where CodigoColegio = '66206'
select * from establecimiento where idestablecimiento = 991
SELECT * FROM PAciente where nroDocumento = '230205002411' --'53BCAF11-EBCC-4693-91A5-D4754F2F19AD'
SELECT * FROM hispaciente where nroDocumento = '001679486' --'53BCAF11-EBCC-4693-91A5-D4754F2F19AD'
TARAZONA	RAMOS DE ANDRADE	OLGA YONILDA
TARAZONA    RAMOS DE ANDRADE    OLGA YONILDA
SELECT * FROM PAciente where nrodocumento = '400167881602'
tipo de documento y numero: permiso temporal de permanencia  001679486
paciente: vargas sequera shantal stephania
select * from orden where idPaciente = '64090620-2644-4D3A-801C-5AF1DD913CFF' 'D2CDE672-414C-4284-919E-22B6EA0DBBCC' 
select *from listadetalle 
select * from paciente where apellidoPaterno = 'vargas' and apellidoMaterno  = 'sequera'

Update Paciente set nombres = 'MARGOT' where idPaciente = 'F5FD2C53-E9CD-4B8C-915E-B97DE2349897'

Update Paciente set  nombres = 'EDWIN ALEX',apellidoPaterno= 'BONIFACIO', apellidoMaterno= 'LAIME',idUbigeoReniec = '140103',direccionReniec = '7 UCV 176B' where idPaciente = 'C5D5841B-F917-4C90-B7DF-D3CF22AC4A05'
Carhuapuma 
Update Paciente set nombres = 'YEINNER ALDIVEL'  where idPaciente = 'B4B68490-2AB0-4E24-8B11-99A8C784D7B4'
Update Paciente set  nombres= 'YNDIRA LOURDES' where idPaciente =  'ACAA545B-D2F2-4152-8E96-C1BBD5B1D60D'
Update Paciente set tipoDocumento = 8  where idPaciente = 'F8B99BAA-058B-4070-A36E-EC6386D24C89'
Update OrdenMuestra set fechaColeccion = '2022-06-09'  where   idOrden in ('CACD1FA7-54BD-48ED-A5EF-35704C9D90F4')
Update Orden set nroOficio = '11UPSSPCPRECISACLINICAELGOLFSANNA'  where idOrden  = '5CE403A2-C857-497B-9978-7D5D399BAC7F'
Update Orden set idPaciente = '64090620-2644-4D3A-801C-5AF1DD913CFF'  where idOrden  = 'FB88240B-AA9B-4823-851C-57A079DD291C'
Update OrdenExamen set fechaIngreso= '13/03/2021',  fechaValidado = '13/03/2021' where idOrdenExamen = '6E9C34D7-AD4A-4937-AFA2-A1260A9AD1AD'
-- select * from tipoMuestra where nombre like '%Orofaringeo%' 281
-- select * from material where idTipoMuestra = 281 --387
Update OrdenExamen set idTipoMuestra = 281 where idOrdenExamen = 'B1A80265-D11B-4D54-B8AB-CDD2952CC205'
Update OrdenMaterial set idMaterial = 387 where idOrdenMaterial = '0AFD1451-6530-4364-BAFE-93E1E3582546'
Update OrdenMuestra set  idTipoMuestra = 281  where idOrdenMuestra = '3A7DAD67-57D4-466A-8B0D-FCD5AE593215'

Update OrdenMuestraRecepcion set fechaRecepcion = '13/03/2021', fechaEnvio = '13/03/2021',fechaRecepcionP = '13/03/2021',FechaValidarMuestra= '13/03/2021' where idOrdenExamen = '6E9C34D7-AD4A-4937-AFA2-A1260A9AD1AD'

--VILCHEZ , 
declare @numeroinforme int
declare @idOrden uniqueidentifier, @idOrdenExamen uniqueidentifier, @idOrdenREsultado uniqueidentifier;
set @idOrden = '624C7467-BDD7-4A86-9254-F697B8B8B322';
set @idOrdenExamen = 'B3F7DFC0-6545-4AC7-AE0F-78B2B2171405'
set @idOrdenResultado = '257BD5E0-215D-44A3-BECF-0EA3E4269252';
Declare @nrosecuencia int = (select Max(nrosecuencia) + 1 from Informe where idOrden= @idOrden and idOrdenExamen = @idOrdenExamen);
Select @numeroinforme = Max(numeroinforme) + 1 from informe
--Insert into Informe 
--select @idOrden,@idOrdenExamen,@numeroinforme,GETDATE(),72, @nrosecuencia, null;
--
SI NO SE CAMBIA EL RESULTADO SE MANDA UPDATE, SI EL RESULTADO CAMBIÓ SE MANDA UN INSERT  SUMANDO EL IDSECUEN
--
Update OrdenResultadoAnalito 
set observacion = 'Este informe corregido reemplaza al informe de resultados N° 3575661 donde se corrigió el tipo de muestra primaria.', idSecuen = @nrosecuencia
where idOrdenResultadoAnalito = @idOrdenResultado
-- select * from HisPaciente
Insert into HisPaciente
select idPaciente,
codificacion,
apellidoPaterno,
apellidoMaterno,
nombres,
genero,
fechaNacimiento,
tipoDocumento,
nroDocumento,
idUbigeoReniec,
direccionReniec,
idUbigeoActual,
direccionActual,
telefonoFijo,
celular1,
celular2,
correoElectronico,
ocupacion,
tipoSeguroSalud,
otroSeguroSalud,
estatus,
estado,
fechaRegistro,
idUsuarioRegistro,
mcaDatoTutor,
celular3,
latitud,
longitud,idPais from paciente where 
idPaciente = 'F5FD2C53-E9CD-4B8C-915E-B97DE2349897'
nroDocumento = '002148857' 

select * from paciente where nroDocumento = '230107090834'
select * from ListaDetalle

--
Insert into HisOrden 
		select 
				idOrden,
				idEstablecimiento,
				idProyecto,
				idPaciente,
				idAnimal,
				idCepaBancoSangre,
				codigoOrden,
				nroOficio,
				solicitante,
				observacion,
				fechaSolicitud,
				estatus,
				estado,
				fechaRegistro,
				idUsuarioRegistro,
				idSolicitante,
				tipoO,
				estadoEdicion,
				fechaRecepcionRomINS,
				fechaReevaluacionFicha,
				idEstablecimientoEnvio
		from Orden where idORden = '07868245-D16B-4C3C-B9DF-2D4610DE5031'
--

		Hola Sonia, porfa modifiquen el reporte de resultado del paciente Eric Salom Oropeza, Carnet Extranjería 002127233
'D8B30FD7-A622-4BA0-B9C2-1E89148B71B1'
'0DBE401A-5FC1-44C8-8A8C-5AC7ACD4B10C'
'FDD12789-0E36-4330-9FB5-6CFCFA2297FD'
'0BD22617-0707-4517-88FA-835A3FF1CA27'
'4D861C18-943A-4D87-B2CF-8E1CF7C9378B'
'A1E2E45B-4B7F-4321-8F9C-DDF03047E358'
--
select * from HisOrden
select * from HisOrdenDatoClinico
select * from HisOrdenMaterial
select * from HisOrdenMaterial
select * from HisOrdenMuestra
select * from HisOrdenMuestraResultadoRechazo

select *from HistUsuario
select *from HistUsuarioAreaProcesamiento
select *from HistUsuarioEnfermedadExamen
select *from HistUsuarioRol
select *from HistUsuarioEstablecimiento
select *from Hist




select * from examen where nombre like '%sars%'
select * from analito where idanalito = 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B'
select * from examenanalito where idexamen = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'
select * from ExamenMetodo where idexamen = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'
201031160247

select * from listadetalle
select * from orden where idorden = '0599507E-A521-4D66-85CA-668C8E7CDBA9'
select * from hisorden where idorden = '55B1FAA6-6A82-4662-A7EE-9731AA1A278B2'

select * from hisorden where  idOrden  = ''
'1177430'
select * from ordenmuestra where idOrdenMuestra = 'BF76AFEA-1DD2-4E70-854F-3AC3A3E1BE82'

G657389479
G57389479

APELLIDO PATERNO : QIAN
NOMBRE: WEIYONG
MANRIQUE VILLANUEVA NATALI REYNA


select * from usuario where idusuario = 2739
select * from paciente where nroDocumento in ('')
select * from paciente where apellidoPaterno = 'BELLO' AND apellidoMaterno= 'RODRIGUEZ'
Update paciente set nrodocumento = '' where nroDocumento in ('43658009')
select * from HisPaciente where nroDocumento in ('116065797')
select * from Establecimiento where codigoUnico = '00005935' and estado = 1



select * from ORDEN where codigoOrden = '00R16ACJ075'
select * from establecimiento where codigoUnico = '00009012'
select * from MuestraCodificacion where idEstablecimiento = 22212
select * from MuestraCodificacion where codificacion = '00R16ACJ075'
 
select * from ordenmuestra where idMuestraCod = '1B9AF4D4-8707-4FB5-975E-49768E3BC3AD'
select * from orden where idOrden = '846DA909-9BCB-4A4B-B9E1-655044D999C2'
select * from ORDEN where idPaciente = '3CD97A2E-F477-4256-9D80-EEED087A04E6'
select * from paciente where idPaciente = 'C6E06382-F833-4107-BE90-E16AA714EF00'
select * from paciente where apellidoPaterno = 'leon' and apellidoMaterno ='LORIA'
select * from UbigeoPaciente where idUbigeo = '140115'
1	Masculino
2	Femenino
select * from orden where idOrden = 'F91391A3-F3E9-416A-929A-915826F0E0FB'

--uPDATE paciente SET nombres = 'HERIC ALEXANDER' where idPaciente = 'A0411AE9-DB11-43C2-B6A8-597341EB65A9'

select o.codigoOrden, mc.codificacion,ora.*,
oe.*
from Orden o
inner join ordenMuestra om on o.idOrden = om.idOrden
inner join ordenexamen oe on o.idOrden = oe.idorden
inner join OrdenResultadoAnalito ora on ora.idordenExamen = oe.idordenExamen
inner join muestracodificacion mc on om.idMuestraCod = mc.idMuestraCod
where codificacion in ('ISLESADUVR')




select * from Establecimiento where nombre like '%diris%'
select * from establecimiento where codigoUnico = '00028025' and estado = 1 
/*Cambio masivo*/
DECLARE @idOrden uniqueidentifier
declare cCursor CURSOR
FOR
select o.idorden --, o.codigoOrden
from Orden o
inner join ordenMuestra om on o.idOrden = om.idOrden
inner join muestracodificacion mc on om.idMuestraCod = mc.idMuestraCod
where o.codigoOrden in ('02698AAO211','06249AAX160')
--o.idOrden in ('293F4F99-EE10-4DF9-B078-1922E69BD5EC')
--codificacion in ('ISLESADUVR')

--
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @idOrden
WHILE @@FETCH_STATUS = 0
    BEGIN   
		
		declare @numeroinforme int
		declare @idOrdenExamen uniqueidentifier, @idOrdenResultado uniqueidentifier, @nroInforme varchar(20);
		--
		--Insert into HisOrden 
		--select 
		--		idOrden,
		--		idEstablecimiento,
		--		idProyecto,
		--		idPaciente,
		--		idAnimal,
		--		idCepaBancoSangre,
		--		codigoOrden,
		--		nroOficio,
		--		solicitante,
		--		observacion,
		--		fechaSolicitud,
		--		estatus,
		--		estado,
		--		fechaRegistro,
		--		idUsuarioRegistro,
		--		idSolicitante,
		--		tipoO,
		--		estadoEdicion,
		--		fechaRecepcionRomINS,
		--		fechaReevaluacionFicha,
		--		idEstablecimientoEnvio
		--from Orden where idOrden = @IdOrden
		----select * from establecimiento where codigoUnico ='00006208'
		--Update Orden set codigoOrden = dbo.Fn_GenerarCodigoPorEstablecimiento(@idEstab), idEstablecimiento = @idEstab  where idOrden = @IdOrden
		--
		select top 1 @idOrdenExamen = idOrdenExamen, @nroInforme = convert(varchar(20),numeroInforme) 
		from Informe with (nolock) where idOrden = @IdOrden;
		select top 1 @idOrdenResultado = idOrdenResultadoAnalito from OrdenResultadoAnalito with (nolock) where idOrdenExamen = @idOrdenExamen;
		--
		if Exists(select 1 from Informe where idOrden= @idOrden and idOrdenExamen = @idOrdenExamen)
		Begin
			print '1'
			Declare @nrosecuencia int = (select Max(isnull(nrosecuencia,0)) + 1 from Informe where idOrden= @idOrden and idOrdenExamen = @idOrdenExamen);
			Select @numeroinforme = Max(numeroinforme) + 1 from informe
			--
			--print @numeroinforme
			--print @idOrdenExamen
			--print @idOrdenResultado
			--print @IdOrden
			Insert into Informe 
			select @idOrden,@idOrdenExamen,@numeroinforme,GETDATE(),72, @nrosecuencia, null;
			--
			Update OrdenResultadoAnalito 
			set observacion = 'Este informe corregido reemplaza al informe de resultados N° '+ @nroInforme +' donde se corrige el tipo de muestra primaria.', idSecuen = @nrosecuencia
			where idOrdenResultadoAnalito = @idOrdenResultado
			--select @numeroinforme,@idOrdenExamen,@idOrdenResultado,@nroInforme,@idOrden,@nrosecuencia
			--
		End
        FETCH NEXT FROM cCursor INTO @idOrden;
    END;
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--
--eDICION  DE VARIAS ORDENES PACIENTE
DECLARE @idOrden uniqueidentifier
declare cCursor CURSOR
FOR
select o.idorden
from Orden o
where o.codigoOrden in ('06226AAB862','06252AAF394','13972ABD779','13972ABD763','13972ABD765','13972ABD780','13972ABD772','13972ABD775','13972ABD776')


OPEN cCursor;
FETCH NEXT FROM cCursor INTO @idOrden
WHILE @@FETCH_STATUS = 0
    BEGIN   
		
		declare @numeroinforme int
		declare @idOrdenExamen uniqueidentifier, @idOrdenResultado uniqueidentifier, @nroInforme varchar(20);
		--
		
		if Exists(select 1 from Informe where idOrden= @idOrden)
		Begin
		--
		    select top 1 @idOrdenExamen = idOrdenExamen, @nroInforme = convert(varchar(20),numeroInforme) from Informe with (nolock) where idOrden = @IdOrden;
			select top 1 @idOrdenResultado = idOrdenResultadoAnalito from OrdenResultadoAnalito with (nolock) where idOrdenExamen = @idOrdenExamen;
		--
			print '1'
			Declare @nrosecuencia int = (select Max(isnull(nrosecuencia,0)) + 1 from Informe where idOrden= @idOrden and idOrdenExamen = @idOrdenExamen);
			Select @numeroinforme = Max(numeroinforme) + 1 from informe
			--
			--print @numeroinforme
			--print @idOrdenExamen
			--print @idOrdenResultado
			--print @IdOrden
			Insert into Informe 
			select @idOrden,@idOrdenExamen,@numeroinforme,GETDATE(),72, @nrosecuencia, null;
			--
			Update OrdenResultadoAnalito 
			set observacion = 'Este informe corregido reemplaza al informe de resultados N° '+ @nroInforme +' donde se corrige la fecha de toma de muestra', idSecuen = @nrosecuencia
			where idOrdenResultadoAnalito = @idOrdenResultado
			--select @numeroinforme,@idOrdenExamen,@idOrdenResultado,@nroInforme,@idOrden,@nrosecuencia
			--
		End
        FETCH NEXT FROM cCursor INTO @idOrden;
    END;
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;




--select o.idorden from Orden o
--inner join ordenMuestra om on o.idOrden = om.idOrden
--inner join muestracodificacion mc on om.idMuestraCod = mc.idMuestraCod
--where codificacion in (
--'00R16ADLOT',	
--'00R16ADLOU',	
--'00R16ADLOV',	
--'00R16ADLOW',	
--'00R16ADLOX',	
--'00R16ADLOY',	
--'00R16ADLOZ',	
--'00R16ADLPA'	)


Insert into HisOrden 
select 
		idOrden,
		idEstablecimiento,
		idProyecto,
		idPaciente,
		idAnimal,
		idCepaBancoSangre,
		codigoOrden,
		nroOficio,
		solicitante,
		observacion,
		fechaSolicitud,
		estatus,
		estado,
		fechaRegistro,
		idUsuarioRegistro,
		idSolicitante,
		tipoO,
		estadoEdicion,
		fechaRecepcionRomINS,
		fechaReevaluacionFicha,
		idEstablecimientoEnvio
from Orden where idORden = '8B8A280A-2049-444D-8102-5DBF1603FF6E'
		--
Update Orden set idEstablecimiento = 991  where idOrden  = '0FA89A1B-5E75-4822-B0A1-ED1E6E5FB4C6'


insert into HisOrdenMaterial
select  idOrdenMaterial,
idorden,
idordenmuestra,
idOrdenExamen,
idMaterial,
idLaboratorio,
tipo,
fechaenvio,
horaEnvio,
cantidad,
volumenMuestraColectada,
noPrecisaVolumen,
estatus,
estado,
fechaRegistro,
fechaEdicion,
72
from OrdenMaterial where  idOrdenMaterial = '9B3908B3-3EDC-4B24-A6E5-720CD026C70D'

Insert into HisOrdenExamen
select 
idOrdenExamen,
idOrden,
idEnfermedad,
idTipoMuestra,
idExamen,
idExamenMetodo,
conforme,
motivoNoConforme,
ingresado,
fechaIngreso,
idUsuarioIngreso,
fechaIngEdicion,
idUsuarioIngEdicion,
validado,
fechaValidado,
idUsuarioValidado,
fechaValEdicion,
idUsuarioValEdicion,
estatusE,
estatus,
estado,
estatusSol,
fechaSol,
observaSol,
idUsuarioSol,
fechaNoConforme,
codigoExamen,
fechaAgregaExamen,
idusuarioAgregaExamen,
FechaSiembraCultivo,
idUsuarioRegistroSiembra,
idUsuarioAprobacion,
fechaAprobacion,
idPlataforma,
Activo,
idproyecto,
valorct,
getdate(),
72
from OrdenExamen where idORdenExamen = 'F0248645-1726-4444-8C30-6261780E4642'


insert into HisOrdenMuestra
select 
idOrdenMuestra,
idOrden,
idTipoMuestra,
idProyecto,
idMuestraCod,
fechaColeccion,
horaColeccion,
numero,
seriado,
estatus,
estado,getdate(),72
from OrdenMuestra where idOrdenMuestra in 
(
'26CB4625-1378-4691-A937-135C21A45737',
'6C142CFE-1FA6-45BC-AF5B-8E0F602962C2',
'FD54DC06-71AF-4516-817B-E6DF49DF903C',
'95B8FF50-7101-4B0C-BB31-EBBF14344977',
'1733F165-CC3E-4540-B55F-C8E4771342DD',
'0DA7631C-B73C-4CFF-8021-EBDBF204EE63',
'413AB509-8C11-4ABF-8C6C-36852399F467',
'AB5CFEBF-3735-46BA-97AE-F010D34FFB9F',
'1F1BB144-9DB7-46F7-B6BA-887F70FC9BCC',
'E5F29E9D-2030-4C82-8D33-90DF0C8F83E2',
'96881DBA-05A4-4B3B-9878-8E8A4245BBE7',
'489A0181-6070-42C1-A09C-D83811AE09AA',
'83E23EDA-B845-4765-AEAB-453FE9B7C77D',
'2240AC15-4461-41EA-999E-EF45848938F8',
'CD6F7387-3E5C-4134-9EDE-F1E059EFFE76',
'8FB96257-06A3-458C-B27F-F289F4584A89',
'E5EEA63A-6169-49C4-9897-62789A3DE99F',
'629ED00C-0451-4829-A1E2-AC1441FC414B')

select * from menu where idMenuPadre = 37
insert into menu  
select 137,'Consulta Resultados EsSalud-Sede Central','Consulta EsSalud','/Paciente/ConsultaOrdenResultadoPaciente/ConsultaResultadosEssalud',37,100,1,getdate(),72,null,null,null

Update Menu set url = '/Paciente/ConsultaExternaResultadoPacienteEsSalud' where idMenu = 137
select * from 
pacienteEsSalud ps
inner join paciente p on ps.NroDocumento = p.nroDocumento

select * from orden where idPaciente = '25B86F11-3F00-4295-A272-578C43C5B881'


pNLS_SolicitanteByIdSolicitante

  
SELECT * FROM Solicitante WHERE codigocolegio = '89867'
Update Solicitante set idEstablecimiento =   where IdSolicitnte = 39454
select * from Establecimiento where nombre like '%dos de mayo%' and estado = 1

Insert into Solicitante
Select 46865,	'89867',	'JOSÉ A.',	'SANTOS	VILLANUEVA',	NULL	,2128	,NULL	,1	,NULL	,getdate(),	72,	NULL,null	,1
from Solicitante where IdSolicitnte = '46865'

Update  Solicitante set estado = 0 where IdSolicitnte = '39454'

Update Orden set solicitante = 46865 where idOrden = '8B8A280A-2049-444D-8102-5DBF1603FF6E'