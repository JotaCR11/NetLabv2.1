select * from Trama
select * from TramaConfiguracion
select * from TramaDatos order by 1
select * from TramaLog

--Insert into TramaDatos
--select 'ORGIENTRAMA',null,3,'SISCOVID',NULL	,NULL	,NULL,1,getdate(),NULL	,NULL


VPN pin directo al chayna
enivar paquete de informacion que va directo al servidro de chayna.
select * from Establecimiento where codigoUnico ='00006134'
select * from Orden order by fechaRegistro desc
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
Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set 
Ubigeo_Actual        = '140104'
where estado =0



Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set 
ESTADO = 0
where codigoMuestra in ('05885AAFMC','05885AAFMD','05885AAFME','05885AAFMG','05885AAFMH','05885AAFMI')


Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set 
ESTADO = 1,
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

select * from examen where nombre like '%sars%'

exec pNLS_DatoSisCovid

  
Alter Procedure pNLS_DatoSisCovid  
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

select * from [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab] with (nolock)  

exec pNLS_DatoRegistradoSisCovid
Alter Procedure pNLS_DatoRegistradoSisCovid  
as  
select  distinct
CodigoMuestra
from [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab] with (nolock)  
where estado = 1

pNLS_EstablecimientoByTextoBusqueda
Paciente
Orden
OrdenExamen
OrdenMuestra
OrdenMaterial
OrdenMuestraRecepcion
OrdenDatoClinico

Alter Procedure interfazSisCovid_InsertOrden
@idEstablecimiento int,
@idPaciente uniqueidentifier,
@codigoOrden varchar(15),
@idsolicitante int,
@idEstablecimientoEnvio int
As
Declare @idOrden uniqueidentifier = NewId()
Declare @fecActual datetime = getdate()
--
Insert into Orden(idOrden,idEstablecimiento,idProyecto,idPaciente,codigoOrden,solicitante,
fechaSolicitud,estatus,estado,fechaRegistro,idUsuarioRegistro,tipoO,idEstablecimientoEnvio)
values(
@idOrden,
@idEstablecimiento,
1,
@idPaciente,
@codigoOrden,
@idsolicitante,
@fecActual,
1,
1,
@fecActual,
72,
0,
@idEstablecimientoEnvio
)
select @idOrden
--


Alter Procedure interfazSisCovid_InsertOrdenExamen
@idOrden uniqueidentifier,
@idTipoMuestra int,
@idExamen uniqueidentifier,
@codigoExamen varchar(12)
as
--
Declare @idOrdenExamen uniqueidentifier = NewId()
Declare @fecActual datetime = getdate()
Declare @idEnfermedad int = 1005680
--
Insert into OrdenExamen (idOrdenExamen, idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)
Values(
@idOrdenExamen,
@idOrden,
@idEnfermedad,
@idTipoMuestra,
@idExamen,
7,
1,
1,
@fecActual,
72,
0,
@codigoExamen,
1
)
Select @idOrdenExamen




Create Procedure interfazSisCovid_InsertOrdenMuestra
@idOrden uniqueidentifier,
@idTipoMuestra int,
@fechaColeccion date,
@horaColeccion time,
@idMuestraCod uniqueidentifier
as
--
Declare @idOrdenMuestra uniqueidentifier = NewId()
Declare @fecActual datetime = getdate()
--
Insert into OrdenMuestra (idOrdenMuestra,idOrden,idTipoMuestra,idProyecto,idMuestraCod,fechaColeccion,horaColeccion,numero,seriado,estatus,estado,fechaRegistro,idUsuarioRegistro,Activo)
values(
@idOrdenMuestra,
@idOrden,
@idTipoMuestra,
1,
@idMuestraCod,
@fechaColeccion,
@horaColeccion,
1,
0,
1,
1,
@fecActual,
72,1
)
select @idOrdenMuestra


Alter Procedure interfazSisCovid_InsertOrdenMaterial
@idOrden uniqueidentifier,
@idOrdenMuestra uniqueidentifier,
@idOrdenExamen uniqueidentifier,
@idTipoMuestra int
as
--
Declare @idOrdenMaterial uniqueidentifier = NewId()
Declare @fecActual datetime = getdate()
Declare @idMaterial int = (Select idMaterial from Material where idTipoMuestra = @idTipoMuestra and estado = 1)
--
Insert into OrdenMaterial (idOrdenMaterial,idOrden,idOrdenMuestra,idOrdenExamen,idMaterial,idLaboratorio,Tipo,fechaEnvio,horaEnvio,cantidad,volumenMuestraColectada,noPrecisaVolumen,estatus,estado,fechaRegistro,idUsuarioRegistro,Activo)
Values(
@idOrdenMaterial,
@idOrden,
@idOrdenMuestra,
@idOrdenExamen,
@idMaterial,
991,
1,
@fecActual,
Convert(time,@fecActual),
1,
'1.00',
0,
1,
1,
@fecActual,
72,1
)
--
Insert into OrdenExamenOrdenMuestra (idOrdenExamen,idOrdenMuestra,estatus,estado,fechaRegistro,idUsuarioRegistro)
Values(@idOrdenExamen,@idOrdenMuestra,1,1,@fecActual,72)
--
select @idOrdenMaterial


