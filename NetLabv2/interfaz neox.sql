sp_helptext pINTS_Paciente
/*******************************************************************************            
Descripcion: Lista todos los pacientes por tipo de documento y nro de documento, 
RETORNANDO TODA LA INFORMACION DEL PACIENTE.          
Creado por: JUAN MUGA      
Fecha Creacion:      
*******************************************************************************/            
CREATE PROCEDURE pNLs_PacientetipoDocumento
@nroDocumento varchar(20) ,
@tipoDocumento int
AS            
BEGIN            
            
SET NOCOUNT ON            
            
SELECT isnull(idPaciente,'') 'idPaciente'  
FROM Paciente              
WHERE       
nroDocumento  = @nroDocumento      
      and tipodocumento = @tipodocumento
END 


sp_helptext pNLI_Paciente


--alter table Paciente add mcaDatoTutor int NULL      
--gO      
/*******************************************************************************          
Descripcion: Registra la información del paciente.          
Creado por: Terceros          
Fecha Creacion: 01/01/2017          
Modificacion: Se agegaron comentarios          
*******************************************************************************/          
CREATE PROCEDURE [dbo].[pNLI_Paciente]          
@apellidoPaterno varchar(500),          
@apellidoMaterno varchar(500),          
@nombres varchar(500),          
@genero int,          
@fechaNacimiento date,          
@tipoDocumento int,          
@nroDocumento varchar(50),          
@idUbigeoReniec varchar(10),          
@direccionReniec varchar(2000),          
@idUbigeoActual varchar(10),          
@direccionActual varchar(2000),          
@telefonoFijo varchar(20),          
@celular1 varchar(20),          
@celular2 varchar(20),          
@correoElectronico varchar(500),          
@ocupacion varchar(500),          
@tipoSeguroSalud int,          
@otroSeguroSalud  varchar(500),             
@estatus int,                   
@idUsuarioRegistro int,          
@mcaDatoTutor int,       
@idPais int,    
@newIdPaciente uniqueidentifier OUTPUT          
AS          
BEGIN          
          
SET NOCOUNT ON          
SET @NewIdPaciente = NEWID()      
     
     
if  [dbo].[fn_UsuarioActivo](@idUsuarioRegistro,1) > 0  
 Begin  
 INSERT INTO Paciente            
 (idPaciente,apellidoPaterno,apellidoMaterno,nombres,genero,fechaNacimiento,tipoDocumento,nroDocumento,            
 idUbigeoReniec,direccionReniec,idUbigeoActual,direccionActual,telefonoFijo,celular1,celular2,correoElectronico,            
 ocupacion,tipoSeguroSalud,otroSeguroSalud,estatus,estado,idUsuarioRegistro,FECHAREGISTRO,mcaDatoTutor,idPais)            
 VALUES            
 (@NewIdPaciente,UPPER(rtrim(ltrim(@apellidoPaterno))),UPPER(rtrim(ltrim(@apellidoMaterno))),UPPER(rtrim(ltrim(@nombres))),            
 @genero,@fechaNacimiento,@tipoDocumento,rtrim(ltrim(@nroDocumento)),@idUbigeoReniec,@direccionReniec,@idUbigeoActual,            
 rtrim(ltrim(@direccionActual)),@telefonoFijo,@celular1,@celular2,UPPER(rtrim(ltrim(@correoElectronico))),            
 UPPER(rtrim(ltrim(@ocupacion))),@tipoSeguroSalud,UPPER(rtrim(ltrim(@otroSeguroSalud))), @estatus,0,@idUsuarioRegistro,GETDATE(),@mcaDatoTutor,@idPais)            
  
 Insert into pacienteNominal  
 Select idPaciente,convert(varchar(10),fechaNacimiento,103),(isnull(apellidoPaterno,'') + ' ' + isnull(apellidoMaterno,'') + ', ' + isnull(nombres,'')),  
 ocupacion, ld1.glosa,nroDocumento, case when @genero = 1 then 'Masculino' else 'Femenino' end,  
 dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec),        
 dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec),        
 dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec),        
 dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual),        
 dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual),        
 dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual),      
 p.direccionReniec,      
 p.direccionActual  
 from Paciente p with (noLock)   
 inner join ListaDetalle ld1 with (noLock) on p.tipoDocumento = ld1.idDetalleLista and ld1.idLista = 7  
 where idPaciente = @NewIdPaciente  
 END     
