/*********************************************************************************************************************************************************************************                    
Descripcion: Genera reporte de la consultas online.                        
Creado por: Terceros                        
Fecha Creacion: 01/01/2017                        
Modificacion: Se agegaron comentarios                        
Modificado por: Marcos Mejia Suazo                    
Actualización: 1. Se adicionó parámentro @Semaforo                    
    2. Se adicionó función dbo.DiasLaborales para comparación de fechas.                    
    3. Se empleó el left join con la tabla ExamenEstablecimiento                     
    4. Se agregó el código del tipo de Documento con nombre "tipoDocumento", Marcos Mejia, 15/10/2018                    
    5. Se agregó el campo convResultado, Marcos Mejia 15/10/2018.                    
    6. Se quitó "and omr.conformeR = 1 and omr.conformeP is not null and omr.estatusP=6 and oe.ingresado=1 "                     
                " o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1  ", JMuga 30/10/2018                    
    7. Se modificó el "inner join OrdenResultadoAnalito ora" por el "LEFT join OrdenResultadoAnalito ora", Jmuga 30/10/2018                    
    8. Se agrega ubigeo al EESS Orgin y Destino y se modifica los filtos de ubigeo, Jmuga 31/10/2018                    
    9. Se agrega if PARA UBICAR UN EESS DE TIPO RED Y PUEDA VISUALIZAR SOLO SU RED, DEL MISMO MODO CON LA MICRORED, 11/02/2019                    
    10. Se agrega if PARA UBICAR UN USUARIO DE NIVEL REGIONAL, 23/05/2019                    
    11. Se adiciona la Latitud y Longitud del Establecimiento de Origen.              
    select * from enfermedad          
    select * from examen where nombre like '%genoma%'          
	12. 
 -----          
    exec pNLS_OrdenesConsultaExterna           
 @TipoFecha=3,                    
    @FechaDesde='07/01/2021', @FechaHasta='20/06/2021',                    
    @TipoPaciente=1,                    
    @CodigoOrden='',@CodigoMuestra='',@NroOficio=' ',@NombreEnfermedad='1005680',          
 @Examen='B0CDFEB3-C764-4E2B-ABED-02E103098376',          
 @NroDocumento='',@NombrePaciente=' ',@ApepatPaciente=' ',                
    @ApematPaciente=' ',@TipoUbigeo=2,@Departamento=' ',@Provincia=' ',@Distrito=' ',                
    @TipoEstablecimiento=1,@Institucion=0,@disa='',@red='',@microred='',@Establecimiento='',                
    @EESSnombre='',@EstadoResultado=0,@OrdenarPor=1,@TipoOrdenacion=1,@IdUsuario='124'              
               
**************************************************************************************************************************************************************************************/                
ALTER PROCEDURE [dbo].[pNLS_OrdenesCOnsultaExterna]                
@TipoFecha int,                
@FechaDesde varchar(10),                
@FechaHasta varchar(10),                
@TipoPaciente int,                
@CodigoOrden varchar(20),                
@CodigoMuestra varchar(10),                
@NroOficio varchar(30),                        
@NombreEnfermedad varchar(100),                        
@Examen varchar(100),                        
@NroDocumento varchar(30),                         
@NombrePaciente varchar(50),                         
@ApepatPaciente varchar(50),                         
@ApematPaciente varchar(50),                        
@TipoUbigeo int,                        
@Departamento varchar(6),                        
@Provincia varchar(6),                        
@Distrito varchar(6),                        
@TipoEstablecimiento int,                        
@Institucion int,                        
@disa varchar(10),                        
@red varchar(10),                        
@microred varchar(10),                        
@Establecimiento int,                        
@EESSnombre varchar(100),                        
@EstadoResultado int,                        
@OrdenarPor int,                        
@TipoOrdenacion int,           
@IdUsuario int,                
@localIP varchar(50) =null                   
AS                        
BEGIN                     SET NOCOUNT ON                        
 set dateformat dmy                      
--            
 Declare @fechaActual datetime            
select @fechaActual = getdate()            
            
 --print @FechaDesde            
 --print @FechaHasta           
 if @Examen != 'B0CDFEB3-C764-4E2B-ABED-02E103098376'        
 --begin        
 --print @FechaDesde        
 --set @FechaDesde = convert(varchar(10), @FechaDesde, 103)          
 --print @FechaDesde        
 --end        
 --else        
 begin        
  print '---'            
  print DATEADD(DD, -7, @FechaHasta)            
  print '---'            
  if DATEDIFF(day, @FechaDesde, @FechaHasta) > 7            
  begin            
   select @FechaDesde = convert(varchar(10), DATEADD(DD, -7, @FechaHasta), 103)             
   print 'xxxx'            
   print @FechaDesde            
   print 'xxxx'            
  end           
 end        