--


Create Procedure interfazSisCovid_InsertOrdenMuestraRecepcion
@idOrden		 uniqueidentifier,
@idOrdenMuestra  uniqueidentifier,
@idOrdenMaterial uniqueidentifier,
@idMuestraCod	 unie
as
--
Declare @idOrdenMuestraRecepcion uniqueidentifier = NewId()
Declare @fecActual datetime = getdate()
--
Insert into OrdenMuestraRecepcion (idOrdenMuestraRecepcion,idOrden,idOrdenMaterial,fechaRecepcion,horaRecepcion,idLaboratorioOrigen,idLaboratorioDestino,fechaEnvio,horaEnvio,estatusR,estatus,estado,fechaRegistro,idUsuarioRegistro,secuenObtencion)
values(
@idOrdenMuestraRecepcion,
@idOrden,
@idOrdenMaterial,
@fecActual,
Convert(time,@fecActual),
991,991,
@fecActual,
Convert(time,@fecActual),
2,
1,
1,
@fecActual,
72,
0)
--
Update MuestraCodificacion set estado = 1 where idMuestraCod = @idMuestraCod



pNLS_PacientesByDocumento
pINTS_Paciente
CREATE PROCEDURE interfazSisCovid_PacientesByDocumento 
@tipoDocumento int,        
@nroDocumento varchar(12)    
AS        
BEGIN        
 SET NOCOUNT ON        
 If @nroDocumento is not null --and len(@nroDocumento)>=7   
 Begin  
     Set @nroDocumento = LTrim(RTrim(@nroDocumento))  
  Select          
    p.idPaciente    
  From Paciente p With (nolock)  
  Where  p.nroDocumento = @nroDocumento  
    And p.tipoDocumento = @tipoDocumento  
 End  
END 

select * from ListaDetalle where idLista = 7
select * from examen where nombre like '%sars%'
select * from ExamenTipoMuestra where idexamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
select  *from TipoMuestra where idTipoMuestra in (select idTipoMuestra from ExamenTipoMuestra where idexamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B')

pNLS_UbigeoPacienteById

--sp_helptext pNLS_UbigeoPacienteById    
--Alter Table OrdenMuestraRecepcion add usuarioRom varchar(300) null    
--    
/*******************************************************************************          
Descripcion: Obtiene el ubigeo(departamento-Provincia-Distrito) por Id,          
Creado por: Terceros          
Fecha Creacion: 01/01/2017          
Modificacion: Se agegaron comentarios          
*******************************************************************************/          
CREATE PROCEDURE [dbo].[pNLS_UbigeoPacienteById]          
@idUbigeo varchar(6),         
@Descripcion varchar(300),       
@idUsuario int,      
@departamento varchar(500) OUTPUT,          
@provincia varchar(500) OUTPUT,          
@distrito varchar(500) OUTPUT          
AS          
BEGIN          
          
SET NOCOUNT ON          
--  
Declare @fechaActual datetime  
select @fechaActual = getdate()  
--  
If not exists (select 's' from UbigeoPaciente where idUbigeo = @idUbigeo)      
Begin      
 INSERT INTO UbigeoPaciente       
 SELECT @idUbigeo,@Descripcion,1,@fechaActual,@idUsuario,null,null      
End      
         
SELECT            
 @departamento =           
 (SELECT descripcion FROM UbigeoPaciente where idUbigeo = SUBSTRING(@idUbigeo,1,2)+'0000' ),           
 @provincia =          
 (SELECT descripcion FROM UbigeoPaciente where idUbigeo = SUBSTRING(@idUbigeo,1,4)+'00' ),          
 @distrito = descripcion           
FROM UbigeoPaciente u          
WHERE          
 u.idUbigeo = @idUbigeo          
END          

 descripcion like '%Lima%'
pINTI_Paciente
select * from UbigeoPaciente where idubigeo like '140%'
/*******************************************************************************          
Descripcion: Registra la información del paciente.          
Creado por:     
exec interfazSisCovid_InsertPaciente 'X','X','X',1,'01/01/2022',1,'12345678','150135','X','220113','X','123','123',0
SELECT *FROM paciente where idPaciente = '9CD779FD-6087-4E74-9968-E95D8CB89E6D'
*******************************************************************************/          
ALTER PROCEDURE interfazSisCovid_InsertPaciente      
@apellidoPaterno varchar(500),          
@apellidoMaterno varchar(500),          
@nombres varchar(500),          
@genero int,          
@fechaNacimiento date,          
@tipoDocumento int,          
@nroDocumento varchar(50),          
@idUbigeoActual varchar(10),          
@direccionActual varchar(2000),     
@idUbigeoReniec varchar(10),          
@direccionReniec varchar(2000),      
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
idUbigeoReniec,direccionReniec
--,idUbigeoActual,direccionActual
,celular1,correoElectronico,          
estatus,estado,idUsuarioRegistro,FECHAREGISTRO)          
VALUES          
(@NewIdPaciente,UPPER(rtrim(ltrim(@apellidoPaterno))),UPPER(rtrim(ltrim(@apellidoMaterno))),UPPER(rtrim(ltrim(@nombres))),          
@genero,@fechaNacimiento,@tipoDocumento,rtrim(ltrim(@nroDocumento)),  
@idUbigeoReniec,rtrim(ltrim(@direccionReniec)),
--,@idUbigeoActual,rtrim(ltrim(@direccionActual)),  
@celular1,UPPER(rtrim(ltrim(@correoElectronico))),          
0,0,@idUsuarioRegistro,@fechaActual);    
--    
Select @newIdPaciente    
--    
END 