End


select * from establecimiento where nombre like '%tahuantinsuyo%' and estado = 1

select * from enfermedad where nombre like '%no trans%'
select ex.* from
enfermedadexamen x
inner join 
examen ex on x.idExamen = ex.idExamen where idEnfermedad = 1005684
and x.estado = 1

select x.idExamen, ex.descripcion, tm.idTipoMuestra, tm.descripcion 
from
examentipomuestra x
inner join 
examen ex on x.idExamen = ex.idExamen 
inner join enfermedadexamen uex on
ex.idExamen = uex.idExamen
inner join tipomuestra tm on tm.idtipomuestra = x.idtipomuestra
where idEnfermedad = 1005684
and x.estado = 1




select * from usuario u
inner join usuarioestablecimiento ue on u.idUsuario = ue.idusuario
where idEstablecimiento = 1788

select * from establecimiento where idEstablecimiento = 1788
select * from tipomuestra where nombre like '%orina%'

COD_IPRESS	Estado_Meta	Sexo	ETAPA_VIDA	
CodigoRegistro (*)	Tipo_Intervencion (*)	Nombre_Examen	Lugar_Atencion	Fecha_Corte	Fecha_obtención	Cantidad
SI	NUEVO	SI	CÁLCULO	CÁLCULO	PRUEBA DE LABORATORIO	Se coloca el nombre del examen	NUEVO	FECHA DE RESULTADO	FECHA DE OBTENCIÓN DE LA MUESTRA	CÁLCULO
Create schema Bioquimica
drop table  Bioquimica.EnvioData
Create Table Bioquimica.EnvioData
(
id int identity (1,1),
cod_ipress varchar(8),
sexo  char(1),
etapa_vida varchar(30),
codigo_registro varchar(12),
tipo_intervencion varchar(30),
nombre_examen varchar(100),
resultado varchar(100),
lugar_atencion varchar(30),
fecha_obtencion datetime
)

insert into Bioquimica.EnvioData 
select 
'00005791',
'M',
'Jóvenes',
'99199,28',
'PRUEBA DE LABORATORIO',
'CREATININA',
'233',
'Intramural',
'08/05/2023'



select * from 



sp_helptext pNLI_MuestraRecepcionDengue

