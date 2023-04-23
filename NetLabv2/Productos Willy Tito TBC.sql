sp_helptext fn_UsuarioActivo


CREATE procedure pNLS_VerificarUsuarioActivoPorBandeja  
@idusuario int,  
@tipoacceso int  
  
AS  
BEGIN  
 SELECT [dbo].[fn_UsuarioActivo](@idusuario, @tipoacceso) as acceso  
END


  
CREATE Function [dbo].[fn_UsuarioActivo](@idUsuarioRegistro int,@tipoAcceso int)          
Returns int          
as          
Begin          
Declare @return int = 0;          
--      select * from usuario where login = 'Digitador41'     
If Exists (select '1' from usuario (nolock) where idUsuario =  @idUsuarioRegistro and estatus in (1,2) and estado = 1)          
Begin          
 if @tipoAcceso = 1 --UTM          
 Begin          
  select  @return =           
  (Case idRol  When 12 then  1           
               When 18 Then  1            
               When 98 Then  1            
               When 38 Then  1     
               When 107 Then  1     
               When 109 Then  1 else 0 end )          
   from usuariorol (nolock) where idUsuario = @idUsuarioRegistro and idRol in (12,18,38,98,107,109)  and estado = 1          
          
 End          
 --          
 if @tipoAcceso = 2 --RECEPCION          
 Begin          
  select @return = count(1) from usuariorol (nolock) where idUsuario = @idUsuarioRegistro and idRol in (5,38,109) and estado = 1          
 End          
 --          
 if @tipoAcceso = 3 --PROCESAMIENTO SON LOS MISMOS CODIGOS?          
 Begin          
  select @return = (          
  Case idRol   When 13 then  1           
      When 17 Then  1         
      When 99 then 1  else 0 end)        
  from usuariorol (nolock)       
  where idUsuario = @idUsuarioRegistro  and idRol in (13,17,99,109) and estado = 1          
 End          
 --      
 if @tipoAcceso = 4 --VERIFICACION          
 Begin          
  select @return = Count(1) from usuariorol (nolock) where idUsuario = @idUsuarioRegistro and idRol = 7 and estado = 1          
 End          
 --        
 if @tipoAcceso = 5 --Liberacion          
 Begin          
  select @return = count(1) from usuariorol (nolock) where idUsuario = @idUsuarioRegistro and idRol = 27 and estado = 1          
 End          
 --      
 if @tipoAcceso = 6 --Verificador que edita resultado          
 Begin          
  select @return = (          
  Case idRol  When 13 then  1           
              When 17 Then  1         
              When 99 then 1       
              When 7 Then 1 Else 0 end)   from usuariorol (nolock) where idUsuario = @idUsuarioRegistro and idRol in (13,17,99,7) and estado = 1          
 End    
 if @tipoAcceso = 7 --Descargar Fichas  
 Begin          
    select @return = Count(1) from usuariorol (nolock) where idUsuario = @idUsuarioRegistro and idRol = 110 and estado = 1            
 End    
END          
RETURN @return          
          
End

FechaEntregarRomLab
LugarProcedencia
ResponsableEvaluacion
CalidadMuestra
VolumenMuestra
TiempoRecepcionLab
CaracteristicasCultivo
GradoPositividad


ResultadoEvaluacion





Create Table ordenTuberculosisFor617(
idOrdenTuberculosis	uniqueidentifier not null,
idOrden	uniqueidentifier,
codigoOrden	varchar(10),
codigoMuestra	varchar(12),
EstablecimientoProcedencia	varchar(100),
nroOficio	varchar(100),
TipoMuestraRecepcionada	varchar(100),
Examen	varchar(100),
fechaRecepcionRom	datetime,
fechaEvaluacionINS	datetime,
fechaObtencion	datetime,
fechaEntregaRomLab	datetime,
responsableEvaluacion	varchar(100),
calidadMuestra	varchar(100),
volumenMuestra	varchar(10),
diasRecepcionLab	int,
caracteristicasCultivo	varchar(100),
fechaSiembra	datetime,
diasRecepcionLabSiembra	int,
perfilResistencia	varchar(100),
criterioRechazo	varchar(100),
resultadoEvaluacion	varchar(100),
observacion1	varchar(100),
observacion2	varchar(100),
idUsuarioRegistro int,
fechaRegistro datetime,
PRIMARY KEY (idOrdenTuberculosis)
)

Create Table Log_ordenTuberculosisFor617(
idOrdenTuberculosis uniqueidentifier,
idUsuarioEdicion int,
fechaEdicion datetime
)


CREATE UNIQUE INDEX idx_ordenTuberculosisFor617
ON ordenTuberculosisFor617 (idOrdenTuberculosis);