select * from Pais
select * from ubigeopaciente where idUbigeo = '220113'



  
/*******************************************************************************                
Descripcion: Obtiene informacion del establecimiento del usuario logeado.                
Creado por: Terceros                
Fecha Creacion: 01/01/2017          
Modificacion: Se agegaron comentarios.     
  @tipo = 1 Origen  
    2 Envio  
exec pNLS_EstablecimientoByTextoBusqueda '5885',1  
exec pNLS_EstablecimientoByTextoBusqueda 'diris',1  
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLS_EstablecimientoByTextoBusqueda]  
@textoBusqueda varchar(50),                
@idUsuario int                
AS                
BEGIN                
SET NOCOUNT ON                     
 --              
 DECLARE @Texto varchar(8)    
 DECLARE @tipo int   
 --               
 Set @Texto = (SELECT CASE WHEN ISNUMERIC(@textobusqueda  + 'e0') = 1 THEN dbo.fn_RetornarNumeros(@textobusqueda)              
        ELSE '' END)              
 --        
 set @tipo = @idUsuario   
 --print @Texto    
 --PRINT @TIPO  
 if Len(@Texto) > 0     
 Begin    
 --   
  SELECT e.IdEstablecimiento,e.Nombre,e.CodigoUnico,e.Direccion, e.clasificacion ,e.idLaboratorio as IdLabIns, e.ubigeo --,el.nombre       
  FROM EstablecimientoInfoCache e (nolock)             
  --inner join Establecimiento el on e.idEstablecimiento = el.idEstablecimiento --and el.idLaboratorio is null     
  left outer join EstablecimientoRanking r (nolock) on e.idEstablecimiento = r.idestablecimiento    
  WHERE e.codigounico = @Texto and e.estado = 1  and ((@tipo = 1 and e.idLaboratorio in (0,2)) or (@tipo != 1 and idLaboratorio is not null) )           
  --order by e.codigounico desc      
  order by r.ranking  
 --    
 End    
 Else    
 Begin    
  SELECT e.IdEstablecimiento,e.Nombre,e.CodigoUnico,e.Direccion, e.clasificacion ,e.idLaboratorio as IdLabIns, e.ubigeo --  ,el.nombre       
  FROM EstablecimientoInfoCache e (nolock)             
  --inner join Establecimiento el on e.idEstablecimiento = el.idEstablecimiento --and el.idLaboratorio is null  
  left outer join EstablecimientoRanking r (nolock) on e.idEstablecimiento = r.idestablecimiento            
  WHERE e.NombreEstablecimiento LIKE '%'+LTRIM(RTRIM(@textoBusqueda))+'%'  and ((@tipo = 1 and e.idLaboratorio in (0,2)) or (@tipo != 1 and idLaboratorio is not null) )           
    and e.estado = 1              
  --order by el.nombre asc      
  order by r.ranking  
 End    
           
END  


Create Procedure interfazSisCovid_UpdatePMSisCovid
@codigoMuestra varchar(12)
as

Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set estado = 1 where codigoMuestra = @codigoMuestra


pINTI_OrdenDatoClinico


CREATE Proc pINTI_OrdenDatoClinico    
(    
@idOrden uniqueidentifier,    
@idDato int,    
@idCategoriaDato int,    
@valorDatoClinico varchar(100),    
@valor int,    
@idUsuarioRegistro int    
)    
as    
Begin    
--    
Insert into OrdenDatoClinico    
select NEWID(),@idOrden,1005680,@idCategoriaDato,@idDato,0,@valor,null,null,1,getdate(),@idUsuarioRegistro,null,null,@valorDatoClinico    
--  
End


select * from DBO.fNLS_ResultadosJson('[{"2":"NO","3":"SI","4":"NO","5":"NO","6":"NO","7":"NO","8":"NO","9":"NO","10":"NO","11":"NO","15":"NO","12":"NO","13":"NO","14":"NO","desc_otra_condicion":""}]')

 SELECT * FROM  OPENJSON ( '{"2":"NO","3":"SI","4":"NO","5":"NO","6":"NO","7":"NO","8":"NO","9":"NO","10":"NO","11":"NO","15":"NO","12":"NO","13":"NO","14":"NO","desc_otra_condicion":""}' )  


 pINTI_Solicitante
   
CREATE PROCEDURE interfazSisCovid_InserSolicitante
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
 ( 0,      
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

select * from ListaDetalle
select * from Solicitante
ALTER PROCEDURE interfazSisCovid_InserSolicitante 
 @ApeMat varchar(100),      
 @ApePat varchar(100),      
 @Nombres varchar(100),    
 @idEstablecimiento int,      
 @numeroDni varchar(8)
AS      
BEGIN      
Declare @valor int;    
 INSERT INTO Solicitante ( CodigoColegio,      
        Nombres,      
        ApePat,      
        ApeMat,      
        idEstablecimiento,      
        numeroDNI,      
        idProfesion,    
        idUsuarioRegistro      
      
       )      
 VALUES      
 ( 0,      
  UPPER(LTRIM(RTRIM(@Nombres))),      
  UPPER(LTRIM(RTRIM(@ApePat))),      
  UPPER(LTRIM(RTRIM(@ApeMat))), 
  @idEstablecimiento,      
  @numeroDni,      
  0,      
  72      
 ) ;    
    
Select @valor      
END 

select * from Establecimiento where nombre like '%diresa%'

DIRISLSU	DIRIS LIMA SUR
DIRISLES	DIRIS LIMA ESTE
DIRISLCE	DIRIS LIMA CENTRO
DIRISLNO	DIRIS LIMA NORTE
05885AAFMC
select * from [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
exec interfazSisCovid_Resultado '05885AAFMC'
Alter Procedure interfazSisCovid_Resultado
@codigoMuestra varchar(12)
as
--
select distinct
Resultado = ora.convResultado,
Usuario =u.nombres + ' ' + u.apellidoPaterno + ' ' + u.apellidoMaterno,
fecResultado = oe.fechaValidado,
horaResultado = Convert(time,oe.fechavalidado),
EESS = (select CodigoUnico + ' - ' + NombreEstablecimiento from EstablecimientoInfoCache (nolock) where IdEstablecimiento = omr.idLaboratorioDestino ),
@codigoMuestra,
u.documentoIdentidad
from OrdenExamen   oe with (nolock) 
inner join usuario u  with (nolock)  on oe.idUsuarioValidado = u.idUsuario
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden   
where mc.codificacion = @codigoMuestra
and oe.estatusE = 11
and omr.estatusP = 6
and oe.estatusSol = 0
and oe.idEnfermedad = 1005680

drop procedure interfazSisCovid_UpdatePruebaMolecularSiscovidNetLab
Alter Procedure interfazSisCovid_UpdatePruebaMolecularSiscovidNetLab
@Resultado      varchar(20),
@Usuario        varchar(200),
@fecResultado   varchar(10),
@horaResultado  varchar(5),
@EESS			varchar(200),
@codigoMuestra  varchar(12),
@nroDocumento   varchar(20)
AS
declare @fechaRes datetime = Convert(datetime,@fecResultado)
Update [CHAYNA_INS].[BD_INS_PCR].[dbo].[PruebaMolecularSiscovidNetLab]
set 
ESTADO = 1,
Resultado = @Resultado,
Ejecutor_TipoDoc = 1,
Ejecutor_NroDoc= @nroDocumento,
Ejecutor_Nombres = @Usuario,
fechaResultado = @fechaRes,
--fechaResultado = getdate(),
horaResultado   = @horaResultado,
EESS_Origen = @EESS
where CodigoMuestra = @codigoMuestra

DIRIS LIMA NORTE
DIRIS LIMA SUR
DIRIS LIMA ESTE
DIRIS LIMA CENTRO

NORTE
SUR
ESTE
CENTRO
1
2
3
4


PNLS_ValidaCodigoMuestra


CREATE Procedure interfazSisCovid_ValidaCodigoMuestra 
@codigoMuestra varchar(10) 
as 

Select count(1) 
from 
Orden (nolock) o
inner join OrdenMuestra om (nolock) on o.idOrden = om.idOrden
inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
where mc.codificacion = @codigoMuestra


select * from listadetalle

8	0	NINGUNO
8	1	ESSALUD
8	2	SIS
8	3	EPS
8	4	POLICIAL
8	5	MILITAR