/*            
select * from analito  where idAnalito = '658DD06A-9D49-4539-A43B-5B72354041EA'                
select * from examen where idExamen  = 'AC902142-398F-4FF3-8D29-B353329F73F4'            
select * from examenAnalito where idExamen  = 'AC902142-398F-4FF3-8D29-B353329F73F4'            
          
select * from examen where nombre like '%ARN%'          
Datos Clinicos                
select * from establecimiento where nombre like '%ISKAY%'            
select * from dato where idDato >= 557 and idDato <= 571  and visible = 1            
select * from dato where prefijo ='Fecha de Inicio de Sintomas'            
select * from dato where idDato = 527            
select * from dato where idDato = 736            
select * from categoriaDato where nombre = 'Datos Clinicos Epidemiologicos - F200'            
select * from datocategoriadato where idCategoriaDato = 174            
557 Tos            
562 Malestar general            
564 Nauseas/Vomitos            
565 Cefalea            
select * from ListaDato where idListaDato = 80            
select * from Lista where idListaDato = 78            
SELECT * FROM OpcionDato where idListaDato = 78            
select top 10 * from ordendatoclinico where idEnfermedad = 1005680 and idcategoriadato = 184  and iddato = 681 and valor is not null               
select * from dato where idDato = 681              
select * from ordenDAtoCLinico where idDato = 595 idOrden = '1D191F86-3905-4FE3-ACD5-63CDA9F43269'            
--            
--Select * from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc              
--  Select distinct(solicitante) from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc              
--61750 - ROBERTO GENARO J. LI REYES              
            
Declare @PersonalSalud varchar (1),@ContactoCovid varchar (1)            
            
set  @PersonalSalud = '1'            
set  @ContactoCovid = '2'            
            
declare @vPersonalSalud varchar(2) = ''            
declare @vContactoCovid varchar(2) = ''            
            
select  @vPersonalSalud = Case When @PersonalSalud = '1' then'SI' ELSE  'NO' END,            
  @vContactoCovid = Case When @ContactoCovid = '1' then'SI' ELSE  'NO' END            
select @vPersonalSalud ,@vContactoCovid            
*/      
CREATE Procedure [dbo].[pNLI_MuestraRecepcionDengue]                  
@idPaciente uniqueidentifier,                  
@codificacion varchar(10),                  
@idUsuario int,                  
@idEstablecimientoOrigen int,                
@idEstablecimientoEnvio int,                
@fechaRecepcionRomINS varchar(10),                
@fechaObtencion varchar(10),                
@fechaIniSintomas varchar(10),                
@nroOficio varchar(100),                
@observacion varchar(200),                
@idTipoMuestra int  ,              
@fechasolicitud varchar(10) ,           
@Gestante varchar (1),            
@EdadGestacional varchar (2),            
@EpisodioAnterior varchar (1),            
@fechaEpisodioAnterior varchar (10),            
@VacunaAntimalarica varchar (1),            
@fechaVacunaAntimalarica varchar (10),            
@Temperatura varchar (5),            
@Conjuntivitis varchar (1),            
@Vomitos varchar (1),            
@DolorOcular varchar (1),              
@cefalea varchar (1),            
@DolorLumbar varchar (1),            
@DolorArticular varchar (1),       
@Nauseas varchar (1),      
@Mialgias varchar(1),    
@ArtralgiaPies varchar(1),    
@ArtralgiaManos varchar(1),    
@Hospitalizado varchar(1),    
@Referido varchar(1),    
@Fallecido varchar(1),       
@Solicitante int,            
@LugarMuestra varchar(100)            
as                  
--                  
Declare @idMuestraCod uniqueidentifier,                   
        @idEstablecimiento int,                  
        @fechaHoy datetime = getdate(),                  
        @horaEnvio time = (select convert(time,getDate(),108)),                  
        @idOrden uniqueidentifier = newid(),                  
        @idOrdenExamen uniqueidentifier = newid(),                  
        @idOrdenMuestra uniqueidentifier = newid(),                  
        @idOrdenMaterial uniqueidentifier = newid(),                  
        @idOrdenMuestraRecepcion uniqueidentifier = newid(),                  
        @idOrdenResultadoAnalito uniqueidentifier = newid(),                  
        @conformeR int = 1,                 
        @estado int = 1,                  
        @estatus int = 2,                
        @idSolicitante int = @Solicitante,                
        @codigoOrden varchar(15)    
            
--                  
select @idMuestraCod = idMuestraCod,              
       @idEstablecimiento = @idEstablecimientoOrigen                 
from MuestraCodificacion (nolock)                
where codificacion = @codificacion and estado = 0                  
--                 
/*            
select  idMuestraCod,                 
        idEstablecimiento            
from MuestraCodificacion (nolock)                
where codificacion = '00R16ADAQF' and estado = 0              
*/            
--declare @fecahReg datetime = (Select Max(fecharegistro) from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen)                
-- Select * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante > 0  order by fechaRegistro desc                  
-- Select DISTINCT * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante = '0 - PRUEBAS NATCLAR HUANCAYO'  order by fechaRegistro desc            
-- Update Orden set solicitante = 0 where idOrden = '1E455961-233C-4EFA-8848-7B42EE92F356'            
            