Create Procedure pNLI_ordenTuberculosisFor617(
@idOrdenTuberculosis	uniqueidentifier ,
@idOrden	uniqueidentifier,
@codigoOrden	varchar(10),
@codigoMuestra	varchar(12),
@EstablecimientoProcedencia	varchar(100),
@nroOficio	varchar(100),
@TipoMuestraRecepcionada	varchar(100),
@Examen	varchar(100),
@fechaRecepcionRom	datetime,
@fechaEvaluacionINS	datetime,
@fechaObtencion	datetime,
@fechaEntregaRomLab	datetime,
@responsableEvaluacion	varchar(100),
@calidadMuestra	varchar(100),
@volumenMuestra	varchar(10),
@diasRecepcionLab	int,
@caracteristicasCultivo	varchar(100),
@fechaSiembra	datetime,
@diasRecepcionLabSiembra	int,
@perfilResistencia	varchar(100),
@criterioRechazo	varchar(100),
@resultadoEvaluacion	varchar(100),
@observacion1	varchar(100),
@observacion2	varchar(100),
@idUsuarioRegistro int
)
As
Begin


End





sp_helptext pNLS_ordenTuberculosisFor617bycodigoMuestra


select * from enfermedad where idEnfermedad = 1005680 1005634
exec pNLS_ordenTuberculosisFor617bycodigoMuestra '06180AAAGL'
Alter Proc pNLS_ordenTuberculosisFor617bycodigoMuestra(@codigoMuestra varchar(10))  
AS  
select top 1  
o.idOrden,  
o.codigoOrden,  
codigoMuestra = mc.codificacion ,  
o.nroOficio,  
esorigen.Establecimiento EstablecimientoProcedencia,  
tm.nombre TipoMuestraRecepcionada,  
ex.nombre Examen,  
IsNull(o.fechaRecepcionRomINS,omr.Fecharecepcion)  fechaRecepcionRomINS, 
om.fechaColeccion,  
Baciloscopia =   
(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 498 and idCategoriaDato = 98),  
AntecedentePaciente =   
(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 494 and idCategoriaDato = 91),  
MuestraPrimaria =   
(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 500 and idCategoriaDato = 159)  ,
oe.idenfermedad
from orden o (nolock)  
inner join ordenExamen oe (nolock) on oe.idOrden = o.idOrden  
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                       
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden             
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen            
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial              
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5  
inner join establecimientonominal esorigen (nolock) on o.idEstablecimiento = esorigen.idEstablecimiento          
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra            
where   
mc.codificacion = @codigoMuestra 
and oe.idenfermedad = 1005634  
and o.estado > 0 and oe.estado > 0 


select * from examen where descripcion = 'RT-PCR tiempo real para Dengue 1,2,3,y 4.'



sp_helptext pNLI_MuestraRecepcionPuntoCovid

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
Alter Procedure [dbo].[pNLI_MuestraRecepcionDengue]              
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
    -- select * from examenTipoMuestra where idExamen = '5F0E140D-C51E-446D-B4BC-AAFF17D07421'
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
    '89C78F86-A0F8-415A-BD80-3A852CFF9143',1,1,null,null,null,@estado,@fechaHoy,@idUsuario,null,null,null,null,null)             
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


select * from categoriadato where idCategoriaDato = 924