--            
 --declare @pacientes table (idpaciente uniqueidentifier)               
 DECLARE @LogConsulta VARCHAR(MAX)                
 SET @LogConsulta = 'TipoFecha=' + convert(varchar(1),@TipoFecha) +',FechaDesde=' + @FechaDesde +',FechaHasta=' + @FechaHasta +',TipoPaciente=' + convert(varchar(1),@TipoPaciente) +                
     ',CodigoOrden=' + @CodigoOrden + ',CodigoMuestra=' + @CodigoMuestra + ',NroOficio=' + @NroOficio + ',NombreEnfermedad=' + @NombreEnfermedad +                
     ',Examen=' + @Examen + ',NroDocumento=' + @NroDocumento + ',NombrePaciente=' + @NombrePaciente + ',ApepatPaciente=' + @ApepatPaciente +                 
     ',ApematPaciente=' + @ApematPaciente + ',TipoUbigeo=' + convert(varchar(1),@TipoUbigeo) + ',Departamento=' + @Departamento + ',Provincia=' + @Provincia + ',Distrito=' + @Distrito +                 
     ',TipoEstablecimiento=' + convert(varchar(1),@TipoEstablecimiento) + ',Institucion=' + convert(varchar(1),@Institucion) + ',disa=' + @disa + ',red=' + @red + ',microred=' + @microred +                 
     ',Establecimiento=' + convert(varchar(1),@Establecimiento) + ',EESSnombre=' + @EESSnombre + ',EstadoResultado=' + convert(varchar(1),@EstadoResultado) +                 
     ',OrdenarPor=' + convert(varchar(1),@OrdenarPor) + ',TipoOrdenacion=' + convert(varchar(1),@TipoOrdenacion) + ',IdUsuario=' + convert(varchar(5),@IdUsuario) --+ ', localIP=' + @localIP                
            
 INSERT INTO LogConsultaOnline2(idusuario, fechaRegistro, datosConsulta) VALUES(@IdUsuario,@fechaActual,@LogConsulta)               
              
 create table #ordenestmp (IdOrden uniqueidentifier, idEstablecimiento int, fechaSolicitud date, codigoOrden varchar(20), nroOficio varchar(50), fechaRegistro datetime, fechaRecepcionRomINS datetime, idpaciente uniqueidentifier, idProyecto int, estado int)            
              
 create table #ordencodificaciontmp ( IdOrden uniqueidentifier, idEstablecimiento int, fechaSolicitud date, codigoOrden varchar(20), nroOficio varchar(50), fechaRegistro datetime, fechaRecepcionRomINS datetime, idpaciente uniqueidentifier, idProyecto int, estado int ,idOrdenMuestra uniqueidentifier, fechaColeccion date, horaColeccion time, idTipoMuestra int, codificacion varchar(15))                
             
 create table #pacientestmp (idpaciente uniqueidentifier)                
             
 declare @cadenasqlpaciente varchar(max)                
 declare @paciente int = 0                
            
 if((select len(LTRIM(RTRIM(@NroDocumento)))) > 0 or (select len(LTRIM(RTRIM(@ApepatPaciente)))) > 0 or (select len(LTRIM(RTRIM(@ApematPaciente)))) > 0 or (select len(LTRIM(RTRIM(@NombrePaciente)))) > 0)                
begin                
 set @paciente = 1                
 set @cadenasqlpaciente = 'select idpaciente from Paciente(nolock) where '         
 IF  (select len(LTRIM(RTRIM(@NroDocumento)))) > 0                 
 begin                
  set @cadenasqlpaciente = @cadenasqlpaciente + ' nroDocumento like ''%' + @NroDocumento + '%'''                
 end                
              
 IF  (select len(LTRIM(RTRIM(@ApepatPaciente)))) > 0                 
 begin                
  set @cadenasqlpaciente = @cadenasqlpaciente + ' and apellidoPaterno like ''%'+ @ApepatPaciente + '%'''                
 end                
                
 IF  (select len(LTRIM(RTRIM(@ApematPaciente)))) > 0                 
 begin                
  set @cadenasqlpaciente = @cadenasqlpaciente + ' and apellidoMaterno like ''%'+@ApematPaciente+'%'''                
 end                
                
 IF  (select len(LTRIM(RTRIM(@NombrePaciente)))) > 0                 
 begin                
  set @cadenasqlpaciente = @cadenasqlpaciente + ' and nombres like ''%'+@NombrePaciente+'%'''                
 end                
                
 set @cadenasqlpaciente = (select REPLACE(@cadenasqlpaciente, 'where  and', 'where'))                
 --select @cadenasqlpaciente -- prueba                
end                
                
IF  (select len(LTRIM(RTRIM(@cadenasqlpaciente)))) > 0                 
begin                
 insert into #pacientestmp exec (@cadenasqlpaciente)                
end                
                
declare @tipoaccesousuario int,@existeUsuarioMulticentrico int       
set @tipoaccesousuario = (select idTipoAcceso from Usuario where idUsuario = @IdUsuario)                
set @existeUsuarioMulticentrico = (select count(1) from usuarioProyecto where idUsuario = @IdUsuario)
                
create table [dbo].#usuarioestablecimientotmp (idEstablecimiento int)                
insert into #usuarioestablecimientotmp exec [dbo].ObtenerEstablecimientosPorUsuario @IdUsuario                
                
create table #ordenordenexamentmp (                
         IdOrden uniqueidentifier, idEstablecimiento int, fechaSolicitud date, codigoOrden varchar(20), nroOficio varchar(50), fechaRegistro datetime, fechaRecepcionRomINS datetime, idpaciente uniqueidentifier, idProyecto int, --orden                
         idOrdenExamen uniqueidentifier, idExamen uniqueidentifier, estatusSol int, idEnfermedad int, idExamenMetodo int, EstatusE int, fechaValidado datetime, ingresado int, validado int,           --ordenExamen                
         fechaColeccion date, horaColeccion time, idTipoMuestra int,                                         --ordenMuestra                
         codificacion varchar(15),                                                 --muestraCodificacion                
         idOrdenMuestraRecepcion uniqueidentifier, fechaRecepcion date, horaRecepcion time, fechaRecepcionP date, horaRecepcionP time, conformeP int, idLaboratorioDestino int              --ordenMuestraRecepcion                
         )                