--Select top 1 @idSolicitante = solicitante from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen  and solicitante > 0  order by fechaRegistro desc              
--select * from tipoMuestra where nombre like '%Tejido%'            
--select * from material With(nolock) where idtipomuestra = 79            
Declare @idMaterial int = (select idMaterial from material With(nolock) where idtipomuestra = @idTipoMuestra and estado = 1)                
--                
Declare @vAnioMes int                
Set @vAnioMes = substring(convert(varchar,@fechaHoy,112),1,6)                
--                
print @idMaterial                
print @idMuestraCod                
print @idEstablecimiento                
--print @fecahReg                
print @idSolicitante                
print @vAnioMes                
--                
                
--                
Begin try                
--                 
 BEGIN TRANSACTION;                 
 --                
 declare @vfechaRecepcionRomINS date = (select convert(date,@fechaRecepcionRomINS))                
 declare @vfechaObtencion date = (select convert(date,@fechaObtencion))                
 declare @vfechaIniSintomas date = (select convert(date,@fechaIniSintomas))                
 declare @vfechaSolicitud date = (select convert(date,@fechasolicitud))     
            
 declare @vGestante varchar(2) = ''            
 declare @vEpisodioAnterior varchar(2) = ''            
 declare @vVacunaAntimalarica varchar(2) = ''            
 declare @vConjuntivitis varchar(2) = ''            
 declare @vVomitos varchar(2) = ''            
 declare @vcefalea varchar(2) = ''            
 declare @vDolorLumbar varchar(2) = ''            
 declare @vDolorOcular varchar(2) = ''            
 declare @vDolorArticular varchar(2) = ''            
 declare @vArtralgiaPies varchar(2) = ''            
 declare @vArtralgiaManos varchar(2) = ''            
 declare @vNauseas varchar(2) = ''            
 declare @vMialgias varchar(2) = ''            
 declare @vHospitalizado varchar(2) = ''            
 declare @vReferido varchar(2) = ''            
 declare @vFallecido varchar(2) = ''            
 --                
 If @idMuestraCod is null                   
 Begin                    
  select '0'                
 End                  
 Else     
 Begin                  
  set @codigoOrden = dbo.[Fn_GenerarCodigoPorEstablecimiento](@idEstablecimiento)                
  if @codigoOrden is not null                
  Begin                
  --                
  print 1                
    Insert into Orden(idOrden,idEstablecimiento,idProyecto,idPaciente,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,estatus,estado,fechaRegistro,idUsuarioRegistro,tipoO,idEstablecimientoEnvio, fechaRecepcionRomINS,horaRecepcionINS)        
   
   
    values(@idOrden,@idEstablecimiento,1,@idPaciente,@codigoOrden,@nroOficio,@Solicitante,@observacion,@vfechaSolicitud,@estatus,@estado,@fechaHoy,@idUsuario,0,@idEstablecimiento,@vfechaRecepcionRomINS,@horaEnvio)             
 print 2                  
    -- select * from examen where nombre like '%Dengue%'    
    Insert into OrdenExamen(idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)                   
    values(@idOrdenExamen,@idOrden,1005686,@idTipoMuestra,'5F0E140D-C51E-446D-B4BC-AAFF17D07421',7,@estatus,@estado,@fechaHoy,0,0,@codificacion,1)                  
  print 3                
    Insert into OrdenMuestra values(@idOrdenMuestra,@idOrden,@idTipoMuestra,1,@idMuestraCod,@vfechaObtencion,@horaEnvio,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)                    
  print 4                
    Insert into OrdenExamenOrdenMuestra values(@idOrdenExamen,@idOrdenMuestra,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)                  
  print 5                  
    Insert into OrdenMaterial values(@idOrdenMaterial,@idOrden,@idOrdenMuestra,@idOrdenExamen,@idMaterial,@idEstablecimientoEnvio,1,@vfechaSolicitud,@horaEnvio,1,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)                  
  print 6                
    Insert into OrdenMuestraRecepcion values(@idOrdenMuestraRecepcion,@idOrden,@idOrdenMaterial,@conformeR,@fechaSolicitud,@horaEnvio,@idEstablecimientoEnvio,@idEstablecimientoEnvio,@fechaSolicitud,@horaEnvio,                  
             null,null,null,null,null,null,3,4,3,@estado,@fechaHoy,@idUsuario,null,null,null,0,null,null,null,null)                  
  print 7                  
    update MuestraCodificacion set estado = 1 where idMuestraCod = @idMuestraCod                  
    print 8                
    --select top 1 * from ExamenAnalito where idExamen = '5F0E140D-C51E-446D-B4BC-AAFF17D07421'    
    Insert into OrdenResultadoAnalito values(    
    @idOrdenResultadoAnalito,    
    @idOrdenExamen,    
    '0B2ABA86-10F0-42B9-90BB-B571D5BCE3FF',1,1,null,null,null,@estado,@fechaHoy,@idUsuario,null,null,null,null,null)                 
    print 9                
    select @vGestante  = Case When @Gestante = '1' then 'SI' ELSE  'NO' END,            
           @vEpisodioAnterior  = Case When @EpisodioAnterior = '1' then 'SI' ELSE  'NO' END,         
           @vVacunaAntimalarica            = Case When @VacunaAntimalarica = '1'           then 'SI' ELSE 'NO' END,            
           @vConjuntivitis     = Case When @Conjuntivitis = '1'    then 'SI' ELSE 'NO' END,            
           @vVomitos        = Case When @Vomitos = '1' then'SI' ELSE 'NO' END,            
           @vcefalea     = Case When @cefalea = '1' then'SI' ELSE 'NO' END,            
           @vDolorLumbar  = Case When @DolorLumbar = '1' then'SI' ELSE 'NO' END,            
           @vDolorOcular = Case When @DolorOcular = '1' then'SI' ELSE 'NO' END,            
           @vDolorArticular = Case When @DolorArticular = '1' then'SI' ELSE 'NO' END,            
           @vArtralgiaPies = Case When @ArtralgiaPies = '1' then'SI' ELSE 'NO' END,            
           @vArtralgiaManos      = Case When @ArtralgiaManos = '1' then'SI' ELSE 'NO' END,            
           @vNauseas  = Case When @Nauseas = '1' then'SI' ELSE 'NO' END,            
           @vMialgias  = Case When @Mialgias = '1' then'SI' ELSE 'NO' END,            
           @vHospitalizado        = Case When @Hospitalizado = '1' then'SI' ELSE 'NO' END,            
           @vReferido = Case When @Referido = '1' then'SI' ELSE 'NO' END,             
           @vFallecido         = Case When @Fallecido = '1' then'SI' ELSE 'NO' END            
 ------            
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,105,236,0,@vfechaIniSintomas,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaIniSintomas,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,98, 217,0,@Gestante    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vGestante  ,@vAnioMes)     
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,99 ,218,0,@EdadGestacional,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@EdadGestacional,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,101,229,0,@EpisodioAnterior       ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vEpisodioAnterior     ,@vAnioMes)            
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,101,230,0,@fechaEpisodioAnterior        ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaEpisodioAnterior        ,@vAnioMes)                 
             
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,102,231,0,@VacunaAntimalarica,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vVacunaAntimalarica,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,102,232,0,@fechaVacunaAntimalarica,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaVacunaAntimalarica,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,106,239,0,@Temperatura,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@Temperatura,@vAnioMes)              
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,106,241,0,@Vomitos,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vVomitos,@vAnioMes)                  
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,106,243,0,@Conjuntivitis,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vConjuntivitis,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,106,921,0,@ArtralgiaPies ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vArtralgiaPies ,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,106,922,0,@ArtralgiaManos ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vArtralgiaManos ,@vAnioMes)                  
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,107,256,0,@Cefalea,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCefalea,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,107,257,0,@DolorOcular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorOcular,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,107,260,0,@DolorArticular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorArticular,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,107,261,0,@Nauseas,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vNauseas,@vAnioMes)                 
    
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,107,262,0,@DolorLumbar,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorLumbar,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,108,263,0,@Hospitalizado ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vHospitalizado ,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,108,264,0,@Referido ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vReferido ,@vAnioMes)                 
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,108,265,0,@Fallecido ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vFallecido ,@vAnioMes)      
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,106,923,0,@Mialgias ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vMialgias ,@vAnioMes)                  
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,105,924,0,@LugarMuestra ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@LugarMuestra ,@vAnioMes)                  
       
  Commit Transaction;                
  --                
  End                
 End                
 --                
  select '1'                
