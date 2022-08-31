pNLI_OrdenMaterial


-- sp_helptext 'pNLI_OrdenMaterial'  
  
  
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
  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 --  
    DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier  
    DECLARE @contador int  
  
    SET NOCOUNT ON  
    SET @newIdOrdenMaterial = NEWID()  
    SET @contador = 0  
  
if not exists(select 1 from OrdenMaterial With (Nolock)  
               where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial   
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
   (@newIdOrdenMuestraRecepcion,@newIdOrdenMaterial,@idOrden,@GETDATE,@GETDATE,  
   @idLaboratorio,@idUsuarioRegistro,@idLaboratorio,2,@estatusOrdenMuestraRecepcion,@fechaEnvio,@horaEnvio)  
   SET @contador = @contador +1;  
   --CONTINUE  
  END  
 END  
END  
ELSE  
BEGIN  
 select @newIdOrdenMaterial=IdOrdenMaterial from OrdenMaterial  With (Nolock)  
 where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial and idLaboratorio=@idLaboratorio and tipo=@tipo  
  
 UPDATE OrdenMaterial SET fechaedicion=@GETDATE,idUsuarioEdicion=@idUsuarioRegistro,fechaEnvio=@fechaEnvio,horaEnvio=@horaEnvio,  
 cantidad=@cantidad,volumenMuestraColectada=@volumenMuestraColectada,noPrecisaVolumen=@noPrecisaVolumen,estatus=@estatus  
 where idorden=@idOrden and idOrdenMuestra=@idOrdenMuestra and idOrdenExamen=@idOrdenExamen and idMaterial=@idMaterial and idLaboratorio=@idLaboratorio and tipo=@tipo  
   
 UPDATE OrdenMuestraRecepcion  
 SET fechaRecepcion=@GETDATE,horaRecepcion=@GETDATE,idLaboratorioOrigen=@idLaboratorio,idUsuarioRegistro=@idUsuarioRegistro,  
 idLaboratorioDestino=@idLaboratorio,fechaEnvio=@fechaEnvio,horaEnvio=@horaEnvio,Estatus=@estatusOrdenMuestraRecepcion  
 WHERE idOrden=@idOrden and idOrdenMaterial=@newIdOrdenMaterial  
END  
END  
  
  
/*Datos SisCovid
Concexion: 200.123.21.198
BD: NetLab_Consultas
*/

VPN pin directo al chayna
enivar paquete de informacion que va directo al servidro de chayna.
select * from Establecimiento where codigoUnico ='00006134'
select * from [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
select count(1) from [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularCovid]
select distinct convResultado from PruebaMolecularCovid

drop table [CHAYNA_INS].[BD_INS_PCR].[PruebaMolecularSiscovidNetLab] 
insert into [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
           ([CodigoMuestra]     ,[Nombres]) values('00012AAABB','juan jose')
Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set apellidoPaterno = 'Muga' where codigoMuestra = '00012AAABB'

Alter table [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab] drop column [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab].[laitutd]
sp_rename '[CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab].laitutd', 'latitud', 'COLUMN';
INSERT INTO [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
           ([CodigoMuestra]
           ,[Nombres]
           ,[ApellidoPaterno]
           ,[ApellidoMaterno]
           ,[FechaNacimiento]
           ,[TipoDocumento]
           ,[NroDocumento]
           ,[SexoBiologico]
           ,[Etnia]
           ,[PaisNacimiento]
           ,[TipoSeguro]
           ,[Celular]
           ,[email]
           ,[TipoResidencia]
           ,[Direccion_Actual]
           ,[Ubigeo_Actual]
           ,[UbigeoReniec]
           ,[DireccionReniec]
           ,[laitutd]
           ,[longitud]
           ,[laitutdReniec]
           ,[longitudReniec]
           ,[PersonalSalud]
           ,[Profesion]
           ,[Sintomas]
           ,[FechaSintomas]
           ,[FechaNotificacion]
           ,[f200_Profesion]
           ,[InformacionPruebas]
           ,[Hospitalizado]
           ,[Temperatura]
           ,[Signos]
           ,[CondicionComorbilidad]
           ,[Viaje14dias]
           ,[ContactoConfirmado]
           ,[DatoLaboratorio]
           ,[Contactos]
           ,[Inv_TipoDoc]
           ,[Inv_NroDocumento]
           ,[Inv_Nombre]
           ,[Inv_ApellidoPaterno]
           ,[Inv_ApellidoMaterno]
           ,[Observacion]
           ,[Procedencia]
           ,[Clasificacion_Asintomatico]
           ,[Clasificacion_Leve]
           ,[Clasificacion_Moderado]
           ,[Clasificacion_Severo]
           ,[fechaInicioSintomas]
           ,[CondicionRiesgo]
           ,[TipoMuestra]
           ,[RESULTADO]
           ,[EESS_ORIGEN]
           ,[RENIPRES_TEMP]
           ,[Ejecutor_TipoDoc]
           ,[Ejecutor_NroDoc]
           ,[Ejecutor_Nombres]
           ,[FechaResultado]
           ,[HoraResultado]
           ,[ESTADO]
           ,[ObservacionGeneral])
     VALUES
           (<CodigoMuestra, varchar,>
           ,<Nombres, varchar,>
           ,<ApellidoPaterno, varchar,>
           ,<ApellidoMaterno, varchar,>
           ,<FechaNacimiento, datetime,>
           ,<TipoDocumento, int,>
           ,<NroDocumento, varchar,>
           ,<SexoBiologico, int,>
           ,<Etnia, int,>
           ,<PaisNacimiento, int,>
           ,<TipoSeguro, int,>
           ,<Celular, varchar,>
           ,<email, varchar,>
           ,<TipoResidencia, int,>
           ,<Direccion_Actual, varchar,>
           ,<Ubigeo_Actual, varchar,>
           ,<UbigeoReniec, varchar,>
           ,<DireccionReniec, varchar,>
           ,<laitutd, varchar,>
           ,<longitud, varchar,>
           ,<laitutdReniec, varchar,>
           ,<longitudReniec, varchar,>
           ,<PersonalSalud, int,>
           ,<Profesion, int,>
           ,<Sintomas, varchar,>
           ,<FechaSintomas, datetime,>
           ,<FechaNotificacion, datetime,>
           ,<f200_Profesion, int,>
           ,<InformacionPruebas, varchar,>
           ,<Hospitalizado, char,>
           ,<Temperatura, varchar,>
           ,<Signos, varchar,>
           ,<CondicionComorbilidad, varchar,>
           ,<Viaje14dias, char,>
           ,<ContactoConfirmado, char,>
           ,<DatoLaboratorio, varchar,>
           ,<Contactos, varchar,>
           ,<Inv_TipoDoc, int,>
           ,<Inv_NroDocumento, varchar,>
           ,<Inv_Nombre, varchar,>
           ,<Inv_ApellidoPaterno, varchar,>
           ,<Inv_ApellidoMaterno, varchar,>
           ,<Observacion, varchar,>
           ,<Procedencia, varchar,>
           ,<Clasificacion_Asintomatico, char,>
           ,<Clasificacion_Leve, char,>
           ,<Clasificacion_Moderado, char,>
           ,<Clasificacion_Severo, char,>
           ,<fechaInicioSintomas, datetime,>
           ,<CondicionRiesgo, varchar,>
           ,<TipoMuestra, int,>
           ,<RESULTADO, varchar,>
           ,<EESS_ORIGEN, varchar,>
           ,<RENIPRES_TEMP, int,>
           ,<Ejecutor_TipoDoc, int,>
           ,<Ejecutor_NroDoc, varchar,>
           ,<Ejecutor_Nombres, varchar,>
           ,<FechaResultado, datetime,>
           ,<HoraResultado, varchar,>
           ,<ESTADO, int,>
           ,<ObservacionGeneral, varchar,>)
GO

drop table PruebaMolecularSiscovidNetLab;
--
Create Table PruebaMolecularSiscovidNetLab
(
CodigoMuestra	varchar(10),
Nombres	varchar(100),
ApellidoPaterno	varchar(100),
ApellidoMaterno	varchar(100),
FechaNacimiento	datetime,
TipoDocumento	int,
NroDocumento	varchar(20),
SexoBiologico	int,
Etnia	int,
PaisNacimiento	int,
TipoSeguro	int,
Celular	varchar(20),
email	varchar(100),
TipoResidencia	int,
Direccion_Actual	varchar(300),
Ubigeo_Actual	varchar(8),
UbigeoReniec	varchar(8),
DireccionReniec	varchar(300),
latitud	varchar(20),
longitud	varchar(20),
latitudReniec	    varchar(20),
longitudReniec	varchar(20),
PersonalSalud	int,
Profesion	int,
Sintomas	varchar(max),
FechaSintomas	datetime,
FechaNotificacion	datetime,
f200_Profesion	int,
InformacionPruebas	varchar(max),
Hospitalizado	char(1),
Temperatura	varchar(5),
Signos	varchar(max),
CondicionComorbilidad	varchar(max),
Viaje14dias	char(1),
ContactoConfirmado	char(1),
DatoLaboratorio	varchar(max),
Contactos	varchar(max),
Inv_TipoDoc	int,
Inv_NroDocumento	varchar(20),
Inv_Nombre	varchar(100),
Inv_ApellidoPaterno	varchar(100),
Inv_ApellidoMaterno	varchar(100),
Observacion	varchar(300),
Procedencia	varchar(50),
Clasificacion_Asintomatico	char(1),
Clasificacion_Leve	char(1),
Clasificacion_Moderado	char(1),
Clasificacion_Severo	char(1),
fechaInicioSintomas	datetime,
CondicionRiesgo	varchar(max),
TipoMuestra	int,
fechaColeccion datetime,
horaColeccion time,
UsuarioTomaMuestra varchar(200),
RenipressTomaMuestra varchar(8),
RESULTADO	varchar(10),
EESS_ORIGEN	varchar(100),
RENIPRES_TEMP	int,
Ejecutor_TipoDoc	int,
Ejecutor_NroDoc	varchar(20),
Ejecutor_Nombres	varchar(200),
FechaResultado	datetime,
HoraResultado	varchar(5),
estado	int,
ObservacionGeneral	varchar (200),
PRIMARY KEY (CodigoMuestra))


select * from [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]

Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab] set estado = 0 where codigoMuestra in ('05885AAFMC','05885AAFMD','05885AAFME','05885AAFMG')


Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set 
RESULTADO        = 'NEGATIVO',
Ejecutor_TipoDoc = 1,
Ejecutor_NroDoc  = '43699165',
Ejecutor_Nombres = 'Juan Muga Rivera',
FechaResultado	 = convert(date,getdate()),
HoraResultado	 = substring(convert(varchar(5),convert(time,getdate())),1,5),
ESTADO = 1
where codigoMuestra in('06134AAAFA','06134AAAFE','06134AAAGB','06134AAAGD')



Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set 
ESTADO = 3,
ObservacionGeneral= 'Codigo de muestra inexistente'
where codigoMuestra = 'ABCDR12341'


Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set 
ESTADO = 0,
Resultado = 'POSITIVO',
Ejecutor_TipoDoc = 1,
Ejecutor_NroDoc= '43699165',
Ejecutor_Nombres = 'Juan Muga Rivera',
fechaResultado = getdate()
where estado = 1


Select * from MuestraCodificacion where codificacion in('05885AAFMC','05885AAFMD',
'05885AAFME','05885AAFMG','05885AAFMH','05885AAFMI','05885AAFMJ','05885AAFMK','06134AAAFE')

select * from usuario where idUsuario = 3801
select substring(convert(varchar(5),convert(time,getdate())),1,5)

select * from solicitudMTV
select * from establecimiento where codigoUnico = '00005885'
exec pNLS_DatoSisCovid
Create Procedure pNLS_DatoSisCovid
as
select 
CodigoMuestra,
Nombres,
ApellidoPaterno,
ApellidoMaterno,
FechaNacimiento,
TipoDocumento,
NroDocumento,
SexoBiologico,
Etnia,
PaisNacimiento,
TipoSeguro,
Celular,
email,
TipoResidencia,
Direccion_Actual,
Ubigeo_Actual,
UbigeoReniec,
DireccionReniec,
latitud,
longitud,
latitudReniec,
longitudReniec,
PersonalSalud,
Profesion,
Sintomas,
FechaSintomas,
FechaNotificacion,
f200_Profesion,
InformacionPruebas,
Hospitalizado,
Temperatura,
Signos,
CondicionComorbilidad,
Viaje14dias,
ContactoConfirmado,
DatoLaboratorio,
Contactos,
Inv_TipoDoc,
Inv_NroDocumento,
Inv_Nombre,
Inv_ApellidoPaterno,
Inv_ApellidoMaterno,
Observacion,
Procedencia,
Clasificacion_Asintomatico,
Clasificacion_Leve,
Clasificacion_Moderado,
Clasificacion_Severo,
fechaInicioSintomas,
CondicionRiesgo,
TipoMuestra,
fechaColeccion,
horaColeccion,
UsuarioTomaMuestra,
RenipressTomaMuestra,
RESULTADO,
EESS_ORIGEN,
RENIPRES_TEMP,
Ejecutor_TipoDoc,
Ejecutor_NroDoc,
Ejecutor_Nombres,
FechaResultado,
HoraResultado,
estado,
ObservacionGeneral
from [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab] with (nolock)
where estado = 0


PNLS_ValidaCodigoMuestra


CREATE Procedure PNLS_ValidaCodigoMuestra @codigoMuestra varchar(10) as 


Select count(1) from MuestraCodificacion where codificacion = @codigoMuestra and estado = 0



CREATE Procedure PNLS_DevuelveIdMuestraCod
@codigoMuestra varchar(10) 
as 
Select idMuestraCod 
from MuestraCodificacion 
where codificacion = @codigoMuestra 
and estado = 0