--                
declare @usuarioenfermedadexamen table(idexamen uniqueidentifier)                
insert into @usuarioenfermedadexamen select idExamen from UsuarioEnfermedadExamen(nolock) where estado = 1 and idUsuario = @idUsuario           
--          
if(@tipoaccesousuario = 6) --nacional --                 
 begin                
  if @TipoFecha = 1  --Fecha Solicitud              
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from                 
      #ordenestmp o                
      --Orden o(nolock)                
      --( select distinct IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
      -- from Orden (nolock)                
      -- where                
      --  codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
      --  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
      --) o                 
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
                 and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen           
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --o.idpaciente in (select idpaciente from #pacientestmp)                
      o.nroOficio LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%'                
      and oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --o.idpaciente in (select idpaciente from #pacientestmp)                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
    end                
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --o.idpaciente in (select idpaciente from #pacientestmp)                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
      --and o.fechaSolicitud between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
    end                
   end else begin                
                    
    insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
    from Orden o(nolock)                
    where o.fechaSolicitud between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
                    
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from #ordenestmp o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
     and o.fechaSolicitud between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
   end                
  end                
  else if @TipoFecha = 2  --Fecha Obtencion              
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,    
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden               
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
      --and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
          and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
                 and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%'                
      and oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where idpaciente in (select idpaciente from #pacientestmp)                
                     
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
    end                
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
      --and om.fechaColeccion between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
      --and o.idpaciente in (select idpaciente from #pacientestmp)                
    end                
   end else begin                
    --create table #ordenmuestratmp (idOrdenMuestra uniqueidentifier, IdOrden uniqueidentifier, fechaColeccion date, horaColeccion time, idTipoMuestra int, idMuestraCod uniqueidentifier)                
    --insert into #ordenmuestratmp(idOrdenMuestra, IdOrden, fechaColeccion, horaColeccion, idTipoMuestra, idMuestraCod)                
    --select distinct om.idOrdenMuestra, om.idOrden, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra, om.idMuestraCod                
    --from OrdenMuestra om (nolock)                
    --where om.fechaColeccion between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
     and om.fechaColeccion between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
                
    --drop table #ordenmuestratmp                
   end                
  end                
  else if @TipoFecha = 3  --Fecha Resultado              
  begin                
    if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
    begin                
   if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
   begin                
    insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
    from Orden o(nolock)                
    where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
       idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
       fechaColeccion, horaColeccion, idTipoMuestra,                
    codificacion,                
       idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from #ordenestmp o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
    where                
     --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
     --and                 
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
   end                
   else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
   begin                
    insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
       ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
       mc.codificacion                
      )                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion                
    from Orden o(nolock)                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
    where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
       idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
       fechaColeccion, horaColeccion, idTipoMuestra,                
       codificacion,                
       idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
    octmp.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from #ordencodificaciontmp octmp                
    --from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
    --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
        and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
       and omr.idOrden=octmp.idOrden                 
       and oma.idOrden=omr.idOrden                     
       and omr.estado = 1 and omr.estatus != 5         
    where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
   end                
   else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
   begin                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
       idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
       fechaColeccion, horaColeccion, idTipoMuestra,                
       codificacion,                
       idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
    where                
     LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%'                
     and oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
   end                
   else if @paciente = 1                
   begin                
    insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
    from Orden o(nolock)                
    where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
       idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
       fechaColeccion, horaColeccion, idTipoMuestra,                
       codificacion,                
       idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,              
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from #ordenestmp o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
    where              
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
   end                
   else           
   begin                
   insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
      idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
      fechaColeccion, horaColeccion, idTipoMuestra,                
      codificacion,                
      idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
   select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
   oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
   om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
   mc.codificacion,                
   omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
   from Orden o(nolock)                
   inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
   inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
   inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
    and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
    and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
    and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
   --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
   where                
    oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
--select * from UsuarioEnfermedadExamen where idUsuario = 124 and idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'          
    --select * from examen where nombre like '%genoma%'          
    --and oe.fechaValidado between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
    --and o.idpaciente in (select idpaciente from #pacientestmp)                
  end                
    end           
             
    else begin           
    print 'Resultados'          
  insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
     idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
     fechaColeccion, horaColeccion, idTipoMuestra,                
     codificacion,                
     idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
  select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
  oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
  om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
  mc.codificacion,                
  omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
  from Orden o(nolock)                
  inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
   and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
   and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
   and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
  where                
   oe.idExamen  IN (select idexamen from @usuarioenfermedadexamen)                
   and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
   and oe.fechaValidado between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta)+1,103)                
    end               
  end                
  else if @TipoFecha = 4  --Fecha Recepcion ROM              
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
 select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
   inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1               
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
      --and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
      fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,             
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen             
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
             and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%' and                 
    oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,             
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    end                
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra, codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
      --and omr.fechaRecepcionP between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
      --and o.idpaciente in (select idpaciente from #pacientestmp)                
    end                
   end else begin                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
     --and omr.fechaRecepcionP between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)               
  and              
  (              
  o.fechaRecepcionRomINS between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)              
  or              
  (o.fechaRecepcionRomINS is null and omr.fechaRecepcion between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103))              
 )              
   end                
  end                
  else                
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,               
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra, mc.codificacion                
   from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
                 and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%' and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    end                
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                 where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
      --and o.idpaciente in (select idpaciente from #pacientestmp)                
    end                
   end else begin                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
   end                
  end                
 end                
else                
 begin                
  if @TipoFecha = 1                
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     --inner join #usuarioestablecimientotmp etemp2 on omr.idLaboratorioDestino = etemp2.idEstablecimiento                
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp) and                
      --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
      --and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,               
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
            and omr.estado = 1 and omr.estatus != 5                 
  where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     --inner join #usuarioestablecimientotmp etemp2 on omr.idLaboratorioDestino = etemp2.idEstablecimiento                
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp) and                
      LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%' and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial               
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     --inner join #usuarioestablecimientotmp etemp2 on omr.idLaboratorioDestino = etemp2.idEstablecimiento                
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp) and                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
    end                
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1               
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     --inner join #usuarioestablecimientotmp etemp2 on omr.idLaboratorioDestino = etemp2.idEstablecimiento                
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp) and                oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
       o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
      --and o.fechaSolicitud between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
      --and o.idpaciente in (select idpaciente from #pacientestmp)                
      --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
   end                
   end else begin                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
 from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
    --inner join #usuarioestablecimientotmp etemp2 on omr.idLaboratorioDestino = etemp2.idEstablecimiento                
    where                
     --o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp) and                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
     and o.fechaSolicitud between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
   end                
  end                
  else if @TipoFecha = 2                
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,       
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
      --and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,               --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden               
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,     
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
                 and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%' and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                       idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo
  
    
, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1            
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    end      
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                    
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
      --and om.fechaColeccion between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)               
      --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
    end                
   end else begin      
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)               
  select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
    inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
     and om.fechaColeccion between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
     --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
   end                
  end                
  else if @TipoFecha = 3                
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,      
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden               
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento              
   where                
      --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'         
      --and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                       --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                      
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
                 and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%' and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                 
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
    end                
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
    --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
    inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
      --and oe.fechaValidado between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
      --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
    end                
   end else begin                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)              
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusE = 11 and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
    inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     and oe.fechaValidado between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta)+1,103)                
     --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
   end                
  end                
  else if @TipoFecha = 4                
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
      --and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
                 and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,            
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      o.nroOficio LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%' and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)             
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
   inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
    end                
    else begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)           
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
      --and omr.fechaRecepcionP between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
      --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
    end                
   end else begin                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
    inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                  
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
     --and omr.fechaRecepcionP between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)                
     --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
  and              
  (              
  o.fechaRecepcionRomINS between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103)              
  or              
  (o.fechaRecepcionRomINS is null and omr.fechaRecepcion between @FechaDesde and convert(varchar(10),convert(datetime,@FechaHasta),103))              
 )              
   end                
  end                
  else                
  begin                
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                 
   begin                
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1       inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      --LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'                
      --and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0)                
    begin                
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                                         --ordenMuestra                
              mc.codificacion                
             )                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
         mc.codificacion                
     from Orden o(nolock)                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                
   inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                
     where mc.codificacion LIKE '%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%' and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
           idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
           fechaColeccion, horaColeccion, idTipoMuestra,                
           codificacion,                
           idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct octmp.IdOrden, octmp.idEstablecimiento, octmp.fechaSolicitud, octmp.codigoOrden, octmp.nroOficio, octmp.fechaRegistro, octmp.fechaRecepcionRomINS, octmp.idpaciente, octmp.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     octmp.fechaColeccion, octmp.horaColeccion, octmp.idTipoMuestra,                
     octmp.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordencodificaciontmp octmp                
     --from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = octmp.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and octmp.estado = 1                
     --inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     --inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                 
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = octmp.idOrdenMuestra                
               and oma.idOrden=octmp.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
                 and omr.idOrden=octmp.idOrden                 
                 and oma.idOrden=omr.idOrden                     
                 and omr.estado = 1 and omr.estatus != 5                 
     where oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
    end                
    else if ((select len(LTRIM(RTRIM(@NroOficio)))) > 0)                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      o.nroOficio LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%' and                 
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)              
    end                
    else if @paciente = 1                
    begin                
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                
     from Orden o(nolock)                
     where exists (select 1 from #pacientestmp ptmp where o.idPaciente = ptmp.idpaciente)                
                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from #ordenestmp o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen           
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
     where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
    end                
    else                
    begin                
     insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
     oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
     om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                
     mc.codificacion,                
     omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
     from Orden o(nolock)                
     inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
     inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
     inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
      and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
     inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
      and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
      and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                   
     --inner join #pacientestmp ptemp on o.idPaciente = ptemp.idpaciente                
     inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
  where                
      oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
      and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                
      --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
      --and o.idpaciente in (select idpaciente from #pacientestmp)                
    end                
   end else begin                
    insert into #ordenordenexamentmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,                 
          idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,                
          fechaColeccion, horaColeccion, idTipoMuestra,                
          codificacion,                
          idOrdenMuestraRecepcion, fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                
    select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,                
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,                
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,            
    mc.codificacion,                
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino                
    from Orden o(nolock)                
    inner join OrdenExamen oe(nolock) on oe.idOrden = o.idOrden and oe.estatusSol in (0,2) and oe.estado = 1 and o.estado = 1                
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod and mc.estado = 1                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
     and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
     and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                     
     and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                 
    inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                
    where                
     oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)                
     and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)               
     --and o.idEstablecimiento in (select idEstablecimiento from #usuarioestablecimientotmp)                
   end                
  end                
 end                
                
--select * from #ordenordenexamentmp                
declare @cadenaSQL varchar(max)                        
                
set @cadenaSQL = 'select distinct ooe.idOrden, ooe.idEstablecimiento,convert(varchar(10),ooe.fechaSolicitud,103) as FechaSolicitud,                        
ooe.codigoOrden,ooe.nroOficio,                     
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,                    
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,                     
UbigeoEstablecimientoOrigen.codigoUnico+'' - ''+UbigeoEstablecimientoOrigen.nombre as EstablecimientoSolicitante,                    
UbigeoEstablecimientoDestino.Departamento EESSDepDestino,UbigeoEstablecimientoDestino.Provincia EESSProvDestino,UbigeoEstablecimientoDestino.Distrito EESSDistDestino,                    
UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,                    
UbigeoEstablecimientoDestino.codigoUnico+'' - ''+UbigeoEstablecimientoDestino.nombre as EESS_LAB_Destino,                    
UbigeoEstablecimientoDestino.idEstablecimiento as idEstablecimientoDestino,p.tipoDocumento,ldtd.glosa+'' - ''+p.nroDocumento as DocIdentidad,                         
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento, isnull(p.apellidoPaterno,'''') +'' ''+isnull(p.apellidoMaterno,'''')+'', ''+isnull(p.nombres,'''') as nombrePaciente,                         
ooe.codificacion as ID_Muestra,tm.nombre as TipoMuestra, enf.nombre Enfermedad, ooe.idOrdenExamen as idOrdenExamen ,ex.nombre nombreExamen,a.nombre as Componente,ora.Resultado,                 
Case                 
     When (Select Count(1)                 
from OrdenMuestraResultadoRechazo d                 
        where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) > 0 or                       
        ooe.estatusE <= 10 or estatusSol > 0                      
                 Then '''' else ora.convResultado end as convResultado,                
--convert(varchar(10),ooe.fechaColeccion,103)+'' - ''+ convert(varchar(5),ooe.horaColeccion,108) as FechaHoraColeccion,                        
convert(varchar(10),ooe.fechaRecepcion,103)+'' - ''+ convert(varchar(5),ooe.horaRecepcion,108) as FechaHoraRecepcionROM,              
--convert(varchar(10),ooe.fechaRecepcionP,103)+'' - ''+ convert(varchar(5),ooe.horaRecepcionP,108) as FechaHoraRecepcionLAB,                    
--convert(varchar(10),ooe.fechavalidado,103)+'' - ''+ convert(varchar(5),ooe.fechavalidado,108) as FechaHoraValidado,                  
                
ooe.fechaColeccion as FechaColeccion, convert(varchar(5),ooe.horaColeccion,108) as HoraColeccion,                
ooe.fechaRecepcionRomINS as FechaRecepcionInsRom,               
ooe.fechaRecepcionRomINS,               
ooe.horaRecepcion as HoraRecepcionROM,               
convert(varchar(10),isnull(ooe.fechaRecepcionRomINS,ooe.fechaRecepcion),103) as FechaRecepcionROM,                
ooe.fechaRecepcionP as FechaRecepcionLAB, convert(varchar(5),ooe.horaRecepcionP,108) as HoraRecepcionLAB,                 
convert(date,ooe.fechavalidado) as FechaValidado, convert(varchar(5),ooe.fechavalidado,108) as HoraValidado,                  
case ooe.conformeP when ''1'' then ''Si'' when ''0'' then ''No'' end as MuestraConforme,                        
(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=ooe.idOrdenMuestraRecepcion) = 0                    
 Then                    
 (SELECT cr.Glosa +'','' AS ''data()'' FROM OrdenMuestraRecepcionRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=ooe.idOrdenMuestraRecepcion FOR XML PATH(''''))                    
 else                    
 (SELECT cr.Glosa +'','' AS ''data()'' FROM OrdenMuestraResultadoRechazo omr2                        
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
 WHERE omr2.idOrdenMuestraRecepcion=ooe.idOrdenMuestraRecepcion FOR XML PATH(''''))                    
 end) as CriteriosRechazo,                    
 omrr.observacion as ObservacionRechazo,                        
--convert(varchar(10),ooe.fechaRegistro,103) as fechaRegistroOrden,                
convert(date,ooe.fechaRegistro) as fechaRegistroOrden, convert(char(8),ooe.fechaRegistro,108) as HoraRegistroOrden,                
convert(date,ora.fechaRegistro) as fechaRegistroRecepcionMuestra, convert(char(8),ora.fechaRegistro,108) as HoraRegistroRecepcionMuestra,                
ooe.ingresado, ooe.validado,ooe.EstatusE,                        
--ooe.fechaColeccion,ooe.fechaRecepcionP,                  
(Case                          
   When (Select Count(1)                         
          from OrdenMuestraResultadoRechazo d                         
          where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) = 0 and                         
          ooe.estatusE = 9  then ''Resultado Rechazado por Verificador''                        
                      
         When (Select Count(1)                         
          from OrdenMuestraResultadoRechazo d                         
          where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) = 0 and                         
          ooe.estatusE = 10  then ''Pendiente Verificación''                        
         When  (Select Count(1)                         
             from OrdenMuestraResultadoRechazo d                         
             where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) = 0 and                         
             ooe.estatusE = 11 Then ''Resultado Verificado''                        
         When (Select Count(1)                         
           from OrdenMuestraResultadoRechazo d                         
           where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) > 0         
            and                        
            (Select Count(1)                         
           from OrdenMuestraRecepcionRechazo d                         
           where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) > 0                        
           Then ''Rechazo Laboratorio/Rechazo Rom''                        
         When (Select Count(1)                         
           from OrdenMuestraResultadoRechazo d                         
           where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) > 0                        
           Then ''Rechazo Laboratorio''                        
         When (Select Count(1)                         
           from OrdenMuestraRecepcionRechazo d                         
     where d.idOrdenMuestraRecepcion = ooe.idOrdenMuestraRecepcion ) > 0                        
          Then ''Rechazo Rom''                    
   --When ooe.estatusSol = 1 Then ''Resultado en Edicion''                    
            Else ''Pendiente Resultado''                        
       End) EstatusResultado,                   
p.direccionActual DireccionPaciente,                    
DATEDIFF (year, p.fechaNacimiento , ooe.fechaColeccion ) as EdadPaciente,                    
ldtd2.glosa SexoPaciente,                    
e.Latitud, e.Longitud ,                  
pry.nombre as Motivo,                
p.celular1 ,               
dbo.fNLS_DevuelveValorDatoClinico(idOrden,685,1005680,172) as TipoEESSTomaMuestra,     
dbo.fNLS_DevuelveValorDatoClinico(idOrden,686,1005680,172) as NombreEESSTipoMuestra  ,  
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DepPacReniec,  
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec) ProvPacReniec,  
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DistPacReniec,  
p.direccionReniec DireccionReniecPaciente,                    
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepPacActual,  
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvPacActual,  
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistPacActual,  
p.telefonoFijo,  
p.celular2  
from [dbo].#ordenordenexamentmp ooe (nolock)        
inner join Examen ex (nolock) on ex.idExamen = ooe.idExamen and ex.estado in (1,2)                        
inner join Enfermedad enf (nolock) on enf.idEnfermedad = ooe.idEnfermedad                         
left join ExamenMetodo em (nolock) on em.idExamenMetodo = ooe.idExamenMetodo                         
left  join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = ooe.idOrdenExamen and ora.estado = 1                         
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)                   
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1                    
inner join [dbo].EstablecimientoConsultaExternaVw e (nolock) on e.idEstablecimiento = ooe.idEstablecimiento and e.tipo = 1                    
left join OrdenMuestraResultadoRechazo omrr (nolock) on ooe.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion                    
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = ooe.idTipoMuestra                           
inner join                   
 (                  
  select distinct codigoInstitucion,codigoUnico,idEstablecimiento,d.idDisa,d.nombreDISA,r.idRed,r.nombreRed,mr.idMicroRed,mr.nombreMicroRed,                    
  dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,                
  dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,                    
  dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,                     
  w.nombre, ubigeoDistrito Ubigeo                      
  from dbo.vwDatosEstablecimimiento w                    
  inner join Disa d (nolock) on w.idDISA = d.idDISA                    
  inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA                    
  inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred                 
 )                  
 UbigeoEstablecimientoOrigen on ooe.idEstablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento                    
 inner join                   
 (                  
  select distinct codigoInstitucion,codigoUnico,idEstablecimiento,d.idDisa,d.nombreDISA,r.idRed,r.nombreRed,mr.idMicroRed,mr.nombreMicroRed,                   
  dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,                    
  dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,                    
  dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,                     
  w.nombre, ubigeoDistrito Ubigeo                  
  from dbo.vwDatosEstablecimimiento w                    
  inner join Disa d (nolock) on w.idDISA = d.idDISA                    
  inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA                    
  inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred                    
 )                  
 UbigeoEstablecimientoDestino on ooe.idLaboratorioDestino = UbigeoEstablecimientoDestino.idestablecimiento                    
inner join Paciente p (nolock) on p.idPaciente = ooe.idPaciente                         
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                      
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4                    
inner join proyecto    pry (nolock) on ooe.idProyecto = pry.idProyecto                  
where 1=1 '                     
--                    
if @existeUsuarioMulticentrico = 0
Begin
	set @cadenaSQL = @cadenaSQL + 'and  ooe.idProyecto not in (select distinct idProyecto from UsuarioProyecto (nolock) )'                      
End           

If (select len(LTRIM(RTRIM(@NroOficio)))) > 0                    
Begin                    
 set @TipoFecha = 0;                    
 set @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(ooe.nroOficio)) LIKE ''%'+ LTRIM(RTRIM(@NroOficio)) + '%'')'                      