--                
End Try                
Begin Catch                
 rollback transaction;                
 SELECT                  
    ERROR_NUMBER()    + ' ' +              
    ERROR_SEVERITY()    + ' ' +              
    ERROR_STATE()      + ' ' +              
    ERROR_PROCEDURE()     + ' ' +              
    ERROR_LINE()      + ' ' +              
    ERROR_MESSAGE() AS ErrorMessage;                  
End catch                
--  

sp_helptext pINTI_GenerarCodigosMuestra

Create Proc pNLS_IntegracionNeox(
  @idExamen uniqueidentifier,@idEstablecimiento int,
  @fechaResultado datetime, @fechaValidado datetime,
  @fechaObtencion datetime,@fechaRecepcion datetime,@fechaRegistro datetime,
  @Resultado varchar(200), @Observacion varchar(200), @EstadoMeta varchar(50),
  @LugarAtencion int
)
  As
  Declare @UsuarioUTM int, @UsuarioRom int, @UsuarioAnalista int, @UsuarioVerificador int,
  @fechaHoy datetime , @idOrden uniqueidentifier, @idOrdenExamen uniqueidentifier,
  @idExamenMetodo int, @idMuestraCod uniqueidentifier,  @codigoOrden varchar(12),
  @codigoMuestra varchar(12), @idMaterial int,  @idOrdenMuestra uniqueidentifier,
  @idOrdenMuestraRecepcion uniqueidentifier 
  --
  set @fechaHoy = @fechaRegistro
  set @idOrden  = NewId()
  set @idOrdenExamen = NewId()
  set @idOrdenMuestra = NewId()
  set @idOrdenMuestraRecepcion = NewId()
  --
  select distinct
  @UsuarioUTM = (Case when
  [dbo].[fn_UsuarioActivo](u.IdUsuario,1) = 1 Then u.idUsuario else 0 end),
  @UsuarioRom =
  (Case when
  [dbo].[fn_UsuarioActivo](u.IdUsuario,2) = 1 Then u.idUsuario else 0 end),
  @UsuarioAnalista =(
  Case when
  [dbo].[fn_UsuarioActivo](u.IdUsuario,3) = 1 Then u.idUsuario else 0 end),
  @UsuarioVerificador =
  (Case when
  [dbo].[fn_UsuarioActivo](u.IdUsuario,4) = 1 Then u.idUsuario else 0 end)
  from usuario u
  inner join usuarioestablecimiento ue on u.idUsuario = ue.idUsuario and u.estado = 1
  inner join usuarioenfermedadexamen uex on u.idUsuario = uex.idUsuario and uex.estado = 1
  where ue.idEstablecimiento = @idEstablecimiento  and idExamen  = @idExamen
  --
  exec @codigoOrden = pINT_GenerarCodigoOrdenPorEstablecimiento @idEstablecimiento
  --
  exec @codigoMuestra = pINTI_GenerarCodigosMuestra @idEstablecimiento
  --
  exec @idMuetraCod = pINTI_MuestraCodificacion @idEstablecimiento,@codigoMuestra,@UsuarioUTM
  --
  Insert into Orden(idOrden,idEstablecimiento,idProyecto,idPaciente,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,estatus,estado,fechaRegistro,
  idUsuarioRegistro,tipoO,idEstablecimientoEnvio)     
    values(@idOrden,@idEstablecimiento,1,@idPaciente,@codigoOrden,
    'S/N',0,@observacion,@fechaHoy,2,1,@fechaHoy,@UsuarioUTM,0,@idEstablecimiento) 
    -- select top 1 * from OrdenExamen where estatusE = 11
    select top 1 @idExamenMetodo = idExamenMetodo from ExamenMetodo where idExamen  = @idExamen
     Insert into OrdenExamen(idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen, idExamenMetodo,conforme,ingresado,fechaIngreso,idUsuarioIngreso,validado,fechaValidado,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)            
    values(@idOrdenExamen,@idOrden,1005687,@idTipoMuestra,@idExamen,@idExamenMetodo,1,@fechaResultado,@UsuarioAnalista
    ,1,@fechaValidado,@UsuarioVerificador ,11,@estatus,@estado,@fechaHoy,@UsuarioUTM,0,null,1)            
    --select top 1 * from OrdenMuestra
     Insert into OrdenMuestra values(@idOrdenMuestra,@idOrden,@idTipoMuestra,1,@idMuestraCod,@fechaObtencion,null,1,0,1,1,@fechaHoy,@UsuarioUTM,null,null,1)
     --
     Insert into OrdenExamenOrdenMuestra values(@idOrdenExamen,@idOrdenMuestra,@estatus,1,@fechaHoy,@UsuarioUTM,null,null,1)   
     -- select top 1 @idMaterial from Material where idTipoMuestra = @idTipoMuestra
     select top 1 @idMaterial = idMaterial 
     from Material 
     where idTipoMuestra = @idTipoMuestra

     Insert into OrdenMaterial values
    (@idOrdenMaterial,@idOrden,@idOrdenMuestra,@idOrdenExamen,@idMaterial,@idEstablecimiento,1,@fechaHoy,null,1,1,0,1,1,@fechaHoy,@UsuarioUTM,null,null,1)        
      --select  top 1 * from OrdenMuestraRecepcion where 
    Insert into OrdenMuestraRecepcion values
    (@idOrdenMuestraRecepcion,@idOrden,@idOrdenMaterial,1,@fechaRecepcion,null,@idEstablecimiento,@idEstablecimiento,
    @fechaHoy,null,               @fechaRecepcion,null,@UsuarioAnalista,1,@fechaRecepcion,@UsuarioVerificador,3,6,3,1,@fechaHoy,@UsuarioUTM,null,null,null,0,null,null,null,null)         
    --

    --Insert into OrdenResultadoAnalito values(    
    --@idOrdenResultadoAnalito,    
    --@idOrdenExamenxc,    
    --'0B2ABA86-10F0-42B9-90BB-B571D5BCE3FF',1,1,null,null,null,@estado,@fechaHoy,@idUsuario,null,null,null,null,null)
    --
   -- Insert into OrdenResultadoAnalito values(    
   -- @idOrdenResultadoAnalito,    
   -- @idOrdenExamen,    
   -- '0B2ABA86-10F0-42B9-90BB-B571D5BCE3FF',1,1,null,null,null,@estado,@fechaHoy,@idUsuario,null,null,null,null,null)                 
   -- -----            
   --Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,105,236,0,@vfechaIniSintomas,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaIniSintomas,@vAnioMes)                 
   --Insert into OrdenDatoClinico values(newid(),@idOrden,1005686,98, 217,0,@Gestante    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vGestante  ,@vAnioMes) 


   [{"AnalitoId":"e0c68c83-d5b9-44c5-85ca-ea2b50abd36e","Id":"f9c40c80-df70-44b4-aacf-943977ecd13a","Value":"179.0","IdOrdenExamen":"97c3ca37-f823-498b-980e-1d481a419fac","IdOrdenResultadoAnalito":"f9c40c80-df70-44b4-aacf-943977ecd13a","Tipo":"inputnumber","visible":0}]

   [{"AnalitoId":"b1f346d9-cf20-4876-bff9-0923cf7cc998","Id":"1be1ed04-2d60-410c-9933-e97194d862f1","Value":"74","IdOrdenExamen":"eeaf7ff6-a8d7-4c76-b106-a7dacca7c45c","IdOrdenResultadoAnalito":"1be1ed04-2d60-410c-9933-e97194d862f1","Tipo":"inputnumber","visible":0}]

   [{"AnalitoId":"b2bccbea-07a9-421b-9cf1-1be781c72e16","Id":"66311704-6ac9-481c-a06f-a6cf36adae36","Value":"1.04","IdOrdenExamen":"256410fd-a3a9-4e7f-b45b-aa135059c046","IdOrdenResultadoAnalito":"66311704-6ac9-481c-a06f-a6cf36adae36","Tipo":"inputnumber","visible":0}]

   [{"AnalitoId":"c9f7d71b-d957-4bd2-8455-ee3617a33c02","Id":"04fc28c6-7c08-40b3-9f81-fc665c79499b","Value":"28.7","IdOrdenExamen":"264603f0-9329-45a7-b847-ddbc4eb7df4b","IdOrdenResultadoAnalito":"04fc28c6-7c08-40b3-9f81-fc665c79499b","Tipo":"inputtext","visible":0}]

   [{"AnalitoId":"b1f346d9-cf20-4876-bff9-0923cf7cc998","Id":"1b19dfd5-a5b6-402d-bbc3-93f81833a8ec","Value":"161","IdOrdenExamen":"00a48539-e02f-4201-925f-08103ef75f87","IdOrdenResultadoAnalito":"1b19dfd5-a5b6-402d-bbc3-93f81833a8ec","Tipo":"inputnumber","visible":0}]


   Create Table InterfazNeox(
   id int identity(1,1),
   trama varchar (max),
   fechaRegistro datetime DEFAULT GETDATE())

   Create Proc pNLI_InterfazNeox(
   @trama  varchar(max))
    As
    Insert into InterfazNeox(trama,fechaRegistro)
    values (@trama, getdate())



   select * from ExamenAnalito where idExamen = 'AA99BCEC-87FF-43A9-B3A0-DCEF86F1274E'
   select * from 
   select * from OrdenResultadoAnalito  where idAnalito in ( select idAnalito from ExamenAnalito where idExamen in ( 
   'AA99BCEC-87FF-43A9-B3A0-DCEF86F1274E',
'92D30A5A-5C59-43E7-98B2-DB0B6A69CFF3',
'3265EBB1-D6E8-4000-AA02-4207A9DDE97E',
'43AACA58-46EE-434E-AD90-DF46C992A5C1',
'6C873371-034A-46D0-81DE-39513BD6F59C',
'8B0B3D1F-383E-4743-82DA-514ECF215B01',
'E1F8BC78-4C19-4670-99F1-96EA0E1973D4',
'982B578F-50BF-455D-BC4D-ED41D9594CAC',
'592B48EF-FD6D-4EEE-87D5-8672A46005B3',
'B9FE4AF8-32D2-4173-9FCA-DFC60BEEADEE',
'B291B568-A721-4AF7-B472-D244C1745F0D',
'12033676-0869-425E-9ED2-70C21217D83C',
'F98EA4CE-BA45-46C9-A899-F67D7DE0F47D'))




   drop Table InterfazNeox
   Create Table InterfazNeox(
   id int identity(1,1),
   trama varchar (max),
   tramaValidada varchar (max),
   fechaRegistro datetime DEFAULT GETDATE())
   Drop Proc pNLI_InterfazNeox
   Create Proc pNLI_InterfazNeox(
   @trama  varchar(max),
   @trama2  varchar(max))
    As
    Insert into InterfazNeox(trama,tramaValidada,fechaRegistro)
    values (@trama,@trama2, getdate())