/*        
select * from analito  where idAnalito = '658DD06A-9D49-4539-A43B-5B72354041EA'            
select * from examen where idExamen  = 'AC902142-398F-4FF3-8D29-B353329F73F4'        
select * from examenAnalito where idExamen  = 'AC902142-398F-4FF3-8D29-B353329F73F4'        
      
select * from examen where nombre like '%ARN%'      
Datos Clinicos            
select * from establecimiento where nombre like '%ISKAY%'        
select * from dato where idDato >= 557 and idDato <= 571  and visible = 1        
select * from dato where prefijo ='Fecha de Inicio de Sintomas'        
select * from dato where idDato = 924        
select * from dato where idDato = 736        
select * from categoriaDato where nombre = 'Datos Clinicos Epidemiologicos - F200'        
select * from datocategoriadato where idDato = 923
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
CREATE Procedure [dbo].[pNLI_MuestraRecepcionPuntoCovid]              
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
@fechasolicitud varchar(10)  ,        
@PersonalSalud varchar (1),        
@ContactoCovid varchar (1),        
@Tos varchar (1),        
@MalGeneral varchar (1),        
@Cefalea varchar (1),        
@DolorPecho varchar (1),        
@DolorGarganta varchar (1),        
@DificultadResp varchar (1),        
@IrritConfusion varchar (1),        
@DolorArticular varchar (1),        
@CongNasal varchar (1),        
@DolorMuscular varchar (1),        
@NauseasVomito varchar (1),        
@Diarrea varchar (1),        
@DolorAbdominal varchar (1),        
@Fiebre varchar (1),        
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
 declare @vPersonalSalud varchar(2) = ''        
 declare @vContactoCovid varchar(2) = ''        
        
 declare @vTos varchar(2) = ''        
 declare @vMalGeneral varchar(2) = ''        
 declare @vCefalea varchar(2) = ''        
 declare @vDolorPecho varchar(2) = ''        
 declare @vDolorGarganta varchar(2) = ''        
 declare @vDificultadResp varchar(2) = ''        
 declare @vIrritConfusion varchar(2) = ''        
 declare @vDolorArticular varchar(2) = ''        
 declare @vCongNasal varchar(2) = ''        
 declare @vDolorMuscular varchar(2) = ''        
 declare @vNauseasVomito varchar(2) = ''        
 declare @vDiarrea varchar(2) = ''        
 declare @vDolorAbdominal varchar(2) = ''        
 declare @vFiebre varchar(2) = ''        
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
    Insert into OrdenExamen(idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)               
    values(@idOrdenExamen,@idOrden,1005680,@idTipoMuestra,'AC902142-398F-4FF3-8D29-B353329F73F4',7,@estatus,@estado,@fechaHoy,0,0,@codificacion,1)              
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
    Insert into OrdenResultadoAnalito values(@idOrdenResultadoAnalito,@idOrdenExamen,'658DD06A-9D49-4539-A43B-5B72354041EA',1,1,null,null,null,@estado,@fechaHoy,null,null,null,null,null)             
    print 9            
 select  @vPersonalSalud = Case When @PersonalSalud = '1' then'SI' ELSE  'NO' END,        
   @vContactoCovid = Case When @ContactoCovid = '1' then'SI' ELSE  'NO' END,        
        
   @vTos            = Case When @Tos = '1' then'SI' ELSE 'NO' END,        
   @vMalGeneral     = Case When @MalGeneral = '1' then'SI' ELSE 'NO' END,        
   @vCefalea        = Case When @Cefalea = '1' then'SI' ELSE 'NO' END,        
   @vDolorPecho     = Case When @DolorPecho = '1' then'SI' ELSE 'NO' END,        
   @vDolorGarganta  = Case When @DolorGarganta = '1' then'SI' ELSE 'NO' END,        
   @vDificultadResp = Case When @DificultadResp = '1' then'SI' ELSE 'NO' END,        
   @vIrritConfusion = Case When @IrritConfusion = '1' then'SI' ELSE 'NO' END,        
   @vDolorArticular = Case When @DolorArticular = '1' then'SI' ELSE 'NO' END,        
   @vCongNasal      = Case When @CongNasal = '1' then'SI' ELSE 'NO' END,        
   @vDolorMuscular  = Case When @DolorMuscular = '1' then'SI' ELSE 'NO' END,        
   @vNauseasVomito  = Case When @NauseasVomito = '1' then'SI' ELSE 'NO' END,        
   @vDiarrea        = Case When @Diarrea = '1' then'SI' ELSE 'NO' END,        
   @vDolorAbdominal = Case When @DolorAbdominal = '1' then'SI' ELSE 'NO' END,         
   @vFiebre         = Case When @Fiebre = '1' then'SI' ELSE 'NO' END        
 ------        
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,165,527,1,@vfechaIniSintomas,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaIniSintomas,@vAnioMes)             
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,704,0,@PersonalSalud    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vPersonalSalud  ,@vAnioMes)             
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,595,0,@ContactoCovid    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vContactoCovid  ,@vAnioMes)             
        
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,557,0,@Tos              ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vTos            ,@vAnioMes)             
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,562,0,@MalGeneral       ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vMalGeneral     ,@vAnioMes)        
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,565,0,@Cefalea          ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCefalea        ,@vAnioMes)             
         
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,569,0,@DolorPecho,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorPecho,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,558,0,@DolorGarganta,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorGarganta,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,560,0,@DificultadResp,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDificultadResp,@vAnioMes)          
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,561,0,@Fiebre,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vFiebre,@vAnioMes)              
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,566,0,@IrritConfusion,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vIrritConfusion,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,570,0,@DolorArticular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorArticular,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,559,0,@CongNasal,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCongNasal,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,567,0,@DolorMuscular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorMuscular,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,564,0,@NauseasVomito,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vNauseasVomito,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,563,0,@Diarrea,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDiarrea,@vAnioMes)             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,568,0,@DolorAbdominal ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorAbdominal ,@vAnioMes)             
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