End                   
                   
--If (select len(LTRIM(RTRIM(@NroDocumento)))) > 0                    
--Begin                    
-- set @TipoFecha = 0;                    
-- set @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(p.nroDocumento)) LIKE ''%'+ LTRIM(RTRIM(@NroDocumento)) + '%'')'                      
--End                   
                   
If (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0                    
Begin                    
 set @TipoFecha = 0;                    
 --set @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(mc.codificacion)) LIKE ''%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%'')'                      
 set @cadenaSQL = @cadenaSQL + 'and ooe.codificacion LIKE ''%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%'' '                  
End                  
                  
--IF (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0                    
--Begin                    
-- set @TipoFecha = 0;                    
-- SET @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(ooe.codigoOrden)) LIKE ''%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'')'                      
--End                    
                  
--if @paciente = 1--exists (select idpaciente from #pacientestmp) --@pacientes) --#pacientestmp)                
--if @paciente = 1 and ((select len(LTRIM(RTRIM(@CodigoOrden)))) = 0 and (select len(LTRIM(RTRIM(@CodigoMuestra)))) = 0 and (select len(LTRIM(RTRIM(@NroOficio)))) = 0 and (select len(LTRIM(RTRIM(@NombreEnfermedad)))) = 0 and (select len(LTRIM(RTRIM(@Examen)))) = 0 )                
--begin                
--set @TipoFecha = 0;                
-- set @cadenaSQL = @cadenaSQL + ' and ooe.idpaciente in (select idpaciente from #pacientestmp) '-- #pacientestmp) '                
--end                
--else                
--begin                
--PRINT 'PACIENTE 2'                
-- set @cadenaSQL = @cadenaSQL + ' and o.idpaciente in (select idpaciente from #pacientestmp) '                
--end                
                  
IF  (select len(LTRIM(RTRIM(@NombreEnfermedad)))) > 0                    
Begin                    
 --set @TipoFecha = 0;                    
 SET @cadenaSQL = @cadenaSQL + 'and enf.IdEnfermedad = ' + @NombreEnfermedad                     
End                    
                  
IF(select len(LTRIM(RTRIM(@Examen)))) > 0                    
begin                    
--set @TipoFecha = 0;                    
 SET @cadenaSQL = @cadenaSQL + ' and ex.idExamen = ''' + LTRIM(RTRIM(@Examen)) + ''' '                      
-- SET @cadenaSQL = @cadenaSQL + ' ex.idExamen LIKE ''%'+ LTRIM(RTRIM(@Examen)) + '%'')'                 
End                    
                  
IF @TipoUbigeo=1----********UBIGEO PACIENTE                        
BEGIN                        
 IF @Departamento!='' --AND @Provincia='' AND @Distrito=''                        
  set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(p.idUbigeoActual,1,2) = ''' + @Departamento + ''' '                        
                        
 IF @Departamento!='' AND @Provincia!='' --AND @Distrito=''                       
        set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(p.idUbigeoActual,1,2) = ''' + @Departamento + ''' AND SUBSTRING(p.idUbigeoActual,3,2) = ''' + @Provincia + ''' '                        
                         
 IF @Departamento!='' AND @Provincia!='' AND @Distrito!=''                        
        set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(p.idUbigeoActual,1,2) = ''' + @Departamento + ''' AND SUBSTRING(p.idUbigeoActual,3,2) = ''' + @Provincia + ''' AND SUBSTRING(p.idUbigeoActual,5,2) = ''' + @Distrito + ''' '                        
END                    
                      
IF @TipoUbigeo=2----********UBIGEO EESS ORIGEN                        
BEGIN                        
 IF @Departamento!='' --AND @Provincia='' AND @Distrito=''                           
  set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(e.ubigeo,1,2) = ''' + @Departamento + ''' '                        
                        
 IF @Departamento!='' AND @Provincia!='' --AND @Distrito=''                        
        set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(e.ubigeo,1,2) = ''' + @Departamento + ''' AND SUBSTRING(e.ubigeo,3,2) = ''' + @Provincia + ''' '                        
                         
 IF @Departamento!='' AND @Provincia!='' AND @Distrito!=''                        
        set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(e.ubigeo,1,2) = ''' + @Departamento + ''' AND SUBSTRING(e.ubigeo,3,2) = ''' + @Provincia + ''' AND SUBSTRING(e.ubigeo,5,2) = ''' + @Distrito + ''' '                        
END                        
                  
IF @TipoUbigeo=3----********UBIGEO EESS DESTINO                        
BEGIN                        
 IF @Departamento!='' --AND @Provincia='' AND @Distrito=''                         
  set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(UbigeoEstablecimientoDestino.ubigeo,1,2) = ''' + @Departamento + ''' '                        
                        
 IF @Departamento!='' AND @Provincia!='' --AND @Distrito=''                        
        set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(UbigeoEstablecimientoDestino.ubigeo,1,2) = ''' + @Departamento + ''' AND SUBSTRING(UbigeoEstablecimientoDestino.ubigeo,3,2) = ''' + @Provincia + ''' '                 
                    
IF @Departamento!='' AND @Provincia!='' AND @Distrito!=''                        
        set @cadenaSQL = @cadenaSQL + 'AND SUBSTRING(UbigeoEstablecimientoDestino.ubigeo,1,2) = ''' + @Departamento + ''' AND SUBSTRING(UbigeoEstablecimientoDestino.ubigeo,3,2) = ''' +                 
  @Provincia + ''' AND SUBSTRING(UbigeoEstablecimientoDestino.ubigeo,5,2) = ''' + @Distrito + ''' '                        
END                        
                  
IF @TipoEstablecimiento=1---EESS ORIGEN-JERARQUIA                        
BEGIN                        
 IF @Institucion!=0 --AND @disa='' AND @red='' AND @microred='' AND @Establecimiento=''                        
  set @cadenaSQL = @cadenaSQL + 'AND e.codigoinstitucion = ' + cast(@Institucion as varchar(5))                        
                          
 IF @Institucion!=0 AND @disa!='' and @disa!= '-' --AND @red='' AND @microred='' AND @Establecimiento=''                        
  set @cadenaSQL = @cadenaSQL + 'AND e.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND e.IdDisa = ''' + @disa + ''' '                        
                        
 IF @Institucion!=0 AND @disa!='' AND @red!='' and @red!='-' --AND @microred='' AND @Establecimiento=''                        
  set @cadenaSQL = @cadenaSQL + 'AND e.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND e.IdDisa = ''' + @disa + ''' AND e.IdRed = ''' + @red + ''' '                        
                        
 IF @Institucion!=0 AND @disa!='' AND @red!='' AND @microred!='' AND @microred!='-'--AND @Establecimiento=''                        
  set @cadenaSQL = @cadenaSQL + 'AND e.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND e.IdDisa = ''' + @disa + ''' AND e.IdRed = ''' + @red + ''' AND e.IdmicroRed = ''' + @microred + ''' '                        
                        
 IF @Institucion!=0 AND @disa!='' AND @red!='' AND @microred!='' AND @Establecimiento!=''                        
  set @cadenaSQL = @cadenaSQL + 'AND e.IdEstablecimiento = ' + cast(@Establecimiento as varchar(10))    + ' AND e.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND e.IdDisa = ''' + @disa + '''                   
            AND e.IdRed = ''' + @red + ''' AND e.IdmicroRed = ''' + @microred + ''' '                    
END                    
                          
IF @TipoEstablecimiento=3---EESS DESTINO-JERARQUIA                        
BEGIN                       
 IF @Institucion!=0                    
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' + cast(@Institucion as varchar(5))                        
                          
 IF @Institucion!=0 AND @disa!=''                     
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' + @disa + ''' '                        
                
 IF @Institucion!=0 AND @disa!='' AND @red!=''                    
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' +    @disa + ''' AND UbigeoEstablecimientoDestino.IdRed = ''' + @red + ''' '      
 
     
        
                    
 IF @Institucion!=0 AND @disa!='' AND @red!='' AND @microred!=''                     
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' +    @disa + ''' AND UbigeoEstablecimientoDestino.IdRed = ''' + @red + ''' AND Ubi
  
    
geoEstablecimientoDestino.IdmicroRed = ''' + @microred + ''' '                        
                        
 IF @Institucion!=0 AND @disa!='' AND @red!='' AND @microred!='' AND @Establecimiento!=''                        
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.IdEstablecimiento = ' + cast(@Establecimiento as varchar(10))    + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' +                 
  cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' + @disa + '''                   
            AND UbigeoEstablecimientoDestino.IdRed = ''' + @red + ''' AND UbigeoEstablecimientoDestino.IdmicroRed = ''' + @microred + ''' '                        
END                        
                  
IF @TipoEstablecimiento=2---EESS ORIGEN-NOMBRE                        
BEGIN                        
 set @cadenaSQL = @cadenaSQL + 'AND (LTRIM(RTRIM(e.codigounico)) LIKE ''%'+LTRIM(RTRIM(@EESSnombre))+'%'' OR LTRIM(RTRIM(e.nombre)) like ''%'+LTRIM(RTRIM(@EESSnombre))+'%'')'                        
END                   
                     
IF @TipoEstablecimiento=4---EESS DESTINO-NOMBRE                        
BEGIN                        
 set @cadenaSQL = @cadenaSQL + 'AND (LTRIM(RTRIM(UbigeoEstablecimientoDestino.codigounico)) LIKE ''%'+LTRIM(RTRIM(@EESSnombre))+'%'' OR LTRIM(RTRIM(UbigeoEstablecimientoDestino.nombre)) like ''%'+                
 LTRIM(RTRIM(@EESSnombre))+'%'')'                        
END                        
                     
IF @EstadoResultado!=0                        
BEGIN                        
 set @cadenaSQL = @cadenaSQL + 'AND ooe.EstatusE = ' + cast(@EstadoResultado as varchar(5))                        
END                        
                     
                      
              
IF @OrdenarPor=1---fecha de obtención                        
BEGIN                        
 IF @TipoOrdenacion=1                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY ooe.fechaColeccion '                        
 IF @TipoOrdenacion=2                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY ooe.fechaColeccion desc '                        
END                         
                  
IF @OrdenarPor=2---fecha de recepción LAB                        
BEGIN                        
 IF @TipoOrdenacion=1                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY ooe.fechaRecepcionP '                        
 IF @TipoOrdenacion=2                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY ooe.fechaRecepcionP desc '                     
END                  
                       
IF @OrdenarPor=3---enfermedad                        
BEGIN                      
 IF @TipoOrdenacion=1                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY enfermedad '                        
 IF @TipoOrdenacion=2                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY enfermedad desc '                        
END                         
                  
IF @OrdenarPor=4---documento identidad                        
BEGIN                        
 IF @TipoOrdenacion=1                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY DocIdentidad '                        
 IF @TipoOrdenacion=2                   
  set @cadenaSQL = @cadenaSQL + ' ORDER BY DocIdentidad desc '                      
END                         
                  
IF @OrdenarPor=5---documento referencia                        
BEGIN                        
 IF @TipoOrdenacion=1                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY nroOficio '                        
 IF @TipoOrdenacion=2                        
  set @cadenaSQL = @cadenaSQL + ' ORDER BY nroOficio desc '                        
END                         
                
--select count(1) from LogConsultaOnline                  
--SELECT LEN(@cadenaSQL)                
EXEC(@cadenaSQL)                     
--print(@cadenaSQL)                        
drop table #pacientestmp                 
drop table #ordenordenexamentmp                
drop table #usuarioestablecimientotmp                
drop table #ordenestmp                
drop table #ordencodificaciontmp                
--drop table #ordenesparcial                
               
END 