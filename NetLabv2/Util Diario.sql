pNLS_getDistribucionMTV
pNLS_getDistribucionPendienteMTV

alter Procedure pNLS_getDistribucionMTV  
AS  
select   
dmtv.idDistribucionMTV ,  
estadoSolicitud = (case when solmtv.estatusR = 1 then 'Recepcionado' else 'Pendiente de Recepcionar' end ),  
solmtv.codigoSolicitudMTV,  
establecimiento = (Select Nombre from Establecimiento where idEstablecimiento = solmtv.idEstablecimiento and estado = 1),  
Convert(date,solmtv.fechaEnvioSolicitudMTV) fechaEnvioSolicitudMTV,  
solmtv.cantidadSolicitudMTV,  
dmtv.fechaRecojoMTV,  
dmtv.idSolicitudMTV  
from   
solicitudmtv solmtv  with  (nolock)  
inner join distribucionmtv dmtv  with  (nolock) on solmtv.idsolicitudMTV = dmtv.idsolicitudMTV


select * from solicitudmtv
select * from distribucionmtv
select * from distribucionRecepcionMTV


Create Proc pNLU_fechaRecojodistribucionMTV
 @idSolicitudMtv uniqueidentifier,
 @fechaRecojoMTV datetime
--set @idSolicitudMtv = '04291A00-3BD5-494C-B067-2B060CB0D22B'
AS
Begin

Update distribucionMTV set fechaRecojoMTV = @fechaRecojoMTV where idSolicitudMtv = @idSolicitudMtv

select 
 FechaAtencionMtv = dmtv.fechaAsignaMTV
,UsuarioAtencion = (select nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario where idUsuario = dmtv.idUsuarioAsignaMTV)
,NroMtvSolicitado = solmtv.cantidadSolicitudMTV
,NroMtvAsignado = dmtv.cantidadAsignadoMtv,
dmtv.FechaRecojoMTV,
email = (Select correo from Usuario where idUsuario = solmtv.idUsuarioRegistro ),
codigoSolicitud = solmtv.codigoSolicitudMTV
from   
solicitudmtv solmtv  with  (nolock)  
inner join distribucionmtv dmtv  with  (nolock) on solmtv.idsolicitudMTV = dmtv.idsolicitudMTV
where solmtv.idSolicitudMtv = @idSolicitudMtv
End 
select * from usuario 



  
  
Alter Procedure pNLS_getDistribucionPendienteMTV  
@idEstablecimiento int  
AS  
select   
dmtv.idDistribucionMTV ,  
estadoRecepcionMTV = (case when dmtv.estatusRecepcion = 1 then 'Recepcionado' else 'Pendiente de Recepcionar' end ),  
dmtv.fechaRecepcionMTV,  
estadoSolicitud = (case when solmtv.estatusR = 1 then 'Recepcionado' else 'Pendiente de Recepcionar' end ),  
estadoConfirmaFechaRecojo = (case when solmtv.confirmarFechaRecojo = 1 then 'Confirmado' else 'por Confirmar' end ), 
dmtv.fechaRecojoMTV,
solmtv.codigoSolicitudMTV,  
Convert(date,solmtv.fechaEnvioSolicitudMTV) fechaEnvioSolicitudMTV,  
dmtv.fechaAsignaMTV,  
dmtv.idSolicitudMTV,  
dmtv.cantidadAsignadoMtv  
from   
solicitudmtv solmtv  with  (nolock)  
inner join distribucionmtv dmtv  with  (nolock) on solmtv.idsolicitudMTV = dmtv.idsolicitudMTV  
where solmtv.idEstablecimiento = @idEstablecimiento



Create Proc pNLU_ConfirmaFechaRecojoMTV
 @idSolicitudMtv uniqueidentifier
AS
Begin
Update solicitudmtv set confirmarFechaRecojo = 1 where idSolicitudMtv = @idSolicitudMtv
End


select * from Examen where nombre like '%sars%'
select * from examenMEtodo where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'



select * from OpcionDato where idOpcionDato = 383
Update OpcionDato set estado = -2 where idOpcionDato = 383


select * from CargoUsuarioEstablecimiento

where nombre like '%Gen%'

Update Examen set estado = 1 where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'




sp_helptext pNLS_OrdenAnalitoResultadobyCodificacionExamen


/*******************************************************************************                                      
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                              
Creado por: Juan Muga.                            
Fecha Creacion: 18/12/2022                                
******************************************************************************                            
exec pNLS_ConfiguracionResultadoGenomaCovid '00R16ACXXR','b.1200.12'
---        
*/
Alter Procedure [dbo].[pNLS_ConfiguracionResultadoGenomaCovid]                            
 @codigoMuestra VARCHAR(10) ,
 @Linaje varchar(200)
AS                                      
BEGIN               
Declare @idOrdenExamen uniqueidentifier
DECLARE @v_fechaRegistro DATETIME        
--
 SELECT @idOrdenExamen = idOrdenExamen      
 FROM ORDENEXAMEN oe WITH (NOLOCK)      
 INNER JOIN OrdenMuestra om WITH (NOLOCK) ON oe.idorden = om.idOrden      
 INNER JOIN MuestraCodificacion mc WITH (NOLOCK) on om.idMuestraCod = mc.idMuestraCod      
 WHERE mc.codificacion = @codigoMuestra      
 AND oe.idExamen = '109DC5AF-FAED-4FAE-A47E-2FA9EF405CC5'     
 --        
 SELECT @v_fechaRegistro = MAX(ora2.fechaRegistro)      
 FROM ordenexamen oe2  WITH (NOLOCK)      
 INNER JOIN OrdenResultadoAnalito ora2 WITH (NOLOCK) on oe2.idOrdenExamen = ora2.idOrdenExamen        
 INNER JOIN OrdenExamenOrdenMuestra oexom2  WITH (NOLOCK) on oe2.idOrdenExamen = oexom2.idOrdenExamen        
 WHERE  oe2.idOrdenExamen =  @idOrdenExamen        
 ---- 
 declare @vidAnalitoOpcionResultado varchar(100)
 declare @vnroOpcR int
 --
 select @vidAnalitoOpcionResultado = idAnalitoOpcionResultado 
 from AnalitoOpcionResultado 
 where idAnalito = '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45' 
 and glosa like '%' + @Linaje + ''
 and estado = 1;
--
if len(isnull(@vidAnalitoOpcionResultado,'')) = 0 
Begin
    --    
    select @vnroOpcR = max(ordenOpcR) + 1        
    from AnalitoOpcionResultado 
    where idAnalito = '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45' 
    and estado = 1;
    --
    Insert into AnalitoOpcionResultado 
    select '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45' , 'Linaje ' + @Linaje,@vnroOpcR,1,@v_fechaRegistro,72,null,null,1,'7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45',null,1
    --
End
 --
SELECT DISTINCT  oe.idOrdenExamen,        
                 ora.idOrdenResultadoAnalito,        
                 ora.idAnalito,
                 @vidAnalitoOpcionResultado as 'idAnalitoOpcionResultado'
FROM ordenexamen oe WITH (NOLOCK)      
INNER JOIN OrdenResultadoAnalito ora WITH (NOLOCK) ON oe.idOrdenExamen = ora.idOrdenExamen                            
INNER JOIN OrdenMuestraRecepcion omr WITH (NOLOCK) ON oe.idOrden = omr.idOrden                
WHERE  oe.idOrdenExamen =  @idOrdenExamen            
AND ora.estado = 1                       
AND ora.resultado is null                
AND (omr.conformeP is not null AND omr.conformeR is not null AND omr.fechaValidarMuestra is not null)  
and ora.idAnalito = '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45' 
AND ora.fechaRegistro = @v_fechaRegistro        
END


select * from usuario where login = 'jmuga'
Update Usuario set contrasenia = PWDENCRYPT('123') where login = 'jmuga'

select * from examenanalito where  idExamen = '109DC5AF-FAED-4FAE-A47E-2FA9EF405CC5' --QA
select * from ExamenMetodo where  idExamen = '109DC5AF-FAED-4FAE-A47E-2FA9EF405CC5' 
select * from examenanalito where  idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376' --Prd
select * from analito where idAnalito = '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45'--qa
select * from analito where idAnalito = '14F40329-22F6-4F30-A366-62575BEEFA26'--prd


select * 
from AnalitoOpcionResultado 
where idAnalito = '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45' and estado = 1 
order by ordenOpcR desc--qa


select * 
from AnalitoOpcionResultado 
where idAnalito = '14F40329-22F6-4F30-A366-62575BEEFA26' and estado = 1 --prd

select top 1 * from ordenExamen  where  idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'
select * from OrdenREsultadoAnalito where idOrdenExamen = 'E76988C3-8F28-42E3-8BED-000152D8D1DE'


[{"AnalitoId":"14f40329-22f6-4f30-a366-62575beefa26",
"Id":"14F40329-22F6-4F30-A366-62575BEEFA26",
"Value":"3584",
"IdOrdenExamen":"e76988c3-8f28-42e3-8bed-000152d8d1de",
"IdOrdenResultadoAnalito":"4e6a3d7d-bea7-42da-b11d-027fdb4225bc",
"Tipo":"combo",
"visible":0}]



    declare @vidOrdenResultadoAnalitod varchar(100)
    declare @vnroOpcR int, @Linaje varchar(100)
    set @Linaje = 'B.1.1'
    --
    select @vidOrdenResultadoAnalitod = idAnalitoOpcionResultado 
    from AnalitoOpcionResultado 
    where idAnalito = '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45' 
    and glosa like '%' + @Linaje + ''
    and estado = 1;
    --
    select *
    from AnalitoOpcionResultado 
    where idAnalito = '7D06A190-FF0B-4C1E-9FC1-81D6C6E26B45' 
    and glosa like '%' + @Linaje + ''
    and estado = 1;
    --
    select @vidOrdenResultadoAnalitod
    --
    if len(isnull(@vidOrdenResultadoAnalitod,'')) = 0    
    Begin
        print 1
    End 
    else
     print 2
    
    
    
sp_helptext pNLU_OrdenResultadoAnalitoResultadoInterfazSimed    


/*******************************************************************************                        
Descripcion: Registra los resultados de la prueba ejecutada interfaz Genoma.                        
Creado por: Juan Muga                        
Fecha Creacion: 02/09/2022          
*******************************************************************************/                        
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazGenoma]                        
@IdOrdenResultadoAnalito uniqueidentifier,                        
@Resultado varchar(max),               
@idExamenMetodo int,                         
@Observacion varchar(1000),              
@convResultado varchar(max),            
@login varchar(100),  
@RESPUESTA varchar(100) OUTPUT    
AS                        
BEGIN                        
 DECLARE @GETDATE DATETIME        
 SELECT @GETDATE = GETDATE()        
 declare @idOrdenExamen varchar(36)           
 declare @estadoE int                        
 declare @IdUsuario int               
 --
 select @idOrdenExamen = idOrdenExamen 
 from OrdenResultadoAnalito with (nolock) 
 where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                  
 --
 Select @IdUsuario = idUsuario 
 from Usuario with (nolock) 
 where login = @login    
 --
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = @idOrdenExamen  

Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))   
 --       
if @valor = 1  
Begin  
if @estadoE=7                        
begin                        
update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo           
where idOrdenExamen=@idOrdenExamen                  
--                           
Update OrdenResultadoAnalito                         
set resultado = @Resultado,
    observacion = @Observacion,
    idUsuarioRegistro = @IdUsuario,
    fechaRegistro = @GETDATE,      
    convResultado = @convResultado                  
where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                   
--   
set @RESPUESTA = '1'  
--  
End          
End  
else
set @RESPUESTA = 'Usuario sin acceso'
END

Create Table ResultadoGenomaTrama(
codigoMuestra varchar(10) not null,
linaje varchar(100),
variante varchar(100),
usuario varchar(100),
fechaRegistro datetime
)


Create  Procedure pNLI_ResultadoGenoma
(
@codigoMuestra varchar(10),
@linaje varchar(100),
@variante varchar(100),
@usuario varchar(100)
)
AS
Begin

Insert into ResultadoGenomaTrama (codigoMuestra,linaje,variante,usuario,fechaRegistro)
values ( @codigoMuestra,@linaje,@variante,@usuario,getdate())

End



select newid()

sp_helptext pNLS_ConsultaDatosUsuarioAlerta





/*******************************************************************************************************  
 Descripcion: Procedimiento almacenado que muestra los datos del usuario que libera el resultado.  
 Autor: Marcos Mejia Suazo  
 Fecha: 04-11-2019  
 exec pNLS_ConsultaDatosUsuarioAlerta '5B9E65FA-00ED-48FD-B253-6D976A97CDFA'  
********************************************************************************************************/  
ALTER PROCEDURE pNLS_ConsultaDatosUsuarioAlerta  
@idOrdenExamen varchar(100)  
as  
Declare @idLaboratorio int  

Declare @idTipoLab int  
Declare @idNivelAprobacion int  
Declare @idExamen varchar(100)  
Declare @nombreExamen varchar(100)  
Declare @codificacion varchar(15)  
  
select @idLaboratorio = omr.idLaboratorioDestino, @idExamen = oe.idExamen, @codificacion = mc.codificacion,  
@nombreExamen = ex.nombre    
from Orden o   
inner join OrdenExamen oe on o.idOrden = oe.idOrden  
inner join Examen ex on oe.idExamen = ex.idExamen and ex.estado = 1  
inner join OrdenMuestra ox on o.idOrden = ox.idOrden  
inner join MuestraCodificacion mc on ox.idMuestraCod = mc.idMuestraCod  
inner join OrdenMaterial om on oe.idOrden = om.idOrden and oe.idOrdenExamen = om.idOrdenExamen  
inner join OrdenMuestraRecepcion omr on om.idOrden = omr.idOrden and om.idordenMaterial = omr.idOrdenMaterial  
where oe.idOrdenExamen = @idOrdenExamen  
  
select @idTipoLab = idLaboratorio from Establecimiento where idEstablecimiento = @idLaboratorio  
  
if @idTipoLab = 1  
Begin  
 set @idNivelAprobacion = 8  
End  
Else  
Begin  
 set @idNivelAprobacion = 7  
End  
  
select (u.nombres +' '+ u.apellidoPaterno +' '+ u.apellidoMaterno) as liberador,u.correo,u.telefonoContacto, @codificacion CodigoMuestra,@nombreExamen nombreExamen  
from Usuario u 
inner join UsuarioEnfermedadExamen uee on u.idUsuario = uee.idUsuario 
and u.estado = 1 and uee.estado = 1 and u.estatus in (1,2)  
where idNivelAprobacion = @idNivelAprobacion 
and uee.idExamen in (@idExamen) and u.idUsuario not in (72,162,160,190,367,2480)

sp_helptext pNLU_OrdenSolicitaIngresoResultados_v2


/*******************************************************************************          
Descripcion: SOLICITA ORDEN PARA INGRESO DE RESULTADOS.          
Creado por: SOTERO BUSTAMANTE          
Fecha Creacion: 01/01/2017          
Modificacion: AUTORIZACION DE INGRESO DE RESULTADOS        
*******************************************************************************/          
CREATE PROCEDURE  [dbo].[pNLU_OrdenSolicitaIngresoResultados_V2]          
@IdOrdenExamen uniqueidentifier,          
@IdUsuario int,         
@estatusSol int ,        
@observaSol varchar(200) = '',  
--@lrmotivo int = null,  
@lrmotivos as dbo.IdMotivoLR readonly,  
@lrotromotivo varchar(50) = null,  
@lrcomentarioadicional varchar(100) = null  
  
AS          
BEGIN          
    SET NOCOUNT ON;  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 if @estatusSol=1 --LIBERACION DE RESULTADO  
 begin          
  update OrdenExamen set estatusSol = @estatusSol,fechaSol= @GETDATE, idUsuarioSol = @IdUsuario  
  --, LRMotivo = @lrmotivo  
  , LROtroMotivo = @lrotromotivo, LRComentarioAdicional = @lrcomentarioadicional, LRFechaRegistro = @GETDATE, LRUsuarioRegistro = @IdUsuario  
  where idOrdenExamen = @IdOrdenExamen  
    
  insert into OrdenExamenLiberacionResultado(IdOrdenExamen,IdMotivo,Estado,FechaSolicitud,UsuarioSolicitud)  
  select @IdOrdenExamen, Id, 1, @GETDATE, @IdUsuario  
  from @lrmotivos  
 end  
  
 if @estatusSol=2          
 begin          
  update OrdenExamen set estatusSol = @estatusSol,fechaAprobacion = @GETDATE, idUsuarioAprobacion = @IdUsuario         
  where idOrdenExamen = @IdOrdenExamen      
 end         
END

select * from OrdenExamenLiberacionResultado order by fechaSolicitud

Update usuario set contrasenia = PWDENCRYPT('123') where login = 'jarunich'
sp_helptext pNLS_ValidacionesSolicitudes_v2


/*******************************************************************************              
Descripcion: Obtiene informacion de las ordenes listas para la LIBERACION de resultados.              
Creado por: SOTERO BUSTAMANTE              
Fecha Creacion: 28/10/2017              
Modificacion: Se agegaron comentarios        
EXEC pNLS_ValidacionesSolicitudes_v2 2480, 0, '','11/01/2022','10/02/2022','','',994, 1  
*******************************************************************************/              
ALTER PROCEDURE [dbo].[pNLS_ValidacionesSolicitudes_v2]                
@idUsuario int,                
@FechaSolicitud int,                
@CodigoOrden varchar(20),                
@FechaDesde date,                 
@FechaHasta date,                
@NroOficio varchar(20),                
@NroDocumento varchar(20),                
@IdLaboratorioUsuario int ,        
@EstadoSol int               
AS             
--           
if @NroDocumento is null                
 set @NroDocumento=''                
                
if @NroOficio is null                
 set @NroOficio=''                
                
if @CodigoOrden is null                
 set @CodigoOrden=''                
        
if @EstadoSol is null        
 set  @EstadoSol = 0        
      
Declare @idNivelAprobacion int = (select idNivelAprobacion from Usuario (nolock) where idUsuario = @idUsuario)      
          
SET NOCOUNT ON                
           
BEGIN      
  
If @idNivelAprobacion = 8  
Begin  
select distinct o.idOrden, o.idEstablecimiento, e.nombre AS NombEstab, e.codigoUnico, p.nroDocumento,
 o.fechaSolicitud as fechaSolicitud,                
 oe.fechaSol as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                
 ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,omr.estatusP,P.genero,                 
 p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                    
 oe.estatusSol,                   
 dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,oe.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                
 dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,oe.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO  ,      
 ex.nombre 'NombreExamen', oe.idexamen 'idExamen',oe.idordenExamen  
 ,oe.LRComentarioAdicional  
 ,isnull(oelr.IdMotivo, 0) IdMotivo  
 from Orden o With (nolock)                
 inner join OrdenExamen oe With (nolock) on oe.idOrden = o.idOrden       
 inner join Examen ex With (nolock) on oe.idExamen = ex.idExamen  
 --and ex.idExamen in (select x.idexamen from UsuarioEnfermedadExamen x where x.idExamen = ex.idExamen and x.idUsuario = @idUsuario)    
 inner join AreaProcesamientoExamen ape With (nolock) on ape.idExamen = oe.idExamen                  
 --inner join UsuarioAreaProcesamiento apu With (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento            
 inner join UsuarioEnfermedadExamen uee With (nolock) on uee.idUsuario = @idUsuario and uee.estado = 1 and ex.idExamen = uee.idExamen     
 inner join Establecimiento e With (nolock) on e.idEstablecimiento = o.idEstablecimiento                 
 inner join OrdenMuestra om With (nolock) on om.idOrden = o.idOrden                 
 inner join MuestraCodificacion mc With (nolock) on mc.idMuestraCod = om.idMuestraCod                 
 inner join OrdenMaterial oma With(nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                 
 inner join OrdenMuestraRecepcion omr With (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                 
 inner join Paciente p With (nolock) on p.idPaciente = o.idPaciente                 
 inner join ListaDetalle ld With (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                  
 inner join ListaDetalle ldtd With (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                 
 INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino and l.codigoInstitucion = 20  
 left join OrdenExamenLiberacionResultado oelr with (nolock) on oe.idOrdenExamen = oelr.IdOrdenExamen  
 where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                
  and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1                 
  and oma.estado=1 and oe.ingresado=1 and (oe.validado is null or oe.validado=1)                
  and (oe.estatusE=10 or oe.estatusE=11) -- and OE.estatusSol in (1,2)              
  and (@NroOficio = '' or LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%')                
  and (@NroDocumento is null or @NroDocumento = '' or LTRIM(RTRIM(p.nroDocumento)) LIKE '%'+ LTRIM(RTRIM(@NroDocumento)) + '%')                
  and (@CodigoOrden = '' or (LTRIM(RTRIM(mc.codificacion)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%') or (LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'))              
  --and omr.idLaboratorioDestino =@IdLaboratorioUsuario                 
  AND oe.fechaSol between @FechaDesde AND convert(varchar(10),convert(datetime,@FechaHasta)+1,112)         
  AND (oe.estatusSol = (Case when @EstadoSol = 0 then 1 Else @EstadoSol end) or  oe.estatusSol = (Case when @EstadoSol = 0 then 2 Else @EstadoSol end))        
 group by  o.idOrden, o.idEstablecimiento, e.nombre, e.codigoUnico, p.nroDocumento,           
 o.fechaSolicitud, oe.fechaSol, o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,          
 omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol , oe.idordenExamen  ,oe.idExamen,ex.nombre,omr.idLaboratorioDestino, oe.LRComentarioAdicional, oelr.IdMotivo  
 order by fechaRegistro desc   
End   
Else  
Begin           
 select distinct o.idOrden, o.idEstablecimiento, e.nombre AS NombEstab, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                
 oe.fechaSol as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                
 ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,omr.estatusP,P.genero,                 
 p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,            
  /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/            
 oe.estatusSol,            
 --estatusSol = case when oe.estatusSol = 0 then 'SOLICITA_INGRESO' WHEN oe.estatusSol = 1 then 'SOLICITA_OK' WHEN oe.estatusSol = 2 then 'SOLICITA_NO' END,               
 /***************************************************************************************/            
 dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,oe.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                
 dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,oe.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO  ,      
 ex.nombre 'NombreExamen', oe.idexamen 'idExamen',oe.idordenExamen  
 ,oe.LRComentarioAdicional  
 ,isnull(oelr.IdMotivo, 0) IdMotivo  
 from Orden o With (nolock)                
 inner join OrdenExamen oe With (nolock) on oe.idOrden = o.idOrden       
 inner join Examen ex With (nolock) on oe.idExamen = ex.idExamen  
 --and ex.idExamen in (select x.idexamen from UsuarioEnfermedadExamen x where x.idExamen = ex.idExamen and x.idUsuario = @idUsuario)    
 --inner join AreaProcesamientoExamen ape With (nolock) on ape.idExamen = oe.idExamen                  
 --inner join UsuarioAreaProcesamiento apu With (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento            
 inner join UsuarioEnfermedadExamen uee With (nolock) on uee.idUsuario = @idUsuario and uee.estado = 1  and ex.idExamen = uee.idExamen     
 inner join Establecimiento e With (nolock) on e.idEstablecimiento = o.idEstablecimiento                 
 inner join OrdenMuestra om With (nolock) on om.idOrden = o.idOrden                 
 inner join MuestraCodificacion mc With (nolock) on mc.idMuestraCod = om.idMuestraCod                 
 inner join OrdenMaterial oma With(nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                 
 inner join OrdenMuestraRecepcion omr With (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                
 inner join Paciente p With (nolock) on p.idPaciente = o.idPaciente                 
 inner join ListaDetalle ld With (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                  
 inner join ListaDetalle ldtd With (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7      
 INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino and l.codigoInstitucion != 20  
 left join OrdenExamenLiberacionResultado oelr with (nolock) on oe.idOrdenExamen = oelr.IdOrdenExamen  
 where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                
  and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1                 
  and oma.estado=1 and oe.ingresado=1 and (oe.validado is null or oe.validado=1)                
  and (oe.estatusE=10 or oe.estatusE=11) -- and OE.estatusSol in (1,2)              
and (@NroOficio = '' or LTRIM(RTRIM(o.nroOficio)) LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%')                
  and (@NroDocumento is null or @NroDocumento = '' or LTRIM(RTRIM(p.nroDocumento)) LIKE '%'+ LTRIM(RTRIM(@NroDocumento)) + '%')                
  and (@CodigoOrden = '' or (LTRIM(RTRIM(mc.codificacion)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%') or (LTRIM(RTRIM(o.codigoOrden)) LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'))              
  --and omr.idLaboratorioDestino =@IdLaboratorioUsuario                 
  AND oe.fechaSol between @FechaDesde AND convert(varchar(10),convert(datetime,@FechaHasta)+1,112)         
  AND (oe.estatusSol = (Case when @EstadoSol = 0 then 1 Else @EstadoSol end) or  oe.estatusSol = (Case when @EstadoSol = 0 then 2 Else @EstadoSol end))        
 group by  o.idOrden, o.idEstablecimiento, e.nombre, e.codigoUnico, p.nroDocumento,           
 o.fechaSolicitud, oe.fechaSol, o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,          
 omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol , oe.idordenExamen  ,oe.idExamen,ex.nombre,omr.idLaboratorioDestino, oe.LRComentarioAdicional, oelr.IdMotivo  
 order by fechaRegistro desc            
END   
End  
  
  Update Usuario set contrasenia = PWDENCRYPT('123') where login = 'anorelue'


sp_helptext  pNLS_Validaciones

/*******************************************************************************                                                    
Descripcion: Obtiene informacion de las ordenes listas para la validacion de resultados.                                                    
Creado por: Terceros                                                    
Fecha Creacion: 01/01/2017                                                    
Modificacion: Se agegaron comentarios                                                    
Modificacion 15-10-2020 se quito top, se agrego indice especifico en ordenexamen                
exec pNLS_Validaciones_2 72,1,null,'14/10/2020','15/10/2020',null,null,995,1,0,'00000000-0000-0000-0000-000000000000'              
exec pNLS_Validaciones 190,1,'11129AAEDZ','12/09/2021','13/09/2021','',null,995,11,0,'00000000-0000-0000-0000-000000000000'            
exec pNLS_Validaciones 190,1,'','01/01/2021','30/01/2021','',null,15842,10,0,'00000000-0000-0000-0000-000000000000'            
exec pNLS_Validaciones 1301,1,'41220','15/10/2020','16/10/2020',null,null,995,10,0,'00000000-0000-0000-0000-000000000000'            
exec pNLS_Validaciones 1301,1,'417537','16/10/2020','17/10/2020',null,null,995,10,0,'00000000-0000-0000-0000-000000000000'            
exec pNLS_Validaciones 4285,1,'','21/07/2022','22/07/2022','','',22595,11,0,'00000000-0000-0000-0000-000000000000'    
select * from Establecimiento where nombre like '%maxime%'    
*******************************************************************************/                                                    
ALTER PROCEDURE [dbo].[pNLS_Validaciones] -- ojo al pollo.. no es el sp de prod... es un clon....               
@idUsuario int,                                                      
@FechaSolicitud int,      -- si 1... importa filtrar las fechas y lo demas puede ser opcional                                                   
--            
@CodigoOrden varchar(20),           -- mandatorio                                             
@FechaDesde date,                   -- condicional mandatorio                                    
@FechaHasta date,                   -- condicional mandatorio                                    
@NroOficio varchar(20),             -- mandatorio                                         
@NroDocumento varchar(20),          -- mandatorio            
@IdLaboratorioUsuario int, -- siempre se manda -- es prioritario                                            
--            
@Estado int,                                          
@idEnfermedad int,                                          
@idExamen uniqueidentifier                                          
AS                                                      
if @NroDocumento is null                                                      
 set @NroDocumento=''                                                      
                                                      
if @NroOficio is null                                                      
 set @NroOficio=''                                                      
                                                      
if @CodigoOrden is null                                                      
    set @CodigoOrden=''                                                      
else              
 set @CodigoOrden =  LTRIM(RTRIM(@CodigoOrden))              
-----------------------------------------------------------            
If @Estado Is Null            
 Set @Estado = 0            
            
If @idEnfermedad Is Null            
 Set @idEnfermedad = 0            
            
If @idExamen Is Null            
 Set @idExamen = '00000000-0000-0000-0000-000000000000'            
-----------------------------------------------------------            
If @NroDocumento <> '' or @NroOficio <> '' or @CodigoOrden <> ''            
Begin            
 set @FechaSolicitud = -1            
 set @Estado = 0            
End               
-----------------------------------------------------------                             
 -- FORZAR A QUE MAXIMO SE BUSQUE INFORMACION DE UN MES              
if @FechaSolicitud = -1 -- SIN CONSIDERAR RANGO DE FECHA -> BUSCAR ENTRE DIA ACTUAL Y UN MES ANTES              
begin              
  set @FechaHasta = getdate()         
set @FechaDesde = DATEADD(MONTH, -1, @FechaHasta)              
end              
 else if (@FechaSolicitud <> -1 and DATEDIFF(day, @FechaDesde, @FechaHasta) > 30) -- SI RANGO SELECCIONADO ES MAYOR A 30 DIAS              
begin              
  set @FechaDesde = DATEADD(MONTH, -1, @FechaHasta)              
end              
              
Declare @vFecha_Hasta Varchar(10)              
Select @vFecha_Hasta = convert(varchar(10),convert(datetime,@FechaHasta)+1,112)              
            
               
SET NOCOUNT ON                  
    
If [dbo].[fn_UsuarioActivo](@idUsuario,4) >= 1    
Begin    
------------------------------------Agrupacion de laboratorios destino---------------------------------------     
 select idEstablecimiento into #AgrupacionLaboratorio from [dbo].[fNLS_RetornaLaboratoriosAgrupados](@IdLaboratorioUsuario)    
-------------------------------------------------------------------------------------------------------------     
 Create Table #tmp_orden   (             
     Id Int Identity(1,1),            
  idOrden uniqueidentifier null            
 )              
 Create Table #tmp_orden_2 (             
     Id Int Identity(1,1),            
     idOrden uniqueidentifier null            
 )            
--            
If @NroDocumento <> '' or @NroOficio <> '' or @CodigoOrden <> ''            
Begin            
 if @CodigoOrden <> ''             
 begin            
  if exists (select 1 from Orden o with (nolock) where o.codigoOrden LIKE '%' + @CodigoOrden + '%' )              
  begin              
   insert into #tmp_orden_2 (idOrden)              
   select idOrden             
   from Orden o  with (nolock)            
   where o.codigoOrden LIKE '%' + @CodigoOrden + '%'             
     and o.estatus in (2,3)                   
              and o.estado = 1             
  end              
  else              
  begin              
   if exists (select 1 from MuestraCodificacion mc With (Nolock)              
        where    mc.codificacion LIKE '%'+ @CodigoOrden + '%'                          
        or mc.codigoLineal LIKE '%'+ @CodigoOrden + '%'  )              
   begin            
    insert into #tmp_orden_2 (idOrden)              
    select distinct om.idOrden               
    from OrdenMuestra om  with (nolock)            
    inner join MuestraCodificacion mc with (nolock) on om.idMuestraCod = mc.idMuestraCod              
    where    mc.codificacion LIKE '%'+ @CodigoOrden + '%'                         
       or mc.codigoLineal LIKE '%'+ @CodigoOrden + '%'              
    end              
  end              
 end            
 --            
 if @NroOficio <> ''            
 begin            
  if exists (select 1 from Orden o with (nolock) where o.nroOficio LIKE '%' + @NroOficio + '%' )              
  begin              
   insert into #tmp_orden_2 (idOrden)              
   select idOrden             
   from Orden o with (nolock)            
   where o.nroOficio LIKE '%' + @NroOficio + '%'              
     and o.estatus in (2,3)                   
              and o.estado = 1             
  end            
 end            
 --            
 if @NroDocumento <> ''            
 begin            
  if exists (select 1 from Paciente p with (nolock) where p.nroDocumento = @NroDocumento)              
  begin              
   insert into #tmp_orden_2 (idOrden)              
   select idOrden              
   from Orden o with (nolock)            
   inner join Paciente p with (nolock) on o.idPaciente = p.idPaciente            
   where p.nroDocumento = @NroDocumento              
     and o.estatus in (2,3)                   
              and o.estado = 1             
  end            
 end            
 -----------------------------------------------------            
 --filtrar laboratorio            
 -- puede ser redundante pero es necesario que estos datos pertenezcan al laboratorio que hace la consulta            
 --            
 Create Index ix_tmp_orden_2_001 on #tmp_orden_2(idOrden)            
 -- insertar ordenes sin repeticion            
 Insert into #tmp_orden (idOrden)            
 Select Distinct o.idOrden             
 From #tmp_orden_2 o with (nolock)            
 Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                  
    Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @IdLaboratorioUsuario             
   and omr.estatus   = 3             
   and omr.estado    = 1             
   and omr.estatusR  = 3     
and omr.conformeR = 1             
   and omr.estatusP  = 6            
end            
Else    --             
Begin            
    -- aqui se analiza el filtro @FechaSolicitud            
 -- @FechaSolicitud = -1 usar los filtros pero pueden venir todos nulos. en este caso se considera todo el laboratorio            
 --                      para este caso se sugiera que se deberian usar fechas por defecto pues nunca son nulas.            
 if @FechaSolicitud = -1            
 begin            
     -- se trae todo la data de un laboratio. Al dia 18/10/2020 traera maximo 393,000 reg            
     Insert into #tmp_orden (idOrden)            
  Select o.idOrden             
  From Orden o with (nolock)            
  Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                  
  Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)---= @IdLaboratorioUsuario             
    and o.fechaRegistro between @FechaDesde AND @vFecha_Hasta              
    and o.estatus in (2,3)                   
          and o.estado = 1            
    and omr.estatus   = 3             
    and omr.estado    = 1             
    and omr.estatusR  = 3              
    and omr.conformeR = 1             
    and omr.estatusP  = 6            
        Order BY o.fechaRegistro desc            
 end            
 --            
 if @FechaSolicitud = 1 -- filtrar por fecha de solicitud y por laboratorio            
 begin            
     -- Al dia 18/10/2020 solo traera por dia maximo 3,500 reg,             
  -- siendo el promedio maximo 1900            
  -- con una media mensual de 57000 en el peor de los casos            
  -- la media actual de toda la tabla en estos filtros es 60            
  Insert into #tmp_orden (idOrden)            
  Select  o.idOrden             
  From Orden o with (nolock)        
  inner join OrdenExamen oe with (Nolock) on o.idOrden = oe.idOrden and estatusE = @Estado         
  Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                  
  Where o.fechaSolicitud between @FechaDesde And @vFecha_Hasta            
    and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario             
    --            
    and o.estatus in (2,3)                   
          and o.estado = 1            
    and omr.estatus   = 3             
    and omr.estado    = 1             
    and omr.estatusR  = 3              
    and omr.conformeR = 1             
    and omr.estatusP  = 6            
    Order By o.fechaSolicitud  desc            
 end            
 --            
 if @FechaSolicitud = 2 -- filtrar por fechas de coleccion y por laboratorio            
 begin            
 print 'aqui'          
 print @FechaDesde      
 print @vFecha_Hasta      
  Insert into #tmp_orden (idOrden)            
  Select o.idOrden             
  From Orden o With (Nolock)         
  inner join OrdenExamen oe with (Nolock) on o.idOrden = oe.idOrden and estatusE = @Estado          
  Inner Join OrdenMuestra om with (nolock) on o.idOrden = om.idOrden            
  Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                  
  Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario             
    and om.fechaColeccion between @FechaDesde AND @vFecha_Hasta            
    --            
    and o.estatus in (2,3)                   
          and o.estado = 1            
    and omr.estatus   = 3             
    and omr.estado    = 1             
    and omr.estatusR  = 3              
    and omr.conformeR = 1             
    and omr.estatusP  = 6            
    Order By om.fechaColeccion  desc            
 end            
end            
--            
Create Index ix_tmp_orden_000 on #tmp_orden(Id)              
--            
Declare @Control Int            
Select @Control = Count(1) From #tmp_orden            
If @Control > 5000            
Begin            
    Delete #tmp_orden Where Id > 1000            
End               
--            
Create Index ix_tmp_orden_001 on #tmp_orden(idOrden)            
--------------------------------------------------              
--select @FechaSolicitud,@idExamen,@idEnfermedad,@NroOficio,@Estado,@CodigoOrden              
--              
If @FechaSolicitud = -1  Or @FechaSolicitud = 1 Or @FechaSolicitud = 2            
Begin              
 --------------------------------            
    print 'temp1'              
    --select * from orden o inner join   ordenmuestrarecepcion omr  on o.idOrden = omr.idOrden where o.codigoOrden = '08265AAF121'              
    Select Distinct                
       o.idOrden, o.idEstablecimiento,                
       o.fechaSolicitud, o.fechaRegistro,                
       o.idPaciente,o.codigoOrden,                
       o.nroOficio, o.estatus,                
       o.idProyecto, o.estado,                
       oe.idexamen, oe.idOrdenExamen ,          
       oe.estatusSol,             
       oe.conforme, oe.motivoNoConforme,                  
       oe.codigoExamen,                  
       oe.estatusE,                   
       oe.idEnfermedad,                
       oe.ingresado, oe.validado  ,        
     omr.estatusP -- que mello... aqui si tengo que revisar modelo pero voy a suponer que el valor es unico por orden              
     Into #tmp_1              
     from Orden o (nolock)                  
     Inner Join #tmp_orden tto On o.idOrden = tto.idOrden            
     inner join OrdenExamen oe with (nolock, index = ix_OrdenExamen_idorDen) on oe.idOrden = o.idOrden   -- EL MEJOR PLAN DE EJECUCION ES CUANDO SE FUERZA EL INDICE (POR AHORA)               
     Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                  
     Where             
     omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario            
     and oe.estado  = 1                  
     and oe.ingresado = 1               
     and (oe.estatusE = 10 or oe.estatusE = 11)              
     --and o.codigoOrden = '08265AAF121'              
     and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)                                          
     and (@idExamen is null or @idExamen = '00000000-0000-0000-0000-000000000000' or oe.idExamen = @idExamen)                                             
     and (@Estado is null or @Estado = 0 or oe.estatusE=@Estado)               
 --              
 create index ix_tmp_0011 on #tmp_1(idOrden)                 
 create index ix_tmp_0021 on #tmp_1(idexamen)                  
 create index ix_tmp_0031 on #tmp_1(idOrdenExamen)                
 --select count(1) from #tmp_orden with (nolock)            
 --select count(1) from #tmp_1  with (nolock)            
End              
----------------------------------------------------------------            
--select * from #tmp_orden            
--select * from #tmp_1            
----------------------------------------------------------------            
-- Aqui viene el codigo original            
--            
if @FechaSolicitud = -1             
Begin            
    --              
    print 'temp2'            
  select distinct                 
o.idOrden, o.idEstablecimiento,             
     dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen) AS NombEstab, e.codigoUnico, p.nroDocumento,            
     o.fechaSolicitud as fechaSolicitud,                                            
           o.fechaRegistro as fechaRegistro, o.idPaciente,            
     o.codigoOrden AS CodOrden, o.nroOficio,                                                      
           ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,              
           omr.estatusP, -- ojito piojo      
           P.genero,                                                       
           p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                                     
           /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                                  
           o.estatusSol, o.idProyecto,                                                 
           --estatusSol = case when oe.estatusSol = 0 then 'SOLICITA_INGRESO' WHEN oe.estatusSol = 1 then 'SOLICITA_OK' WHEN oe.estatusSol = 2 then 'SOLICITA_NO' END,                            
           isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'') Paciente,                        
           /***************************************************************************************/          
           --dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                                      
           --dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO,      
     dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                                                      
           dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO,                                    
           ex.nombre 'NombreExamen', o.idexamen 'idExamen',o.idordenExamen , ora.convResultado Resultado  ,  ora.resultado JResultado,                                
           Conforme = CASE WHEN o.conforme = 1 THEN 'RESULTADO CONFORME'ELSE 'NO CONFORME' END ,o.motivoNoConforme                          
           ,mc.codificacion codigoMuestra, o.codigoExamen, ex.descripcion    
     --,oelr.Estado AS Modifica_eessorigen    
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,1) AS ModificaEESSOrigen   
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) AS ModificaResultado       
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,3) AS ModificaPaciente_Nombres  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,4) AS ModificaPaciente_ApellidoPaterno
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,5) AS ModificaPaciente_ApellidoMaterno
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,6) AS ModificaPaciente_Direccion
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,7) AS ModificaPaciente_telefono
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,8) AS ModificaPaciente_FecNac
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,9) AS ModificaTipoMuestra   
     --, case when dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) = 0 then o.estatusSol else dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) end AS ModificaResultado    
    From #tmp_1 o (nolock)                
    inner join Examen ex (nolock) on o.idexamen = ex.idexamen                   
    inner join UsuarioEnfermedadExamen eu (nolock) on o.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario and eu.idTipo in (2,3)                                   
    inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = o.idExamen                           
    inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                                                       
    inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                                       
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.fechaColeccion is not null                            
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                                                     
    inner join OrdenMaterial oma (nolock) on     oma.idOrden        = om.idOrden             
                                          and oma.idOrdenMuestra = om.idOrdenMuestra             
                                          and oma.idOrdenExamen  = o.idOrdenExamen             
     -- COMO DIJE NO ME GUSTA ESTE JOIN PERO LO VAMOS A DEJAT AHI              
    left join OrdenMuestraRecepcion omr (nolock) on     oma.idOrdenMaterial = omr.idOrdenMaterial             
                     and oma.idOrden = omr.idOrden            
              and om.idOrden  = omr.idOrden -- verifivsr diseño de bd            
              --                     
    Inner Join OrdenResultadoAnalito ora (nolock) on o.idordenExamen = ora.idordenExamen                                    
    inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                                       
    inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4          
    inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7             
    INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino       
 --left join OrdenExamenLiberacionResultado oelr with(nolock) on o.idOrdenExamen = oelr.IdOrdenExamen                            
    Where             
   omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario     
   and omr.estatusP = 6            
   and om.estado  = 1               
   and ex.estado  in (1,2)                            
      and oma.estado = 1               
   Group by o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen), e.codigoUnico, p.nroDocumento,                                                 
            o.fechaSolicitud, o.fechaRegistro, o.idPaciente, o.codigoOrden,             
   o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,                      
   omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,            
   o.idProyecto    ,ex.nombre,o.IDEXAMEN    ,o.idordenExamen       , ora.convResultado  , ora.resultado,                                  
            o.conforme,o.motivoNoConforme   ,                        
            p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,            
   mc.codificacion, o.codigoExamen, ex.descripcion--,oelr.Estado         
   ,omr.idLaboratorioDestino                     
   Order by fechaRegistro desc                                                       
End                                 
Else             
 If @FechaSolicitud=1                      
 Begin            
  print 'temp3'          
  declare @i int        
  select @i = count(1) from #tmp_1        
  print 'count= '        
  print @i     
        
  declare @i2 int    
  select @i2 = count(1) from #tmp_orden    
   print @i2    
  select distinct                 
               o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen) AS NombEstab, e.codigoUnico,             
      p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                                                      
               o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                                                      
       ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,              
               omr.estatusP,              
               P.genero,         
               p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                                     
               /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                                  
               o.estatusSol, o.idProyecto,                                                 
               --estatusSol = case when o.estatusSol = 0 then 'SOLICITA_INGRESO' WHEN o.estatusSol = 1 then 'SOLICITA_OK' WHEN o.estatusSol = 2 then 'SOLICITA_NO' END,                                          
               isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'') Paciente,                                       
               /***************************************************************************************/                    
               --dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                                      
               --dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO,      
      dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                                                      
      dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO,                                     
               ex.nombre 'NombreExamen', o.idexamen 'idExamen',o.idordenExamen , ora.convResultado Resultado  ,  ora.resultado JResultado,       
              Conforme = CASE WHEN o.conforme = 1 THEN 'RESULTADO CONFORME'ELSE 'NO CONFORME' END ,o.motivoNoConforme                                   
              ,mc.codificacion codigoMuestra, o.codigoExamen, ex.descripcion    
     --,oelr.Estado AS Modifica_eessorigen    
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,1) AS ModificaEESSOrigen    
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) AS ModificaResultado       
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,3) AS ModificaPaciente_Nombres  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,4) AS ModificaPaciente_ApellidoPaterno
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,5) AS ModificaPaciente_ApellidoMaterno
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,6) AS ModificaPaciente_Direccion
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,7) AS ModificaPaciente_telefono
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,8) AS ModificaPaciente_FecNac
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,9) AS ModificaTipoMuestra
     --, case when dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) = 0 then o.estatusSol else dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) end AS ModificaResultado    
        From  #tmp_1 o (nolock)                
  inner join Examen ex (nolock) on o.idexamen = ex.idexamen                                      
  inner join UsuarioEnfermedadExamen eu (nolock) on o.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario  and eu.idTipo in (2,3)                                        
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = o.idExamen                                                        
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1                                                      
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                                       
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.fechaColeccion is not null                                    
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                            
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=o.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden      
  left join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                                            
  INNER JOIN OrdenResultadoAnalito ora (nolock) on o.idordenExamen = ora.idordenExamen                            
  inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                                       
  inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                                                        
  inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                                                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino        
  --left join OrdenExamenLiberacionResultado oelr with(nolock) on o.idOrdenExamen = oelr.IdOrdenExamen                                                    
 Where             
 omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario        
 and omr.estatusP = 6         
 and om.estado = 1              
   and ex.estado in (1,2)                                                     
   and oma.estado=1        
    Group by o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen), e.codigoUnico, p.nroDocumento,                                
                o.fechaSolicitud, o.fechaRegistro, o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,                                                
                omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,o.idProyecto    ,ex.nombre,o.IDEXAMEN    ,o.idordenExamen       , ora.convResultado  , ora.resultado,                                  
                o.conforme,o.motivoNoConforme,                                
                p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,mc.codificacion, o.codigoExamen, ex.descripcion --,oelr.Estado                
     ,omr.idLaboratorioDestino                    
    Order by fechaSolicitud desc                      
    End           
 Else            
 Begin            
  print 'temp4'            
  Select Distinct               
         o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen) AS NombEstab,             
      e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                                                      
         o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                                                      
         ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,              
         omr.estatusP,              
         P.genero,                                                       
         p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                                                  
               /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                                  
         o.estatusSol,o.idProyecto,                                          
         --estatusSol = case when o.estatusSol = 0 then 'SOLICITA_INGRESO' WHEN o.estatusSol = 1 then 'SOLICITA_OK' WHEN o.estatusSol = 2 then 'SOLICITA_NO' END,                                                      
         /***************************************************************************************/                
         isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'') Paciente,      
         --dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                                      
         --dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO   ,         
   dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                                                      
           dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO,                        
         ex.nombre 'NombreExamen', o.idexamen 'idExamen'          ,o.idordenExamen     , ora.convResultado Resultado  ,    ora.resultado JResultado,                
         Conforme = CASE WHEN o.conforme = 1 THEN 'RESULTADO CONFORME'ELSE 'NO CONFORME' END ,o.motivoNoConforme                  
   ,mc.codificacion codigoMuestra, o.codigoExamen, ex.descripcion    
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,1) AS ModificaEESSOrigen   
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) AS ModificaResultado       
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,3) AS ModificaPaciente_Nombres  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,4) AS ModificaPaciente_ApellidoPaterno
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,5) AS ModificaPaciente_ApellidoMaterno
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,6) AS ModificaPaciente_Direccion
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,7) AS ModificaPaciente_telefono
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,8) AS ModificaPaciente_FecNac
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,9) AS ModificaTipoMuestra
  --, case when dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) = 0 then o.estatusSol else dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) end AS ModificaResultado    
  From #tmp_1 o (nolock)                
  inner join Examen ex (nolock) on o.idexamen = ex.idexamen     
  inner join UsuarioEnfermedadExamen eu (nolock) on o.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario and eu.idTipo in (2,3)                                         
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = o.idExamen                                                        
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1                                                        
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                                       
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden  and om.fechaColeccion is not null                                                     
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                                                       
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=o.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                                   
left join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                                                
  INNER JOIN OrdenResultadoAnalito ora (nolock) on o.idordenExamen = ora.idordenExamen                                                
  inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                                       
  inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                                                        
  inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                                                       
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino    
  --left join OrdenExamenLiberacionResultado oelr with(nolock) on o.idOrdenExamen = oelr.IdOrdenExamen     
  Where             
    omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario            
    and om.estado = 1                   
    and ex.estado in (1,2)                
    and oma.estado = 1                   
  Group by o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen), e.codigoUnico, p.nroDocumento, o.fechaSolicitud, o.fechaRegistro, o.idPaciente,                                                 
           o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,o.idProyecto                                       
           ,ex.nombre,o.IDEXAMEN  ,o.idordenExamen          , ora.convResultado  , ora.resultado,                                  
           o.conforme,o.motivoNoConforme   ,                   
           p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,            
     mc.codificacion, o.codigoExamen, ex.descripcion --,oelr.Estado              
   ,omr.idLaboratorioDestino                 
  Order by OM.fechaColeccion desc                                                     
 End      
    
End     
Else    
Begin    
 Select  null NombEstab, null CodigoOrden, null nroDocumento, null tipoDocumento, null fechaRegistro, '00000000-0000-0000-0000-000000000000' idOrden, null fechaSolicitud,    
 -99 genero, null fechaNacimiento, null nroOficio, -99 EXISTE_PENDIENTE, -99 EXISTE_VALIDADO, -99 estatusSol, '00000000-0000-0000-0000-000000000000' idExamen,    
 null NombreExamen, '00000000-0000-0000-0000-000000000000' idOrdenExamen, null Resultado, null Conforme, null Paciente, null motivoNoConforme, null codigoMuestra,    
 null codigoExamen, null descripcion, null fechaColeccion, 0 ModificaEESSOrigen, 0 ModificaResultado  , 0 ModificaPaciente_Nombres, 0  ModificaPaciente_ApellidoPaterno, 0  ModificaPaciente_ApellidoMaterno,
 0 ModificaPaciente_Direccion, 0 ModificaPaciente_telefono, 0 ModificaPaciente_FecNac,0 ModificaTipoMuestra
End 






select * from establecimiento where codigoUnico = '00008281'
SELECT * FROM establecimientonominal

delete from ColaAtencion
select * from paciente where nrodocumento = '25801194'
select * from orden where idPaciente = '5EE1D2CE-D73B-4D1A-B5EA-428DA918D920'
sp_help ColaAtencion
select *from ColaAtencion
select * from listadetalle where idLista = 7
select * from ubigeo where descripcion = 'Lima'
select top 100 * from paciente order by fecharegistro desc








Alter Procedure [dbo].[pNLI_MuestraRecepcionPuntoCovid]            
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
        @idSolicitante int = 0,          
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
  
23737 20 CDMASKAQ LABORATORIO MOVIL COVID MASKAQ  
23804 20 MKQISKAY LABORATORIO MOVIL COVID MASKAQ ISKAY  
23805 20 MKQKIMSA LABORATORIO MOVIL COVID MASKAQ KIMSA  
  
  
select * from examen where nombre like '%arn%'  
  
select * from examenAnalito where idExamen  = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'    
  
declare @fecahReg datetime = (Select Max(fecharegistro) from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen)          
 Select * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante > 0  order by fechaRegistro desc            
 Select DISTINCT * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante = '0 - PRUEBAS NATCLAR HUANCAYO'  order by fechaRegistro desc      
 Update Orden set solicitante = 0 where idOrden = '1E455961-233C-4EFA-8848-7B42EE92F356'      
      
Select top 1 @idSolicitante = solicitante from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen  and solicitante > 0  order by fechaRegistro desc        
select * from tipoMuestra where nombre like '%Tejido%'      
select * from material With(nolock) where idtipomuestra = 79   
*/         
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
  
    
    values(@idOrden,@idEstablecimientoOrigen,1,@idPaciente,@codigoOrden,@nroOficio,@Solicitante,@observacion,@vfechaSolicitud,@estatus,@estado,@fechaHoy,@idUsuario,0,@idEstablecimientoOrigen,@vfechaRecepcionRomINS,@horaEnvio)       
 print 2           
      --C5F591F3-C858-42CA-8CC8-32B42972F13B  select * from examen where idExamen  = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
    Insert into OrdenExamen(idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)             
    values(@idOrdenExamen,@idOrden,1005680,@idTipoMuestra,'C5F591F3-C858-42CA-8CC8-32B42972F13B',7,@estatus,@estado,@fechaHoy,0,0,@codificacion,1)            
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
    print 8        --658DD06A-9D49-4539-A43B-5B72354041EA  select * from ExamenAnalito where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
    Insert into OrdenResultadoAnalito values(@idOrdenResultadoAnalito,@idOrdenExamen,'658DD06A-9D49-4539-A43B-5B72354041EA',1,1,null,null,null,@estado,@fechaHoy,null,null,null,null,null)           
    print 9          
   select  @vPersonalSalud  = Case When @PersonalSalud = '1' then'SI' ELSE 'NO' END,      
           @vContactoCovid  = Case When @ContactoCovid = '1' then'SI' ELSE 'NO' END,      
           @vTos            = Case When @Tos = '1'           then'SI' ELSE 'NO' END,      
           @vMalGeneral     = Case When @MalGeneral = '1'    then'SI' ELSE 'NO' END,      
           @vCefalea        = Case When @Cefalea = '1'       then'SI' ELSE 'NO' END,      
           @vDolorPecho     = Case When @DolorPecho = '1'    then'SI' ELSE 'NO' END,      
           @vDolorGarganta  = Case When @DolorGarganta = '1' then'SI' ELSE 'NO' END,      
           @vDificultadResp = Case When @DificultadResp = '1' then'SI' ELSE 'NO' END,      
           @vIrritConfusion = Case When @IrritConfusion = '1' then'SI' ELSE 'NO' END,      
           @vDolorArticular = Case When @DolorArticular = '1' then'SI' ELSE 'NO' END,      
           @vCongNasal      = Case When @CongNasal = '1'      then'SI' ELSE 'NO' END,      
           @vDolorMuscular  = Case When @DolorMuscular = '1'  then'SI' ELSE 'NO' END,      
           @vNauseasVomito  = Case When @NauseasVomito = '1'  then'SI' ELSE 'NO' END,      
           @vDiarrea        = Case When @Diarrea = '1'        then'SI' ELSE 'NO' END,      
           @vDolorAbdominal = Case When @DolorAbdominal = '1' then'SI' ELSE 'NO' END,       
           @vFiebre         = Case When @Fiebre = '1'         then'SI' ELSE 'NO' END      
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




sp_helptext pNLU_OrdenResultadoAnalitoResultadoInterfazGenoma


/*******************************************************************************                            
Descripcion: Registra los resultados de la prueba ejecutada interfaz Genoma.                            
Creado por: Juan Muga                            
Fecha Creacion: 02/09/2022              
*******************************************************************************/                            
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazGenoma]                            
@IdOrdenResultadoAnalito uniqueidentifier,                            
@Resultado varchar(max),                   
@idExamenMetodo int,                             
@Observacion varchar(1000),                  
@convResultado varchar(max),                
@login varchar(100),      
@RESPUESTA varchar(100) OUTPUT        
AS                            
BEGIN                            
 DECLARE @GETDATE DATETIME            
 SELECT @GETDATE = GETDATE()            
 declare @idOrdenExamen varchar(36)               
 declare @estadoE int                            
 declare @IdUsuario int                   
 --    
 select @idOrdenExamen = idOrdenExamen     
 from OrdenResultadoAnalito with (nolock)     
 where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                      
 --    
 Select @IdUsuario = idUsuario     
 from Usuario with (nolock)     
 where login = ltrim(rtrim(@login))
 --    
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = @idOrdenExamen      
    --sp_helptext fn_UsuarioActivo select dbo.fn_UsuarioActivo(4496,3)
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))       
 --           
if @valor = 1      
Begin      
    if @estadoE=7                           
    begin                            
    update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=@IdUsuario,idExamenMetodo = @idExamenMetodo               
    where idOrdenExamen=@idOrdenExamen                      
    --                               
    Update OrdenResultadoAnalito                             
    set resultado = @Resultado,    
        observacion = @Observacion,    
        idUsuarioRegistro = @IdUsuario,    
        fechaRegistro = @GETDATE,          
        convResultado = @convResultado                      
    where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                       
    --       
    set @RESPUESTA = '1'      
    --      
    End 
    else 
    begin
     set @RESPUESTA = 'Estado de la muestra inadecuado. Estado: '  + Convert(varchar(3),@estadoE)
    end
End      
else    
    set @RESPUESTA = 'Usuario sin acceso: ' + @login   
END

SELECT * FROM USUARIO WHERE LOGIN = 'anuñez'
Update Usuario set login = 'anunez' where idUsuario = 4496
Update Usuario set contrasenia = PWDENCRYPT('123') where login  = 'JBERNALIE'
  
CREATE Function [dbo].[fn_UsuarioActivo](@idUsuarioRegistro int,@tipoAcceso int)          
Returns int          
as          
Begin          
Declare @return int = 0;          
--      select * from usuario where login = 'ANUñEZ'     
If Exists (select '1' from usuario (nolock) where idUsuario =  @idUsuarioRegistro and estatus in (1,2) and estado = 1)          
Begin          
 if @tipoAcceso = 1 --UTM          
 Begin          
  select  @return =           
  (Case idRol   When 12 then  1           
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
 --          select * from usuariorol where idUsuario in (select idUsuario from usuario where idusuario = 1126)
 if @tipoAcceso = 3 --PROCESAMIENTO SON LOS MISMOS CODIGOS?          
 Begin          
  select @return = (          
  Case idRol   
      When 13 then  1           
      When 17 Then  1         
      When 99 then 1 
      When 109 then 1 else 0 end)        
  from usuariorol (nolock)       
  where idUsuario = @idUsuarioRegistro  and idRol in (13,17,99,109) and estado = 1    
  
   select         
  Case idRol   
      When 13 then  1           
      When 17 Then  1         
      When 99 then 1 
      When 109 then 1 else 0 end      
  from usuariorol (nolock)       
  where idUsuario = 1126  and idRol in (13,17,99,109) and estado = 1     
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
  Case idRol   When 13 then  1           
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





select * from establecimiento where nombre like '%Inmuno%'
select * from examen where nombre like '%ARN%'
select * from usuarioestablecimiento where idUsuario = 4453

select * 
from ordenexamen 
where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
and (idUsuarioSol is not null or LRUsuarioRegistro is not null)
and convert(date,fechaValidado) >= '03/10/2022' and Convert(date,fechaValidado) <= '31/12/2022'
and idUsuarioValidado in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (24023,995) and estado = 1)
--and  idOrden = '0D67B223-CEBD-4F23-816D-3821CE46E5B5'
order by fecharegistro desc

select * from orden  where idOrden = '0D67B223-CEBD-4F23-816D-3821CE46E5B5'

sel

select distinct  
o.codigoOrden,mc.codificacion,
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.Institucion Institucion,              
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,                                                                    
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,      
ed.Establecimiento as EstablecimientoDestino, 
tm.nombre as TipoMuestra,             
ex.nombre nombreExamen,  
convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
DateName(Month,o.fechaRegistro) fechaMesRegistroOrden,
convert(varchar(10),om.fechaColeccion,103) fechaColeccion,
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,  
UsuarioSolicitaCambio = (select  nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario with (nolock)  where idUsuario= oe.LRUsuarioRegistro),
UsuarioIngrsaResultado = (select  nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario with (nolock)  where idUsuario= ora.idUsuarioRegistro),
FechaSolicitudCambio= oe.LRFechaRegistro,
FechaValidacionAnteriorResultado = oe.fechaValidado,
FechaValidacionNuevoResultado = ora.FechaRegistro,
Resultado = convResultado,
EstadoSolicitud = (case when estatusSol = 0 Then 'Resultado Editado' 
                       when estatusSol = 1 Then 'Pendiente de Aprobar Solicitud de Cambio'
                       when estatusSol = 2 Then 'Pendiente de Editar el Resultado' else '' end)
from Orden o (nolock) 
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden --and oe.idEnfermedad = 1005680        

inner join (select idOrden,idOrdenExamen
            from ordenexamen 
            where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
            and (idUsuarioSol is not null or LRUsuarioRegistro is not null) 
            and convert(date,fechaValidado) >= '03/10/2022' and Convert(date,fechaValidado) <= '31/12/2022'
            and idUsuarioValidado in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (24023,995) and estado = 1)) x on x.idOrden = o.idOrden  and x.idOrdenExamen = oe.idOrdenExamen

inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
inner join EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra       

order by o.codigoOrden 




select * from examen where idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','E1078698-F706-4EB7-9D29-C5F863FBCCBC')

sp_helptext pNLU_OrdenResultadoAnalitoResultado



/*******************************************************************************                              
Descripcion: Registra los resultados de la prueba ejecutada.                              
Creado por: Terceros                              
Fecha Creacion: 01/01/2017                              
Modificacion: Se agegaron comentarios                      
1. Se agregó el campo convResultado para conversion de json a varchar                       
2. Se agregó el campo interpretacion                      
3. SE AGREGA CAMPO PARA REGISTRO Y FINALIZACION  DE RESULTADOS. JMUGA                    
4. JMUGA - Obtener Usuario Analista de ingreso de resultado para verificar que no sea 0 o NULL - 08/07/2021                
  --                  
  06/01/2021 - marco cruz. se añaden nolock para evitar bloqueo                  
  -- el sp se pone lento al usar una secuencia. eso no se puede evitar por ahora          
5. Jmuga - Cambio en el <Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,6))>, se agrega el 6 para analista y verificador.       
*******************************************************************************/                              
Alter Procedure  [dbo].[pNLU_OrdenResultadoAnalitoResultado]        
@IdOrdenResultadoAnalito uniqueidentifier,                              
@Resultado varchar(max),                              
@IdUsuario int,                               
@idExamenMetodo int,                               
@Observacion varchar(1000),                              
@CodigoOpcion varchar(10),                      
@convResultado varchar(max),                      
@interpretacion varchar(max)=null,                    
@RegistraryFinalizar int= null,                  
@idPlataforma int = null,                  
@fecharesultado datetime = null,      
@idLaboratorioLogueado int = null 
AS                              
BEGIN                             
 Declare @GETDATE DATETIME                  
 Select @GETDATE = GETDATE()                  
        
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,6))        
--Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))        
  PRINT @valor      
If @idPlataforma = -1                  
   set @idPlataforma = 0          
        
iF @valor = 1        
Begin                 
  --naval inicio                  
  if @fecharesultado is null                  
  begin                  
  set @fecharesultado = @GETDATE                  
  end                  
  --naval fin                  
                  
  --                  
  Declare @idOrdenExamen varchar(36)                              
  Declare @validado int                              
  Declare @estadoE int                              
   Declare @idExamen uniqueidentifier                  
   Declare @cResultado varchar(max)              
  --                           
  Select @idOrdenExamen = idOrdenExamen                   
   From OrdenResultadoAnalito With (Nolock)                  
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                              
  --                  
  Select @validado = validado,                  
      @estadoE  = estatusE,              
   @idExamen = Upper(idExamen)              
  From OrdenExamen With (Nolock)                  
  Where idOrdenExamen = @idOrdenExamen                     
  --                  
                           
  -- select * from ordenexamen where idOrdenExamen = '0fc9235f-c278-4ae7-9bbc-3da16cee7f6d'       
  --select * from examen where idExamen in('5A4A5684-6FF5-48BC-AD05-79C12B66490D','E1078698-F706-4EB7-9D29-C5F863FBCCBC')     
  /*Inicio Juan Muga camabio*/              
  If @idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2' --cd4              
  Begin              
  --              
   --ALTER TABLE OrdenExamen DISABLE TRIGGER UsuarioCeroAnalista              
   --              
   Declare @String varchar(400)              
   Set @String =  (Select resultado.Id + ': ' + resultado.value  + ' - ' AS 'data()'           
   from (  SELECT codigo = IdOrdenExamen,                      
                  Id     = (select glosa from AnalitoOpcionResultado (nolock)  where idAnalitoOpcionResultado = id),                       
                  Value  = Case When tipo = 'inputtext' then Value end FROM dbo.fNLS_ResultadosJson(@Resultado)  Where tipo != 'combo')           
                  resultado FOR XML PATH(''))            
                    
                 
            
   Set @cResultado = LEFT(@String, LEN(@String) - 1)         
   --              
  -- ALTER TABLE OrdenExamen ENABLE TRIGGER UsuarioCeroAnalista              
  --              
  End          --  5A4A5684-6FF5-48BC-AD05-79C12B66490D  
  else If @idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','E1078698-F706-4EB7-9D29-C5F863FBCCBC') and @RegistraryFinalizar = 1 --and @idPlataforma in(1,2,12)    
  Begin              
  --              
   --ALTER TABLE OrdenExamen DISABLE TRIGGER UsuarioCeroAnalista              
   --             
   Declare @String2 varchar(400)              
   Set @String2 =  stuff((select Case When resultado.Id = '0' then ' ' else resultado.Id + ': ' end +  convert(varchar(100),resultado.value)  + ' - ' AS 'data()'                    
     from (                   
     SELECT                    
     codigo = IdOrdenExamen,                    
     Id     = isnull((select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(40),idAnalitoOpcionResultado) = id),'0'),                   
     Value  = Case When tipo = 'inputtext' then isNull(Value ,'')                        
    When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock)           
       where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1)           
       else '0' end                    
    FROM dbo.fNLS_ResultadosJson(@Resultado)                           
    ) resultado where value != '0'                 
    FOR XML PATH('')), 1, 1, '')            
    --              
  if Len(@String2) > 0            
  Begin            
  set @cResultado = LEFT(Replace(@String2,'&lt;','<'), LEN(@String2) - 1)             
  End          
  --        
  set @estadoE = 7        
    --            
    --ALTER TABLE OrdenExamen ENABLE TRIGGER UsuarioCeroAnalista              
  --              
  End              
  Else              
  Begin              
   Set @cResultado = @convResultado              
  End              
  /*Fin Juan Muga camabio*/              
  --              
  If @estadoE=7                              
  Begin                              
   Update OrdenExamen                   
   Set   estatusE         = 8,                  
   ingresado        = 1,                  
   fechaIngreso     = @GETDATE,                  
   idUsuarioIngreso = @IdUsuario,                  
   idExamenMetodo   = @idExamenMetodo,                   
   idPlataforma     = @idPlataforma                   
    Where idOrdenExamen=@idOrdenExamen                              
   --                      
   Update OrdenResultadoAnalito                               
      Set resultado = @Resultado,                  
    observacion = @Observacion,                  
    idUsuarioRegistro = @IdUsuario,                  
    fechaRegistro = @GETDATE,                   
    codigoOpcion = @CodigoOpcion,                   
    convResultado = @cResultado,                   
    interpretacion = @interpretacion                            
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                         
   --                    
   If @RegistraryFinalizar = 1                    
   Begin                  
    Update OrdenExamen                       
       Set estatusE = 10,                    
        fechaIngEdicion = @GETDATE,                  
        idUsuarioIngEdicion = @IdUsuario,                  
        idUsuarioEdicion = @IdUsuario,                    
        fechaEdicion = @GETDATE,                  
     idPlataforma = @idPlataforma                      
    Where idOrdenExamen = @idOrdenExamen     
   End                    
   --                         
  End                              
  ----------------------------------------                          
  If @estadoE=8                              
  Begin                              
   Update OrdenExamen                   
   Set              
   fechaIngEdicion=@GETDATE,                  
   idUsuarioIngEdicion=@IdUsuario,                  
   idExamenMetodo = @idExamenMetodo,                   
   idPlataforma = @idPlataforma                   
   Where idOrdenExamen = @idOrdenExamen                              
   --                      
   Update OrdenResultadoAnalito                               
      Set   resultado          = @Resultado,                  
   observacion        = @Observacion,                  
   idUsuarioEdicion   = @IdUsuario,                  
   fechaEdicion       = @GETDATE,                   
 codigoOpcion       = @CodigoOpcion,                   
   convResultado      = @cResultado,                   
   interpretacion     = @interpretacion                               
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                     
  End                              
  ------                           
   if @estadoE=9                              
   begin                              
    Update OrdenExamen                   
    Set validado  = null,                  
  fechaValidado   = null,                  
     idUsuarioValidado  = null,                  
     conforme    = null,              
  motivoNoConforme    = null,                              
  fechaIngEdicion     = @GETDATE,                  
     idUsuarioIngEdicion = @IdUsuario,                  
     idExamenMetodo      = @idExamenMetodo,                   
     idPlataforma        = @idPlataforma                               
    Where idOrdenExamen        = @idOrdenExamen                              
    --                  
    Update  OrdenResultadoAnalito                               
    Set  resultado        = @Resultado,                  
   observacion      = @Observacion,                  
   idUsuarioEdicion = @IdUsuario,                  
   fechaEdicion     = @GETDATE,                   
   codigoOpcion     = @CodigoOpcion,                   
   convResultado    = @cResultado,                   
   interpretacion   = @interpretacion                               
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                              
   End                  
   --              
           
   --Declare @estadoE2 int        
 --Select               
 --  @estadoE2  = estatusE             
 --From OrdenExamen With (Nolock)                  
 -- Where idOrdenExamen = @idOrdenExamen        
          
 If @estadoE = 11                            
   Begin         
   /* JMUGA - Obtener Usuario Analista de ingreso de resultado para verificar que no sea 0 */                
   Declare @idUsuarioIngreso int                
   Select @idUsuarioIngreso = Case When idUsuarioIngreso = 0 Then idUsuarioIngEdicion                 
     When idUsuarioIngreso = null Then idUsuarioIngEdicion                
     Else idUsuarioIngreso end                 
   from OrdenExamen with (nolock)                
   where idOrdenExamen = @idOrdenExamen;                
   --------             
    Update OrdenExamen                   
    Set  fechaEdicion=@GETDATE,                  
   idUsuarioEdicion=@IdUsuario,                   
   estatusSol=0,                   
   idPlataforma = @idPlataforma,                      
   idUsuarioIngreso = IsNull(@idUsuarioIngreso,idUsuarioIngEdicion)                
    Where idOrdenExamen = @idOrdenExamen                              
    --                  
    -- Insertamos un nuevo registro a la tabla ordenresultadoanalito                            
    --                      
    Declare @idAnalito varchar(36)                               
    Declare @idSecuen int                     
    Declare @orden int                            
    Declare @nuevSecuen int                            
                         print 3      
    Select @idSecuen= MAX(idSecuen)                   
    From OrdenResultadoAnalito With (Nolock) -- la PK es : idOrdenExamen, idAnalito, idSecuen                  
    Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                            
    Group By idOrdenExamen, idAnalito                  
    --                  
    Select @idOrdenExamen = idOrdenExamen,                  
  @idAnalito = idAnalito,                   
  @orden = orden                             
    From OrdenResultadoAnalito With (Nolock)                   
    Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                  
   And idSecuen = @idSecuen                  
    --Group By idOrdenExamen, idAnalito, idSecuen, orden                            
    --                  
    Set @nuevSecuen = @idSecuen + 1                            
    --             
    Insert Into OrdenResultadoAnalito                   
    values (@IdOrdenResultadoAnalito, @idOrdenExamen,@idAnalito,@nuevSecuen,@orden,@CodigoOpcion,                  
   --@Resultado,@Observacion,1,@GETDATE,@IdUsuario,@GETDATE,@IdUsuario,@convResultado,@interpretacion)            
   @Resultado,@Observacion,1,@fecharesultado,@IdUsuario,@getdate,@IdUsuario,@cResultado,@interpretacion)            
      
    --Update OrdenResultadoAnalito set estado = 0 Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito and idSecuen = @idSecuen                              
    update OrdenExamenLiberacionResultado        
  set Estado = 0, FechaCorreccion = getdate(), UsuarioCorreccion = @IdUsuario        
  where idOrdenExamen = @idOrdenExamen and IdMotivo = 2 and Estado = 2         
  End        
End          
--Else if @valor2 = 1        
--begin        
         
         
--end        
else        
Begin        
 insert into SinAccesoLog values(@IdUsuario,getdate(),CONVERT(varchar(10),GETDATE(),112),'Intento de acceso - pNLU_OrdenResultadoAnalitoResultado')        
End                                 
END



select * from CriterioRechazo where idCriterioRechazo = 84
select * from CriterioRechazo where tipoRechazoAlta > 0
Update CriterioREchazo set tipoRechazoAlta = 1 where idCriterioRechazo = 84

sp_helptext pNLI_ActualizarOrdenMuestraResultadoRechazoOrdenMuestraRecepcion

/********************************************************************* 
Descripcion: Registra los resultados rechazados por mal ingreso de Fecha en Rom         
Creado por: Juan Muga             
Fecha Creacion: 29/01/2020      
*********************************************************************/           
Alter Procedure pNLU_OrdenRechazo       
@idUsuario int,         
@idOrden uniqueidentifier,       
@idPaciente uniqueidentifier,       
@fechaRecepcionRomINS datetime,       
@fechaReevaluacionFicha datetime, 
@fechaSolicitud datetime,     
@solicitante int,     
@nroOficio varchar(100), 
@idEstablecimiento int, 
@codigoOrden varchar(15)    
As         
Begin       
Insert into HisOrden (  idOrden,              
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
                        estadoEdicion ,              
                        fechaRecepcionRomINS,            
                        fechaReevaluacionFicha,    
                        idEstablecimientoEnvio)          
Select       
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
getdate(),   
--fecha registro del cambio - 16/01/2020         
@idUsuario,   
--usuario de registro del cambio - 16/01/2020          
idSolicitante,             
tipoO,             
estadoEdicion ,           
fechaRecepcionRomINS,           
fechaReevaluacionFicha,           
idEstablecimientoEnvio          
From Orden            
Where idOrden = @idOrden;         
--Fin Historial   
--        
if(@idPaciente = '00000000-0000-0000-0000-000000000000')      
Begin
set @idPaciente = null    
--        
End       
--
Update Orden set       
idPaciente    = ISNULL(@idPaciente,idPaciente) ,      
fechaRecepcionRomINS  = ISNULL(@fechaRecepcionRomINS,fechaRecepcionRomINS),      
fechaReevaluacionFicha = ISNULL(@fechaReevaluacionFicha,fechaReevaluacionFicha),      
fechaSolicitud   = ISNULL(@fechaSolicitud,fechaSolicitud),      
solicitante    = ISNULL(@solicitante,solicitante),           
nroOficio     = ISNULL(@nroOficio,nroOficio),      
idUsuarioEdicion = @idUsuario,      
fechaEdicion = getdate()   ,   
codigoOrden = isnull(@codigoOrden,codigoOrden),  
idEstablecimiento = isnull(@idEstablecimiento,idEstablecimiento)  
Where idOrden = @idOrden  
--
End




/*******************************************************************************            
Descripcion: Registra los resultados rechazados por mal ingreso de Fecha en Rom        
Creado por: Juan Muga            
Fecha Creacion: 18/11/2019         
*******************************************************************************/          
CREATE Procedure pNLI_ActualizarOrdenMuestraResultadoRechazoOrdenMuestraRecepcion    
@idUsuario int,        
@idOrden uniqueidentifier,      
@idOrdenMuestraRecepcion uniqueidentifier ,    
@tipoRechazoAlta int    
As    
  --  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
  Insert into HisOrdenMuestraResultadoRechazo  
  select idOrdenMuestraRecepcion,idCriterioRechazo,estado,fechaRegistro,idUsuarioRegistro,@GETDATE,@idUsuario,observacion  
  from OrdenMuestraResultadoRechazo  
  Where idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion  
  and idCriterioRechazo in (select idcriterioRechazo from CriterioRechazo where tipoRechazoAlta = @tipoRechazoAlta)    
  -- select distinct estado from OrdenMuestraResultadoRechazo
  -- select idCriterioRechazo from OrdenMuestraResultadoRechazo where idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion
  Update OrdenMuestraResultadoRechazo        
  set estado = 0
  where idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion    
  and idCriterioRechazo in (select idcriterioRechazo from CriterioRechazo where tipoRechazoAlta = @tipoRechazoAlta)    
      
  if Not Exists(Select '1' from OrdenMuestraResultadoRechazo where idOrdenMuestraRecepcion in (Select idOrdenMuestraRecepcion from OrdenMuestraRecepcion where idorden = @idorden))    
  Begin    
   UPDATE OrdenMuestraRecepcion           
    SET conformeP = 1 ,        
  fechaValidarMuestra = @GETDATE,        
  idUsuarioValidarMuestra=@idUsuario,        
  estatusP=6          
   from OrdenMuestraRecepcion      
   where idOrden = @idOrden        
  End      
  Else    
  Begin    
  UPDATE OrdenMuestraRecepcion           
    SET conformeP = 1 ,        
  fechaValidarMuestra = @GETDATE,        
  idUsuarioValidarMuestra = @idUsuario,        
  estatusP = 6          
   from OrdenMuestraRecepcion      
   where idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion        
  End  




  Update OrdenMuestraResultadoRechazo        
  set estado = 0
  where idOrdenMuestraRecepcion = 'F0C8DF6D-AF9C-4642-B3BE-1247DF55BDC6'    
  and idCriterioRechazo = 84
      


      
  Update OrdenMuestraRecepcionRechazo        
  set estado = 0
  where idOrdenMuestraRecepcion = 'F0C8DF6D-AF9C-4642-B3BE-1247DF55BDC6'    
  and idCriterioRechazo = 84


  Insert into HisOrdenMuestraResultadoRechazo  
  select idOrdenMuestraRecepcion,idCriterioRechazo,estado,fechaRegistro,idUsuarioRegistro,GETDATE(),72,observacion  
  from OrdenMuestraResultadoRechazo  
  Where idOrdenMuestraRecepcion =  'F0C8DF6D-AF9C-4642-B3BE-1247DF55BDC6'   
  and idCriterioRechazo = 84


   UPDATE OrdenMuestraRecepcion           
    SET   conformeP = null ,        
          fechaValidarMuestra = null,        
          idUsuarioValidarMuestra = null, 
          estatusR = 3,
          estatusP = 4,
          estatus = 3
   from OrdenMuestraRecepcion      
   where idOrdenMuestraRecepcion = 'F0C8DF6D-AF9C-4642-B3BE-1247DF55BDC6'   

   sp_helptext pNLU_OrdenMuestraRecepcionResultado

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
  


/*******************************************************************************    
Descripcion: Registra los resultados rechazados por cada prueba en Labortorio     
             Estado = 1    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Modificacion: Se agegaron comentarios    
     Se agrega campo de observaciones - JMUGA - 17092018  
     Modificacion para identificar si el rechazo llega del rom o del lab - jmuga - 06-01-2023
*******************************************************************************/    
ALTER PROCEDURE [dbo].[pNLI_OrdenMuestraRechazo]    
@idOrdenMuestraRecepcion uniqueidentifier,    
@idCriterioRechazo int,    
@idUsuarioRegistro int,  
@ObservacionRechazo varchar(500)  
AS    
BEGIN    
--
Declare @iRechazoRom int, @iRechazoLab int
--
set @iRechazoRom = (select count(1) from ordenmuestrarecepcion (nolock) where idOrdenMuestraRecepcion=@idOrdenMuestraRecepcion and conformeR = 1 and conformeP is null)
set @iRechazoLab = (select count(1) from ordenmuestrarecepcion (nolock) where idOrdenMuestraRecepcion=@idOrdenMuestraRecepcion and ConformeR = 1 and conformeP = 1)
--
if @iRechazoRom > 0
Begin
IF NOT EXISTS(SELECT 1 FROM OrdenMuestraRecepcionRechazo WHERE idOrdenMuestraRecepcion=@idOrdenMuestraRecepcion AND idCriterioRechazo=@idCriterioRechazo)    
    BEGIN    
        INSERT INTO OrdenMuestraResultadoRechazo    
        (idOrdenMuestraRecepcion,idCriterioRechazo,idUsuarioRegistro,observacion)    
        VALUES    
        (@idOrdenMuestraRecepcion,@idCriterioRechazo,@idUsuarioRegistro,@ObservacionRechazo)    
    END    
    UPDATE OrdenMuestraRecepcion   
     SET conformeR = 0
     WHERE idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion
End
else if @iRechazoLab > 0
Begin
    IF NOT EXISTS(SELECT 1 FROM OrdenMuestraResultadoRechazo WHERE idOrdenMuestraRecepcion=@idOrdenMuestraRecepcion AND idCriterioRechazo=@idCriterioRechazo)    
    BEGIN    
        INSERT INTO OrdenMuestraResultadoRechazo    
        (idOrdenMuestraRecepcion,idCriterioRechazo,idUsuarioRegistro,observacion)    
        VALUES    
        (@idOrdenMuestraRecepcion,@idCriterioRechazo,@idUsuarioRegistro,@ObservacionRechazo)    
    END    
    UPDATE OrdenMuestraRecepcion   
     SET conformeP = 0
     WHERE idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion
End
END    


/*******************************************************************************  
Descripcion: Registra los resultados de la prueba ejecutada.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE  [dbo].[pNLU_OrdenMuestraRecepcionResultado]  
@idOrdenMuestraRecepcion uniqueidentifier,  
@conformeP int,  
@idUsuario int  
AS  
BEGIN  
DECLARE @idOrden varchar(36)  
select @idOrden=idOrden from OrdenMuestraRecepcion where idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion  
  
 UPDATE OrdenMuestraRecepcion   
 SET conformeR = @conformeP,fechaValidarMuestra = GETDATE(),idUsuarioValidarMuestra=@idUsuario,estatusP=6  
 WHERE idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion  
   
 --if @conformeP=0  
 --begin  
 -- delete OrdenResultadoAnalito   
 -- where idOrdenExamen in (select idOrdenExamen from OrdenMaterial where idOrden=@idOrden  
 -- and idOrdenMaterial in (select idOrdenMaterial from OrdenMuestraRecepcion where idOrden=@idOrden and conformeP=0 and  idOrdenMuestraRecepcion = @idOrdenMuestraRecepcion))   
 --end  
END




sp_helptext pNLI_OrdenMaterial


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
    idLaboratorioOrigen,idUsuarioRegistro,idLaboratorioDestino,estatusR,estatus,fechaEnvio,horaEnvio, fechallegada,horallegada,usuariollegada)  
   VALUES  
   (@newIdOrdenMuestraRecepcion,@newIdOrdenMaterial,@idOrden,@GETDATE,@GETDATE,  
   @idLaboratorio,@idUsuarioRegistro,@idLaboratorio,2,@estatusOrdenMuestraRecepcion,@fechaEnvio,@horaEnvio,getdate)  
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
  
  


  sp_helptext pNLI_OrdenMuestraRecepcion


  -- sp_helptext 'pNLI_OrdenMuestraRecepcion'  
  
  
/*******************************************************************************  
Descripcion: Realiza el mantenimiento de la tabla OrdenMuestraRecepcion, registrando la informacion   
    solo si es nuevo caso contrario actualiza la informacion.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLI_OrdenMuestraRecepcion]  
@idOrden uniqueidentifier,  
@idOrdenMaterial uniqueidentifier,  
@idLaboratorio int,  
@idUsuarioRegistro int,  
@estatus int,  
@fechaEnvio datetime,  
@horaEnvio varchar(5),  
@conformeR int,  
@newIdOrdenMuestraRecepcion uniqueidentifier OUTPUT  
AS  
BEGIN  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 IF NOT EXISTS(SELECT 1 FROM OrdenMuestraRecepcion With (Nolock)  
               WHERE idOrden=@idOrden and idOrdenMaterial=@idOrdenMaterial and idLaboratorioDestino=@idLaboratorio)  
 BEGIN  
  SET @newIdOrdenMuestraRecepcion = NEWID()  
  
  INSERT INTO OrdenMuestraRecepcion  
  (idOrdenMuestraRecepcion,idOrdenMaterial,idOrden,fechaRecepcion,horaRecepcion,idUsuarioRegistro,idLaboratorioDestino,estatus,fechaEnvio,horaEnvio,conformeR)  
  VALUES  
  (@newIdOrdenMuestraRecepcion,@idOrdenMaterial,@idOrden,@GETDATE,@GETDATE,@idUsuarioRegistro,@idLaboratorio,@estatus,@fechaEnvio,@horaEnvio,@conformeR)  
  
  IF @estatus = 2  
  BEGIN  
   UPDATE OrdenMuestraRecepcion   
   SET conformeR = @conformeR, EstatusR=3,EstatusP=4,idLaboratorioOrigen = @idLaboratorio,estatus = 3, 
   fechaRecepcion = (select convert(date,fechaRecepcionRomINS) from Orden where idOrden = @idOrden)  
   WHERE idOrdenMuestraRecepcion = @newIdOrdenMuestraRecepcion  
  END  
  
 END  
 ELSE  
 BEGIN  
  select @newIdOrdenMuestraRecepcion=idOrdenMuestraRecepcion   
  from OrdenMuestraRecepcion With (Nolock)  
  where idOrden=@idOrden and idOrdenMaterial=@idOrdenMaterial and idLaboratorioDestino=@idLaboratorio  
  
  UPDATE OrdenMuestraRecepcion   
  SET conformeR = @conformeR, EstatusR=3,EstatusP=4, estatus = 3  
  WHERE idOrdenMuestraRecepcion = @newIdOrdenMuestraRecepcion  
 END  
END  
  


  select * from establecimiento where idEstablecimiento = 23736 = 17436
  select count(1) from orden o (nolock) inner join ordenMuestraRecepcion omr (nolock)  on o.idOrden = omr.idOrden  
  where idLaboratorioOrigen = 23890 and idLaboratorioDestino = 23890  and omr.UsuarioLlegada is null

  sp_helptext pINTI_OrdenMuestra

Alter Procedure pINTU_OrdenPacienteExamenResultadoPendiente      
(      
@idUsuarioRegistro int, 
@idUsuarioRecepcion int,
@codigoOrden varchar(20),        
@fechaRecepcion varchar(10),        
@horaRecepcion varchar(20),        
@idLaboratorioOrigen int ,        
@idLaboratorioDestino int,        
@fechaRecepcionP varchar(10),        
@horaRecepcionP varchar(20),        
@idUsuarioRecepcionP int,        
@fechaValidarMuestra varchar(10),        
@idUsuarioValidarMuestra int ,      
@idUsuarioRegistroResultado int,      
@idUsuarioValidaResultado int,      
@FechaValidacion datetime,    
@HoraValidacion varchar(20),      
@FechaResultado datetime,      
@HoraResultado varchar(20)      
)       
--      
As      
--      
Begin      
--declare @FechaValidacion datetime = getdate()    
--declare @HoraValidacion varchar(20) = '20:20:000'      
    
--select  convert(VARCHAR,@FechaValidacion,103) + ' '+ convert(varchar, @HoraValidacion, 14)    
--select convert(varchar, @HoraValidacion, 14)    
    
Declare @idOrden Uniqueidentifier      
Declare @idPaciente uniqueidentifier      
declare @fechaActual datetime = getdate()      
--      
select @idOrden = idorden, @idPaciente = idPaciente from Orden where codigoOrden = @codigoOrden;      
--      
--      
Update Paciente set idUsuarioRegistro = @idUsuarioRegistro where idPaciente = @idPaciente;      
--      
Update OrdenExamen  set conforme = 1, ingresado = 1,       
idUsuarioIngreso = @idUsuarioRegistroResultado, validado = 1, fechaIngreso = @FechaResultado,      
fechaValidado = convert(VARCHAR,@fechaActual,103) + ' '+ convert(varchar, @fechaActual, 14) ,estatusE = 11 ,idUsuarioValidado =  @idUsuarioValidaResultado    
where idOrden = @idOrden;      
--      
Update OrdenMuestra set fechaColeccion = @fechaRecepcion, horaColeccion =convert(varchar, @horaRecepcion, 14)  ,   idUsuarioRegistro = @idUsuarioRegistro where idOrden = @idOrden;      
--      
Update MuestraCodificacion set idUsuarioRegistro = @idUsuarioRegistro where idMuestraCod in (Select idMuestraCod from OrdenMuestra where idOrden = @idOrden);      
--      
Update OrdenMaterial set idUsuarioRegistro = @idUsuarioRegistro where idOrden = @idOrden;      
--      
declare @idOrdenMaterial uniqueidentifier = (Select idOrdenMaterial from OrdenMaterial  where idOrden = @idOrden);      
--      sp_help OrdenMuestraRecepcion
IF Not Exists (select '1' from OrdenMuestraRecepcion where idOrden = @idOrden)    
Begin    
INSERT INTO OrdenMuestraRecepcion          
(idOrdenMuestraRecepcion,idOrdenMaterial,idOrden,conformeR
,fechaRecepcion,horaRecepcion,          
idLaboratorioOrigen,        
idLaboratorioDestino,fechaEnvio,horaEnvio,        
fechaRecepcionP,        
horaRecepcionP,        
idUsuarioRecepcionP,        
conformeP,        
fechaValidarMuestra,        
idUsuarioValidarMuestra,estatusR,estatusP,estatus,estado,fechaRegistro,        
idUsuarioRegistro,usuarioLlegada)          
VALUES          
(NewId(),@idOrdenMaterial,@idOrden,1,        
@fechaRecepcion,@horaRecepcion,          
@idLaboratorioOrigen,        
@idLaboratorioDestino,        
@fechaActual,@fechaActual,        
@fechaRecepcionP,        
@horaRecepcionP,        
@idUsuarioRecepcionP,        
1,        
@fechaValidarMuestra,        
@idUsuarioValidarMuestra,3,6,3,1,        
@fechaActual,@idUsuarioRegistro,@idUsuarioRecepcion)      
End    
--       
select idOrdenExamen from OrdenExamen   where idOrden = @idOrden      
--      
End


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
Alter Procedure [dbo].[pNLI_MuestraRecepcionPuntoCovid]              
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
 declare @vfechaObtencion       date = (select convert(date,@fechaObtencion))            
 declare @vfechaIniSintomas     date = (select convert(date,@fechaIniSintomas))            
 declare @vfechaSolicitud       date = (select convert(date,@fechasolicitud))          
 declare @vPersonalSalud        varchar(2) = ''        
 declare @vContactoCovid        varchar(2) = ''        
        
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
    values(@idOrdenExamen,@idOrden,1005680,@idTipoMuestra,'C5F591F3-C858-42CA-8CC8-32B42972F13B',7,@estatus,@estado,@fechaHoy,0,0,@codificacion,1)              
  print 3            
    Insert into OrdenMuestra values(@idOrdenMuestra,@idOrden,@idTipoMuestra,1,@idMuestraCod,@vfechaObtencion,@horaEnvio,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)                
  print 4            
    Insert into OrdenExamenOrdenMuestra values(@idOrdenExamen,@idOrdenMuestra,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)              
  print 5              
    Insert into OrdenMaterial values(@idOrdenMaterial,@idOrden,@idOrdenMuestra,@idOrdenExamen,@idMaterial,@idEstablecimientoEnvio,1,@vfechaSolicitud,@horaEnvio,1,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)              
  print 6            -- sp_help OrdenMuestraRecepcion
    Insert into OrdenMuestraRecepcion values(@idOrdenMuestraRecepcion,@idOrden,@idOrdenMaterial,@conformeR,@fechaSolicitud,@horaEnvio,@idEstablecimientoEnvio,@idEstablecimientoEnvio,@fechaSolicitud,@horaEnvio,              
             null,null,null,null,null,null,3,4,3,@estado,@fechaHoy,@idUsuario,null,null,null,0,null,null,@idUsuario,null)              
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
         --select * from opciondato where valor like '%Lugar de toma de muetra%'
         --select * from dato where prefijo like '%Lugar de toma de muestra%'
         --select * from listaDato where idlistaDato = 112
         -- select * from opciondato where idListaDato = 112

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
     --select top 1 * from OrdenDAtoClinico where idDato =  686
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,685,0,269,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,'Otro' ,@vAnioMes)             
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,686,0,@LugarMuestra ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@LugarMuestra ,@vAnioMes)             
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



select count(1) 
from orden o (nolock) 
inner join ordenMuestraRecepcion omr (nolock)  on o.idOrden = omr.idOrden  
where idLaboratorioOrigen = 23736 and idLaboratorioDestino = 23736 and omr.UsuarioLlegada is null




select * from dato where idDato in (595,704)
select * from dato where idDato in (685,686)

 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,685,0,269           ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,'Otro'        ,'202212')             
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,686,0,'CC Plaza Lima Sur' ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,'CC Plaza Lima Sur' ,'202212')

 Insert into OrdenDatoClinico values(newid(),'7BEA59FD-176C-432B-B978-7B789E82C1BE',1005680,172,685,0,269,NULL,1,1,getdate(),null,NULL,NULL,'Otro'  ,'202212'
 Insert into OrdenDatoClinico values(newid(),'7BEA59FD-176C-432B-B978-7B789E82C1BE',1005680,172,685,0,269,NULL,1,1,getdate(),null,NULL,NULL,'Otro','202212'	
 Insert into OrdenDatoClinico values(newid(),'7BEA59FD-176C-432B-B978-7B789E82C1BE',,1005680,172,686,0,'CC Plaza Lima Sur' ,NULL,1,1,getdate(),null,NULL,NULL,'CC Plaza Lima Sur','202212')

 Insert into OrdenDatoClinico values(newid(),'7BEA59FD-176C-432B-B978-7B789E82C1BE',1005680,172,685,0,269,NULL,1,1,getdate(),null,NULL,NULL,'Otro','202212')	
 Insert into OrdenDatoClinico values(newid(),'7BEA59FD-176C-432B-B978-7B789E82C1BE',1005680,172,686,0,'CC Plaza Lima Sur' ,NULL,1,1,getdate(),null,NULL,NULL,'CC Plaza Lima Sur','202212')

delete from OrdenDatoClinico where idDato in (685,686) and 
idOrden in ('9C7F256B-1751-4F33-8B5C-18CA3ED3F70A',
'FD78498D-EA0A-4FEF-BB57-B304EC0DB0BC',
'C743D1BA-0FB9-42C6-B58A-497A8A3D3406',
'FF836914-928C-4FC9-93B9-424B9E0E2C36',
'550D86EF-54AA-4FE0-AABC-51785C99B616',
'750B249C-6BCF-4CEA-BE97-A7316BE5594B',
'CD16680F-CA5D-4991-B750-9FA4107FDAFF',
'F082597F-A04E-4783-9D38-BD3421B28F34',
'76A2E455-8E68-42BE-BEFB-3C3E238098FD',
'40176362-AE0D-4CAC-8267-0E779BB5F3ED',
'16A56FE6-7E60-4F8B-9354-E30D8C5D7746',
'976AA8E1-63D1-4375-9172-B8C8B3572023',
'F63A42F6-3BDA-4CE5-9F99-8742B15ADADF',
'FF7B1C7C-DC78-4A5A-8028-EA6D4FE35A13',
'D579E88B-5332-459C-A4CF-4EF796C63B11',
'6758ED21-1B2F-4160-ACD6-37241FF2E8ED',
'00C89AF4-1188-43EA-A5BF-92476C383D66',
'535DB8B1-5649-4435-AA09-9BE14E855FFD',
'41B81C0C-BC36-4730-8906-006AAEA553A0',
'633B06EA-885C-411D-A706-95E3C1D45530',
'50D929A6-0247-4672-8F37-2E325B229008',
'C29E2497-E63E-42D0-B6D3-DCFA32612E43',
'443BBFA8-7169-431E-AB95-192E4D1DC8DE',
'BF357CB8-65E9-4D0F-BC2B-4937F052A172',
'761520D6-A9DB-43C9-85CD-35AA06561DFB')



select top 10 * from OrdenDatoClinico where idDato in (685,686) and AnioMes = '202212'
idOrden in (
'7BEA59FD-176C-432B-B978-7B789E82C1BE',
'0BF2558B-8F03-48BE-AE4B-F3B760CAB1EB',
'C0343A6D-93C4-427E-A301-5BE2C054E44F',
'84F312B2-BC8D-4C10-A2FC-52AD2FB3D706',
'F0B6625A-FC97-4750-B856-C8B4FD92EF72',
'B7CD6E69-B07E-46F9-AF43-1C42C4ACD655',
'00B15125-7A60-4A63-B194-2B83FA6B6F52',
'4B6F35AA-ACD0-4A53-9F02-58EA35536702',
'39F076F8-6B3E-4C98-842B-B3124B413DC9',
'D2EC73A8-A5A1-4D28-81DC-64498FEF3B81',
'98820F03-2B69-4363-ACF3-16634B647057',
'0177E515-2DCE-4A4F-8D04-1C39910060AC',
'B1F2DB80-D298-489B-A0D1-C319C5A02F68',
'34DBC6CF-9D69-4493-8DFC-A80CF53BEBAB',
'EA6EF884-602B-48A2-AB25-32F6079E06A3',
'09590F78-79AB-46AE-AE5A-6A20A2819E5B',
'50731F3F-67CB-4361-8A69-F63ABF01E462',
'A58BF760-D814-4234-9DE1-5BBE28B5B96F',
'F35EF53F-72A9-41E6-A28C-DB4AA2F88315',
'88BC4532-611C-4E34-9366-8FFF582CE292',
'0221C944-F3F2-44FC-B0B2-B2C83470F2E1',
'5F45E8CE-9572-4CDB-9D5A-735018ED6F6B',
'36E2BBBF-F345-4201-9CBE-A882EB494DAA',
'CAE8C39F-6ACE-4B90-B407-FD8642DF88A2',
'8681AE84-4390-467B-B151-8605642B2C71',
'D4573AE3-6D7C-4090-99D5-39B1619E8C62',
'4D123B0D-1554-49D6-9A2D-3D40ED0AD64E',
'A6874F78-3C23-4907-80AF-074AE7CC1E08',
'08C8EA93-C9E9-48B5-9B98-0EAE22C28352',
'02D3F153-4A5C-4D4D-AE78-908B410FA08B',
'22DB149F-E334-47BE-8259-DC672B6076D6',
'52E55421-FF39-4C55-96C3-CA1A716896D1',
'58630BCE-1DE6-4FD5-A5CF-CEC7E8BA3FDC',
'287F460A-205D-41F5-9976-CCB63654EC90',
'69F79891-B4DE-4B32-850E-CC6AA928D524',
'24AFCE0F-F2C3-452C-947B-3D6A90080562',
'6EBEB888-3FD0-446D-955E-7DB568E02FC4',
'416C020B-A327-48D5-A53C-9DCC827A82FD',
'1FA74EF9-85B0-42AD-96DF-ADC734660981',
'9658D566-ADDB-40F9-99A8-F870F5DCA259',
'721BDD62-2074-4DEA-AF84-AF60709F7DDF',
'57AD4502-257C-4FE1-92D2-E21B97181FF2',
'BE8CDDC3-95DE-4ED5-B57B-3658CD961D50',
'85E9FA87-6673-4F2A-8290-16E4837ABF81',
'18DC2AC8-C02B-4C32-8914-2A0284D369E9',
'695A0413-199F-4CE9-B9ED-3F2D0A126E87',
'26354896-B51C-43BD-BC7E-E30601E0C7E2',
'C0713B2C-812B-4E5F-BC7F-41598793F60D',
'698E9BBB-2F49-427F-B281-9E4BA8584D07',
'4F6C1A7E-CDEB-44F8-A0E9-69DDB61FC8C3',
'45FA5610-A5EB-4B43-939A-AB320570B740',
'551C8888-A677-4C73-9137-9189F81D5D15',
'A9A33856-7B67-4100-ABD2-5DEBA656881C',
'7417A09D-94DA-438B-9867-E44B84555FD8',
'3D100CF2-868B-42DE-BCF3-DE49E20AA024',
'B544627A-0531-40C1-9CF9-3A708DDD3AA7',
'64D27630-47EB-4BAC-B1B6-E54F84AF3D31',
'DA211118-3E20-446F-ABC1-5F3E68C5AD47',
'2669CDCC-933D-4991-B11E-707A891394C3',
'29E5C157-1B71-4971-AC65-884395C69E1C',
'E4380C62-3892-4577-8B5D-7823373CAC4F',
'65EA7CE5-D1F9-4C48-8FDC-977E66D3AC1F',
'F608B6BF-33E2-4639-AAA8-B6DC7F36E9E2',
'317307AB-741F-411D-8C8F-B1192E4EFADA',
'E0F62AAD-509E-499F-9D47-7A95C525F4FA',
'FBAE0139-15D7-44A2-B857-98529D23A067',
'29FAFDD3-40AA-4F44-9B7B-627623E57027',
'4D41886B-4BCA-4BBF-9DB1-701FF646D164',
'13E7801B-5460-4D32-AD53-C88E5554F297',
'CC424DB1-9E12-43A2-9631-4DD8A5700033',
'673DF77C-307F-4A12-8891-EA29A14624B8',
'49462089-25EE-4A8E-AA5D-05302FD2811C',
'5F8580FC-FF67-4600-8F54-826C464F5AD2',
'3FB30B80-F768-43EF-A2EC-0B75A503C461',
'7C9E8B75-B007-48CC-96BE-5B6AFFB9476F',
'7FAB661D-1EC2-4903-8F5F-339130E57845',
'024365F0-291E-4B4F-AAB3-B9A7ED4A6803',
'28402348-E4B0-4161-BAF3-8CB4E664B506',
'770B913F-4832-4449-8C6E-9F9CF850C017',
'D5F9C30D-4BA1-4084-A98E-2702062F8F28',
'C0DE2A4D-2853-4457-9AB4-BBB929AFF149',
'052DAA7A-928C-47DB-8B69-7A523B193A53',
'2B1C51D4-FB34-4622-A873-CDDD910B3EE7',
'BB4BCCBE-1BA6-4EB8-99AB-C3A0DC06949E',
'5EF1F04E-4EA0-49DF-9861-61321DFBCA37',
'5B3E157F-E85D-46E2-85EA-B5F72C176CB8',
'EE9AC067-C418-4D32-B76B-7EB3DFEC4FF0',
'017E994B-2150-4181-8162-F6D8E53C2762',
'2982EEE6-19F0-471C-AE16-EAE9793B16AC',
'ED9DE60C-12AE-496C-9368-B86567E53AE1',
'1EABC20C-2034-45BB-A0C8-F470A43AB035',
'385E1CDD-A23D-4E8E-96B4-BB63522F80BA',
'D6379307-9668-4F15-BE58-6896AFEF7212',
'DC170777-BC8A-4E0D-8854-8164EA14A424',
'F47442AA-84AA-4C4E-AAB2-1E6F68D20C68',
'1C5E82F9-F637-40EE-A1D5-9D17A0E85FD9',
'AFDF6783-8C2A-41E4-BDA9-995CD9030F4E',
'1F79860F-916A-435D-828E-BA317239AA53',
'86B84ECA-90EF-49FE-A32E-0726DD78ACEA',
'4FC62324-272F-42D6-96AE-7481588162A7',
'30605CDF-83FA-495C-ADE3-7B6FB9C5A613',
'41C5D848-76FD-440D-B627-EF285CA98F9B',
'E8BF6326-AAA5-4568-8FA6-CF4741D9EF08',
'F9D1FC32-395A-484B-A232-94EB35CCF238',
'B7AA8CCF-2381-469C-9B7E-C6F4A116D17C',
'6A5D213A-6616-48DE-AC96-05EBD62F4508',
'F9940F0E-4BC3-484C-8DE8-C0D6DCB85DC3',
'AC2179C3-AB89-429E-8453-F00AF8373E5C',
'7B7B52AA-901F-445D-A685-EF3D77BCE273',
'2354587A-5C29-40CD-9DB7-8EF9AD72AAA0',
'BE8950E3-D0F4-4B06-89A5-634A1A9308EE',
'E95450B3-6147-47F4-B34F-0026E9F3A3F9',
'C3D3617E-F8DE-464E-9DEE-BE5581EBB291',
'B7F6F3E5-08E1-4A8E-A096-4DD12572E290',
'DB148436-4F49-4F43-8FFB-92CB302CA4FE',
'6F0B76AC-0C6D-45E7-817D-B3BE09A55291',
'1B833228-C967-4D14-9AB4-341B82E45028',
'B9EF27EA-DB38-46D8-80F9-0CE260DE5D37',
'63067D24-5A0B-4DAF-8D2D-40ADF5AE0D2E',
'C44D985C-8FEE-44CD-A8AA-FA5822A1CF18',
'9E2B7A8D-4321-412D-B5DF-C69DE38F4E9D',
'847A5A27-EFFA-437A-A0B6-6E8485BC8DB5',
'9C09DB8E-F5B9-427D-B3FC-2A8AAF73EB5E',
'81C1FA5A-E176-4199-BDDE-FFCF0CD12B47',
'6861D824-9C35-4860-9E84-73A974AC3E59',
'E6C62053-642A-4C24-8545-46CCACB23FAB',
'E1105824-5ECD-4866-928B-CE371C492E0E',
'EA332885-CD73-4293-BC07-DA565746A56B',
'9B278421-5FFF-4E3D-987C-8DC9CA7EB551',
'905DEC37-01DE-44EA-B237-857B416F2DF3',
'D1335489-2324-43C7-811E-E2A307C290DC',
'A6E8831D-9D50-4A5B-847B-82C8E8BF2989',
'44389031-C2E1-4F98-B7E7-18A559FD620C',
'E9895BCA-35EA-4AF2-88E0-ACAD8F10CED8',
'8EA18785-D221-44F8-B542-2AA132EB79D3',
'B8B4B2E2-C45D-4691-9A99-ED59A348D898',
'4767BBA1-1057-48A6-8EB2-713C5B02B486',
'623DFEFF-7500-49E7-B9B0-CF4A2A7AF1AC',
'AF6CF402-04C4-4B0C-889A-6EE3007E5E9D',
'1F00B5B1-ACDB-45F7-84E5-0F027311D5DD',
'9048CB95-E57F-4FBE-873E-B102E21662A8',
'9A8FD83E-8685-4CA6-B74D-67E6AB01BB61',
'4ED4BD90-442C-4124-9C23-E3748EC79C3C',
'498C36EA-F111-4019-A843-187D98DA4D1D',
'47A797C3-C10E-408E-8137-49DF83BDE38F',
'89B82E58-729F-4C45-9E77-D64716B268A4',
'80CCDBD5-E1B4-4139-A948-4F29F6AAA78F',
'7521C530-8BFB-4EC7-986E-EC4A610585D4',
'D0CB838F-82AC-4873-802A-5A183FD646F9',
'8E7CCC1D-222E-4C0C-9D9B-6C04D006C7F0',
'15F8C45F-6367-4C0A-837F-5F7C014E97EB',
'5AB8C2E6-97D0-4BAE-B632-EFF173C2F8A0',
'B9DCAB24-1687-4D03-9366-6BC0CE53A531',
'72E2DCEC-9446-4FEB-8A9E-F2E6513EBBB6',
'AB4BE26B-22FD-4D61-8B2D-9A5FA0D13C3A',
'D8AD5025-8B65-412F-B7E0-C199D24B2519',
'65ED83C4-BA3F-450D-9E6E-3D8185B76868',
'B1A55E83-932D-4050-85C6-8257506006A3',
'FDD5BAAF-1999-416E-9905-1767219C63FA',
'CA106875-B7D1-4247-B7F4-DE653DC9122D',
'9F47D86F-70BE-40BA-AF18-077802498E88',
'15CE6257-FF3E-41F6-B3C0-8B2CA399B9E1',
'12742F3F-B3BC-4709-88B6-CC62930CE3B2',
'27D1076F-2551-41F2-9CBF-654CCE25ABA5',
'AC452FD2-E8F0-46E2-B219-F2F3284936AF',
'7B6DDD06-9493-4950-9CCC-AC03F3AB0BA5',
'BB15FE72-056E-41BD-BCA4-C7BB07367250',
'30C2D94F-115E-4125-A049-1C6F585A97E1',
'D0B9624A-F593-4EC4-8794-EF58C3D060E8',
'10DBBD2E-8836-4DD2-8B39-27E95627EB85',
'C28A1030-FF60-45E9-974B-ED3D6D2269AB',
'EF38FD06-DFFD-4014-9003-8018CB80AAB8',
'FC7992F6-8F06-403C-8038-9576B825B10A',
'86882C44-A5BB-4E6D-9B05-22947DAE4995',
'794F637A-C1DF-48D6-9087-CB2D29956F21',
'F7182EEA-033F-4EBB-853C-96470ADA1A37',
'21D91AA6-729C-4D33-89F8-61AD89EC1FA2',
'F898AE01-4140-4668-81BB-DE5AF3A60193',
'3F0518C2-0F6E-4E78-B97C-32A94666AC6C',
'7F481A8C-F0C8-47DE-874D-B83225CB2107',
'7BC020E1-055F-458B-A890-F6CAA42657D1',
'0E7E9073-EF85-4A86-A029-1357E569F0A4')



sp_helptext pNLU_OrdenResultadoAnalitoResultadoInterfazSimed

  
/*******************************************************************************                          
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                          
Creado por: Juan Muga                          
Fecha Creacion: 02/09/2020            
*******************************************************************************/                          
CREATE PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazSimed]                          
@IdOrdenResultadoAnalito uniqueidentifier,                          
@Resultado varchar(max),                 
@idExamenMetodo int,                           
@Observacion varchar(1000),                          
@CodigoOpcion varchar(10),                  
@convResultado varchar(max),              
@login varchar(100),    
@RESPUESTA varchar(100) OUTPUT      
AS                          
BEGIN                          
 DECLARE @GETDATE DATETIME          
 SELECT @GETDATE = GETDATE()          
 declare @idOrdenExamen varchar(36)             
 declare @estadoE int                          
 declare @IdUsuario int                  
 --    select nombres +' '+ apellidoPaterno,* from usuario where login = 'plope' nombres +' '+ apellidoPaterno = 'PRISCILA LOPE'        
 select @idOrdenExamen = idOrdenExamen from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                    
 Select @IdUsuario = idUsuario from Usuario with (nolock) where login = @login      
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = @idOrdenExamen    
     
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))     
 --         
 if @valor = 1    
 Begin    
  if @estadoE=7                          
  begin                          
   update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=IsNull(@IdUsuario,1957),idExamenMetodo = @idExamenMetodo             
   where idOrdenExamen=@idOrdenExamen                    
   --                             
   Update OrdenResultadoAnalito                           
   set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = @GETDATE,             
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado                    
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                     
   --     
   set @RESPUESTA = '1'    
   --    
   End            
 End    
 else     
     
    set @RESPUESTA = 'Usuario sin acceso'    
     
END







sp_helptext pNLS_ConfiguracionResultadoGenomaCovid

/*******************************************************************************                                        
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                                
Creado por: Juan Muga.                              
Fecha Creacion: 18/12/2022                                  
******************************************************************************                              
exec pNLS_ConfiguracionResultadoGenomaCovid '10679AACQB','b.1200.12','B0CDFEB3-C764-4E2B-ABED-02E103098376','14F40329-22F6-4F30-A366-62575BEEFA26'
---          
*/  
Alter Procedure [dbo].[pNLS_ConfiguracionResultadoGenomaCovid]                              
 @codigoMuestra VARCHAR(10) ,  
 @Linaje varchar(200)  ,
 @idExamen uniqueidentifier,
 @idAnalito uniqueidentifier
AS                                        
BEGIN                 
Declare @idOrdenExamen uniqueidentifier  
DECLARE @v_fechaRegistro DATETIME          
--  
 SELECT distinct @idOrdenExamen = idOrdenExamen        
 FROM ORDENEXAMEN oe WITH (NOLOCK)        
 INNER JOIN OrdenMuestra om WITH (NOLOCK) ON oe.idorden = om.idOrden        
 INNER JOIN MuestraCodificacion mc WITH (NOLOCK) on om.idMuestraCod = mc.idMuestraCod        
 WHERE mc.codificacion = @codigoMuestra        
 AND oe.idExamen = @idExamen       
 --          
 SELECT @v_fechaRegistro = MAX(ora2.fechaRegistro)        
 FROM ordenexamen oe2  WITH (NOLOCK)        
 INNER JOIN OrdenResultadoAnalito ora2 WITH (NOLOCK) on oe2.idOrdenExamen = ora2.idOrdenExamen          
 INNER JOIN OrdenExamenOrdenMuestra oexom2  WITH (NOLOCK) on oe2.idOrdenExamen = oexom2.idOrdenExamen          
 WHERE  oe2.idOrdenExamen =  @idOrdenExamen          
 ----   
 declare @vidAnalitoOpcionResultado varchar(100)  
 declare @vnroOpcR int  
 --  
 select @vidAnalitoOpcionResultado = idAnalitoOpcionResultado   
 from AnalitoOpcionResultado   
 where idAnalito = @idAnalito  
 and glosa like '%' + @Linaje + ''  
 and estado = 1;  
--  
if len(isnull(@vidAnalitoOpcionResultado,'')) = 0   
Begin  
    --      
    select @vnroOpcR = max(ordenOpcR) + 1          
    from AnalitoOpcionResultado   
    where idAnalito = @idAnalito
    and estado = 1;  
    --  select * from AnalitoOpcionResultado   

    Insert into AnalitoOpcionResultado   
    select @idAnalito, 'Linaje ' + @Linaje,@vnroOpcR,1,@v_fechaRegistro,72,null,null,1,@idAnalito,null,1,null  
    --  
End  
 --  
SELECT DISTINCT  oe.idOrdenExamen,          
                 ora.idOrdenResultadoAnalito,          
                 ora.idAnalito,  
                 @vidAnalitoOpcionResultado as 'idAnalitoOpcionResultado'  
FROM ordenexamen oe WITH (NOLOCK)        
INNER JOIN OrdenResultadoAnalito ora WITH (NOLOCK) ON oe.idOrdenExamen = ora.idOrdenExamen                              
INNER JOIN OrdenMuestraRecepcion omr WITH (NOLOCK) ON oe.idOrden = omr.idOrden                  
WHERE  oe.idOrdenExamen =  @idOrdenExamen              
AND ora.estado = 1                         
AND ora.resultado is null                  
AND (omr.conformeP is not null AND omr.conformeR is not null AND omr.fechaValidarMuestra is not null)    
and ora.idAnalito = @idAnalito
AND ora.fechaRegistro = @v_fechaRegistro          
END 


select* from usuario where nombres like '%lesly%'
select * from usuarioestablecimiento where idEstablecimiento = 23817
select * from establecimiento where nombre like '%honduras%'

select * from usuario where idUsuario in (3669,5642,5643,3724,3725)

jhenriquez
madet


select * from paciente where nrodocumento = '004973764'
select * from orden    where idPaciente in ('84999BD3-E923-4C2F-8974-014053C1E502','13E19580-5B16-4E49-984B-6A317F07303F')
select * from usuario  where idUsuario in (2957,5061,2369)
select * from listadetalle where idlista = 7

Update Paciente set nombres = 'EFXIALESSANDRA DEL VALLE', apellidoPaterno = 'MARQUEZ'  where idPaciente = '84999BD3-E923-4C2F-8974-014053C1E502'
Update Orden set idPaciente = '84999BD3-E923-4C2F-8974-014053C1E502' where idOrden in ('DF6B022E-F73A-459D-B374-64B0F841DBDC')


select * from paciente where nrodocumento = '230119102118'
select * from paciente where nrodocumento = '221226121658'
select * from paciente where NOMBRES LIKE '%JOSE GERARDO%' ORDER BY 3
AND apellidoMaterno ='OCA'  apellidoPaterno = 'CARHUAPOMA' AND 
SELECT * FROM ORDEN WHERE IDPACIENTE = 'FEB7D94A-EA4B-4B7C-BFCB-7B8DA3A405CC'
SELECT * FROM ORDEN WHERE idOrden in ('CA7115AB-ACD3-457C-A9D7-FAD3BF9AF021','E0A92DAC-3214-423F-905B-0A6DD413B561')
Update orden set idPaciente = '9D6579AF-4132-4C9C-A241-AC9DFBC7829B' where idOrden in ('CA7115AB-ACD3-457C-A9D7-FAD3BF9AF021','E0A92DAC-3214-423F-905B-0A6DD413B561')
SELECT * FROM usuario where login = 'jsonco'
Update Usuario set contrasenia = PWDENCRYPT('123') where idUsuario = 3651

select * from paciente where nrodocumento = '75483416'
--'EB066683-5F14-4ABE-8A9F-31466CAE907D'
select * from Orden where idOrden = '2AF344D6-106A-49C0-894D-2F1C631AAE21'

select * from criteriorechazo where tipoRechazoAlta >0 
'CRECIMIENTO MICOBACTERIANO [PRESENCIA] EN ESPUTO POR CULTIVO LIQUIDO EN TUBO INDICADOR'
COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RIFAMPICINA [SUSCEPTIBILIDAD] POR METODO DE AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN SIMULTÁNEA DE LA TUBERCULOSIS
Select * from Examen where descripcion like '%ogawa%'
select * from ExamenTipoMuestra where idExamen = 'BE1E57A9-262A-4AA8-93B5-57AB834FFBE2'
select * from tipoMuestra 
where idtipoMuestra in (select idTipoMuestra from ExamenTipoMuestra where idExamen = '63B828E5-4711-4AE4-A0B6-3EFAEE13886B')
--26
--570
--134
select * from ExamenMEtodo where idExamen = 'B409CE50-DCEF-46EA-8CF9-1F20661DCF71'
select * from material where idTipoMuestra= 33
Update OrdenExamen   set idTipoMuestra = 26,idexamen = 'B409CE50-DCEF-46EA-8CF9-1F20661DCF71'  where idOrdenExamen = '7533B41D-113A-4443-A5FB-1ABEEDFE8501'
Update OrdenMuestra  set idTipoMuestra = 26 where idOrdenMuestra = '499DBB9C-6FFA-446E-B4EA-7DD96F11A7AA'
Update OrdenMaterial set idMaterial    = 134  where idOrdenMaterial = '836821B8-A878-4E78-9EC9-74E15A83FDF7'
sp_help Orden
SELECT * FROM PACIENTE WHERE NRODOCUMENTO = '15859277'
select * from orden where idPAciente = 'B4B68490-2AB0-4E24-8B11-99A8C784D7B4'
select * from orden where idPAciente = '6D193FF9-5EA9-45BA-BAFC-F29D18296A3B'
select * from listadetalle 
Update Paciente set apellidoMaterno = 'SANCHEZ MORENO' where idPAciente = 'AC8F105E-A8E2-45ED-9AC3-D3CCDB43E369'
select * from usuario where idUsuario in (2648,2361)
Update Orden set idPAciente = '6D193FF9-5EA9-45BA-BAFC-F29D18296A3B' where idOrden in (
'21CB24F5-A51F-4EA8-9263-8F9AE1F2625C','C3EE6526-DAF1-4985-A0EE-9FEDAE6CA7DF','84992B74-1B83-40B0-900D-DC98E4699289')

select * from orden where idOrden in ('21CB24F5-A51F-4EA8-9263-8F9AE1F2625C','C3EE6526-DAF1-4985-A0EE-9FEDAE6CA7DF','84992B74-1B83-40B0-900D-DC98E4699289')


select * from paciente where nrodocumento = '005000677'
select * from paciente where nrodocumento ='00358588'

8	Cedula de identidad
2	Carnet de Extranjeria


sp_helptext pNLU_OrdenNroOficio

/*******************************************************************************      
Descripcion: Actualiza la información del numero de oficio de una Orden.      
Creado por: Terceros      
Fecha Creacion: 08/18/2017      
Modificacion: Se agegaron comentarios      
*******************************************************************************/      
ALTER PROCEDURE [dbo].[pNLU_OrdenNroOficio]      
@idOrden uniqueidentifier,      
@nroOficio varchar(50)  ,    
@idestablecimientoEnvio int  ,  
@fechaIngresoRom datetime,  
@fechaReevaluacionFicha datetime  
AS      
BEGIN      
SET NOCOUNT ON      
  
 if @idestablecimientoEnvio = 0  
 Begin  
 set @idestablecimientoEnvio = null  
 End  
 --  
 UPDATE Orden      
 SET       
  nroOficio = Upper(isnull(@nroOficio,nroOficio)),   
  idestablecimientoEnvio = @idestablecimientoEnvio,  
  --fechaRecepcionRomINS = @fechaIngresoRom,  SE QUITO POR ESTAR DUPLICADO DESDE EL FRONT END
  fechaReevaluacionFicha = @fechaReevaluacionFicha  
 WHERE idOrden = @idOrden;      
     
end 

select * from examen where DESCRIPCION like '%AISLAMIENTO%' AND ESTADO = 1
select * from examentipoMuestra where idExamen = 'B409CE50-DCEF-46EA-8CF9-1F20661DCF71'
select * from tipomuestra where idTipoMuestra in (select idTipoMuestra from examentipoMuestra where idExamen = 'B409CE50-DCEF-46EA-8CF9-1F20661DCF71')
select * from material where idTipoMuestra = 26


select * from paciente where nrodocumento = '004626941'
select * from orden where idPaciente = '163ED70F-7432-4456-9E02-65DDF9E035CD'

select * from establecimiento where nombre like '%LRN%'

select  *from examen where nombre like '%Deteccion de anticuerpos VIH-1%' and estado = 1
select oe.estatusE, mc.codificacion, omr.* from 
Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod    
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra  
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen  
inner join ordenMuestraRecepcion omr on 
oe.idOrden = omr.idOrden

where idexamen = 'D7CE6B34-5861-48F7-8F9C-99A262FDC7D5' and o.fechaRegistro >= '25/01/2023' and 
o.fechaRegistro <= '26/01/2023' 
and omr.idLaboratorioDestino = 24021
order by oe.estatusE 





sp_helptext pNLS_RechazoLABINS

  
  
-------------------------------------------      
/*      
sp_helptext pNLS_RechazoLABINS      
      
exec pNLS_RechazoLABINS '01-01-2023','31-12-2023',11        
select * from ExamenAgrupado      
SELECT * FROM ExamenMetodo where idExamenMetodo = 550      
      
Tipo de muestra      
Lugar de origen       
Lugar de envío       
Tipo de rechazo      
*/      
CREATE Procedure pNLS_RechazoLABINS                    
@fechaini datetime,                    
@fechafin datetime      ,        
@idExamenAgrupado int        
As                    
Begin                    
--          
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)          
declare @idLaboratorio int        
--        
--        
Select @idLaboratorio = ee.idestablecimiento                    
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                  
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS' and e.estado = 1                
where idExamenAgrupado = @idExamenAgrupado         
--        
If @idExamenAgrupado = 13        
Begin        
--        
 Insert into @Indicador                    
 select                     
 (select Count(1)        
 from Orden o1 (nolock)         
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
 and ex.idExamenAgrupado = @idExamenAgrupado                   
 and oe.idExamenMetodo = 556        
 and o.Anio = Year(o1.fechaRegistro)                    
 and o.Mes  = Month(o1.fechaRegistro)         
 and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
 o.Mes2,        
 o.Anio,        
 o.Mes,        
 sum(o.Rechazo)                    
 from (                    
   select          
      Year(omrr.fechaRegistro) Anio,                    
      Month(omrr.fechaRegistro) Mes,                    
      DateName(Month,(omrr.fechaRegistro)) Mes2,        
      count(omrr.idOrdenMuestraRecepcion) Rechazo        
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                 
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 556        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
 ) O             
 where Rechazo is not null and Rechazo > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Anio,o.Mes                    
--                 
 select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 556        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
else        
If @idExamenAgrupado = 14        
Begin        
--        
 Insert into @Indicador                    
 select                     
 (select Count(1)        
 from Orden o1 (nolock)         
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
 and ex.idExamenAgrupado = @idExamenAgrupado                   
 and oe.idExamenMetodo = 550        
 and o.Anio = Year(o1.fechaRegistro)       
 and o.Mes  = Month(o1.fechaRegistro)         
 and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
 o.Mes2,        
 o.Anio,        
 o.Mes,        
 sum(o.Rechazo)                    
 from (                    
   select          
    Year(omrr.fechaRegistro) Anio,                    
      Month(omrr.fechaRegistro) Mes,                    
      DateName(Month,(omrr.fechaRegistro)) Mes2,        
      count(omrr.idOrdenMuestraRecepcion) Rechazo        
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 550        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
 ) O                    
 where Rechazo is not null and Rechazo > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Anio,o.Mes            
--        
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 550        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
else        
If @idExamenAgrupado = 5        
Begin        
Insert into @Indicador                      
select                       
(select Count(1)          
from Orden o1 (nolock)           
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden           
inner join examen ex (nolock) on oe.idExamen = ex.idExamen           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden          
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial          
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1        
where           
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)             
and ex.idExamenAgrupado = @idExamenAgrupado         
and o.Anio = Year(omr.fechaRecepcionP)                      
and o.Mes  = Month(omr.fechaRecepcionP)           
and omr.idLaboratorioDestino in (983,24020)           
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                      
o.Mes2,          
o.Anio,          
o.Mes,          
sum(o.Rechazo)                      
from (                      
  select  --omr.fechaRecepcionP ,        
     Year(omrr.fechaRegistro) Anio,                      
     Month(omrr.fechaRegistro) Mes,                      
     DateName(Month,(omrr.fechaRegistro)) Mes2,          
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo          
   from Orden o (nolock)           
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden           
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                   
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                          
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1          
  where     
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)           
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0          
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP         
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))          
) O                      
where Rechazo is not null and Rechazo > 0                      
Group by o.Mes2,o.Anio, o.Mes                  
order by o.Anio,o.Mes             
--      
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
   AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)           
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
end        
else        
If @idExamenAgrupado = 6        
Begin        
Insert into @Indicador                      
select                       
(select Count(1)          
from Orden o1 (nolock)           
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden           
inner join examen ex (nolock) on oe.idExamen = ex.idExamen           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden          
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial          
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1        
where           
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)             
and ex.idExamenAgrupado = @idExamenAgrupado         
and o.Anio = Year(omr.fechaRecepcionP)                      
and o.Mes  = Month(omr.fechaRecepcionP)           
and omr.idLaboratorioDestino in (983,24020) --= 983          
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                      
o.Mes2,          
o.Anio,          
o.Mes,          
sum(o.Rechazo)                      
from (                      
  select  --omr.fechaRecepcionP ,        
     Year(omrr.fechaRegistro) Anio,                      
     Month(omrr.fechaRegistro) Mes,                      
     DateName(Month,(omrr.fechaRegistro)) Mes2,          
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo          
   from Orden o (nolock)           
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden           
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                   
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                          
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1          
  where           
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
   AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)          
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0          
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP         
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))          
) O                      
where Rechazo is not null and Rechazo > 0                      
Group by o.Mes2,o.Anio, o.Mes                  
order by o.Anio,o.Mes             
--      
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
   AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)           
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
end        
else        
If @idExamenAgrupado in (17,18,19)        
Begin        
--        
Insert into @Indicador                    
select                     
(select Count(1)        
from Orden o1 (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
where         
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
and ex.idExamenAgrupado = @idExamenAgrupado           
and o.Anio = Year(o1.fechaRegistro)                    
and o.Mes  = Month(o1.fechaRegistro)         
and omr.idLaboratorioDestino in (995,24023)--= @idLaboratorio        
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
o.Mes2,        
o.Anio,        
o.Mes,        
sum(o.Rechazo)                    
from (                    
  select          
     Year(omrr.fechaRegistro) Anio,                    
     Month(omrr.fechaRegistro) Mes,                    
     DateName(Month,(omrr.fechaRegistro)) Mes2,        
     count(omrr.idOrdenMuestraRecepcion) Rechazo        
   from Orden o (nolock)         
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial             
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
  where         
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
   and ex.idExamenAgrupado = @idExamenAgrupado         
   and omr.idLaboratorioDestino in (995,24023)--= @idLaboratorio        
   and omrr.idcriteriorechazo in (87,122,128,117)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
) O                    
where Rechazo is not null and Rechazo > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Anio,o.Mes            
--      
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
   and ex.idExamenAgrupado = @idExamenAgrupado         
   and omr.idLaboratorioDestino in (995,24023)--= @idLaboratorio        
   and omrr.idcriteriorechazo in (87,122,128,117)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0       
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
else      
If @idExamenAgrupado = 11        
Begin        
--  select * from establecimiento where nombre like '%micobacteri%'
--  select * from Examen where idExamenAgrupado = 11
--  select * from examen where nombreCarteraServicio is not null
--  PANEL DE SENSIBILIDAD A DROGAS ANTITUBERCULOSIS EN MEDIO DE CULTIVO LÍQUIDO CON INDICADOR DE CRECIMIENTO DE MICOBACTERIAS
 Insert into @Indicador                    
 select                     
 (select Count(1)        
 from Orden o1 (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  between @fechaini AND @fechafin
 and ex.idExamenAgrupado = @idExamenAgrupado          
 and o.Anio = Year(o1.fechaRegistro)                    
 and o.Mes  = Month(o1.fechaRegistro)         
 and omr.idLaboratorioDestino in (983,24020)        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
 o.Mes2,        
 o.Anio,        
 o.Mes,        
 sum(o.Rechazo)                    
 from (                    
   select          
      Year(omrr.fechaRegistro) Anio,                    
      Month(omrr.fechaRegistro) Mes,                    
      DateName(Month,(omrr.fechaRegistro)) Mes2,        
      count(omrr.idOrdenMuestraRecepcion) Rechazo        
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
   where         
    omr.fechaRecepcionP  between @fechaini AND @fechafin
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and omr.idLaboratorioDestino in (983,24020)       
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    and omrr.idCriterioRechazo not in(79,53,73)    
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
 ) O             
 where Rechazo is not null and Rechazo > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Anio,o.Mes        
 --      
    select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and omr.idLaboratorioDestino in (983,24020)       
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0       
    and omrr.idCriterioRechazo not in(79,53,73)    
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
 --      
--                    
End       
else      
Begin        
--        
Insert into @Indicador                    
select                     
(select Count(1)        
from Orden o1 (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
where         
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
and ex.idExamenAgrupado = @idExamenAgrupado           
and o.Anio = Year(o1.fechaRegistro)                    
and o.Mes  = Month(o1.fechaRegistro)         
and omr.idLaboratorioDestino = @idLaboratorio        
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
o.Mes2,        
o.Anio,        
o.Mes,        
sum(o.Rechazo)                    
from (                    
  select          
     Year(omrr.fechaRegistro) Anio,                    
     Month(omrr.fechaRegistro) Mes,                    
     DateName(Month,(omrr.fechaRegistro)) Mes2,        
     count(omrr.idOrdenMuestraRecepcion) Rechazo        
   from Orden o (nolock)         
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
  where         
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
   and ex.idExamenAgrupado = @idExamenAgrupado         
   and omr.idLaboratorioDestino = @idLaboratorio        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
) O                    
where Rechazo is not null and Rechazo > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Anio,o.Mes            
--        
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
    tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
   and ex.idExamenAgrupado = @idExamenAgrupado         
   and omr.idLaboratorioDestino = @idLaboratorio        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
   order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
        
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 / Total))) porcRechazosLab                   
from @Indicador                    
order by anio,NroMes           
--        
      
--      
End


ISLCEBBJPX



select o.codigoOrden , i.* 
from 
orden o
inner join informe i on o.idOrden = i.idOrden
where codigoOrden in ('05925AAD198','05928AAH588','05854AAE090','05945AAD407','05884AAE893','05885AAX079','05862AAL102')


select * from resultadogenoma
sp_helptext pNLI_ResultadoGenoma

Alter Procedure pNLI_ResultadoGenoma    
(    
@codigoMuestra varchar(10),    
@linaje varchar(100),    
@variante varchar(100),    
@usuario varchar(100)    
)    
AS    
Begin    
    
Insert into ResultadoGenomaTrama (codigoMuestra,linaje,variante,usuario,fechaRegistro)    
values ( @codigoMuestra,@linaje,@variante,@usuario,getdate())    
    
End

sp_helptext pnls_descargadatoscoviddiario

exec [dbo].[pNLS_DescargaDatosSeroprevalencia]   
Create procedure [dbo].[pNLS_DescargaDatosSeroprevalencia]  
as      
Select * from (
select distinct         
convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,            
o.codigoOrden,mc.codificacion,mc.codigoLineal, RTRIM(ltrim(o.nroOficio)) Oficio,         
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,        
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,        
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,        
UbigeoEstablecimientoOrigen.Institucion EESSSubSector,        
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,        
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,        
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,         
UbigeoEstablecimientoOrigen.codigoUnico+' - '+ Replace(RTrim(LTrim(UbigeoEstablecimientoOrigen.Establecimiento)),char(9),' ') as EstablecimientoOrigen,        
UbigeoEstablecimientoDestino.Departamento EESSDepDestino,        
UbigeoEstablecimientoDestino.Provincia EESSProvDestino,        
UbigeoEstablecimientoDestino.Distrito EESSDistDestino,        
UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,        
UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,        
UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,        
ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,        
ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,         
      
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DepartamentoPacienteReniec,        
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec) ProvinciaPacienteReniec,        
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DistritoPacienteReniec,        
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,        
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,        
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,      
p.direccionReniec,      
p.direccionActual, --p.celular1,-- p.celular2, p.celular3,        
--p.tipoSeguroSalud,        
            
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,         
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,p.ocupacion,        
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,        
ldtd2.glosa SexoPaciente,          
--mc.codificacion as CodigoMuestra,        
tm.nombre as TipoMuestra,         
'INFECCIONES RESPIRATORIOS' Enfermedad,         
ex.nombre nombreExamen,        
a.nombre as Componente, o.fechaRegistro,        
      
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,        
      
Case When omr.conformeR is not null and omr.estatusR > 2 and ed.idLaboratorio = 1 Then      
convert(varchar(10),o.fechaRecepcionRomINS,103) else convert(varchar(10),omr.fechaRecepcion,103) end as FechaRecepcionROM,              
      
Case When  omr.conformeR is not null and omr.estatusR > 2 Then      
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108)      
else '' end as FechaHoraRecepcionLAB,       
      
Case When oe.estatusE = 11 Then      
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108)      
else '' end as FechaHoraValidado,          
--(u.apellidoPaterno + ' ' + u.apellidoMaterno + ' ' + u.nombres) UsuarioVerificador,        
case omr.conformeP when '1' then 'Si' when '0' then 'No' end as MuestraConforme,                  
      
(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0              
 Then              
 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))              
 else              
 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))              
 end) as CriteriosRechazo, --omrr.observacion as ObservacionRechazo,        
 --oe.idOrdenExamen,        
 case when oe.estatusE = 11 then       
 Replace(RTrim(LTrim(ora.convResultado)),'-','')       
 else '' end as convResultado, 
 --rgt.variante,     
 --dbo.fn_OcultarResultado(ora.idOrdenExamen)  as convResultado2,        
 --oe.fechaValidado,        
 --omr.estatusP,omr.estatusR,omr.estatus,omr.conformeR,omr.conformeP,        
 (Case         
  When (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 8  then 'Resultado pendiente finalizar'         
  When (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 9  then 'Resultado rechazado en verificacion'            
   When (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 10  then 'Pendiente Verificación de Resultados'              
   When  (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 11 Then 'Resultado Verificado'              
   When (Select Count(1)               
  from OrdenMuestraResultadoRechazo d               
  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0              
   and              
   (Select Count(1)               
  from OrdenMuestraRecepcionRechazo d               
  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0              
  Then 'Rechazo Laboratorio/Rechazo Rom'              
   When (Select Count(1)               
  from OrdenMuestraResultadoRechazo d               
  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0              
  Then 'Rechazo Laboratorio'              
   When (Select Count(1)               
  from OrdenMuestraRecepcionRechazo d               
  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0              
   Then 'Rechazo Rom'          
   When omr.conformeR is null and omr.estatusR = 2 Then 'Pendiente Recepcion por Rom'        
   Else 'Resultado Pendiente'             
End) as EstatusResultado       
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado > 0 and oe.estatusSol = 0          
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1  
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5           
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra            
INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino            
inner join establecimientoNominal UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento         
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente             
left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7          
left join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4      
--left join ResultadoGenomaTrama rgt (nolock) on rgt.codigoMuestra = mc.codificacion         
where
ex.idExamen in ('F9044905-BF2F-43E8-83F3-410E84ED6FF3','251C748B-FE7A-466C-B7CD-C92BEEB79FB5')
and o.idProyecto = 3
and oe.estatusE = 11 and oe.conforme = 1 and omr.conformeP != 0  )
o
where O.EESSDepOrigen IN ('LIMA','CALLAO')
order by o.nombrePaciente, o.FechaRecepcionROM


 select * from paciente where nrodocumento = '09966722'

 Update Paciente set apellidoMaterno = '-' where nrodocumento = '09966722'




SP_HELPTEXT  pNLU_OrdenResultadoAnalitoResultadoInterfazSimed



  
/*******************************************************************************                          
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                          
Creado por: Juan Muga                          
Fecha Creacion: 02/09/2020   
DECLARE @RESPUESTA varchar(100)
exec pNLU_OrdenResultadoAnalitoResultadoInterfazSimed
'f3ac15d7-9dc1-4ffd-b582-87f1db0560c1',606,'',
'[{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"6CDFC111-0882-46E2-85E3-16F9A167688D","Value":"2649","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"2645","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"2638","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"2644","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"2647","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"combo"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2637","Value":"on","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2640","Value":"on","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2641","Value":"on","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"checkbox"},{"AnalitoId":"6cdfc111-0882-46e2-85e3-16f9a167688d","Id":"2642","Value":"on","IdOrdenExamen":"8f40514c-3891-4a74-8892-d2112d356569","IdOrdenResultadoAnalito":"f3ac15d7-9dc1-4ffd-b582-87f1db0560c1","Tipo":"checkbox"}]',null, 'Identificación del Panel Virus Respiratorio -  Identificación del Panel Virus Respiratorio : Influenza A -  NEGATIVO -  Identificación del Panel Virus Respiratorio : Influenza B -  POSITIVO -  Identificación del Panel Virus Respiratorio : SARS-CoV-2 -  NEGATIVO -  Identificación del Panel Virus Respiratorio : VSR -  NEGATIVO -','yalarcon' ,
@RESPUESTA OUTPUT
select @RESPUESTA
*******************************************************************************/                          
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazSimed]                          
@IdOrdenResultadoAnalito uniqueidentifier,                          
@Resultado varchar(max),                 
@idExamenMetodo int,                           
@Observacion varchar(1000),                          
@CodigoOpcion varchar(10),                  
@convResultado varchar(max),              
@login varchar(100),    
@RESPUESTA varchar(100) OUTPUT      
AS                          
BEGIN                          
 DECLARE @GETDATE DATETIME          
 SELECT @GETDATE = GETDATE()          
 declare @idOrdenExamen uniqueidentifier             
 declare @estadoE int                          
 declare @IdUsuario int                  
 --    select nombres +' '+ apellidoPaterno,* from usuario where login = 'yalarcon' nombres +' '+ apellidoPaterno = 'PRISCILA LOPE'     
 --select dbo.fn_UsuarioActivo(1126,3)
 select @idOrdenExamen = idOrdenExamen from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito
 --select idOrdenExamen from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito ='f3ac15d7-9dc1-4ffd-b582-87f1db0560c1'
 Select @IdUsuario = idUsuario from Usuario with (nolock) where login = @login      
 --Select idUsuario from Usuario with (nolock) where login = 'yalarcon'
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = @idOrdenExamen
 --select estatusE from OrdenExamen with (nolock) where idOrdenExamen = '8F40514C-3891-4A74-8892-D2112D356569'
 --    select dbo.fn_UsuarioActivo(1126,3)
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))  
 set @RESPUESTA = @valor
 -- 
 
 if @valor = 1    
 Begin    
  if @estadoE=7                          
  begin                          
   update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=IsNull(@IdUsuario,1957),idExamenMetodo = @idExamenMetodo             
   where idOrdenExamen=@idOrdenExamen                    
   --                             
   Update OrdenResultadoAnalito                           
   set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = @GETDATE,             
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado                    
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                     
   --    
   set @RESPUESTA = '1'    
   --    
   End            
 End    
 else     
     
    set @RESPUESTA = 'Usuario sin acceso'    
     
END



SP_HELPTEXT pNLS_TramaOrdenAnalitoResultadobyCodigoExamen
SP_help pNLS_TramaOrdenAnalitoResultadobyCodigoExamen
[dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamen_mejora]
/*******************************************************************************          
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados  
Creado por: Juan Muga.            
Fecha Creacion: 28/06/2019    
select * from examen where descripcion like '%xpert%'        
select * from ordenexamen where idexamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'         
exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamen  'OESSAAGMKK','45AAEE5B-6719-402E-8C73-BC4F813A1F7F'             
Alter procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamen_mejora]            
*******************************************************************************/            
ALTER procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamen]            
 @codigoExamen VARCHAR(100),  
 @idExamen varchar(100)  
AS  
BEGIN  
 Set DateFormat ymd  
 Set NoCount OFF  
 --  
 Declare @iNumReg Int  
 --  
 If @codigoExamen is NULL  
 Begin  
  Print 'NO buscar codigo NULL - Plan de ejecucion muy malo'  
  Return  
 End  
 --  
 Create Table #Tmp_OrdenExamen_1 (  
  [idOrdenExamen] [uniqueidentifier],  
  [idOrden] [uniqueidentifier],  
  [estatusE] [int]  
 )  
 --  
 -- La siguiente consulta al 23/05/2022 solo traera 4 registros  
 --  
 --  
 Insert Into #Tmp_OrdenExamen_1 ([idOrdenExamen], [idOrden], [estatusE])  
 Select oe2.idOrdenExamen,   
   oe2.idOrden,   
   oe2.estatusE   
 From [OrdenExamen] oe2 (nolock)     
 Where oe2.codigoExamen = @codigoExamen -- Este es el filtro principal. Trae menos registros  
  And oe2.idexamen      = @idExamen     -- aqui se pueden traer mas de 100 mil registros  
  And oe2.estatusE      = 7  
 --  
 Set @iNumReg = @@ROWCOUNT  
 --  
 If @iNumReg = 0  
 Begin  
  -- De no encontrar nada en el anterior query aca solo se traeran a la fecha 23/05/2022 6 registros  
  Insert Into #Tmp_OrdenExamen_1 ([idOrdenExamen], [idOrden], [estatusE])  
  Select oe2.idOrdenExamen,   
    oe2.idOrden,   
    oe2.estatusE  
  From [OrdenExamen] oe2 (nolock)     
  Inner Join OrdenMuestra (nolock) om2 on om2.idOrden = oe2.idOrden  
  Inner Join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod   
  Where oe2.idexamen = @idExamen   
   And mc2.codificacion = @codigoExamen  
   And oe2.estatusE = 7  
 End  
 --  
 Create Index ix_#Tmp_OrdenExamen_1_001 on #Tmp_OrdenExamen_1(idOrden)  
 Create Index ix_#Tmp_OrdenExamen_1_002 on #Tmp_OrdenExamen_1(idOrdenExamen)  
 --  
 Declare @maxfec datetime  
 --  
 Select @maxfec = max(ora2.fechaRegistro)   
 From #Tmp_OrdenExamen_1 (nolock) oe2          
 Inner Join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen      
 --  
 Select distinct oe.idOrdenExamen,   
   ora.idOrdenResultadoAnalito,  
   ora.idAnalito,  
   oe.estatusE,   
   ora.resultado     
 From #Tmp_OrdenExamen_1 (nolock) oe          
 Inner Join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen            
 Inner Join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden           
 Inner Join OrdenExamenOrdenMuestra (nolock) oexom on oe.idOrdenExamen = oexom.idOrdenExamen        
 Inner Join OrdenMuestra (nolock) om on om.idOrdenMuestra = oexom.idOrdenMuestra      
 Inner Join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod          
 Where ora.estado = 1       
  And ora.resultado is null            
  And( omr.conformeP is not null   
   And omr.conformeR is not null   
   And omr.fechaValidarMuestra is not null)            
  -- And (omr.idUsuarioValidarMuestra in (111,1299,1300))            
  And ora.fechaRegistro = @maxfec        
 --  
 /* codigo original (en esta parte) al 22/05/2022 23:58  
 --  
 Select oe2.idOrden,   
   oe2.idOrdenExamen,   
   oe2.codigoExamen,   
   oe2.estatusE,   
   oe2.idExamen   
 Into #tmp_OrdenExamen  
 From [OrdenExamen] oe2 (nolock)     
 Inner Join OrdenMuestra (nolock) om2 on om2.idOrden = oe2.idOrden  
 Inner Join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod   
 Where oe2.idexamen = @idExamen and (oe2.codigoExamen = @codigoExamen or mc2.codificacion = @codigoExamen )and oe2.estatusE = 7  
 --  
 Declare @maxfec datetime  
 --  
 Select @maxfec = max(ora2.fechaRegistro)   
 From #tmp_OrdenExamen (nolock) oe2          
 Inner Join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen    
  
 Select oe.idOrdenExamen,   
   ora.idOrdenResultadoAnalito,  
   ora.idAnalito,  
   oe.estatusE,   
   ora.resultado     
 from [OrdenExamen] (nolock) oe          
 inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen            
 inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden           
 inner join OrdenExamenOrdenMuestra (nolock) oexom on oe.idOrdenExamen = oexom.idOrdenExamen        
 inner join OrdenMuestra (nolock) om on om.idOrdenMuestra = oexom.idOrdenMuestra      
 inner join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod          
 where (oe.codigoExamen =  @codigoExamen        
    or mc.codificacion =  @codigoExamen)            
 and oe.idExamen = @idExamen             
 and ora.estado = 1       
 and ora.resultado is null            
 and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)            
 --and (omr.idUsuarioValidarMuestra in (111,1299,1300))            
 and oe.estatusE = 7    
 and ora.fechaRegistro = @maxfec        
 */  
End



  
/*******************************************************************************                                
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                        
Creado por: Juan Muga.                      
Fecha Creacion: 28/06/2019                          
select * from examen where descripcion like '%xpert%'      
select * from ordenexamen where idexamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'       
*******************************************************************************/                      
exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamen       '00R16AEGHD','45AAEE5B-6719-402E-8C73-BC4F813A1F7F'          
CREATE Procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamen]                      
@codigoExamen VARCHAR(100),            
@idExamen varchar(100)              
AS                                
BEGIN                        
--                     
select distinct 
oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado               
from ordenexamen (nolock) oe                    
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen                      
inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden         
inner join OrdenExamenOrdenMuestra (nolock) oexom on oe.idOrdenExamen = oexom.idOrdenExamen      
inner join OrdenMuestra (nolock) om on om.idOrdenMuestra = oexom.idOrdenMuestra                
inner join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod        
where (oe.codigoExamen =  '00R16AEGHD'         
   or mc.codificacion =  '00R16AEGHD')          
and oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'             
and ora.estado = 1                 
and ora.resultado is null          
and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)          
--and (omr.idUsuarioValidarMuestra in (111,1299,1300))          
and oe.estatusE in (7,10)  
and ora.fechaRegistro = (select max(ora2.fechaRegistro) from ordenexamen (nolock) oe2                    
      inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen                   
      inner join OrdenExamenOrdenMuestra (nolock) oexom2 on oe2.idOrdenExamen = oexom2.idOrdenExamen                
      inner join OrdenMuestra (nolock) om2 on om2.idOrdenMuestra = oexom2.idOrdenMuestra                
      inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod                 
      where (oe2.codigoExamen =  '00R16AEGHD'        
   or mc2.codificacion = '00R16AEGHD')      
   and oe2.idexamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and oe.estatusE = 7)            
End




  
/*******************************************************************************                          
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                          
Creado por: Juan Muga                          
Fecha Creacion: 02/09/2020            
*******************************************************************************/                          
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazSimed]                          
@IdOrdenResultadoAnalito uniqueidentifier,                          
@Resultado varchar(max),                 
@idExamenMetodo int,                           
@Observacion varchar(1000),                          
@CodigoOpcion varchar(10),                  
@convResultado varchar(max),              
@login varchar(100),    
@RESPUESTA varchar(100) OUTPUT      
AS                          
BEGIN                          
 DECLARE @GETDATE DATETIME          
 SELECT @GETDATE = GETDATE()          
 declare @idOrdenExamen varchar(36)             
 declare @estadoE int                          
 declare @IdUsuario int                  
 --    select nombres +' '+ apellidoPaterno,* from usuario where login = 'plope' nombres +' '+ apellidoPaterno = 'PRISCILA LOPE'        
 select @idOrdenExamen = idOrdenExamen from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                    
 Select @IdUsuario = idUsuario from Usuario with (nolock) where login = @login      
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = (
 select idOrdenExamen from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito 
 )
     
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))     
 --         
 if @valor = 1    
 Begin    
  if @estadoE=7                          
  begin                          
   update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=IsNull(@IdUsuario,1957),idExamenMetodo = @idExamenMetodo             
   where idOrdenExamen=@idOrdenExamen                    
   --                             
   Update OrdenResultadoAnalito                           
   set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = @GETDATE,             
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado                    
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                     
   --     
   set @RESPUESTA = '1'    
   --    
   End            
 End    
 else     
     
    set @RESPUESTA = 'Usuario sin acceso'    
     
END




09180AACXO




select dbo.fn_UsuarioActivo(1126,3)


 sp_helptext fn_UsuarioActivo
 select * from usuario where login = 'yalarconf'
 select * from usuario where login = 'yalarcon'
   
Alter Function [dbo].[fn_UsuarioActivo](@idUsuarioRegistro int,@tipoAcceso int)          
Returns int          
as          
Begin          
Declare @return int = 0;          
--      select * from usuario where login = 'yalarcon'  
If Exists (select '1' from usuario (nolock) where idUsuario =  @idUsuarioRegistro and estatus in (1,2) and estado = 1)          
Begin          
 if @tipoAcceso = 1 --UTM          
 Begin          
  select  @return =           
  (Case idRol   When 12 then  1           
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
  Case idRol   
      When 13 then  1           
      When 17 Then  1         
      When 99 then 1
      When 109 then 1 else 0 end)        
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
  Case idRol   When 13 then  1           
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



SELECT * FROM orden WHERE IDpACIENTE = 'D2CDE672-414C-4284-919E-22B6EA0DBBCC'


select * from establecimiento where codigoUnico = '00005791'

Update establecimiento set nombre = 'INS PATOLOGIA CLINICA' where idEstablecimiento  = 23893
Update establecimientoINFOcACHE set nombre = 'INS PATOLOGIA CLINICA' where idEstablecimiento  = 23893


select *from cargousuarioestablecimiento 1788

select* from paciente where nrodocumento = '001679486'

sp_helptext pNLI_Laboratorio

  
/*******************************************************************************  
Descripcion: Actualiza y cambia el estado de un Establecimiento.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Fecha Modificacion: 2.06/04/2017  
Modificacion: 1. Se agegaron comentarios.  
     2. Se agrego Update a la Tabla EstablecimientoInfoCache - Juan Muga.  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLU_Laboratorio]  
@idLaboratorio int,  
@nombre varchar(500),  
@direccion varchar(500),  
@correoelectronico varchar(500),  
@clasificacion varchar(500),  
@idcategoria int,  
@tipo int ,  
@latitud varchar(500),  
@longitud varchar(500),  
@logoReg varbinary(max),  
@logo varbinary(max),  
@sello varbinary(max),  
@website varchar(200),  
@estado int,  
@idUsuarioEdicion int  
AS  
BEGIN  
  
SET NOCOUNT ON  
Declare @Ubigeo varchar(100),@CodigoUnico varchar(100)  
  
Select @CodigoUnico = CodigoUnico   
from Establecimiento (nolock)  
WHERE idEstablecimiento = @idLaboratorio;  
  
SELECT @Ubigeo =  Ubigeo  FROM vwUsuarioEstablecimiento e (nolock)   
Where e.codigounico = @CodigoUnico  
AND dbo.fn_GetDepartamentoDescripcionByUbigeo(e.ubigeo) != ''  
and dbo.fn_GetProvinciaDescripcionByUbigeo(e.ubigeo) != ''  
and dbo.fn_GetDistritoDescripcionByUbigeo(e.ubigeo) != ''  
--  
UPDATE Establecimiento  
SET   
 nombre = @nombre,  
 direccion = @direccion,  
 clasificacion=@clasificacion,  
 correoelectronico= @correoelectronico,  
 idCategoria=@idcategoria,  
 tipo=@tipo,  
 Latitud=@latitud,  
 Longitud= @longitud,  
 logoReg = @logoReg,  
 logo = @logo,  
 sello = @sello,  
 website = @website,  
 estado = @estado,  
 fechaEdicion = GETDATE(),  
 idUsuarioEdicion = @idUsuarioEdicion  
WHERE  
 idEstablecimiento = @idLaboratorio  
--Actualiza EstablecimientoInfoCache.  
Update EstablecimientoInfoCache set   
nombre =     @CodigoUnico + '-' + @nombre +  
          + '- Departamento:' + dbo.fn_GetDepartamentoDescripcionByUbigeo(@Ubigeo)  
       + '- Provincia:' + dbo.fn_GetProvinciaDescripcionByUbigeo(@Ubigeo)  
       + '- Distrito:' + dbo.fn_GetDistritoDescripcionByUbigeo(@Ubigeo),   
direccion = @direccion,  
NombreEstablecimiento = @nombre,  
clasificacion=@clasificacion,  
estado = @estado  
WHERE idEstablecimiento = @idLaboratorio  
--  


  
/*******************************************************************************    
Descripcion: Registra un establecimiento nuevo.    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Fecha Modificacion: 2. 06/04/2017    
Modificacion: 1. Se agegaron comentarios.    
              2. Se agreo Insert a la Tabla EstablecimientoInfoCache - Juan Muga.    
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLI_Laboratorio]    
@codigoinstitucion int,    
@codigounico varchar(8),    
@nombre varchar(500),    
@clasificacion varchar(600),    
@ubigueo varchar(6),    
@direccion varchar(500),    
@iddisa varchar(6),    
@idred varchar(6),    
@idmicrored varchar(6),    
@idcategoria int,    
@latitud varchar(20),    
@longitud varchar(20),    
@tipo int,    
@correoElectronico varchar(500),    
@website varchar(500),   
@logoRegional varbinary(max),     
@logo varbinary(max),    
@sello varbinary(max),    
@idUsuario int    
AS    
BEGIN    
    
SET NOCOUNT ON    
    
declare @idlab int, @Red char(2),@MicroRed char(2)  
select top 1 @idlab=idEstablecimiento from Establecimiento order by idEstablecimiento desc    
declare @idlabLast int       
    
set @idlabLast=@idlab+1    
if @idred = '00'  
Begin   
 set @Red = '0'  
End  
else  
begin  
  set @Red = (select substring(@idred,1,1))  
end  
if @idmicrored = '00'  
Begin   
 set @MicroRed = '0'  
End  
else  
begin  
  set @MicroRed = (select substring(@idmicrored,1,1))  
end  
Insert Into Establecimiento(idEstablecimiento,codigoInstitucion,codigoUnico,nombre,clasificacion,ubigeo,  
direccion,idDISA,idRed,idMicroRed,idCategoria,Latitud,Longitud,tipo,correoelectronico,website,logoReg,logo,sello,  
estado,fechaRegistro,idUsuarioRegistro)    
values(    
@idlabLast,    
@codigoinstitucion,    
UPPER(@codigounico),    
UPPER(@nombre),    
UPPER(@clasificacion),    
UPPER(@ubigueo),    
UPPER(@direccion),    
UPPER(@iddisa),    
UPPER(@Red),    
UPPER(@MicroRed),    
@idcategoria,    
UPPER(@latitud),    
UPPER(@longitud),    
@tipo,    
UPPER(@correoElectronico),    
UPPER(@website),     
@logoRegional,   
@logo,    
@sello,    
1,    
GETDATE(),    
@idUsuario    
)    
--    
--Se registra en la tabla de Establecimientos en Cache    
Insert into EstablecimientoInfoCache    
SELECT     
 e.idEstablecimiento,    
          e.codigoUnico + '-'     
          + e.nombre     
          + '- Departamento:' + dbo.fn_GetDepartamentoDescripcionByUbigeo(e.ubigeo)    
          + '- Provincia:'    + dbo.fn_GetProvinciaDescripcionByUbigeo(e.ubigeo)    
          + '- Distrito:'     + dbo.fn_GetDistritoDescripcionByUbigeo(e.ubigeo) nombre,    
 e.codigoUnico,    
 e.direccion,  
 e.nombre,  
 (select clasificacion from Establecimiento(nolock) where idestablecimiento = e.idestablecimiento),  
 (select idLaboratorio from Establecimiento(nolock) where idestablecimiento = e.idestablecimiento),  
 (select estado from Establecimiento(nolock) where idestablecimiento = e.idestablecimiento),  
 e.ubigeo  
FROM vwUsuarioEstablecimiento e (nolock)    
Where e.codigounico = @codigounico    
AND dbo.fn_GetDepartamentoDescripcionByUbigeo(e.ubigeo) != ''    
and dbo.fn_GetProvinciaDescripcionByUbigeo(e.ubigeo) != ''    
and dbo.fn_GetDistritoDescripcionByUbigeo(e.ubigeo) != ''    
    
end 
END 

Update Establecimiento set sellofechaVigenciaFin = getdate() where idEstablecimiento = 1788
sp_helptext pNLS_LaboratorioById

/*******************************************************************************      
Descripcion: Obtiene informacion de los laboratorios filtrados por el Codigo de la tabla de Establecimiento      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
Actuallizado por: Marcos Mejia      
Fecha Actualización: 31/01/2018      
Actualización: 1. Se agregó Departamento, Provincia y Distrito      
      2. Se reemplazó el campo 'descripcion' por 'nombreInstitucion' 07/05/2018 Marcos Mejia      
 exec pNLS_LaboratorioById 16939,'CB2062E5-25E2-4F4A-A507-ECAAB7C29706'      
*******************************************************************************/      
CREATE PROCEDURE [dbo].[pNLS_LaboratorioById]      
@idLaboratorio int,      
@idOrdenExamen varchar(50)      
AS      
BEGIN      
SET NOCOUNT ON      
      
SELECT l.idEstablecimiento as idLaboratorio,l.codigoInstitucion,ins.descripcion,l.codigoUnico,dbo.fn_DevuelveNombreEESS(l.idestablecimiento,@idOrdenExamen) nombre,    
  l.clasificacion, l.ubigeo,l.direccion,    
  l.idDISA,dbo.fn_RetornaNombreDisa(l.idEstablecimiento,@idOrdenExamen) NombreDisa,--dis.nombreDISA,    
  l.idRed,dbo.fn_RetornaNombreRed(l.idEstablecimiento,@idOrdenExamen) nombreRed, --red.nombreRed,    
  l.idMicroRed,mr.nombreMicroRed,    
  l.idCategoria,l.Latitud,      
  l.Longitud,l.tipo,l.correoelectronico, 
  dbo.fn_DevuelveLogoRegionalEESS(l.idEstablecimiento,@idOrdenExamen) logoReg ,     
  dbo.fn_DevuelveLogoEESS(l.idEstablecimiento,@idOrdenExamen) logo, 
  dbo.fn_DevuelveSelloEESS(l.idEstablecimiento,@idOrdenExamen) sello,--l.sello,      
  case when dbo.fn_DevuelveNombreEESS(l.idestablecimiento,@idOrdenExamen) not like '%precisa%' then l.estado  else 0 end as estado ,      
  l.website,      
  (SELECT descripcion FROM Ubigeo where idUbigeo = SUBSTRING(l.ubigeo,1,2)+'0000' ) as Departamento,       
  (SELECT descripcion FROM Ubigeo where idUbigeo = SUBSTRING(l.ubigeo,1,4)+'00' ) as Provincia,      
  (SELECT descripcion FROM Ubigeo where idUbigeo = l.ubigeo) as Distrito      
 FROM dbo.Establecimiento l       
 join Institucion as ins on      
 l.codigoInstitucion=ins.codigoInstitucion      
 join DISA as dis on l.idDISA=dis.idDISA       
 join Red as red on l.idRed=red.idRed  and red.idDISA=dis.idDISA      
 join MicroRed as mr on mr.idMicroRed=l.idMicroRed and mr.idRed=RED.idRed and mr.idDISA=dis.idDISA      
 WHERE l.idEstablecimiento = @idLaboratorio      
End


sp_helptext 
select * from [dbo].[fn_DevuelveSelloEESS]
CREATE function [dbo].[fn_DevuelveSelloEESS](  
 @idEstablecimiento int,  
 @idOrdenExamen uniqueidentifier  
)  
Returns varbinary(max)  
as  
Begin  
 Declare @idEESS int, @fechaVigenciaFin Date, @fechaValidado Date, @sello varbinary(max)  
  
 select @idEESS = idEstablecimiento, @fechaVigenciaFin = SellofechaVigenciaFin, @sello = sello   
 from Establecimiento where idEstablecimiento = @idEstablecimiento  
  
 If @fechaVigenciaFin is not null  
 Begin  
  select @fechaValidado = convert(date,fechaValidado) from OrdenExamen where idOrdenExamen = @idOrdenExamen  
    
  If @fechaVigenciaFin >= @fechaValidado  
  Begin  
   set @sello = (select SelloAnterior from Establecimiento where idEstablecimiento = @idEstablecimiento )  
  End  
  
 End   
Return @sello  
End


select * from usuario where login = 'jraymundez'

sp_helptext pNLS_LoginUsuario


sp_helptext pNLS_OrdenesConsultaExterna    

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
 @TipoFecha=1,                        
    @FechaDesde='01/07/2022', @FechaHasta='27/07/2022',                        
    @TipoPaciente=1,                        
    @CodigoOrden='',@CodigoMuestra='00232aaaeh',@NroOficio=' ',@NombreEnfermedad='',              
 @Examen='',              
 @NroDocumento='',@NombrePaciente='',@ApepatPaciente='',                    
    @ApematPaciente='',@TipoUbigeo=2,@Departamento=' ',@Provincia=' ',@Distrito=' ',                    
    @TipoEstablecimiento=1,@Institucion=0,@disa='',@red='',@microred='',@Establecimiento='',                    
    @EESSnombre='',@EstadoResultado=0,@OrdenarPor=1,@TipoOrdenacion=1,@IdUsuario='4246'                  
                   
**************************************************************************************************************************************************************************************/                    
CREATE PROCEDURE [dbo].[pNLS_OrdenesConsultaExterna]                    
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
BEGIN    
 SET NOCOUNT ON                            
 set dateformat dmy                          
 --    
 Declare @fechaActual Datetime    
 Declare @vFechaDesde Datetime    
 Declare @vFechaHasta Datetime    
 --    
 set @fechaActual = getdate()                
    --            
 if @Examen != 'B0CDFEB3-C764-4E2B-ABED-02E103098376'            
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
 Set @vFechaDesde = @FechaDesde    
 Set @vFechaHasta = @FechaHasta    
 --select @vFechaDesde, @vFechaHasta    
 ---------------------------------    
 --declare @pacientes table (idpaciente uniqueidentifier)                   
 DECLARE @LogConsulta VARCHAR(MAX)                    
 SET @LogConsulta = 'TipoFecha=' + convert(varchar(1),@TipoFecha) +',FechaDesde=' + @FechaDesde +',FechaHasta=' + @FechaHasta +',TipoPaciente=' + convert(varchar(1),@TipoPaciente) +                    
     ',CodigoOrden=' + @CodigoOrden + ',CodigoMuestra=' + @CodigoMuestra + ',NroOficio=' + @NroOficio + ',NombreEnfermedad=' + @NombreEnfermedad +                    
     ',Examen=' + @Examen + ',NroDocumento=' + @NroDocumento + ',NombrePaciente=' + @NombrePaciente + ',ApepatPaciente=' + @ApepatPaciente +                     
     ',ApematPaciente=' + @ApematPaciente + ',TipoUbigeo=' + convert(varchar(1),@TipoUbigeo) + ',Departamento=' + @Departamento + ',Provincia=' + @Provincia + ',Distrito=' + @Distrito +                     
     ',TipoEstablecimiento=' + convert(varchar(1),@TipoEstablecimiento) + ',Institucion=' + convert(varchar(1),@Institucion) + ',disa=' + @disa + ',red=' + @red + ',microred=' + @microred +                     
     ',Establecimiento=' + convert(varchar(1),@Establecimiento) + ',EESSnombre=' + @EESSnombre + ',EstadoResultado=' + convert(varchar(1),@EstadoResultado) +                     
     ',OrdenarPor=' + convert(varchar(1),@OrdenarPor) + ',TipoOrdenacion=' + convert(varchar(1),@TipoOrdenacion) + ',IdUsuario=' + convert(varchar(5),@IdUsuario) --+ ', localIP=' + @localIP                    
 --    
 INSERT INTO LogConsultaOnline2(idusuario, fechaRegistro, datosConsulta) VALUES(@IdUsuario,@fechaActual,@LogConsulta)                   
    --    
 create table #ordenestmp (    
  IdOrden uniqueidentifier,     
  idEstablecimiento int,     
  fechaSolicitud date,     
  codigoOrden varchar(20),     
  nroOficio varchar(100),     
  fechaRegistro datetime,     
  fechaRecepcionRomINS datetime,     
  idpaciente uniqueidentifier,     
  idProyecto int,     
  estado int)    
    --    
 create table #ordencodificaciontmp (    
  IdOrden uniqueidentifier,     
  idEstablecimiento int,     
  fechaSolicitud date,     
  codigoOrden varchar(20),     
  nroOficio varchar(100),     
  fechaRegistro datetime,     
  fechaRecepcionRomINS datetime,     
  idpaciente uniqueidentifier,     
  idProyecto int,     
  estado int ,    
  idOrdenMuestra uniqueidentifier,     
  fechaColeccion date,     
  horaColeccion time,     
  idTipoMuestra int,     
  codificacion varchar(15))    
    --    
 create table #pacientestmp (idpaciente uniqueidentifier)                    
                 
 declare @cadenasqlpaciente varchar(max)                    
 --    
 declare @paciente int = 0                    
 --    
 Set @NroDocumento   = LTRIM(RTRIM(@NroDocumento))    
 Set @ApepatPaciente = LTRIM(RTRIM(@ApepatPaciente))    
 Set @ApematPaciente = LTRIM(RTRIM(@ApematPaciente))    
 Set @NombrePaciente = LTRIM(RTRIM(@NombrePaciente))    
    
 --    
 if(len(@NroDocumento) > 0 or len(@ApepatPaciente) > 0 or len(@ApematPaciente) > 0 or len(@NombrePaciente) > 0)       
 begin                    
  set @paciente = 1          
  --    
  set @cadenasqlpaciente = 'select idpaciente from Paciente(nolock) where '             
  --    
  if len(@NroDocumento) > 0                     
  begin                    
   set @cadenasqlpaciente = @cadenasqlpaciente + ' nroDocumento = ''' + @NroDocumento + ''''                    
  end                    
  --    
  if len(@ApepatPaciente)> 0                     
  begin                    
   --set @cadenasqlpaciente = @cadenasqlpaciente + ' and apellidoPaterno like ''' + @ApepatPaciente + '%'''    
   set @cadenasqlpaciente = @cadenasqlpaciente + ' and apellidoPaterno = '''+ @ApepatPaciente+''''    
  end                    
  --    
  if len(@ApematPaciente) > 0    
  begin                    
   --set @cadenasqlpaciente = @cadenasqlpaciente + ' and apellidoMaterno like ''' + @ApematPaciente + '%'''    
   set @cadenasqlpaciente = @cadenasqlpaciente + ' and apellidoMaterno = ''' + @ApematPaciente + ''''    
  end                    
  --    
  if len(@NombrePaciente) > 0    
  begin                    
   --set @cadenasqlpaciente = @cadenasqlpaciente + ' and nombres like ''%' + @NombrePaciente+'%'''                    
   set @cadenasqlpaciente = @cadenasqlpaciente + ' and nombres like ''%' + @NombrePaciente+'%'''                    
  end                    
  --    
  set @cadenasqlpaciente = (select REPLACE(@cadenasqlpaciente, 'where  and', 'where'))                    
  --select @cadenasqlpaciente -- prueba     
  PRINT(@cadenasqlpaciente)                   
 end                    
                    
 IF  (select len(LTRIM(RTRIM(@cadenasqlpaciente)))) > 0    
 begin    
  insert into #pacientestmp     
  exec (@cadenasqlpaciente)    
 end    
                    
 declare @tipoaccesousuario int,    
   @existeUsuarioMulticentrico int           
   --    
 set @tipoaccesousuario = (select idTipoAcceso from Usuario where idUsuario = @IdUsuario)                    
 set @existeUsuarioMulticentrico = (select count(1) from usuarioProyecto where idUsuario = @IdUsuario)    
    --                
 create table [dbo].#usuarioestablecimientotmp (idEstablecimiento int)    
 --    
 insert into #usuarioestablecimientotmp exec [dbo].ObtenerEstablecimientosPorUsuario @IdUsuario                    
 create index ix_usuarioestablecimientotmp_001 on #usuarioestablecimientotmp(idEstablecimiento)    
    --                
 create table #ordenordenexamentmp (                    
         IdOrden uniqueidentifier, idEstablecimiento int, fechaSolicitud date, codigoOrden varchar(20), nroOficio varchar(100), fechaRegistro datetime, fechaRecepcionRomINS datetime, idpaciente uniqueidentifier, idProyecto int, --orden                    
         idOrdenExamen uniqueidentifier, idExamen uniqueidentifier, estatusSol int, idEnfermedad int, idExamenMetodo int, EstatusE int, fechaValidado datetime, ingresado int, validado int,           --ordenExamen                    
         fechaColeccion date, horaColeccion time, idTipoMuestra int,                                         --ordenMuestra                    
         codificacion varchar(15),                                                 --muestraCodificacion                    
         idOrdenMuestraRecepcion uniqueidentifier, fechaRecepcion date, horaRecepcion time, fechaRecepcionP date, horaRecepcionP time, conformeP int, idLaboratorioDestino int              --ordenMuestraRecepcion                    
         )                    
--                    
 declare @usuarioenfermedadexamen table(idexamen uniqueidentifier)                    
 insert into @usuarioenfermedadexamen     
 select idExamen    from UsuarioEnfermedadExamen(nolock)     
 where estado = 1 and idUsuario = @idUsuario               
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
     where o.codigoOrden = LTRIM(RTRIM(@CodigoOrden))  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
     where mc.codificacion  = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      --o.nroOficio LIKE '%'+ LTRIM(RTRIM(@NroOficio)) + '%'                    
   o.nroOficio = LTRIM(RTRIM(@NroOficio))  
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
--     where o.codigoOrden LIKE '%'+ LTRIM(RTRIM(@CodigoOrden)) + '%' and codigoOrden not in (select codigoOrden from OrdenesExcluidas)          
where o.codigoOrden = LTRIM(RTRIM(@CodigoOrden))  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)          
                    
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
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      LTRIM(RTRIM(o.nroOficio)) =  LTRIM(RTRIM(@NroOficio))  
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
    where o.codigoOrden  = LTRIM(RTRIM(@CodigoOrden))  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
    where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
     LTRIM(RTRIM(o.nroOficio))= LTRIM(RTRIM(@NroOficio))  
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
   and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                      where                    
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
     where o.codigoOrden = LTRIM(RTRIM(@CodigoOrden))  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      LTRIM(RTRIM(o.nroOficio)) = LTRIM(RTRIM(@NroOficio))   and                     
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
     where o.codigoOrden = LTRIM(RTRIM(@CodigoOrden))   and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra)) and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      LTRIM(RTRIM(o.nroOficio)) = LTRIM(RTRIM(@NroOficio))  and                     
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
  print 'no nacional'                    
   if @paciente = 1 or (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0 or (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0 or (select len(LTRIM(RTRIM(@NroOficio)))) > 0                     
   begin                    
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                    
    begin   
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)                    
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                    
     from Orden o(nolock)                    
     where o.codigoOrden = LTRIM(RTRIM(@CodigoOrden))  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
 print '#ordencodificaciontmp'                  
     insert into #ordencodificaciontmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado                    
              ,idOrdenMuestra, fechaColeccion, horaColeccion, idTipoMuestra,                              --ordenMuestra     
              mc.codificacion              
             )                    
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                    
         , om.idOrdenMuestra, om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,                   
         mc.codificacion                    
     from Orden o(nolock)                    
     inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                    
     inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1                    
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
       
  print '##ordenordenexamentmp'               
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
      LTRIM(RTRIM(o.nroOficio)) = LTRIM(RTRIM(@NroOficio))  and                     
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
   end    
   else    
 begin    
  --    
  Select distinct     
    o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto    
  Into #Tmp_001    
  From Orden o With (nolock)    
  inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                    
  where o.estado = 1    
   and o.estatus = o.estatus    
   and o.fechaSolicitud >= @vFechaDesde     
   and o.fechaSolicitud <= @vFechaHasta --convert(varchar(10),convert(datetime,@FechaHasta),103)            
   --and o.idEstablecimiento In (Select idEstablecimiento From #usuarioestablecimientotmp)    
  --    
  Create Index ix_Tmp_001_001 On #Tmp_001(IdOrden)    
  Create Index ix_Tmp_001_002 On #Tmp_001(codigoOrden)    
  --    
  Delete #Tmp_001 Where codigoOrden In (select codigoOrden from OrdenesExcluidas)    
  --    
  insert into #ordenordenexamentmp (    
   IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,    
   idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,    
   fechaColeccion, horaColeccion, idTipoMuestra, codificacion, idOrdenMuestraRecepcion,     
   fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                    
  select distinct     
    o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,    
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,    
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,    
    mc.codificacion,     
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino    
  --from Orden o With (nolock)    
  from #Tmp_001 o With (nolock)    
  inner join OrdenExamen  oe With (nolock) on oe.idOrden = o.idOrden                      
  inner join OrdenMuestra om With (nolock) on om.idOrden = o.idOrden                             
  inner join MuestraCodificacion mc With (nolock) on mc.idMuestraCod = om.idMuestraCod                            
  inner join OrdenMaterial oma With  (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra     
             and oma.idOrden = om.idOrden     
            --and oma.idOrden = o.idOrden                             
            --and oma.idOrden = o.idOrden     
            and oma.idOrdenExamen = oe.idOrdenExamen                      
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
              and omr.idOrden = oma.idOrden    
              --and omr.idOrden = o.idOrden     
              --and omr.idOrden = om.idOrden     
              --and omr.idOrden = o.idOrden    
  --inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                    
  where /*o.fechaSolicitud >= @vFechaDesde     
   and o.fechaSolicitud <= @vFechaHasta --convert(varchar(10),convert(datetime,@FechaHasta),103)            
   and o.estado = 1*/    
   --and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)    
    oe.estatusSol in (0,2)     
   and oe.estado = 1    
   and oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)    
   and mc.estado = 1     
   and omr.estado = 1     
   and omr.estatus != 5    
         
    --print 'hizo esto'    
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
     where o.codigoOrden = LTRIM(RTRIM(@CodigoOrden))  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      LTRIM(RTRIM(o.nroOficio)) = LTRIM(RTRIM(@NroOficio))  and                     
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
     where o.codigoOrden  = LTRIM(RTRIM(@CodigoOrden)) and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      LTRIM(RTRIM(o.nroOficio)) = LTRIM(RTRIM(@NroOficio))  and                     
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
     where o.codigoOrden= LTRIM(RTRIM(@CodigoOrden))  and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))   and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      o.nroOficio = LTRIM(RTRIM(@NroOficio))   and                     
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
   print '1'        
    if((select len(LTRIM(RTRIM(@CodigoOrden)))) > 0)                    
    begin                    
     insert into #ordenestmp(IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto, estado)       
     select distinct o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto, o.estado                    
     from Orden o(nolock)                    
     where o.codigoOrden = LTRIM(RTRIM(@CodigoOrden)) and codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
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
     where mc.codificacion = LTRIM(RTRIM(@CodigoMuestra))  and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)                    
                    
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
      o.nroOficio = LTRIM(RTRIM(@NroOficio))  and                     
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
--convert(varchar(10),isnull(ooe.fechaRecepcionRomINS,ooe.fechaRecepcion),103) as FechaRecepcionROM,                    
convert(varchar(10),ooe.fechaRecepcion,103) as FechaRecepcionROM,                    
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
p.celular2,
ora.observacion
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
 set @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(ooe.nroOficio)) = '+ LTRIM(RTRIM(@NroOficio)) + ')'                          
End                
                       
--If (select len(LTRIM(RTRIM(@NroDocumento)))) > 0                        
--Begin                        
-- set @TipoFecha = 0;                        
-- set @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(p.nroDocumento)) LIKE ''%'+ LTRIM(RTRIM(@NroDocumento)) + '%'')'                          
--End                       
                       
--If (select len(LTRIM(RTRIM(@CodigoMuestra)))) > 0                  
--Begin    
--print '2'                   
-- set @TipoFecha = 0;                        
-- --set @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(mc.codificacion)) LIKE ''%'+ LTRIM(RTRIM(@CodigoMuestra)) + '%'')'                          
-- set @cadenaSQL = @cadenaSQL + 'and ooe.codificacion =  '+ LTRIM(RTRIM(@CodigoMuestra)) + ''                      
--End                      
                      
--IF (select len(LTRIM(RTRIM(@CodigoOrden)))) > 0                        
--Begin                        
-- set @TipoFecha = 0;                        
-- SET @cadenaSQL = @cadenaSQL + 'and (LTRIM(RTRIM(ooe.codigoOrden)) LIKE ''%'+ LTRIM(RTRIM(@CodigoOrden)) + '%'')'                          
--End                        
                      
--if @paciente = 1--exists (select idpaciente from #pacientestmp) --@pacientes) --#pacientestmp)                    
--if @paciente = 1 and ((select len(LTRIM(RTRIM(@CodigoOrden)))) = 0 and (select len(LTRIM(RTRIM(@CodigoMuestra)))) = 0 and (select len(LTRIM(RTRIM(@NroOficio)))) = 0   
--and (select len(LTRIM(RTRIM(@NombreEnfermedad)))) = 0 and (select len(LTRIM(RTRIM(@Examen)))) = 0 )                    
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
 SET @cadenaSQL = @cadenaSQL + ' and enf.IdEnfermedad = ' + @NombreEnfermedad                         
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
  set @cadenaSQL = @cadenaSQL + ' AND SUBSTRING(p.idUbigeoActual,1,2) = ''' + @Departamento + ''' '                            
                            
 IF @Departamento!='' AND @Provincia!='' --AND @Distrito=''                           
        set @cadenaSQL = @cadenaSQL + ' AND SUBSTRING(p.idUbigeoActual,1,2) = ''' + @Departamento + ''' AND SUBSTRING(p.idUbigeoActual,3,2) = ''' + @Provincia + ''' '                            
                             
 IF @Departamento!='' AND @Provincia!='' AND @Distrito!=''                            
        set @cadenaSQL = @cadenaSQL + ' AND SUBSTRING(p.idUbigeoActual,1,2) = ''' + @Departamento + ''' AND SUBSTRING(p.idUbigeoActual,3,2) = ''' + @Provincia + ''' AND SUBSTRING(p.idUbigeoActual,5,2) = ''' + @Distrito + ''' '                            
END                        
                          
IF @TipoUbigeo=2----********UBIGEO EESS ORIGEN                        
BEGIN                            
 IF @Departamento!='' --AND @Provincia='' AND @Distrito=''     
  set @cadenaSQL = @cadenaSQL + ' AND SUBSTRING(e.ubigeo,1,2) = ''' + @Departamento + ''' '                          
                            
 IF @Departamento!='' AND @Provincia!='' --AND @Distrito=''                            
        set @cadenaSQL = @cadenaSQL + ' AND SUBSTRING(e.ubigeo,1,2) = ''' + @Departamento + ''' AND SUBSTRING(e.ubigeo,3,2) = ''' + @Provincia + ''' '                            
     
 IF @Departamento!='' AND @Provincia!='' AND @Distrito!=''                            
        set @cadenaSQL = @cadenaSQL + ' AND SUBSTRING(e.ubigeo,1,2) = ''' + @Departamento + ''' AND SUBSTRING(e.ubigeo,3,2) = ''' + @Provincia + ''' AND SUBSTRING(e.ubigeo,5,2) = ''' + @Distrito + ''' '                            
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
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' +    
  @disa + ''' AND UbigeoEstablecimientoDestino.IdRed = ''' + @red + ''' AND UbigeoEstablecimientoDestino.IdmicroRed = ''' + @microred + ''' '                            
                            
 IF @Institucion!=0 AND @disa!='' AND @red!='' AND @microred!='' AND @Establecimiento!=''                            
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.IdEstablecimiento = ' + cast(@Establecimiento as varchar(10))    + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' +                     
  cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' + @disa + '''                       
            AND UbigeoEstablecimientoDestino.IdRed = ''' + @red + ''' AND UbigeoEstablecimientoDestino.IdmicroRed = ''' + @microred + ''' '                            
END                            
                      
IF @TipoEstablecimiento=2---EESS ORIGEN-NOMBRE                            
BEGIN                            
 set @cadenaSQL = @cadenaSQL + ' AND (LTRIM(RTRIM(e.codigounico)) = '+LTRIM(RTRIM(@EESSnombre))+' OR LTRIM(RTRIM(e.nombre)) = '+LTRIM(RTRIM(@EESSnombre))+')'                            
END                       
                         
IF @TipoEstablecimiento=4---EESS DESTINO-NOMBRE                            
BEGIN                            
 set @cadenaSQL = @cadenaSQL + ' AND (LTRIM(RTRIM(UbigeoEstablecimientoDestino.codigounico)) LIKE ''%'+LTRIM(RTRIM(@EESSnombre))+'%'' OR LTRIM(RTRIM(UbigeoEstablecimientoDestino.nombre)) like ''%'+                    
 LTRIM(RTRIM(@EESSnombre))+'%'')'                            
END                            
                         
IF @EstadoResultado!=0                            
BEGIN                            
 set @cadenaSQL = @cadenaSQL + ' AND ooe.EstatusE = ' + cast(@EstadoResultado as varchar(5))                            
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
    
/*******************************************************************************        
Descripcion: Devuelve informacion del estado actual del login del sistema.        
* CONTRASEÑA ERRADA.        
* CLAVE CADUCADA.        
* USUARIO NUEVO        
* CONTRASEÑA CADUCADA        
* USUARIO DESACTIVADO        
Creado por: Terceros        
Fecha Creacion: 01/01/2017        
Modificacion: Se agegaron comentarios        
              1.- Se agrego signo menor(<) convert(varchar(10),fechaCaducidad,103)<=convert(varchar(10),GETDATE(),103)) - YRCA 11/02/2019        
     2.- Se quita IF del print 4, este proceso se realiza en el servicio windows.      
    
update usuario set contrasenia = PWDENCRYPT('123'), estatus = 1, estado = 1 where idusuario = 2    
    
update usuario set fechacaducidad = '2018-08-08', estatus = 1 where idusuario = 2    
select * from usuario where idusuario = 2    
    
pNLS_LoginUsuario_Backup    
exec pNLS_LoginUsuario2 'test','12345' --incorrecto    
select * from usuario where idusuario = 2    
exec pNLS_LoginUsuario2 'test','123' --correcto y caducado, se desactiva    
select * from usuario where idusuario = 2    
exec pNLS_LoginUsuario2 'test','123'    
exec pNLS_LoginUsuario2 'admin','123' --caducado    
exec pNLS_LoginUsuario 'jchavez',''    
exec pNLS_LoginUsuario 'gcordova','123'    
    
exec pNLS_LoginUsuario_222 'jchavez',''    
exec pNLS_LoginUsuario_222 'jchavez',' '    
exec pNLS_LoginUsuario_222 'jchavez',NULL    
*******************************************************************************/       
CREATE PROCEDURE [dbo].[pNLS_LoginUsuario]        
 @login varchar(50),        
 @pass varchar(50),      
 @ipaddress varchar(50) = ''      
AS        
BEGIN        
 SET NOCOUNT ON            
 Declare @fechaActual datetime    
 select @fechaActual = getdate()    
 --  
 if @pass is null    
  set @pass = ''    
    
 DECLARE @IdUsuario int,    
   @idTipoUsuario int,    
   @NombreUsuario varchar(300),    
   @Estatus int,    
   @documentoIdentidad varchar(9),    
   @iniciales varchar(100),    
   @codigoColegio varchar(15),    
   @RNE varchar(10),    
   @correo varchar(300),    
   @estado int,    
   @fechaIngreso datetime,    
   @tiempoCaducidad int,    
   @cargo varchar(200),    
   @telefonoContacto varchar(20),    
   @idProfesion int,    
   --@firmadigital varbinary(500),    
   @nombres varchar(100),    
   @apellidoPaterno varchar(100),    
   @apellidoMaterno varchar(100),    
   --    
   @contrasenia varbinary(256),    
   @fechaCaducidad datetime    
    
   ,@CategoriasUsuario int -- Randy Gordon    
   ,@UsuarioCategoriaSeleccionado int    
 --  
 select @IdUsuario = idUsuario,   
   @login = [Login],   
   @idTipoUsuario = idTipoUsuario,    
   @NombreUsuario = apellidoPaterno +' ' + apellidoMaterno + ' ' + nombres ,    
   @Estatus = Estatus,   
   @documentoIdentidad = documentoIdentidad,   
   @iniciales = iniciales,    
   @codigoColegio = codigoColegio,   
   @RNE = RNE,   
   @correo = correo,    
   @estado = estado,   
   @fechaIngreso = fechaIngreso,   
   @tiempoCaducidad = tiempoCaducidad,    
   @cargo = cargo,   
   @telefonoContacto = telefonoContacto,   
   @idProfesion = idProfesion,        
   --@firmadigital = firmadigital,     
   @nombres = nombres,   
   @apellidoPaterno =  apellidoPaterno,   
   @apellidoMaterno = apellidoMaterno,    
   -- para validaciones    
   @contrasenia = contrasenia,    
   @fechaCaducidad = fechaCaducidad,    
   @CategoriasUsuario = 0,--Randy Gordon    
   @UsuarioCategoriaSeleccionado = 1    
 FROM dbo.Usuario with (nolock)   
 WHERE [Login] = @login    
 --    
 declare @Respuesta int    
 set @Respuesta = 5 --contraseña incorrecta    
     
 IF @IdUsuario IS NOT NULL --usuario existe    
 BEGIN    
  if pwdcompare(@pass, @contrasenia,0) = 0 --contraseña incorrecta    
  begin    
   set @Respuesta = 5    
  end    
  else --contraseña correcta    
  begin    
   if @estado = 1 and @fechaCaducidad < @fechaActual --clave caducada    
   begin    
    print '3'    
    set @Respuesta = 3    
   end    
   else   
    if @estado = 1 and @Estatus = 0 and @fechaCaducidad is null --usuario nuevo    
    begin    
     set @Respuesta = 2    
    end    
    else   
     if @estado = 0 and @Estatus = 0 --usuario desactivado    
     begin    
      set @Respuesta = 4    
     end    
     else    
     begin    
      set @Respuesta = 6 --todo ok    
     end    
  end    
 END    
 ELSE --usuario no existe    
 BEGIN    
  Select 1 as Respuesta,    
    0 idUsuario,    
    '' [Login],    
    ''  NombreUsuario,   
    0 Estatus,     
    '' documentoIdentidad,    
    '' nombres,     
    '' iniciales,    
    '' codigoColegio,    
    '' RNE,      
    '' correo,     
    0 estado,    
    '' fechaIngreso,   
    0 tiempoCaducidad,   
    '' cargo,    
    '' telefonoContacto,  
    0 idProfesion,    
    '' nombres,    
    '' apellidoPaterno,   
    '' apellidoMaterno    
    --, CONVERT(VARBINARY(500), 'xxxxxxxxxx') firmadigital         
  RETURN    
 END  
 --  
 PRINT @Respuesta    
 PRINT @Estatus    
 --@Estatus 1: Activo    
 --     2: Acceso temporal mientras renueva    
 if @Respuesta = 3 and @Estatus IN (1,2) --actualizar usuario caducado    
 begin    
  UPDATE Usuario SET estatus=0 where [Login] = @login    
 end    
 --else    
 --begin    
 --print '4'    
 -- --SELECT @IdUsuario = idUsuario FROM USUARIO (nolock) WHERE estado=1 and estatus in (1,2) and  [Login] = @login and pwdcompare(@pass, contrasenia,0)=1        
 -- UPDATE Usuario SET fechaUltimoAcceso=@fechaActual where idUsuario =  @IdUsuario       
 --end    
    
 if @Respuesta = 6    
 begin    
  select @CategoriasUsuario = count(distinct r.idCategoriaUsuario)     
  from UsuarioRol ur    
  inner join rol r on ur.idRol = r.idRol    
  where idUsuario = @IdUsuario    
    
  if @CategoriasUsuario = 1    
  begin    
   select top 1 @UsuarioCategoriaSeleccionado = r.idCategoriaUsuario    
   from UsuarioRol ur    
   inner join rol r on ur.idRol = r.idRol    
   where idUsuario = @IdUsuario    
  end    
    
  insert into LoginIpLog(idUsuario, ipAddress, fechaLogin, fechaLoginVarchar)      
  select @IdUsuario, @ipaddress, @fechaActual, convert(varchar, @fechaActual, 112)    
    
  update Usuario set fechaUltimoAcceso = @fechaActual where idUsuario = @IdUsuario    
 end    
 --  
 select @Respuesta respuesta,   
   @IdUsuario IdUsuario,   
   @login AS 'login',   
   @idTipoUsuario idTipoUsuario,   
   @NombreUsuario NombreUsuario,   
   @Estatus Estatus,     
   @documentoIdentidad documentoIdentidad,   
   @iniciales iniciales,  
   @codigoColegio codigoColegio,  
   @RNE RNE,  
   @correo correo,  
   @estado estado,  
   @fechaIngreso fechaIngreso,  
   @tiempoCaducidad tiempoCaducidad,  
   @cargo cargo,  
   @telefonoContacto telefonoContacto,  
   @idProfesion idProfesion,  
   --@firmadigital firmadigital,  
   @nombres nombres,  
   @apellidoPaterno apellidoPaterno,  
   @apellidoMaterno apellidoMaterno,  
   @fechaCaducidad fechaCaducidad,  
   @CategoriasUsuario categoriasUsuario, -- Randy Gordon  
   @UsuarioCategoriaSeleccionado UsuarioCategoriaSeleccionado  
END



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
    @FechaDesde='21/01/2022', @FechaHasta='25/01/2022',                      
    @TipoPaciente=1,                      
    @CodigoOrden='',@CodigoMuestra='',@NroOficio=' ',@NombreEnfermedad='',            
 @Examen='',            
 @NroDocumento='',@NombrePaciente='',@ApepatPaciente='',                  
    @ApematPaciente='',@TipoUbigeo=2,@Departamento=' ',@Provincia=' ',@Distrito=' ',                  
    @TipoEstablecimiento=1,@Institucion=0,@disa='',@red='',@microred='',@Establecimiento='',                  
    @EESSnombre='',@EstadoResultado=0,@OrdenarPor=1,@TipoOrdenacion=1,@IdUsuario='2266'                
                 
**************************************************************************************************************************************************************************************/                  
ALTER PROCEDURE [dbo].[pNLS_OrdenesConsultaExterna]                  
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
BEGIN  
 SET NOCOUNT ON                          
 set dateformat dmy                        
 --  
 Declare @fechaActual Datetime  
 Declare @vFechaDesde Datetime  
 Declare @vFechaHasta Datetime  
 --  
 set @fechaActual = getdate()              
    --          
 if @Examen != 'B0CDFEB3-C764-4E2B-ABED-02E103098376'          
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
 Set @vFechaDesde = @FechaDesde  
 Set @vFechaHasta = @FechaHasta  
 --select @vFechaDesde, @vFechaHasta  
 ---------------------------------  
 --declare @pacientes table (idpaciente uniqueidentifier)                 
 DECLARE @LogConsulta VARCHAR(MAX)                  
 SET @LogConsulta = 'TipoFecha=' + convert(varchar(1),@TipoFecha) +',FechaDesde=' + @FechaDesde +',FechaHasta=' + @FechaHasta +',TipoPaciente=' + convert(varchar(1),@TipoPaciente) +                  
     ',CodigoOrden=' + @CodigoOrden + ',CodigoMuestra=' + @CodigoMuestra + ',NroOficio=' + @NroOficio + ',NombreEnfermedad=' + @NombreEnfermedad +                  
     ',Examen=' + @Examen + ',NroDocumento=' + @NroDocumento + ',NombrePaciente=' + @NombrePaciente + ',ApepatPaciente=' + @ApepatPaciente +                   
     ',ApematPaciente=' + @ApematPaciente + ',TipoUbigeo=' + convert(varchar(1),@TipoUbigeo) + ',Departamento=' + @Departamento + ',Provincia=' + @Provincia + ',Distrito=' + @Distrito +                   
     ',TipoEstablecimiento=' + convert(varchar(1),@TipoEstablecimiento) + ',Institucion=' + convert(varchar(1),@Institucion) + ',disa=' + @disa + ',red=' + @red + ',microred=' + @microred +                   
     ',Establecimiento=' + convert(varchar(1),@Establecimiento) + ',EESSnombre=' + @EESSnombre + ',EstadoResultado=' + convert(varchar(1),@EstadoResultado) +                   
     ',OrdenarPor=' + convert(varchar(1),@OrdenarPor) + ',TipoOrdenacion=' + convert(varchar(1),@TipoOrdenacion) + ',IdUsuario=' + convert(varchar(5),@IdUsuario) --+ ', localIP=' + @localIP                  
 --  
 INSERT INTO LogConsultaOnline2(idusuario, fechaRegistro, datosConsulta) VALUES(@IdUsuario,@fechaActual,@LogConsulta)                 
    --  
 create table #ordenestmp (  
  IdOrden uniqueidentifier,   
  idEstablecimiento int,   
  fechaSolicitud date,   
  codigoOrden varchar(20),   
  nroOficio varchar(100),   
  fechaRegistro datetime,   
  fechaRecepcionRomINS datetime,   
  idpaciente uniqueidentifier,   
  idProyecto int,   
  estado int)  
    --  
 create table #ordencodificaciontmp (  
  IdOrden uniqueidentifier,   
  idEstablecimiento int,   
  fechaSolicitud date,   
  codigoOrden varchar(20),   
  nroOficio varchar(100),   
  fechaRegistro datetime,   
  fechaRecepcionRomINS datetime,   
  idpaciente uniqueidentifier,   
  idProyecto int,   
  estado int ,  
  idOrdenMuestra uniqueidentifier,   
  fechaColeccion date,   
  horaColeccion time,   
  idTipoMuestra int,   
  codificacion varchar(15))  
    --  
 create table #pacientestmp (idpaciente uniqueidentifier)                  
               
 declare @cadenasqlpaciente varchar(max)                  
 --  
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
  insert into #pacientestmp   
  exec (@cadenasqlpaciente)  
 end  
                  
 declare @tipoaccesousuario int,  
   @existeUsuarioMulticentrico int         
   --  
 set @tipoaccesousuario = (select idTipoAcceso from Usuario where idUsuario = @IdUsuario)                  
 set @existeUsuarioMulticentrico = (select count(1) from usuarioProyecto where idUsuario = @IdUsuario)  
    --              
 create table [dbo].#usuarioestablecimientotmp (idEstablecimiento int)  
 --  
 insert into #usuarioestablecimientotmp exec [dbo].ObtenerEstablecimientosPorUsuario @IdUsuario                  
 create index ix_usuarioestablecimientotmp_001 on #usuarioestablecimientotmp(idEstablecimiento)  
    --              
 create table #ordenordenexamentmp (                  
         IdOrden uniqueidentifier, idEstablecimiento int, fechaSolicitud date, codigoOrden varchar(20), nroOficio varchar(100), fechaRegistro datetime, fechaRecepcionRomINS datetime, idpaciente uniqueidentifier, idProyecto int, --orden                  
         idOrdenExamen uniqueidentifier, idExamen uniqueidentifier, estatusSol int, idEnfermedad int, idExamenMetodo int, EstatusE int, fechaValidado datetime, ingresado int, validado int,           --ordenExamen                  
         fechaColeccion date, horaColeccion time, idTipoMuestra int,                                         --ordenMuestra                  
         codificacion varchar(15),                                                 --muestraCodificacion                  
         idOrdenMuestraRecepcion uniqueidentifier, fechaRecepcion date, horaRecepcion time, fechaRecepcionP date, horaRecepcionP time, conformeP int, idLaboratorioDestino int              --ordenMuestraRecepcion                  
         )                  
--                  
 declare @usuarioenfermedadexamen table(idexamen uniqueidentifier)                  
 insert into @usuarioenfermedadexamen   
 select idExamen   
 from UsuarioEnfermedadExamen(nolock)   
 where estado = 1 and idUsuario = @idUsuario             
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
   and omr.idOrden=o.idOrden and omr.estado = 1 and omr.estatus != 5                       where                  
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
   end  
   else  
 begin  
  --  
  Select distinct   
    o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto  
  Into #Tmp_001  
  From Orden o With (nolock)  
  inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                  
  where o.estado = 1  
   and o.estatus = o.estatus  
   and o.fechaSolicitud >= @vFechaDesde   
   and o.fechaSolicitud <= @vFechaHasta --convert(varchar(10),convert(datetime,@FechaHasta),103)          
   --and o.idEstablecimiento In (Select idEstablecimiento From #usuarioestablecimientotmp)  
  --  
  Create Index ix_Tmp_001_001 On #Tmp_001(IdOrden)  
  Create Index ix_Tmp_001_002 On #Tmp_001(codigoOrden)  
  --  
  Delete #Tmp_001 Where codigoOrden In (select codigoOrden from OrdenesExcluidas)  
  --  
  insert into #ordenordenexamentmp (  
   IdOrden, idEstablecimiento, fechaSolicitud, codigoOrden, nroOficio, fechaRegistro, fechaRecepcionRomINS, idpaciente, idProyecto,  
   idOrdenExamen, idExamen, estatusSol, idEnfermedad, idExamenMetodo, EstatusE, fechaValidado, ingresado, validado,  
   fechaColeccion, horaColeccion, idTipoMuestra, codificacion, idOrdenMuestraRecepcion,   
   fechaRecepcion, horaRecepcion, fechaRecepcionP, horaRecepcionP, conformeP, idLaboratorioDestino)                  
  select distinct   
    o.IdOrden, o.idEstablecimiento, o.fechaSolicitud, o.codigoOrden, o.nroOficio, o.fechaRegistro, o.fechaRecepcionRomINS, o.idpaciente, o.idProyecto,  
    oe.idOrdenExamen, oe.idExamen, oe.estatusSol, oe.idEnfermedad, oe.idExamenMetodo, oe.EstatusE, oe.fechaValidado, oe.ingresado, oe.validado,  
    om.fechaColeccion, om.horaColeccion, om.idTipoMuestra,  
    mc.codificacion,   
    omr.idOrdenMuestraRecepcion, omr.fechaRecepcion, omr.horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP, omr.conformeP, omr.idLaboratorioDestino  
  --from Orden o With (nolock)  
  from #Tmp_001 o With (nolock)  
  inner join OrdenExamen  oe With (nolock) on oe.idOrden = o.idOrden                    
  inner join OrdenMuestra om With (nolock) on om.idOrden = o.idOrden                           
  inner join MuestraCodificacion mc With (nolock) on mc.idMuestraCod = om.idMuestraCod                          
  inner join OrdenMaterial oma With  (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra   
             and oma.idOrden = om.idOrden   
            --and oma.idOrden = o.idOrden                           
            --and oma.idOrden = o.idOrden   
            and oma.idOrdenExamen = oe.idOrdenExamen                    
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial  
              and omr.idOrden = oma.idOrden  
              --and omr.idOrden = o.idOrden   
              --and omr.idOrden = om.idOrden   
              --and omr.idOrden = o.idOrden  
  --inner join #usuarioestablecimientotmp etemp on o.idEstablecimiento = etemp.idEstablecimiento                  
  where /*o.fechaSolicitud >= @vFechaDesde   
   and o.fechaSolicitud <= @vFechaHasta --convert(varchar(10),convert(datetime,@FechaHasta),103)          
   and o.estado = 1*/  
   --and o.codigoOrden not in (select codigoOrden from OrdenesExcluidas)  
    oe.estatusSol in (0,2)   
   and oe.estado = 1  
   and oe.idExamen IN (select idexamen from @usuarioenfermedadexamen)  
   and mc.estado = 1   
   and omr.estado = 1   
   and omr.estatus != 5  
       
    --print 'hizo esto'  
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
--convert(varchar(10),isnull(ooe.fechaRecepcionRomINS,ooe.fechaRecepcion),103) as FechaRecepcionROM,                  
convert(varchar(10),ooe.fechaRecepcion,103) as FechaRecepcionROM,                  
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
p.celular2 , 
ora.observacion   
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
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' +    
  @disa + ''' AND UbigeoEstablecimientoDestino.IdRed = ''' + @red + ''' '  
                      
 IF @Institucion!=0 AND @disa!='' AND @red!='' AND @microred!=''                       
  set @cadenaSQL = @cadenaSQL + 'AND UbigeoEstablecimientoDestino.codigoinstitucion = ' + cast(@Institucion as varchar(5)) + ' AND UbigeoEstablecimientoDestino.IdDisa = ''' +  
  @disa + ''' AND UbigeoEstablecimientoDestino.IdRed = ''' + @red + ''' AND UbigeoEstablecimientoDestino.IdmicroRed = ''' + @microred + ''' '                          
                          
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



select * from enfermedad 
Update usuario set contrasenia= pwdencrypt('123') where login = 'jraymundez'



select * from ordenexamen where idEnfermedad = 1005686 order by FechaValidado asc


  -   : DENGUE -  Negativo -   : CHIKUNGUNYA -  Negativo -   : ZIKA -  Negativo - 


sp_helptext fNLS_ConvertJsonToTablePivotArbovirus



Select 
Count(codigoOrden),
nombreExamen,
Institucion,
Departamento,
Provincia,
Distrito, Disa,Red,MicroRed,Establecimiento
from(
select o.codigoOrden,
ed.Institucion Institucion,              
ed.Departamento Departamento,              
ed.Provincia Provincia,              
ed.Distrito Distrito,              
ed.nombreDISA Disa,                                                                    
ed.nombreRed Red,              
ed.nombreMicroRed MicroRed,               
ed.codigoUnico+' - '+ Replace(RTrim(LTrim(ed.Establecimiento)),char(9),' ') as Establecimiento,      
ex.nombre nombreExamen
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino        
where 
oe.idEnfermedad = 1005683
and oe.estatusE = 11
and year(oe.fechaValidado) = 2022)
o
group by nombreExamen,
Institucion,
Departamento,
Provincia,
Distrito, Disa,Red,MicroRed,Establecimiento


112
select * from usuario where login = 'yaguirre'
select * from paciente where nrodocumento = '46356653'
select * from orden where idPaciente = '3716990F-F58D-4D18-A373-BA478914911D'


Select 
Count(codigoOrden),
nombreExamen,
Institucion,
Departamento,
Provincia,
Distrito, Disa,Red,MicroRed,Establecimiento,
dengue,zika,chikungunya
from(select o.codigoOrden,
        ed.Institucion Institucion,              
        ed.Departamento Departamento,              
        ed.Provincia Provincia,              
        ed.Distrito Distrito,              
        ed.nombreDISA Disa,                                                                    
        ed.nombreRed Red,              
        ed.nombreMicroRed MicroRed,               
        ed.codigoUnico+' - '+ Replace(RTrim(LTrim(ed.Establecimiento)),char(9),' ') as Establecimiento,      
        ex.nombre nombreExamen,
        ora2.Dengue,ora2.Chikungunya,ora2.Zika, ora2.Serotipo, ora2.ElisaNS1, ora2.ElisaIgG, ora2.ElisaIgM   
        from Orden o (nolock)          
        inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
        inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
        inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
        inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
        inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
        and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
        inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
        and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
        inner join EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino  
        inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
        and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito) 
        outer APPLY dbo.fNLS_ConvertJsonToTablePivotArbovirus(ora.resultado,11) ora2 
    where 
    oe.idEnfermedad = 1005683
    and oe.estatusE = 11
    and year(oe.fechaValidado) = 2022)
o
group by nombreExamen,
Institucion,
Departamento,
Provincia,
Distrito, Disa,Red,MicroRed,Establecimiento,dengue,zika,chikungunya


select * from AnalitoOpcionResultado where idAnalito = '6cdfc111-0882-46e2-85e3-16f9a167688d'

Update AnalitoOpcionResultado set visible = 1 where idAnalitoOpcionResultado = '2690'


select * from Examen where nombre = 'Deteccion de Anticuerpos VIH-1, VIH-2 y Ag p24 [Presencia] en suero o plasma por inmunoensayo'
Select * from examen where nombre like  '%cd4%'
Select * from ordenExamen where idExamen = 'D7CE6B34-5861-48F7-8F9C-99A262FDC7D5'
Select * from ordenExamen where idExamen = '2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1'
952FAB63-2A4D-4561-AE80-0A9491E8C4C2
F64F0E4F-AE9A-4450-A756-9894D45A9AE1
and fecha
/*Ocultar datos de examen VIH segun correo de solicitud CORREO Nº026-2023-VTS-DEET/CNSP-INS - Solicito modificaciones en el netlab2*/ 
Update OrdenExamen set estatusE = -200, estado = -200 where idOrdenExamen in (
select Distinct oe.idOrdenExamen--, o.fecharegistro, omr.idlaboratorioOrigen,ora.convresultado, oe.estatusE
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino      
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
        and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)   
where oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
and omr.idLaboratorioDestino in(24021,996)
and oe.estatusE = 7
and Convert(date,O.FechaRegistro) >= '25/01/2023'
and Convert(date,O.FechaRegistro) <= '26/01/2023'
)
order by O.FechaRegistro asc
--

select Distinct mc.codificacion,o.codigoOrden, oe.idOrdenExamen, o.fecharegistro,  omr.idlaboratorioOrigen, omr.idlaboratorioDestino,ora.convresultado, oe.estatusE
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden     
inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino      
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
        and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)   
where oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
and omr.idLaboratorioDestino in(24021,996)
and oe.estatusE in(7,10)
and (omr.conformeR = 1 or  omr.conformeR is null)
and (omr.conformeP = 1 or  omr.conformeP is null)
order by o.fecharegistro


--
Update Orden set estatus = 2 where codigoOrden = '02091AAC236' 
Update OrdenExamen set estado = -200 where idOrdenExamen = 'AA6F82A3-D950-49BF-BC17-FA9B8772C892' and idExamen = 'D7CE6B34-5861-48F7-8F9C-99A262FDC7D5'
select * from establecimiento where idEstablecimiento = 24021
/*Pendientes de VIH*/
------------
revisar opciones de columnas para la descarga - opciones : semafro datos nominales.
Solo para el registro en el rom INS obligatorio el cmapo GESTANTE para todos los examenes de VIH -- por revisar con maribel
Ocultar Datos de daniel 20/01/2023   ok
Agregar campo para el registro a mano de la fecha y hora de la toma de muestra para la solicitud de Geno 24/02/2023  ok
---
select * from usuarioEstablecimiento where idEstablecimiento =  1788
select * from usuario where idUsuario in (
select idUsuario from usuarioEstablecimiento where idEstablecimiento =  1788

 --
Select 
Institucion,
EESSDepOrigen,
EESSProvOrigen,
EESSDistOrigen,
EESSDisaOrigen,
EESSRedOrigen,
EESSMicroRedOrigen,
Establecimiento,
Sum([Dengue - Positivo]) Total_Dengue_Positivo,
Sum([Dengue - Negativo]) Total_Dengue_Negativo,
Sum([Zika - Positivo]) Total_Zika_Positivo,
Sum([Zika - Negativo]) Total_Zika_Positivo, 
Sum([Chikungunya - Positivo]) Total_Chikungunya_Positivo,
Sum([Chikungunya - Negativo]) Total_Chikungunya_Negativo,
Sum([ElisaNS1 - Positivo]) Total_ElisaNS1_Positivo,
Sum([ElisaNS1 - Negativo]) Total_ElisaNS1_Negativo,
Sum([ElisaIgG - Positivo]) Total_ElisaIgG_Positivo,
Sum([ElisaIgG - Negativo]) Total_ElisaIgG_Negativo,
Sum([ElisaIgM - Positivo]) Total_ElisaIgM_Positivo,
Sum([ElisaIgM - Negativo]) Total_ElisaIgM_Negativo
from (
select distinct
Institucion,EESSDepOrigen,EESSProvOrigen,EESSDistOrigen,EESSDisaOrigen,EESSRedOrigen,EESSMicroRedOrigen,
CASe when nombreExamen in ('Panel de virus Dengue + Chikungunya + Zika en suero humano por RT - PCR en tiempo real.','Virus Dengue 1,2,3,4 [Presencia] en suero por RT-PCR en tiempo real')and
          Dengue = 'Positivo' then count(Dengue) else 0 end 'Dengue - Positivo',
CASe when nombreExamen in ('Panel de virus Dengue + Chikungunya + Zika en suero humano por RT - PCR en tiempo real.',
'Virus Dengue 1,2,3,4 [Presencia] en suero por RT-PCR en tiempo real') and
          Dengue = 'Negativo' then count(Dengue) else 0 end 'Dengue - Negativo',
CASe when nombreExamen in ('Panel de virus Dengue + Chikungunya + Zika en suero humano por RT - PCR en tiempo real.',
'Virus Zika ARN [Presencia] en orina por RT-PCR en tiempo Real',
'Virus Zika ARN [Presencia] en suero o plasma por RT-PCR en tiempo Real') and
          Zika = 'Positivo' then count(zika) else 0 end 'Zika - Positivo',
CASe when nombreExamen in ('Panel de virus Dengue + Chikungunya + Zika en suero humano por RT - PCR en tiempo real.','Virus Zika ARN [Presencia] en orina por RT-PCR en tiempo Real','Virus Zika ARN [Presencia] en suero o plasma por RT-PCR en tiempo Real') and
          Zika = 'Negativo' then count(zika)  else 0 end 'Zika - Negativo',
CASe when nombreExamen in ('Panel de virus Dengue + Chikungunya + Zika en suero humano por RT - PCR en tiempo real.','Virus Chikungunya ARN [Presencia] en suero o plasma por RT-PCR en tiempo Real') and
          chikungunya = 'Positivo' then count(chikungunya)  else 0 end 'chikungunya - Positivo',
CASe when nombreExamen in ('Panel de virus Dengue + Chikungunya + Zika en suero humano por RT - PCR en tiempo real.','Virus Chikungunya ARN [Presencia] en suero o plasma por RT-PCR en tiempo Real') and
          chikungunya = 'Negativo' then count(chikungunya)  else 0 end 'chikungunya - Negativo',
CASe when nombreExamen = 'Virus Dengue Ag NS1 [Presencia] en Suero o Plasma por Inmunoensayo' and
          ElisaNS1 = 'Positivo' then count(ElisaNS1) else 0 end 'ElisaNS1 - Positivo',
CASe when nombreExamen = 'Virus Dengue Ag NS1 [Presencia] en Suero o Plasma por Inmunoensayo' and
          ElisaNS1 = 'Negativo' then count(ElisaNS1) else 0 end 'ElisaNS1 - Negativo',
CASe when nombreExamen = 'Virus Dengue Ac. IgG [Presencia] en Suero o Plasma por Inmunoensayo' and
          ElisaIgG = 'Positivo' then count(ElisaIgG) else 0 end 'ElisaIgG - Positivo',
CASe when nombreExamen = 'Virus Dengue Ac. IgG [Presencia] en Suero o Plasma por Inmunoensayo' and
          ElisaIgG = 'Negativo' then count(ElisaIgG) else 0 end 'ElisaIgG - Negativo',
CASe when nombreExamen = 'Virus Dengue Ac. IgM [Presencia] en Suero o Plasma por Inmunoensayo' and
          ElisaIgM = 'Positivo' then count(ElisaIgG) else 0 end 'ElisaIgM - Positivo',
CASe when nombreExamen = 'Virus Dengue Ac. IgM [Presencia] en Suero o Plasma por Inmunoensayo' and
          ElisaIgM = 'Negativo' then count(ElisaIgG) else 0 end 'ElisaIgM - Negativo',
Establecimiento
from #ArbovirosisINS
group by Establecimiento,Dengue,zika,nombreExamen,chikungunya,ElisaIgM,ElisaIgG,ElisaNS1,
Institucion,EESSDepOrigen,EESSProvOrigen,EESSDistOrigen,EESSDisaOrigen,EESSRedOrigen,EESSMicroRedOrigen
) o
group by Establecimiento,Institucion,EESSDepOrigen,EESSProvOrigen,EESSDistOrigen,EESSDisaOrigen,EESSRedOrigen,EESSMicroRedOrigen
order by Establecimiento

select distinct nombreExamen from #ArbovirosisINS
select * from #ArbovirosisINS where nombreExamen = 'Virus Dengue 1,2,3,4 [Presencia] en suero por RT-PCR en tiempo real'
select * from #ArbovirosisINS where nombreExamen = 'Virus Dengue Ac. IgG [Presencia] en Suero o Plasma por Inmunoensayo'
select * from #ArbovirosisINS where nombreExamen = 'Virus Zika ARN [Presencia] en orina por RT-PCR en tiempo Real'
select * from #ArbovirosisINS where nombreExamen = 'Virus Zika ARN [Presencia] en suero o plasma por RT-PCR en tiempo Real'


select * from paciente where nrodocumento = '23485776'
select * from usuario where idUsuario = 2461

select * from orden where idPaciente = '7EE5CA03-7474-432D-B4D7-67A849B78A9F'


sp_helptext pNLS_MuestrasPendientesCOBAS_VIH


/*******************************************************************************                              
Descripcion: Obtener informacion de las muestras pendientes de ejecución.                              
Creado por: Sotero                              
Fecha Creacion: 26/08/2019                              
 Modificacion: Se agegaron comentarios      e   
select * from ordenexamen where codigoExamen in ('000001782381')  
select * from orden where idOrden = 'DEC5EEB3-6F81-4A3D-BD58-817D7A56E8AA'  
select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS in ('000001782381')  
select count(1) from OrdenExamenCOBAS   
select * from OrdenExamenCOBAS where estado = 1 order by fechacreacion  
Update OrdenExamenCOBAS set estado = 1 where estado = 0  
Exec pNLS_MuestrasPendientesCOBAS_VIH 1  
*******************************************************************************/                              
CREATE PROCEDURE [dbo].[pNLS_MuestrasPendientesCOBAS_VIH]                             
@Estado int                              
AS                              
BEGIN                              
SET NOCOUNT ON                              
                
Declare @dt_fecha Datetime,                
     @bContinuar Bit                
--                
Declare @sp_dt_init datetime,                
        @sp_dt_end datetime,                
        @sp_delay_ss int,                
        @sp_delay_mm int,                
  @delay_ctl int                
--                
If @Estado = 1                
Begin                
    Select @sp_delay_mm = sp_delay_mm , @sp_dt_end = sp_dt_end                
    From dbo.tbl_spcontrol With (Nolock)                
    Where sp_name =  'pNLS_MuestrasPendientesCOBAS_VIH_estado1'                
End                
Else                
Begin                
    Select @sp_delay_mm = sp_delay_mm , @sp_dt_end = sp_dt_end                
    From dbo.tbl_spcontrol With (Nolock)                
    Where sp_name =  'pNLS_MuestrasPendientesCOBAS_VIH_estado0'                
End                
-- SELECT * from tbl_spcontrol        
Set @bContinuar = 0                
Set @dt_fecha = Getdate()                
Set @delay_ctl = datepart(mi,@dt_fecha - @sp_dt_end)                
--                
if @delay_ctl >= @sp_delay_mm                
Begin                
 Set @bContinuar = 1                
End                
--------------------------                
Set @bContinuar = 1                
If @bcontinuar = 1                
Begin                
    If @Estado = 1                 
 Begin                
     If @delay_ctl > @sp_delay_mm + 1                
  Begin                
         Update dbo.tbl_spcontrol                
          Set sp_dt_end = @dt_fecha                
            Where sp_name =  'pNLS_MuestrasPendientesCOBAS_estado1'                
  End                
 End                
 Else                
 Begin                
     If @delay_ctl >= @sp_delay_mm + 1                
  Begin                
         Update dbo.tbl_spcontrol                
         Set sp_dt_end = @dt_fecha                
            Where sp_name =  'pNLS_MuestrasPendientesCOBAS_estado0'                
  End                
 End                
 --------------------------------------------                
 Declare @Fecha Datetime                
 Set @Fecha = Getdate() - 20                
 --                
 ---------------------------------------               
 Create Table #Tmp_Examen (                
  idExamen UniqueIdentifier                
 )                
 ----                
 Set NoCount On                
 --   sp_help OrdenExamenCOBAS       
 IF EXISTS(select '1' from OrdenExamenCOBAS with (nolock) where estado = 0)  
 BEGIN  
   Update OrdenExamenCOBAS set estado = 1 where estado = 0  
 END  
 --  
 Insert Into #Tmp_Examen (idExamen)                
 Values  ('5A4A5684-6FF5-48BC-AD05-79C12B66490D') --SELECT * FROM EXAMEN WHERE nombre like '%carga%'        
                 
 --                
 Create Index ix_tmp_001 On #Tmp_Examen (idExamen)               
 ---                
 SELECT Apellidos = p.apellidoMaterno + ' ' + p.apellidoPaterno,                 
     o.idorden,                             
     sNombres = p.nombres,                               
     cCodMuestr = IdOrdenExamenCOBAS  ,                      
     iCodEnferm = 1005635   ,                         
     cCodPrueba = oe.idExamen ,                          
     cCodpacien = p.idPaciente   ,cobas.fechaCreacion  ,oe.estatusE                 
 FROM OrdenExamen            oe    (nolock)                   
 Inner Join #Tmp_Examen      TT    (nolock) On oe.idExamen = TT.idExamen                 
 inner join OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS                 
 inner join orden            o     (nolock) on o.idOrden = oe.idOrden                            
 inner join Paciente         p     (nolock) on o.idPaciente = p.idPaciente           
 WHERE --oe.codigoExamen in ('000001782523')AND        
 --cobas.IdOrdenExamenCOBAS =  '000001767331' and      
  cobas.Estado = @Estado              
 --select * from OrdenExamenCOBAS where IdOrdenExamenCOBAS = 'ISLCEABUZW'     Select *  from Enfermedad        
--'000001052388','000001052235','000001052236','000001052237','000001052238','000001052243','000001052244','000001052245','000001052246','000001052251','000001052252','000001052253','000001052254',            
--'000001052255','000001052256','000001052257','000001052258','000001052259','000001052260','000001052261','000001052262','000001052263','000001052264','000001052265','000001052233','000001052234',            
--'000001052222','000001052223','000001052224','000001052229','000001052230','000001052231','000001052232','000001052646','000001052647','000001052648','000001052649','000001052650','000001052651',            
--'000001052652','000001052653','000001052654','000001052655','000001052656','000001052657','000001052658','000001052659','000001052660','000001052661','000001052662','000001052663','000001052664',            
--'000001052645','000001052794','000001052795','000001052796','000001052797','000001052798','000001052801','000001052803','000001052807','000001052808','000001052809','000001052810','000001052811',            
--'000001052812','000001052813','000001052333','000001052334','000001052335','000001052336','000001052337','000001052338','000001052339','000001052340','000001052341','000001052342','000001052343',            
--'000001052344','000001052345','000001052346','000001052347','000001052348','000001052379','000001052380','000001052381','000001052382','000001052383','000001052384','000001052385','000001052622',            
--'000001052623','000001052624')            
   and oe.estatusE = 7                
   --and Convert(date,cobas.fechaCreacion) >= '2022-05-01'                  
 --and Exists ()     SELECT * FROM ORDENEXAMEN WHERE codigoExamen = '00001052221'            
 --order by cobas.IdOrdenExamenCOBAS DESC  
 and not Exists(Select 1 from OrdenMuestraRecepcion omr where idOrden = o.idOrden and (omr.conformeP = 0 or omr.conformeR = 0 ))  
   
 --o.idOrden and omr.conformeP = 0 and omr.conformeR = 0)  
 order by cobas.fechaCreacion desc    
End                
Else                
Begin                
    Select '1'   as Apellidos,                
     null as idorden,                             
     ''   as sNombres,                
     null as cCodMuestr,                
     null asiCodEnferm,                
     null as cCodPrueba,                
     null as cCodpacien                
End                
END 

select * from paciente where nrodocumento = '46356653'
Update paciente set apellidoMaterno = '_' where nrodocumento = '000271074'

sp_helptext pNLS_DatoByCategoria


/*******************************************************************************          
Descripcion: Obtiene informacion de los datos clinicos por categoria          
Creado por: Terceros          
Fecha Creacion: 01/01/2017          
Modificacion: Se agegaron comentarios    
exec pNLS_DatoByCategoria 79, '59323416-4a8a-4e14-81cf-4bab4ef9bd41'    
exec pNLS_DatoByCategoria 79, 'ca69c03d-f878-480d-b50f-0e26d018fa06'    
exec pNLS_DatoByCategoria 79, 'mostrartodos'    
exec pNLS_DatoByCategoria 79, ''    
exec pNLS_DatoByCategoria 79, null    
exec pNLS_DatoByCategoria 157, ''    
  
exec pNLS_DatoByCategoria 165, 'ac902142-398f-4ff3-8d29-b353329f73f4'  
*******************************************************************************/          
CREATE PROCEDURE [dbo].[pNLS_DatoByCategoria]          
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
  @idExamen = ''    
  or    
  @idExamen is null    
  or    
  @idExamen = 'mostrartodos'    
  or    
  d.idsExamen like '%'+ @idExamen+'%'   
  or  
  d.IdsExamen = 'mostrartodos'  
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
  ORDER BY dcd.orden     
 end    
 else    
 begin    
  select * from @tbl    
 end    



END 



select top 10 * from orden where idUsuarioREgistro = 2738 order by fechaRegistro desc
SELECT * FROM uSUARIO WHERE login = 'rgutierrezd'

select * from paciente where idUsuarioREgistro = 2738 order by fechaRegistro desc

'7F02BD82-C1F2-4994-BE27-6A60CA3B82E0',
'ADB81576-4379-49BF-9422-09F800F425E7',
'597724E9-69AC-4F3D-9602-90D91326CBC1',
'4F09ABAD-FB57-45DD-BFB6-45FCF9B7767F',
'C7B2E3BA-BF4B-49E2-B293-734228E897A9',
'047F4371-56C2-489A-BED6-810432163AD2',
'525EE9F9-8BCA-49E4-8FA7-D0A341BDF05E',
'56A4B76B-634A-420C-839C-C347852A99E3',
'1019D427-78C5-4808-AD69-4AB75086E4E8',
'58BAEB33-4BF1-43A8-9F11-26DA0315BBA9'




sp_helptext pNLS_ConsultaSemaforoResultados
select * from enfermedad
/*************************************************************************************************      
 Descripción: Procedimiento almacenado que reporta los resultados según su Semáforo por Examen.      
 Autor: Marcos Mejia      
 Fecha: 10-06-2019      
 EXEC pNLS_ConsultaSemaforoResultados  @tipoConsulta=1,@idEstablecimiento=0,@fechaDesde='27/07/2022',      
                                       @fechaHasta='29/07/2022',@codigoOrden='',@codigoMuestra='',      
                                       @nroOficio='',@idEnfermedad=1005635,@idExamen='0',@nroDni='',@apellidoPaterno='',      
                                       @apellidoMaterno='',@nombre='',@tipoOrden=1,@Semaforo=1,@idUsuario=72     
**************************************************************************************************/      
ALTER PROCEDURE pNLS_ConsultaSemaforoResultados      
@tipoConsulta int,      
@idEstablecimiento int,      
@fechaDesde varchar(10),      
@fechaHasta varchar(10),      
@codigoOrden varchar(15),      
@codigoMuestra varchar(12),      
@nroOficio varchar(100),      
@idEnfermedad int,      
@idExamen varchar(100),      
@nroDni varchar(15),      
@apellidoPaterno varchar(50),      
@apellidoMaterno varchar(50),      
@nombre varchar(50),      
@tipoOrden int,      
@Semaforo int,  
@idUsuario int     
As      
------------------------------------Agrupacion de laboratorios destino---------------------------------------   
 select idEstablecimiento into #AgrupacionLaboratorio from [dbo].[fNLS_RetornaLaboratoriosAgrupados](@idEstablecimiento)  
-------------------------------------------------------------------------------------------------------------   
Declare @sql varchar(max)      
Set @sql = 'select distinct omr.idOrdenMuestraRecepcion, o.codigoOrden CodigoOrden, o.nroOficio as DocumentoReferencia, e.nombre as EstablecimientoOrigen, ldtd.glosa +'' - ''+p.nroDocumento as DocumentoIdentidad,      
   convert(varchar(10),p.fechaNacimiento,103) as FechaNacimiento, (p.apellidoPaterno + '' '' + p.apellidoMaterno + '' '' + p.nombres) as Paciente, mc.codificacion CodigoMuestra,      
   odc.valor as CodigoCultivo, enf.nombre as Enfermedad, ex.nombre as Examen,       
   convert(varchar(10),om.fechaColeccion,103) as FechaHoraColeccion,          
   convert(varchar(10),omr.fechaRecepcion,103) as FechaHoraRecepcionROM,          
   convert(varchar(10),omr.fechaRecepcionP,103) as FechaHoraRecepcionLAB,       
   convert(varchar(10),oe.fechaIngreso,103) as FechaIngresoResultado,          
   convert(varchar(10),oe.fechavalidado,103) as FechaHoraVerificacion,       
   DATEDIFF(day,omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) as Dias,      
   dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) as Catalogo, '      
      
If @Semaforo = 0      
Begin      
 Set @sql = @sql + '(CASE WHEN dbo.DiasLaborales(omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) > dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) THEN 1      
 ELSE CASE WHEN dbo.DiasLaborales(omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) = dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) 
  
 THEN 2      
 ELSE CASE WHEN dbo.DiasLaborales(omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) < dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) 
  
 THEN 3 END END END) AS Color '      
End      
Else      
Begin      
 Set @sql = @sql + convert(varchar(1),@Semaforo) + ' AS Color '      
End      
      
 Set @sql = @sql + 'from Orden o (nolock)      
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden and oe.estatus > 0
 inner join OrdenMuestra om (nolock) on oe.idOrden = om.idOrden      
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod        
 inner join OrdenMaterial omt (nolock) on o.idOrden = omt.idOrden and om.idOrdenMuestra = omt.idOrdenMuestra and oe.idOrdenExamen = omt.idOrdenExamen      
 inner join OrdenMuestraRecepcion omr (nolock) on o.idOrden = omr.idOrden and omt.idOrdenMaterial = omr.idOrdenMaterial 
 and omr.conformeR = 1 and omr.conformeP > 0 
 and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)      
 left join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden and idDato = 496 and odc.estado = 1      
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen and ex.estado in (1,2)         
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad      
 inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento and e.tipo = 1       
 inner join Paciente p (nolock) on o.idPaciente = p.idPaciente      
 inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7         
 where '      
      
If @tipoConsulta = 0      
Begin      
Set @sql = @sql + 'omr.fechaRecepcionP between ''' + @fechaDesde + ''' and ''' + @fechaHasta + ''''      
End      
Else      
Begin      
Set @sql = @sql + 'oe.fechavalidado is null and fechaRecepcionP is not null '      
End      
      
If @codigoOrden != ''      
Begin      
Set @sql = @sql + ' and o.codigoOrden = ''' + LTRIM(RTRIM(@codigoOrden)) + ''''    
End      
      
If @codigoMuestra != ''      
Begin      
Set @sql = @sql + ' and mc.codificacion = ''' + LTRIM(RTRIM(@codigoMuestra)) + ''''    
End      
      
If @nroOficio != ''      
Begin      
Set @sql = @sql + ' and o.nroOficio = ''' + LTRIM(RTRIM(@nroOficio)) + ''''    
End      
      
If @idEnfermedad != 0      
Begin      
Set @sql = @sql + ' and enf.IdEnfermedad = ' + convert(varchar(10),@idEnfermedad)      
End      
      
If (@idExamen != '0')      
Begin      
Set @sql = @sql + ' and ex.idExamen = ''' + @idExamen + ''''    
End      
      
If @nroDni != ''      
Begin      
Set @sql = @sql + ' and p.nroDocumento = ''' + LTRIM(RTRIM(@nroDni)) + ''''     
End      
      
If @nombre != ''      
Begin      
Set @sql = @sql + ' and p.nombres = ''' + LTRIM(RTRIM(@nombre)) + ''''    
End      
      
If @apellidoPaterno != ''      
Begin      
Set @sql = @sql + ' and p.apellidoPaterno = ''' + LTRIM(RTRIM(@apellidoPaterno)) + ''''      
End      
      
If @apellidoMaterno != ''      
Begin      
Set @sql = @sql + ' and p.apellidoMaterno = ''' + LTRIM(RTRIM(@apellidoMaterno)) + ''''    
End      
      
If @Semaforo != 0      
Begin      
 IF @Semaforo ='1'      
 BEGIN      
  SET @sql = @sql + ' and dbo.DiasLaborales(omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) > dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) '      
  --SET @sql = @sql + ' and DATEDIFF(day,omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) > ee.diasEntregaResultado '      
 END      
 ELSE IF @Semaforo ='2'      
 BEGIN      
  SET @sql = @sql + ' and dbo.DiasLaborales(omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) = dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) '      
  --SET @sql = @sql + ' and DATEDIFF(day,omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) = ee.diasEntregaResultado '      
 END      
 ELSE      
 BEGIN      
  SET @sql = @sql + 'and dbo.DiasLaborales(omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) < dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) '      
  --SET @sql = @sql + 'and DATEDIFF(day,omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) < ee.diasEntregaResultado '      
 END      
End      
      
If @tipoOrden = 1      
Begin       
SET @sql = @sql + ' order by 11 asc'      
End      
Else      
Begin      
SET @sql = @sql + ' order by 11 desc'      
End      
      
print(@sql)         
exec(@sql) 


sp_helptext pNLS_OportunidadResultadoCovid19
select  * from establecimiento where nombre like '%virus respir%'
(24023,995)

--exec pNLS_OportunidadResultadoCovid19 '01/01/2019','31/12/2019',19,24023
Alter Procedure pNLS_OportunidadResultadoCovid19                            
@fechaini datetime,                            
@fechafin datetime,                            
@idExamenAgrupado int,        
@idLaboratorio int        
As                            
Begin                            
--                            
Declare @nroDiasEntrega int               
--                    
Declare @Indicador      Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                 
--                
Declare @IndicadorFinal Table (idIndicador int,Total int,  Anio int, Mes varchar(100), NroOportuno int, porcOportunidad varchar(18),tiempoCatalogo varchar(20),nroMes int)                 
--          
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10),
FechaVerificacion varchar(10))    
--  
if convert(varchar, @fechaini, 112) <= '20210531'          
Begin          
print 1          
set @nroDiasEntrega = 5     
--  
Insert into @tbl_001  
select distinct   
   o.codigoOrden,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                       
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
   from Orden o (nolock)                
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                   
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                 
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden         
   inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                                
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
   inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
   left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
   where oe.estatusE = 11                 
   and oe.fechavalidado  between @fechaini AND dateadd(dd,1,'31/05/2021')                
   and ex.idExamenAgrupado = 19                            
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (24023,995))                  
--  
Insert into @Indicador                            
 select           
 (select Count(1)                      
 from OrdenExamen oe (nolock)                 
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 where                             
   o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))  and                          
   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103)) and                        
   oe.estatusE = 11                            
  and oe.fechavalidado between @fechaini AND dateadd(dd,1,'31/05/2021')                         
  and ex.idExamenAgrupado = 19                        
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (24023,995))                
 ),                            
 o.Mes2,                            
 o.Anio,                            
 o.Mes,                            
 sum(o.Oportuno)                            
 from (                            
   select o.codigoOrden,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                       
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                
   from Orden o (nolock)                
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                   
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                 
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
   where oe.estatusE = 11                 
   and oe.fechavalidado  between @fechaini AND dateadd(dd,1,'31/05/2021')                
   and ex.idExamenAgrupado = 19                            
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (995,24023))                  
   Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))                 
    --              
 ) o                            
 where Oportuno is not null and Oportuno > 0                            
 Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes          
--        
Insert into @IndicadorFinal          
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,'5' tiempoCatalogo,NroMes  
from @Indicador    
--  
End          
--        
if convert(varchar, @fechafin, 112) >= '20210601'          
Begin          
print 2      
Declare @Anio int =  Year(@fechafin)         
Declare @Mes  int =  Month(@fechaini)      
 Delete from @Indicador          
 set @nroDiasEntrega = 2    
 --  
insert into @tbl_001  
select distinct   
   o.codigoOrden,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                       
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
   from Orden o (nolock)                
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                   
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                 
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden         
   inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                                
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
   inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
   left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
   where oe.estatusE = 11                 
   and oe.fechavalidado  between convert(date,@fechaini) AND dateadd(dd,1,@fechafin)                  
   and ex.idExamenAgrupado = 19                            
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (995,24023))                  
--  
Insert into @Indicador                            
select                             
(select Count(1)                      
from OrdenExamen oe (nolock)                 
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
    o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                            
and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))            
and oe.estatusE = 11                            
--and oe.fechavalidado between '20210601'   AND dateadd(dd,1,@fechafin)                         
and oe.fechavalidado between convert(date,@fechaini)   AND dateadd(dd,1,@fechafin)                         
and ex.idExamenAgrupado = 19                        
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                
),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            
sum(o.Oportuno)                            
from (                            
select o.codigoOrden,                           
Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                       
CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                
from Orden o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                   
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                 
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
where oe.estatusE = 11                 
and oe.fechavalidado  between convert(date,@fechaini)   AND dateadd(dd,1,@fechafin)                  
and ex.idExamenAgrupado = 19                            
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (995,24023))                  
Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))            
-- select * from establecimiento where nombre like '%virus respiratorio%'  union all                            
-- select  o.codigoOrden,                           
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
-- from Orden o (nolock)                
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                                             
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
-- where oe.estatusE = 11         
-- and oe.fechavalidado  between '01/06/2021'   AND dateadd(dd,1,@fechafin)                  
-- and ex.idExamenAgrupado =  19                     
-- and oe.estado > 0                
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                        
-- and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idEstablecimiento))                            
-- Group by o.codigoOrden,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)         
--union all                            
-- select  o.codigoOrden,                           
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                  
-- from Orden o (nolock)                
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                                            
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
-- where oe.estatusE = 11         
-- and oe.fechavalidado  between '01/06/2021'   AND dateadd(dd,1,@fechafin)                  
-- and ex.idExamenAgrupado = @idExamenAgrupado                            
-- and oe.estado > 0                
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                        
-- and oe.idusuarioAgregaExamen is null                            
-- and oe.fechaAgregaExamen is null                            
-- Group by o.codigoOrden,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)             
) o                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes          
--          
Insert into @IndicadorFinal          
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,'48 hrs' tiempoCatalogo  ,NroMes                          
from @Indicador where Convert(varchar,Anio)+Convert(varchar,nroMes)+'01' >= '20210601'  
--  
End            
--   
--Select * from @Indicador where anio >= 2021 and nroMes >= 6   
--          
select * from @IndicadorFinal-- where Anio <= @Anio order by anio, nroMes        
--                      
select * from @tbl_001 order by anio, iMes desc  
--  
End

declare
@fechaini datetime,                            
@fechafin datetime,  
@idExamenAgrupado int,
@nroDiasEntrega int
--         
set @fechaini = '01/01/2020'
set @fechafin = '31/12/2020'
set @nroDiasEntrega   = 5      
set @idExamenAgrupado = 19
--
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                 
--
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10),
 FechaVerificacion varchar(10))  
--
Insert into @Indicador                        
select                         
(select Count(1)                  
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
where                         
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                        
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and                    
  oe.estatusE = 11                        
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                     
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))            
),                        
o.Mes2,                        
o.Anio,                        
o.Mes,                        
sum(o.Oportuno)                        
from (                        
     select o.codigoOrden,                       
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                        
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                        
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                   
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno            
  from Orden o (nolock)            
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen             
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                        
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                        
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                            
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                            
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                            
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                              
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                            
  where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 19                        
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995,24023))              
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))             
) o                        
where Oportuno is not null and Oportuno > 0                        
Group by o.Mes2,o.Anio, o.Mes                    
order by o.Mes  


Select distinct 
        idIndicador,
        Total,Anio,Mes,NroOportuno,
        Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total)))porcOportunidad,
        @nroDiasEntrega tiempoCatalogo                   
from @Indicador  
--
--  
select * from @tbl_001 order by Anio,iMes  


select* from proyecto

insert into proyecto
select 8,'Vigilancia Centinela del Sindrome Febril Agudo - Maynas Loreto',
'Vigilancia Centinela del Sindrome Febril Agudo - Maynas Loreto',1, getdate(),72, null,null,8




select distinct omr.conformeP,omr.idOrdenMuestraRecepcion, o.codigoOrden CodigoOrden, o.nroOficio as DocumentoReferencia, 
   e.nombre as EstablecimientoOrigen, ldtd.glosa +' - '+p.nroDocumento as DocumentoIdentidad,      
   convert(varchar(10),p.fechaNacimiento,103) as FechaNacimiento, (p.apellidoPaterno + ' ' + p.apellidoMaterno + ' ' + p.nombres) as Paciente, 
   mc.codificacion CodigoMuestra,      
   odc.valor as CodigoCultivo, enf.nombre as Enfermedad, ex.nombre as Examen,       
   convert(varchar(10),om.fechaColeccion,103) as FechaHoraColeccion,          
   convert(varchar(10),omr.fechaRecepcion,103) as FechaHoraRecepcionROM,          
   convert(varchar(10),omr.fechaRecepcionP,103) as FechaHoraRecepcionLAB,       
   convert(varchar(10),oe.fechaIngreso,103) as FechaIngresoResultado,          
   convert(varchar(10),oe.fechavalidado,103) as FechaHoraVerificacion,       
   DATEDIFF(day,omr.fechaRecepcionP,case when validado = 1 then oe.fechaValidado else getdate() end) as Dias,      
   dbo.fNLS_NroDiasEmsionResultado(case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino) as Catalogo, 1 AS Color from Orden o (nolock)      
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden and oe.estatus > 0
 inner join OrdenMuestra om (nolock) on oe.idOrden = om.idOrden      
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod        
 inner join OrdenMaterial omt (nolock) on o.idOrden = omt.idOrden and om.idOrdenMuestra = omt.idOrdenMuestra and oe.idOrdenExamen = omt.idOrdenExamen      
 inner join OrdenMuestraRecepcion omr (nolock) on o.idOrden = omr.idOrden and omt.idOrdenMaterial = omr.idOrdenMaterial 
 and omr.conformeR = 1 and omr.conformeP > 0 
 --and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)      
 left join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden and idDato = 496 and odc.estado = 1      
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen and ex.estado in (1,2)         
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad      
 inner join Establecimiento e (nolock) on o.idEstablecimiento = e.idEstablecimiento and e.tipo = 1       
 inner join Paciente p (nolock) on o.idPaciente = p.idPaciente      
 inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7         
 where mc.codificacion = '18321AAIWW'
 
 
 oe.fechavalidado is null and fechaRecepcionP is not null  and enf.IdEnfermedad = 1005635 
and dbo.DiasLaborales(omr.fechaRecepcionP,
                        case when validado = 1 then oe.fechaValidado else getdate() end) > dbo.fNLS_NroDiasEmsionResultado(
                        case when validado = 1 then oe.fechaValidado else getdate() end,oe.idExamen,omr.idLaboratorioDestino)  
order by 11 asc



  
  
/*      
sp_helptext pNLS_RechazoLABINS      
      
exec pNLS_RechazoLABINS '01-02-2023','31-12-2023',11        
select * from ExamenAgrupado      
SELECT * FROM ExamenMetodo where idExamenMetodo = 550      
      
Tipo de muestra      
Lugar de origen       
Lugar de envío       
Tipo de rechazo      
*/      
Alter Procedure pNLS_RechazoLABINS                    
@fechaini datetime,                    
@fechafin datetime      ,        
@idExamenAgrupado int        
As                    
Begin                    
--          
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)          
declare @idLaboratorio int        
--        
--        
Select @idLaboratorio = ee.idestablecimiento                    
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                  
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS' and e.estado = 1                
where idExamenAgrupado = @idExamenAgrupado         
--        
If @idExamenAgrupado = 13        
Begin        
--        
 Insert into @Indicador                    
 select                     
 (select Count(1)        
 from Orden o1 (nolock)         
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
 and ex.idExamenAgrupado = @idExamenAgrupado                   
 and oe.idExamenMetodo = 556        
 and o.Anio = Year(o1.fechaRegistro)                    
 and o.Mes  = Month(o1.fechaRegistro)         
 and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
 o.Mes2,        
 o.Anio,        
 o.Mes,        
 sum(o.Rechazo)                    
 from (                    
   select          
      Year(omrr.fechaRegistro) Anio,                    
      Month(omrr.fechaRegistro) Mes,                    
      DateName(Month,(omrr.fechaRegistro)) Mes2,        
      count(omrr.idOrdenMuestraRecepcion) Rechazo        
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                 
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 556        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
 ) O             
 where Rechazo is not null and Rechazo > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Anio,o.Mes                    
--                 
 select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 556        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
else        
If @idExamenAgrupado = 14        
Begin        
--        
 Insert into @Indicador                    
 select                     
 (select Count(1)        
 from Orden o1 (nolock)         
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
 and ex.idExamenAgrupado = @idExamenAgrupado                   
 and oe.idExamenMetodo = 550        
 and o.Anio = Year(o1.fechaRegistro)       
 and o.Mes  = Month(o1.fechaRegistro)         
 and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
 o.Mes2,        
 o.Anio,        
 o.Mes,        
 sum(o.Rechazo)                    
 from (                    
   select          
    Year(omrr.fechaRegistro) Anio,                    
      Month(omrr.fechaRegistro) Mes,                    
      DateName(Month,(omrr.fechaRegistro)) Mes2,        
      count(omrr.idOrdenMuestraRecepcion) Rechazo        
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 550        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
 ) O                    
 where Rechazo is not null and Rechazo > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Anio,o.Mes            
--        
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and oe.idExamenMetodo = 550        
    and omr.idLaboratorioDestino in (996,24021)--= @idLaboratorio        
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
else        
If @idExamenAgrupado = 5        
Begin        
Insert into @Indicador                      
select                       
(select Count(1)          
from Orden o1 (nolock)           
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden           
inner join examen ex (nolock) on oe.idExamen = ex.idExamen           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden          
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial          
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1        
where           
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)             
and ex.idExamenAgrupado = @idExamenAgrupado         
and o.Anio = Year(omr.fechaRecepcionP)                      
and o.Mes  = Month(omr.fechaRecepcionP)           
and omr.idLaboratorioDestino in (983,24020)           
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                      
o.Mes2,          
o.Anio,          
o.Mes,          
sum(o.Rechazo)                      
from (                      
  select  --omr.fechaRecepcionP ,        
     Year(omrr.fechaRegistro) Anio,                      
     Month(omrr.fechaRegistro) Mes,                      
     DateName(Month,(omrr.fechaRegistro)) Mes2,          
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo          
   from Orden o (nolock)           
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden           
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                   
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                          
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1          
  where     
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)           
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0          
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP         
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))          
) O                      
where Rechazo is not null and Rechazo > 0                      
Group by o.Mes2,o.Anio, o.Mes                  
order by o.Anio,o.Mes             
--      
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
   AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)           
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
end        
else        
If @idExamenAgrupado = 6        
Begin        
Insert into @Indicador                      
select                       
(select Count(1)          
from Orden o1 (nolock)           
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden           
inner join examen ex (nolock) on oe.idExamen = ex.idExamen           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden          
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial          
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1        
where           
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)             
and ex.idExamenAgrupado = @idExamenAgrupado         
and o.Anio = Year(omr.fechaRecepcionP)                      
and o.Mes  = Month(omr.fechaRecepcionP)           
and omr.idLaboratorioDestino in (983,24020) --= 983          
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                      
o.Mes2,          
o.Anio,          
o.Mes,          
sum(o.Rechazo)                      
from (                      
  select  --omr.fechaRecepcionP ,        
     Year(omrr.fechaRegistro) Anio,                      
     Month(omrr.fechaRegistro) Mes,                      
     DateName(Month,(omrr.fechaRegistro)) Mes2,          
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo          
   from Orden o (nolock)           
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden           
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                   
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                          
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1          
  where           
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
   AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)          
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0          
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP         
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))          
) O                      
where Rechazo is not null and Rechazo > 0                      
Group by o.Mes2,o.Anio, o.Mes                  
order by o.Anio,o.Mes             
--      
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
   omr.fechaRecepcionP  between         
   @fechaini         
   --'2021-01-01'        
   AND         
   dateadd(dd,1,@fechafin)           
   --dateadd(dd,1,'2021-07-01')           
   and                   
    ex.idExamenAgrupado  = @idExamenAgrupado        
   and omr.idLaboratorioDestino in (983,24020)           
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )        
   and omrr.idUsuarioRegistro in (141,252)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
end        
else        
If @idExamenAgrupado in (17,18,19)        
Begin        
--        
Insert into @Indicador                    
select                     
(select Count(1)        
from Orden o1 (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
where         
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
and ex.idExamenAgrupado = @idExamenAgrupado           
and Year(omr.fechaRegistro)   = o.Anio 
and Month(omr.fechaRegistro) = o.Mes  
and omr.idLaboratorioDestino in (995,24023)--= @idLaboratorio        
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
o.Mes2,        
o.Anio,        
o.Mes,        
sum(o.Rechazo)                    
from (                    
  select          
     Year(omrr.fechaRegistro) Anio,                    
     Month(omrr.fechaRegistro) Mes,                    
     DateName(Month,(omrr.fechaRegistro)) Mes2,        
     count(omrr.idOrdenMuestraRecepcion) Rechazo        
   from Orden o (nolock)         
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial             
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
  where         
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
   and ex.idExamenAgrupado = @idExamenAgrupado         
   and omr.idLaboratorioDestino in (995,24023)--= @idLaboratorio        
   and omrr.idcriteriorechazo in (87,122,128,117)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
) O                    
where Rechazo is not null and Rechazo > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Anio,o.Mes            
--      
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
   and ex.idExamenAgrupado = @idExamenAgrupado         
   and omr.idLaboratorioDestino in (995,24023)--= @idLaboratorio        
   and omrr.idcriteriorechazo in (87,122,128,117)        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0       
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
else      
If @idExamenAgrupado = 11        
Begin        
--  exec pNLS_RechazoLABINS '01-01-2023','31-01-2023',11  
-- select * from establecimiento where nombre like '%micobacteri%'      
 Insert into @Indicador                    
 select                     
 (select Count(1)        
 from Orden o1 (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  Between @fechaini AND dateadd(dd,1,@fechafin)           
 and ex.idExamenAgrupado = @idExamenAgrupado          
 and Year(o1.fechaRegistro) = o.Anio
 and Month(o1.fechaRegistro) = o.Mes 
 and omr.idLaboratorioDestino in (983,24020)        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
 o.Mes2,        
 o.Anio,        
 o.Mes,        
 count(o.Rechazo)                    
 from (                    
   select          
      Year(omrr.fechaRegistro) Anio,                    
      Month(omrr.fechaRegistro) Mes,                    
      DateName(Month,(omrr.fechaRegistro)) Mes2,        
      count(omrr.idOrdenMuestraRecepcion) Rechazo        
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and omr.idLaboratorioDestino in (983,24020)       
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    and omrr.idCriterioRechazo not in(79,53,73)    
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
 ) O             
 where Rechazo is not null and Rechazo > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Anio,o.Mes        
 --      
    select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
   where         
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
    and ex.idExamenAgrupado = @idExamenAgrupado         
    and omr.idLaboratorioDestino in (983,24020)       
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0       
    and omrr.idCriterioRechazo not in(79,53,73)    
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
    select * from @Indicador
 --      
--                    
End       
else      
Begin        
--        
Insert Into @Indicador                    
select                     
(select Count(1)        
from Orden o1 (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
where         
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
and ex.idExamenAgrupado = @idExamenAgrupado           
and o.Anio = Year(o1.fechaRegistro)                    
and o.Mes  = Month(o1.fechaRegistro)         
and omr.idLaboratorioDestino = @idLaboratorio        
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
o.Mes2,        
o.Anio,        
o.Mes,        
sum(o.Rechazo)                    
from (                    
  select          
     Year(omrr.fechaRegistro) Anio,                    
     Month(omrr.fechaRegistro) Mes,                    
     DateName(Month,(omrr.fechaRegistro)) Mes2,        
     count(omrr.idOrdenMuestraRecepcion) Rechazo        
   from Orden o (nolock)         
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
  where         
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
   and ex.idExamenAgrupado = @idExamenAgrupado         
   and omr.idLaboratorioDestino = @idLaboratorio        
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
) O                    
where Rechazo is not null and Rechazo > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Anio,o.Mes            
--        
select          
      Year(omrr.fechaRegistro) Anio,                     
      DateName(Month,(omrr.fechaRegistro)) Mes,        
      o.codigoOrden,       
      mc.codificacion,      
      cr.glosa 'Rechazo',      
      tm.nombre 'TipoMuestra',      
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'      
from Orden o (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo      
inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra      
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento        
where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado         
and omr.idLaboratorioDestino = @idLaboratorio        
and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))        
--      
End        
--       
Select idIndicador,Total,Anio,Mes,NroRechazo,
(Case When Total = 0 Then 0 else
Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 / Total))) end) porcRechazosLab                   
from @Indicador                    
order by anio,NroMes           
--  
End







select omr.fechaRecepcionP,o1.fechaRegistro,o1.codigoOrden,
o1.estado,o1.estatus,oe.estatus,Year(o1.fechaRegistro),Month(o1.fechaRegistro)
--Count(1)        
 from Orden o1 (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  Between '01/01/2023' AND dateadd(dd,1,'03/03/2023')           
 and ex.idExamenAgrupado = 11          
 and Year(omr.fechaRegistro) = 2023
 and  Month(omr.fechaRegistro) = 3
 and omr.idLaboratorioDestino in (983,24020)        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0
select          
Year(omrr.fechaRegistro) Anio,                    
Month(omrr.fechaRegistro) Mes,                    
DateName(Month,(omrr.fechaRegistro)) Mes2,        
count(omrr.idOrdenMuestraRecepcion) Rechazo        
from Orden o (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
where
omr.fechaRecepcionP  Between '01/01/2023' AND dateadd(dd,1,'03/03/2023')           
and ex.idExamenAgrupado = 11      
and omr.idLaboratorioDestino in (983,24020)       
and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
and omrr.idCriterioRechazo not in(79,53,73)    
group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion 
order by  Year(omrr.fechaRegistro),Month(omrr.fechaRegistro)


select                     
 (select Count(1)        
 from Orden o1 (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1         
 where         
 omr.fechaRecepcionP  Between '01/01/2023' AND dateadd(dd,1,'03/03/2023')           
 and ex.idExamenAgrupado = 11          
 and o.Anio = Year(o1.fechaRegistro)                    
 and o.Mes  = Month(o1.fechaRegistro)         
 and omr.idLaboratorioDestino in (983,24020)        
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
 o.Mes2,        
 o.Anio,        
 o.Mes,        
 sum(o.Rechazo)                    
 from (                    
   select          
      Year(omrr.fechaRegistro) Anio,                    
      Month(omrr.fechaRegistro) Mes,                    
      DateName(Month,(omrr.fechaRegistro)) Mes2,        
      count(omrr.idOrdenMuestraRecepcion) Rechazo        
    from Orden o (nolock)         
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1        
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
   where         
    omr.fechaRecepcionP  Between '01/01/2023' AND dateadd(dd,1,'03/03/2023')                  
    and ex.idExamenAgrupado = 11         
    and omr.idLaboratorioDestino in (983,24020)       
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
    and omrr.idCriterioRechazo not in(79,53,73)    
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion        
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
 ) O             
 where Rechazo is not null and Rechazo > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Anio,o.Mes    



 select * from orden where idPaciente = 'B1F6D135-9696-414D-8533-9F9A7BCBDB8C'
 select * from Paciente where idPaciente = 'B1F6D135-9696-414D-8533-9F9A7BCBDB8C'
 SELECT * FROM PAIS


 
 Update Paciente set IDPAIS = 95, nombres = 'KARIN KELIN' where idPaciente = 'B1F6D135-9696-414D-8533-9F9A7BCBDB8C'



 select * from 




 SP_HELPTEXT pNLU_OrdenSolicitaIngresoResultados




 /*******************************************************************************          
Descripcion: SOLICITA ORDEN PARA INGRESO DE RESULTADOS.          
Creado por: SOTERO BUSTAMANTE          
Fecha Creacion: 01/01/2017          
Modificacion: AUTORIZACION DE INGRESO DE RESULTADOS        
*******************************************************************************/          
CREATE PROCEDURE  [dbo].[pNLU_OrdenSolicitaIngresoResultados]          
@IdOrdenExamen uniqueidentifier,          
@IdUsuario int,         
@estatusSol int ,        
@observaSol varchar(200) = '',  
@lrmotivo int=null,  
@lrotromotivo varchar(50)=null,  
@lrcomentarioadicional varchar(100)=null  
  
AS          
BEGIN          
         
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 if @estatusSol=1 --LIBERACION DE RESULTADO  
 begin          
  update OrdenExamen set estatusSol = @estatusSol,fechaSol= @GETDATE, idUsuarioSol = @IdUsuario, LRMotivo = @lrmotivo, LROtroMotivo = @lrotromotivo, LRComentarioAdicional = @lrcomentarioadicional, LRFechaRegistro = @GETDATE, LRUsuarioRegistro = @IdUsuario
  
  
  where idOrdenExamen = @IdOrdenExamen      
 end  
  
 if @estatusSol=2          
 begin          
  update OrdenExamen set estatusSol = @estatusSol,fechaAprobacion = @GETDATE, idUsuarioAprobacion = @IdUsuario         
  where idOrdenExamen = @IdOrdenExamen    
  update OrdenExamenLiberacionResultado set Estado = 2, FechaLiberacion = @GETDATE, UsuarioLiberacion = @IdUsuario where IdOrdenExamen = @IdOrdenExamen and estado = 1    
 end         
END



SELECT * FROM ordenexamen where 




select * from categoria

sp_helptext pNLS_CategoriaDatoByIdEnfermedad

/*******************************************************************************  
Descripcion: Obtiene informacion de los datos de la categoria Padre.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLS_CategoriaDatoByIdEnfermedad]  
@idEnfermedad int,  
@idCategoriaPadre int  
AS  
BEGIN  
 SET NOCOUNT ON  
  
 DECLARE @Categoria TABLE  
 (  
  idCategoriaDato int NOT null,  
  nombre varchar(200) NOT null,  
  descripcion varchar(200) null,  
  idCategoriaDatoPadre int null,  
  visible int null,  
  orientacion int null  
 )  
   
 INSERT INTO @Categoria  
 SELECT   
  cd.idCategoriaDato,  
  cd.nombre,  
  cd.descripcion,  
  cd.idCategoriaDatoPadre,  
  cd.visible,  
  cd.orientacion  
 FROM CategoriaDato cd  
 INNER JOIN dbo.EnfermedadCategoriaDato ecd ON ecd.idCategoriaDato = cd.idCategoriaDato  
 WHERE  
  ecd.idEnfermedad = @idEnfermedad   
 AND cd.estado = 1 AND ecd.estado = 1  
  
 IF (@idCategoriaPadre IS NULL)  
 BEGIN  
  SELECT * FROM @Categoria WHERE idCategoriaDatoPadre IS NULL  
 END  
 ELSE  
 BEGIN  
  SELECT * FROM @Categoria WHERE idCategoriaDatoPadre = @idCategoriaPadre  
 END  
END  

select * from Enfermedad where estado = 1

select * from categoriaDato cd
INNER JOIN dbo.EnfermedadCategoriaDato ecd ON ecd.idCategoriaDato = cd.idCategoriaDato  
where idEnfermedad = 1005634

select * from datocategoria

select * from dato where idCategoria = 91

select * from dato
select * from datocategoriadato
sp_helptext pNLI_DatoByCategoria
500
501
502
503
select * from ListaDato where idListaDato = 92
select * from OpcionDato where idListaDato = 92




sp_helptext pNLS_ReportexOrden_DatosMuestra


/*******************************************************************************            
Descripcion: Obtiene informacion de ordeny de datos de la muestra.            
Creado por: Terceros            
Fecha Creacion: 01/01/2017            
Modificacion: Se agegaron comentarios            
exec pNLS_ReportexOrden_DatosMuestra '624C7467-BDD7-4A86-9254-F697B8B8B322',24020,'A5045EEC-A853-479C-BEF2-8118EBCC2A6C'          
   Se visualiza la muestra primaria del examen - Marcos Mejia 04-11-2019             
*******************************************************************************/            
ALTER PROCEDURE [dbo].[pNLS_ReportexOrden_DatosMuestra]            
@idOrden uniqueidentifier,            
@idLaboratorioDestino int,            
@idOrdenExamen varchar(1000)            
AS            
BEGIN            
--    
Declare @idTipoMuestraPrimaria int  , @ExamenDiabetes int, @tipoExamen int, @TipoMuestraPrimaria varchar(50)      
PRINT 'inicia'    
Select @tipoExamen = COUNT(1) from OrdenExamen       
where idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))       
--and idExamen in (select idExamen from Examen where idExamenAgrupado in (5,6))         
and idEnfermedad = 1005634      
and idTipoMuestra in (75,142,143)   
/*
Select COUNT(1) 
from OrdenExamen       
where idOrden = '624C7467-BDD7-4A86-9254-F697B8B8B322'
and   idEnfermedad = 1005634      
and   idTipoMuestra in (75,142,143)   
*/
--    
if @tipoExamen > 0      
Begin    
PRINT 1    
 select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre  
 from OrdenExamen oe (nolock)      
inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
where oe.fechaIngreso = (Select MAX(fechaIngreso) from OrdenExamen oex1 where oex1.idOrdenExamen = oe.idOrdenExamen)
and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))
 
/*
from OrdenExamen oe (nolock)      
inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and conformeP = 1          
inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
where  idOrdenMuestraRecepcion in           
(select isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)      
   from OrdenExamen oe       
   inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
   inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and omr.estatus != 5           
   where oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))) 

Select * from 
from OrdenExamen oe (nolock)      
inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
where oe.fechaIngreso = (Select MAX(fechaIngreso) from OrdenExamen oex1 where oex1.idOrdenExamen = oe.idOrdenExamen)
and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))


select distinct tm.idTipoMuestra, tm.nombre
from OrdenExamen oe (nolock)      
inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
where oe.fechaIngreso = (Select MAX(fechaIngreso) from OrdenExamen oex1 where oex1.idOrdenExamen = oe.idOrdenExamen)
and oe.idOrdenExamen = 'A5045EEC-A853-479C-BEF2-8118EBCC2A6C'

select --omr.idOrdenMuestraRecepcion,isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)      
omr.*
   from OrdenExamen oe       
   inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
   inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial  and omr.estatus != 5      
   where oe.idOrdenExamen = 'A5045EEC-A853-479C-BEF2-8118EBCC2A6C'
*/
End    
else    
begin     
PRINT 2    
select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre      
--select tm.idTipoMuestra, tm.nombre      
from OrdenExamen oe (nolock)      
inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
where  oe.idOrdenExamen  in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))     
/*
select tm.idTipoMuestra, tm.nombre      
from OrdenExamen oe (nolock)      
inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
where  oe.idOrdenExamen = 'A5045EEC-A853-479C-BEF2-8118EBCC2A6C'  

*/

end    
    
print 'sigue'    
        
select @ExamenDiabetes = count(1)        
from orden  o(nolock)        
inner join OrdenExamen oe(nolock) on o.idOrden = oe.idOrden        
where idEnfermedad = 1005687       
and o.idOrden = @idOrden        
--    select * from enfermedad where idEnfermedad in (1005687,1005684,1005685)      
if @ExamenDiabetes >= 1        
Begin       
print 'diabtes'    
select distinct o.idOrden, o.idEstablecimiento,mc.codificacion as ID_Muestra, tm.nombre as TipoMuestraPrimaria,            
 ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,            
 --convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion          
  Case when (Select Count(1) from Informe inf (NOLOCK) where inf.idOrdenExamen = oe.idOrdenExamen and inf.idOrden = o.idOrden) >= 1 Then      
 convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108)      
 Else convert(varchar(10),om.fechaColeccion,103) end as FechaHoraColeccion        
 from Orden o (nolock)            
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden             
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen             
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad             
 left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo             
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen       
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito            
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1            
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden             
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen            
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial             
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden            
 inner join TipoMuestra tm (nolock) on  tm.idTipoMuestra = isnull(@idTipoMuestraPrimaria,om.idTipoMuestra)          
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino            
 JOIN dbo.Usuario u (NOLOCK) ON oe.idUsuarioIngreso = u.idUsuario            
 JOIN dbo.Usuario u2 (NOLOCK) ON oe.idUsuarioValidado = u2.idUsuario            
 left join Paciente p (nolock) on p.idPaciente = o.idPaciente             
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito            
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))            
 left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7             
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1            
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6            
 and oe.validado = 1 and o.idOrden = @idOrden  and oe.estatusE = 11        
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))         
 order by TipoMuestraPrimaria          
end        
else        
Begin        
      PRINT 4    
      print @tipoExamen
      print @idTipoMuestraPrimaria
 select     
 distinct o.idOrden, o.idEstablecimiento,mc.codificacion as ID_Muestra,       
 --El Case es solo pata TBC
 case when @tipoExamen > 0 and @idTipoMuestraPrimaria in (75,142,143) and oe.idEnfermedad = 1005634 
 then [dbo].[fNLS_DevuelveValorDatoClinico](@idOrden,500,1005634,159)     
 else @TipoMuestraPrimaria end as TipoMuestraPrimaria,        
 tm.nombre as TipoMuestraProcesada,      
 ed.codigoUnico+' - '+ed.nombre as EESS_LAB_DestinoD,             
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion        
 --Case when (Select Count(1) from Informe inf (NOLOCK) where inf.idOrdenExamen = oe.idOrdenExamen and inf.idOrden = o.idOrden) >= 1     
 --Then convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108)      
 --Else convert(varchar(10),om.fechaColeccion,103) end as FechaHoraColeccion        
 from Orden o (nolock)            
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden             
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen             
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad             
 inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo             
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen            
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito            
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1            
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden             
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen            
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial             
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden            
 inner join TipoMuestra tm (nolock) on  tm.idTipoMuestra = om.idTipoMuestra--isnull(@idTipoMuestra,om.idTipoMuestra)          
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino            
 JOIN dbo.Usuario u (NOLOCK) ON oe.idUsuarioIngreso = u.idUsuario            
 JOIN dbo.Usuario u2 (NOLOCK) ON oe.idUsuarioValidado = u2.idUsuario            
 inner join Paciente p (nolock) on p.idPaciente = o.idPaciente             
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito            
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))            
 INNER join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7             
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1            
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6            
 and oe.validado = 1 and o.idOrden = @idOrden   and oe.estatusE = 11        
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))           
 and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))            
 order by TipoMuestraPrimaria             
END        
End 



sp_helptext pNLS_ReportexOrden_DatosExamenes

/*******************************************************************************                        
Descripcion: Obtiene informacion de la orden y los datos de las pruebas.                        
Creado por: Terceros                        
Fecha Creacion: 01/01/2017                        
Modificacion: Se agegaron comentarios                     
     Se visualiza la muestra primaria del examen - Marcos MejifechaValidadoa 04-11-2019        
  Se modifica tabla exameninacal, se agrga nueva funcion - Inacal = (select dbo.fNLS_ExamenInacal(IsNull(oe.fechaValEdicion,oe.fechaValidado),ex.idExamen,em.idExamenMetodo)) - JMUGA 21092021      
EXEC pNLS_ReportexOrden_DatosExamenes '5A753CAF-0485-43DB-BF74-C3DA847390BF',2100,'3CEABF32-83F9-42EC-A78C-F6789457D9FC'                  
*******************************************************************************/                        
Alter PROCEDURE [dbo].[pNLS_ReportexOrden_DatosExamenes]      
@idOrden uniqueidentifier,                        
@idLaboratorioDestino int,                        
@idOrdenExamen varchar(1000)                        
AS                        
BEGIN                      
                  
 Declare @idTipoMuestraPrimaria int, @tipoExamen int, @TipoMuestraPrimaria varchar(50)      
 --      
 Select @tipoExamen = COUNT(1) 
 from OrdenExamen       
 where idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))       
 and idEnfermedad = 1005634        
 and idTipoMuestra in (75,142,143)      
 --
 if  @tipoExamen > 0     
 Begin    
     select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre   
     from OrdenExamen oe (nolock)      
        inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
        where oe.fechaIngreso = (Select MAX(fechaIngreso) from OrdenExamen oex1 where oex1.idOrdenExamen = oe.idOrdenExamen)
        and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))
    /*
     from OrdenExamen oe (nolock)      
     inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
     inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and conformeP = 1          
     inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
     where  idOrdenMuestraRecepcion in           
     (select isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)      
        from OrdenExamen oe  (nolock)     
        inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
        inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial          
        where oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ',')))     
        */
 End    
 ELSE    
 Begin    
     select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre    
     from OrdenExamen oe (nolock)      
     inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
     inner join TipoMuestra   tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
     where  oe.idOrdenExamen  in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))     
 End    
    
-- select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre      
--from OrdenExamen oe (nolock)      
--inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
--inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and conformeP = 1          
--inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra          
--where idOrdenMuestraRecepcion in           
--   (select isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)      
--   from OrdenExamen oe       
--   inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen          
--   inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial          
--   where oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ',')))       
      
 ----    sp_help examen  
 select distinct o.idOrden, o.idEstablecimiento,-- tm.nombre as TipoMuestra,       
 case when @tipoExamen > 0 and @idTipoMuestraPrimaria in (75,142,143) and oe.idEnfermedad = 1005634 then [dbo].[fNLS_DevuelveValorDatoClinico](@idOrden,500,1005634,159)     
 else @TipoMuestraPrimaria end as TipoMuestraPrimaria,        
 tm.nombre as TipoMuestraProcesada,         
 u.idProfesion,u2.idProfesion,                    
 --(select glosa from ListaDetalle where idLista = 12 and idDetalleLista = u.idProfesion),                  
 --(select glosa from ListaDetalle where idLista = 12 and idDetalleLista = u2.idProfesion),                  
 --' - Nro Colegiatura: ' + Convert(varchar(10),Isnull(u.codigoColegio,'')),                  
 --' - Nro Colegiatura: ' + Convert(varchar(10),Isnull(u2.codigoColegio,'')),                  
 enf.nombre Enfermedad,                 
 Case   
    When ex.idexamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','5A4A5684-6FF5-48BC-AD05-79C12B66490D')   
    Then ex.nombre + ' ' + em.Glosa    
    when ex.nombreCarteraServicio is not null then ex.nombreCarteraServicio  
    else ex.nombre End nombreExamen,                
 a.nombre AS Componente,                
 ora.Resultado,                
 ValorReferencia = AVN.glosa ,                        
 (select isnull(glosa2,'') 
  from ListaDetalle (nolock) 
  where idLista = 12 and idDetalleLista = u.idProfesion) + ' ' 
  + u.nombres + ' ' + u.apellidoPaterno + ' ' + u.apellidoMaterno                   
  + ' - '  +   (CASE                   
                WHEN u.idProfesion = 1 THEN 'CMP '                  
                WHEN u.idProfesion = 2 THEN 'COP '                  
                WHEN u.idProfesion = 3 THEN 'CBP '                  
                WHEN u.idProfesion = 6 THEN 'CEP '                  
                WHEN u.idProfesion = 7 THEN 'CTMP '                  
                ELSE '' END) +                   
  Convert(varchar(10),Isnull(u.codigoColegio,'')) AS Analista,                        
 (select isnull(glosa2,'') from ListaDetalle where idLista = 12 and idDetalleLista = u2.idProfesion)  + ' ' + u2.nombres + ' ' + u2.apellidoPaterno + ' ' + u2.apellidoMaterno                   
    + ' - '  +   (CASE                   
                WHEN u2.idProfesion = 1 THEN 'CMP '                  
                WHEN u2.idProfesion = 2 THEN 'COP '                  
                WHEN u2.idProfesion = 3 THEN 'CBP '                  
                WHEN u2.idProfesion = 6 THEN 'CEP '                  
                WHEN u2.idProfesion = 7 THEN 'CTMP '        
                ELSE '' END) + 
                Convert(varchar(10),Isnull(u2.codigoColegio,'')) AS Verificador,                        
                        
 CASE                        
  WHEN exists (select 's' from OrdenResultadoAnalito (nolock) where idOrdenExamen = @idOrdenExamen and idSecuen > 1)                      THEN convert(varchar(10),ora.fechaRegistro,103)+' - '+ convert(varchar(5),ora.fechaRegistro,108)                         
       ELSE convert(varchar(10),oe.fechaValidado,103)+' - '+ convert(varchar(5),oe.fechaValidado,108) END as FechaHoraEmision,                        
  oe.fechaValidado,      
 convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion ,                      
 ora.idsecuen NroSecuencia, oe.estatusSol,    ora.interpretacion,      
 case when ld.idDetalleLista = 0 then null else LD.glosa end Unidad,      
 nroInforme = (Select top 1 numeroinforme from Informe where idorden = o.idorden and idordenexamen = oe.idordenexamen and nrosecuencia = ora.idsecuen and numeroinforme is not null),                    
 Case When ex.idexamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','5A4A5684-6FF5-48BC-AD05-79C12B66490D') Then '' else em.Glosa end as Metodo ,              
 ex.iPruebaRapida,oepr.nombreEjecutor, plt.Plataforma, ex.idexamen, ex.idExamenAgrupado,           
       
 --Case When ex.idexamen in (select idExamen from ExamenInacal) Then 1         
 --     when ex.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' and em.idExamenMetodo = 556 then 1 Else 0 end as Inacal                     
 Inacal = (select dbo.fNLS_ExamenInacal(IsNull(oe.fechaValEdicion,oe.fechaValidado),ex.idExamen,em.idExamenMetodo)),    
 case when ex.idExamen = '0562EA1D-3A2F-4A80-B1F5-552D826B22F7' then dbo.fNLS_DevuelveValorDatoClinico(o.idOrden,691,1005635,79) else '' end as NroMuestra         
 from Orden o (nolock)                        
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                      
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                         
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad                         
 left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo                         
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen                        
 --inner join Informe inf (nolock) on inf.idorden = o.idorden and inf.idordenexamen = ora.idordenexamen                      
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito                        
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1                      
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                         
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                         
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden                        
 inner join TipoMuestra tm (nolock) on tm.idTipoMuestra =  om.idTipoMuestra--ISNULL(@idTipoMuestra,OM.idTipoMuestra)                        
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino                        
 JOIN dbo.Usuario u (NOLOCK) ON isnull(oe.idUsuarioIngEdicion,oe.idUsuarioIngreso) = u.idUsuario                        
 JOIN dbo.Usuario u2 (NOLOCK) ON oe.idUsuarioValidado = u2.idUsuario                        
 left join Paciente p (nolock) on p.idPaciente = o.idPaciente                         
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito                        
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))                        
 left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7               
 left join OrdenEjecutorPruebaRapida oepr on o.idOrden = oepr.idOrden                      
 left join Plataforma plt (nolock) on oe.idPlataforma = plt.idPlataforma            
 inner join ListaDetalle LD (nolock) on A.idListaUnidad = LD.idDetalleLista and LD.idLista = 2            
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1                        
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6                        
 and oe.validado = 1 and o.idOrden = @idOrden                        
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento (nolock) where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))                       
 and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))                        
 order by TipoMuestraPrimaria                         
END 

select * from solicitante where ApePat = 'Reque'
select * from solicitante where Idsolicitnte in (292,43238)
Select * from orden where codigoOrden in ('02698AAO211','06249AAX160')
Update orden set solicitante = 12693 where codigoOrden in ('06249AAX160')


select * from establecimientoNominal
select count(1) from CV where flag = 0


select * from menu

select * from Establecimiento where codigoUnico = '00007635'
select * from Muestracodificacion where idEstablecimiento = 1619 order by fechaRegistro desc
select Max(isnull(codigoLineal,0)) from Muestracodificacion 

select Max(codigoLineal) from Muestracodificacion 
select RIGHT('000000000000' + Ltrim(Rtrim(Max(convert(int,codigoLineal))+1)),12) from Muestracodificacion 

RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)   

select Max(codigoLineal)+1 from Muestracodificacion 



select * from Muestracodificacion where codigoLineal = '00001817961'

Update Muestracodificacion set codigoLineal = '000001817961'  where idMuestraCod = 'ED608EDD-9FB3-4DD9-B987-BE5EA5162472'


sp_helptext pNLI_GenerarCodigosMuestra

/*******************************************************************************  
Descripcion: Registra y genera el nuevo codigo de muesta para un establecimiento.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLI_GenerarCodigosMuestra]  
@idEstablecimiento  int,  
@codificacion varchar(50) OUTPUT  
AS  
BEGIN  
  
SET NOCOUNT ON  
  
declare @cod varchar(10)  
DECLARE @CodMuestraActual varchar(5)  
DECLARE @CodMuestraNew varchar(5)  
DECLARE @CodUnico varchar(5)  
  
SELECT @cod=MAX(codificacion) FROM MuestraCodificacion (nolock) WHERE idestablecimiento=@idestablecimiento  
  
if @cod is null  
BEGIN  
 SET @CodUnico=(SELECT substring(codigoUnico,4,5) FROM Establecimiento (nolock) WHERE idestablecimiento=@idestablecimiento)  
 SET @CodMuestraNew='AAAAA'  
END  
ELSE  
BEGIN  
 SET @CodUnico=SUBSTRING(@cod,1,5)  
 SET @CodMuestraActual=SUBSTRING(@cod,6,5)   
 exec @CodMuestraNew = dbo.fNLS_GeneraCodigoMuestra @CodMuestraActual  
END  
  
SET @codificacion = @CodUnico + @CodMuestraNew  
  
END  
  

  sp_helptext pNLI_MuestraCodificacion
  000001817961
Select RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)        
from MuestraCodificacion 

/*******************************************************************************          
Descripcion: Registra el nuevo codigo de muesta para un establecimiento.          
Creado por: Terceros          
Fecha Creacion: 01/01/2017          
Modificacion: Se agegaron comentarios          
*******************************************************************************/          
ALTER PROCEDURE [dbo].[pNLI_MuestraCodificacion]          
@idEstablecimiento  int,          
@codificacion varchar(50),          
@idUsuarioRegistro int,        
@icodigoLineal int        
AS          
BEGIN          
--        
declare @codigoLineal varchar(12)        
if @icodigoLineal = 1        
Begin        
declare @Maxcodigolineal int 

Select @Maxcodigolineal = Max(convert(int,codigoLineal))+1
from MuestraCodificacion  where codigoLineal is not null

Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(@Maxcodigolineal)),12)  

--select @Maxcodigolineal,@codigoLineal

End        
else        
set @codigoLineal = null        
  
  
DECLARE @FECHA_ACTUAL DATETIME  
SET @FECHA_ACTUAL = GETDATE()  
        
--        
IF NOT EXISTS(SELECT '1' FROM MuestraCodificacion where codificacion = @codificacion)          
BEGIN          
    INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro, codigoLineal)          
    VALUES(NEWID(),@idEstablecimiento, @codificacion, 0, @FECHA_ACTUAL, @idUsuarioRegistro,@codigoLineal);          
END          
          
          
--Borrar duplicados          
 --Delete  from MuestraCodificacion where idMuestraCod in(          
 --select top 1 m.idMuestraCod          
 --from          
 --(select  codificacion = codificacion          
 --  ,estado = estado          
 --  ,Total = count(*)           
 --from MUESTRACODIFICACION          
 --group by codificacion,estado          
 --having count(*) >1) x          
 --inner join MUESTRACODIFICACION m on x.codificacion = m.codificacion          
 --where m.estado = 0 and m.codificacion = @codificacion)          
      
      
 --DUPLICADO CODIGOlINEAL      
 --Delete  from MuestraCodificacion where codigoLineal in(          
 --select top 1 m.codigoLineal from          
 --(select  codigoLineal = codigoLineal      
 --  ,Total = count(*)     , fechaRegistro      
 --from MUESTRACODIFICACION       
 --where codigoLineal is not null and fecharegistro > '17/04/2020'      
 --group by codigoLineal ,fechaRegistro        
 --having count(*) > 1) x          
 --inner join MUESTRACODIFICACION m on x.codigoLineal = m.codigoLineal          
 --where m.estado = 0 and m.codigoLineal = @codigoLineal)     
      
END







sp_helptext pNLI_GenerarCodificacionMasiva

/***************************************************************************************************    
Descripcion    : Registra y genera el nuevo codigo de muesta para un establecimiento e forma masiva.    
Creado por     : Terceros (macv-mslof)    
Fecha Creacion : 03/12/2020    
Modificacion:     
    
exec pNLI_GenerarCodificacionMasiva 991, 1143, 1, 10    
*******************************************************************************************************/    
    
/*    
exec pNLI_GenerarCodificacionMasiva     
@idEstablecimiento Int,    
@idUsuarioRegistro Int,    
@icodigoLineal Int,    
@cantidad int    14624    
  */    
    
Alter Procedure [dbo].[pNLI_GenerarCodificacionMasiva]    
  @idEstablecimiento Int,    
  @idUsuarioRegistro Int,    
  @icodigoLineal     Int,    
  @cantidad          int,  
  @Mtv     int  
As    
Begin    
    Declare @codificacion Varchar(50)    
 Declare @i Int    
 Declare @Control Int    
 Declare @Max_Ocurrencias Int    
 --    
 Declare @codigoLineal Varchar(12)    
 DECLARE @FECHA_ACTUAL DATETIME    
 --    
 Set @i = 1    
 Set @Control = 1    
 Set @Max_Ocurrencias = @cantidad * 2    
 SET @FECHA_ACTUAL = GETDATE()    
 --    
 /*    
 Create Table #Tmp_code(    
     codificacion Varchar(50)    
 )    
 */    
 --    
 --Begin Tran Lineal    
 --    
    While @i <= @cantidad And @Control > 0    
 Begin    
     Begin Tran Lineal    
  --    
     Set @codificacion = Null    
     Declare @idMuestraCod uniqueidentifier = NEWID();  
  --    
     Exec pNLI_GenerarCodigosMuestra @idEstablecimiento, @codificacion output    
     --    
     --Exec pNLI_MuestraCodificacion @idEstablecimiento, @codificacion, @idUsuarioRegistro,  @icodigoLineal    
  --    
  If @icodigoLineal = 1          
        Begin      
            declare @Maxcodigolineal int 

            Select @Maxcodigolineal = Max(convert(int,codigoLineal))+1
            from MuestraCodificacion  where codigoLineal is not null

            Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(@Maxcodigolineal)),12)  

            --Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(Max(codigoLineal)+1)),12)          
            --From MuestraCodificacion    
   --    
            If Not Exists(Select 1 From MuestraCodificacion Where codificacion = @codificacion) And  Not Exists(Select 1 From MuestraCodificacion Where codigoLineal = @codigoLineal)    
            Begin    
                INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro, codigoLineal)    
                Values(@idMuestracod,@idEstablecimiento, @codificacion, 0, @FECHA_ACTUAL, @idUsuarioRegistro,@codigoLineal)    
    --    
    if @Mtv = 1  
       Insert Into MuestraCodificacionMtv (idMuestracod,idEstablecimiento) Values (@idMuestraCod,@idEstablecimiento)    
    --    
                Set @i = @i + 1    
             End    
        End          
        Else    
    Begin        
     Set @codigoLineal = Null    
     --      
     If Not Exists(Select 1 From MuestraCodificacion Where codificacion = @codificacion)     
     Begin    
      INSERT INTO MuestraCodificacion(idMuestraCod, idEstablecimiento, codificacion, estado, fechaRegistro, idUsuarioRegistro, codigoLineal)    
      Values(NEWID(),@idEstablecimiento, @codificacion, 0, @FECHA_ACTUAL, @idUsuarioRegistro,@codigoLineal)    
     --    
         if @Mtv = 1  
            Insert Into MuestraCodificacionMtv (idMuestracod,idEstablecimiento) Values (@idMuestraCod,@idEstablecimiento)    
     --    
     Set @i = @i + 1    
     End    
   End    
  --    
  Set  @Control = @Control + 1    
  If  @Control >= @Max_Ocurrencias    
  Begin    
      Set @Control = 0    
  End    
  Commit Tran Lineal    
 End    
 --Commit Tran Lineal    
 --    
 -- Select codificacion From #Tmp_code    
End  
  
  select * from EstadoReniec
Update EstadoReniec set activo = 1


SELECT * FROM OPCIONDATO

select * from examen where loinc like '%75666%'
select * from muestracodificacion where codificacion = '06211AAMAW'


SELECT * FROM OrdenMuestra where idMuestraCod =  'FFD2E60E-4917-4EBF-B05B-35EFDDBF6EA0'
Select * from Orden where idOrden = '94BFADDC-388E-4932-8467-4D937AC2FC08'


select  * from Usuario where login = 'cbiminchumo'
select  * from UsuarioEstablecimiento where idUsuario = 2258

select * from establecimiento where idEstablecimiento = 2164


sp_helptext pNLS_ConsultaResultadoExamenPaciente

--exec pNLS_ConsultaResultadoExamenPaciente '37F56A84-C86C-4CC1-845A-DF1CBC8D5950',2258      
CREATE PROCEDURE pNLS_ConsultaResultadoExamenPaciente    
@idPaciente uniqueidentifier,      
@idUsuario int      
As      
Begin      
 declare @existeUsuarioMulticentrico int  
 set @existeUsuarioMulticentrico = (select count(1) from usuarioProyecto where idUsuario = @IdUsuario)  
 If exists (select 'p' from [dbo].[fNLS_RetornaDatosUsuarioConsultaExamen](@idPaciente,@idUsuario))        
  Begin      
  select       
    distinct idPaciente = o.idPaciente, IdOrden = o.idOrden, FechaSolicitud = o.fechaSolicitud, FechaObtencion = om.fechaColeccion,   
 --FechaValidado = convert(varchar(10),oe.fechaValidado,103),   
  FechaValidado = CASE WHEN exists (select 's' from OrdenResultadoAnalito where idOrdenExamen = oe.idOrdenExamen and idSecuen > 1)                    
  THEN convert(varchar(10),ora.fechaRegistro,103)+' - '+ convert(varchar(5),ora.fechaRegistro,108)                     
  ELSE convert(varchar(10),oe.fechaValidado,103)+' - '+ convert(varchar(5),oe.fechaValidado,108) END,  
 Orden = o.codigoOrden,                  
    NroOficio = o.nroOficio, EstablecimientoOrigen = e.codigoUnico+' - '+dbo.fn_DevuelveNombreEESS(e.idestablecimiento,oe.idOrdenExamen),     
 EstablecimientoDestino = e2.codigoUnico+' - '+dbo.fn_DevuelveNombreEESS(e2.idestablecimiento,oe.idOrdenExamen),      
    ID_Muestra = mc.codificacion, Enfermedad = enf.nombre, idExamen = oe.idOrdenExamen,            
    Examen = ex.nombre, Componente = (Select Nombre from Analito (nolock) where idAnalito = ora.idAnalito), Resultado = Case When (Select Count(1) from OrdenMuestraResultadoRechazo d (nolock)       
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) > 0 OR oe.estatusE = 9 or oe.estatusE = 10 or oe.estatusSol > 0  Then '' else ora.convResultado end, oe.estatusE,                  
    omr.idLaboratorioDestino, EstatusResultado =       
    (Case When (Select Count(1) from OrdenMuestraResultadoRechazo d (nolock) where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) = 0 and oe.estatusE = 9  then 'Resultado Rechazado por Verificador'                   
       When (Select Count(1) from OrdenMuestraResultadoRechazo d (nolock) where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) = 0 and oe.estatusE = 10  then 'Pendiente Verificación'                  
       When (Select Count(1) from OrdenMuestraResultadoRechazo d (nolock) where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) = 0 and oe.estatusE = 11 Then 'Resultado Verificado'                  
       When (Select Count(1) from OrdenMuestraResultadoRechazo d (nolock) where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) > 0 and       
         (Select Count(1) from OrdenMuestraRecepcionRechazo d (nolock) where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) > 0 Then 'Rechazo Laboratorio/Rechazo Rom'                  
       When (Select Count(1) from OrdenMuestraResultadoRechazo d (nolock) where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) > 0 Then 'Rechazo Laboratorio'                  
       When (Select Count(1) from OrdenMuestraRecepcionRechazo d (nolock) where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion and estado = 1 ) > 0 Then 'Rechazo Rom' Else 'Pendiente Resultado'                
     End),                         
    CriterioRechazo = ((Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2 (nolock) inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
    WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion and omr2.estado = 1) = 0 Then (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2 (nolock)                        
    inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
    else (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2  (nolock) inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
    WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH('')) end)), ex.iPruebaRapida, --convert(varchar(10),isnull(tmp.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM                  
    case When oe.estatusE = 7 and omr.conformeR is null and omr.estatusR = 2  then '' else convert(varchar(10),omr.fechaRecepcion,103) End as FechaRecepcionROM                   
   from    
    Orden o with (noLock)     
 inner join OrdenExamen oe with (noLock) on o.idOrden = oe.idOrden and oe.estado = 1 and oe.estatusSol = 0     
    --#tmp_PacienteOrden tmp with (nolock)      
    --inner join OrdenExamen oe with (nolock) on oe.idOrden = tmp.idOrden and oe.estado = 1 and oe.estatusSol = 0            
    inner join Examen ex with (nolock) on ex.idExamen = oe.idExamen        
    --Inner Join #Tmp_Examen TE With (Nolock) On oe.idExamen = TE.idExamen                    
    inner join Enfermedad enf with (nolock) on enf.idEnfermedad = oe.idEnfermedad                                      
    left join OrdenResultadoAnalito ora with (nolock) on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1                   
       and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x with (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)                      
    inner join Establecimiento e with (nolock) on e.idEstablecimiento = o.idEstablecimiento                          
    inner join OrdenMuestra om with (nolock) on om.idOrden = o.idOrden                         
    inner join MuestraCodificacion mc with (nolock) on mc.idMuestraCod = om.idMuestraCod                         
    inner join OrdenMaterial oma with (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                         
       and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
    inner join OrdenMuestraRecepcion omr with (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                         
       and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estatus != 5                
    inner join Establecimiento e2 with (nolock) on e2.idEstablecimiento = omr.idLaboratorioDestino        
    --inner join #Tmp_Establecimiento ext with (nolock) on e.idEstablecimiento = ext.idEstablecimiento      
 where o.idPaciente = @idPaciente     
 --and o.idProyecto in (Case when @existeUsuarioMulticentrico = 0 Then (select distinct idProyecto from Proyecto up  (nolock) where up.idProyecto not in (select distinct idProyecto from UsuarioProyecto (nolock)))   
 --               else (select distinct idProyecto from Proyecto (nolock)) end)                                
   order by om.fechaColeccion desc        
       
  --drop table #tmp_PacienteOrden       
  End      
End



sp_helptext 'Interoperabilidad.InterfazSIGTB'

exec Interoperabilidad.InterfazSIGTB 1,'43699165'

Alter Procedure Interoperabilidad.InterfazSIGTB(@tipoDocumento int,@nroDocumento varchar(12))      
As      
--    
Create table #OrdenResultado (idOrdenExamen uniqueidentifier, idOrdenResultadoAnalito uniqueidentifier, codigo varchar(200), descripcion varchar(200), resultado varchar(200))    
--    
select  distinct       
         idOrden,       
         idEstablecimiento,      
         codigoOrden,      
         estado      
into #OrdenPaciente       
from orden (nolock)       
where idPaciente in (Select idPaciente from paciente (nolock) 
where tipoDocumento = @tipoDocumento and nroDocumento = @nroDocumento )      
--    
--Ordenar Resultados    
--    
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier, @idOrdenResultadoAnalito uniqueidentifier    
Declare cCursor CURSOR    
FOR    
   Select Resultado,oe.idOrdenExamen,ora.idOrdenResultadoAnalito    
   from #OrdenPaciente o (nolock)                
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden            
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1            
 and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)     
 where oe.estatusE = 11 and oe.idEnfermedad = 1005634    
OPEN cCursor;    
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;    
WHILE @@FETCH_STATUS = 0    
     BEGIN TRY    
     --    
      Insert into #OrdenResultado    
      SELECT     
      IdOrdenExamen,    
      idOrdenResultadoAnalito,    
      id,    
      (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = id),    
      (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = value and idOpcionParent = id)     
      FROM DBO.fNLS_ResultadosJson(@Resultado)    
      where tipo = 'combo'    
      --    
        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;    
    END TRY      
 BEGIN CATCH      
  print @Resultado    
  print @idOrdenExamen    
  print @idOrdenResultadoAnalito    
  FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;    
 END CATCH     
IF @@FETCH_STATUS <> 0    
        
CLOSE cCursor;    
DEALLOCATE cCursor;    
--    
--select * from #OrdenResultado    
--      
/*    
Select distinct @idTipoMuestra = om.idTipoMuestra     
from #OrdenPaciente o (nolock)                
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden      
where om.IdTipoMuestra in(select distinct campo3 from TramaDatos where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA')    
--    
select @campo1 = mAX(convert(int,CAMPO1)) +1,@campo5= Max(Convert(int,campo5)) +1    
from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA'    
    
--    
if  @idTipoMuestra = null    
begin    
--    
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)      
Select distinct 'EQUIVALENCIA','TIPOMUESTRA',1,1,tm.nombre,tm.idTipoMuestra ,1,getdate()    
from #OrdenPaciente o (nolock)                
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden     
inner join tipomuestra tm (nolock) on om.idTipoMuestra = tm.idtipoMuestra    
--    
    
87115 Baciloscopía: BK     
87116 Cultivo para micobacteria    
87184 Prueba de sensibilidad    
  MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACION] EN CEPA POR PRUEBA RAPIDA DE INMUNOCROMATOGRAFIA 
  | IDENTIFICACION INMUNOCROMATOGRAFICA DEL COMPLEJO MYCOBACTERIUM EN CEPA  
select * from Examen where idExamenAgrupado in (4)  
select * from Examen where nombre like '%MODS%'  
Update Examen set idExamenAgrupado = 9 where idExamen in (select idExamen from Examen where descripcion like '%MODS%')  
select * from examenagrupado   
 */    
--    
    
select distinct           
o.codigoOrden,      
ed.codigoUnico codigo_establecimiento,      
ed.Nombre Establecimiento,      
estOrigen.codigoUnico as codigo_establecimiento_origen,      
estOrigen.Nombre as nombre_establecimiento_origen,      
IsNull(tm.campo5,'238') as codigo_tipo_muestra_procesada,        
IsNull(tm.campo4,'OTROS') as nombre_tipo_muestra_procesada,        
[dbo].[fNLS_ObtieneMuestraPrimariaTbc](oe.idOrdenExamen) tipoMuestraSecundaria,    
mc.codificacion as codigo_muestra,      
om.fechaColeccion as fecha_muestra,      
Case When      
(SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2  (nolock)                                                 
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) > 0 Then '03'      
When oe.estatusE = 11 then '02' else '01' end as estado_muestra,      
descripcion_rechazo_muestra =       
(SELECT distinct cr.Glosa FROM OrdenMuestraRecepcionRechazo omr2   (nolock)    
 inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo = cr.idCriterioRechazo                                               
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion),      
fecha_rechazo_muestra =       
(SELECT distinct fechaRecepcion FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                                                 
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion),      
ex.nombre + ' | ' + a.nombre as nombre_metodo,      
--ex.cpt,  
cpt = (  
Select Case When ex.idExamenAgrupado in (2,3,4)   then '87116'  
            When ex.idExamenAgrupado          = 1 then '87115'  
            When ex.idExamenAgrupado in (5,6,7,9) then '87184'   
            When ex.idExamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC' then '87184' --GenExpert Cambiar por codigo de prod  
       Else '' End),  
Case when oe.estatusE = 11 then '03' -- Resultado verificado      
     when oe.estatusE = 10 then '02' -- Pendiente Verificar     
                           else '01' -- Resultado pendiente
End as estado_examen,      
fechaResultado = case When oe.estatusE = 11 then isnull(oe.fechaValEdicion,oe.fechaValidado) else '' end,     
case When oe.estatusE = 11 then jsonRes.codigo else '' end codigo,     
case When oe.estatusE = 11 then IsNull(jsonRes.descripcion,a.nombre) else '' end descripcion,    
case When oe.estatusE = 11 then jsonRes.resultado else '' end resultado     
from #OrdenPaciente     o (nolock)                
inner join OrdenExamen oe (nolock) on oe.idOrden  = o.idOrden            
inner join Examen      ex (nolock) on ex.idExamen = oe.idExamen                          
left  join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1            
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)       
left  join #OrdenResultado jsonRes on jsonRes.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito and jsonRes.idOrdenExamen = ora.idOrdenExamen    
inner join Analito       a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1              
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                 
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra            
inner join MuestraCodificacion       mc (nolock) on mc.idMuestraCod = om.idMuestraCod                 
inner join OrdenMaterial            oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra              
inner join OrdenMuestraRecepcion    omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5              
left  join (select Convert(int,Campo3) idTipoMuestra,Campo4,Campo5 from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA')     
tm on tm.idTipoMuestra = om.idTipoMuestra              
inner JOIN establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino                
inner JOIN establecimiento estOrigen (nolock) on estOrigen.idEstablecimiento = o.idEstablecimiento    
where  oe.idEnfermedad = 1005634 and o.estado > 0 and oe.estatusSol = 0
and (ex.idExamenAgrupado in (1,2,3,4,5,6,7,9) or ex.idExamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC')
--and o.idOrden in ('C2BEEC40-712F-43A7-838C-33F0271D11B9','B23C7244-02A7-42C2-AB36-E6F68C57D84F')   




'3BCFB453-3241-48A3-A9E4-DE8A53A622AF'

,'1A5EE53D-1821-449C-BF8A-828F39AFCA5E')





select * from enfermedad
Update enfermedad
SET NOMBRE = 
Upper('Infección por Virus de papiloma humano'),
PATOGENO = 
Upper('Infección por Virus de papiloma humano'),estado = 1
WHERE IDENFERMEDAD = 1005689

insert into enfermedad
select 
null,
Upper('Infeccón por Virus de papiloma humano'),
Upper('Infeccón por Virus de papiloma humano'),
0, getdate(),72,null,null

sp_helptext pNLS_ExamenByIdEnfermedad



/*******************************************************************************  
Descripcion: Obtiene informacion de los examene por ID de Enfermedad.  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/   
ALTER PROCEDURE [dbo].[pNLS_ExamenByIdEnfermedad]  
@idEnfermedad int,  
@genero int,  
@nombre varchar(50)  
AS  
BEGIN  
SET NOCOUNT ON  
 SELECT distinct e.idExamen,isnull(CAST(e.LOINC AS VARCHAR(20)),'') LOINC,isnull(CAST(e.CPT AS VARCHAR(20)),'') CPT,  
 e.nombre,e.descripcion,e.estado  
 FROM Examen e  
 INNER JOIN EnfermedadExamen ee ON e.idExamen = ee.idExamen  
 WHERE ee.idEnfermedad = 1005689  
 AND e.estado = 1 AND ee.estado = 1  
-- AND (e.idGenero =  @genero  OR e.idGenero = 3)  
END  
  


  select * from enfermedadexamen  where idEnfermedad = 1005689




  sp_helptext pNLS_Validaciones


/*******************************************************************************                                                      
Descripcion: Obtiene informacion de las ordenes listas para la validacion de resultados.                                                      
Creado por: Terceros                                                      
Fecha Creacion: 01/01/2017                                                      
Modificacion: Se agegaron comentarios                                                      
Modificacion 15-10-2020 se quito top, se agrego indice especifico en ordenexamen                  
exec pNLS_Validaciones_2 72,1,null,'14/10/2020','15/10/2020',null,null,995,1,0,'00000000-0000-0000-0000-000000000000'                
exec pNLS_Validaciones 190,1,'11129AAEDZ','12/09/2021','13/09/2021','',null,995,11,0,'00000000-0000-0000-0000-000000000000'              
exec pNLS_Validaciones 190,1,'','01/01/2021','30/01/2021','',null,15842,10,0,'00000000-0000-0000-0000-000000000000'              
exec pNLS_Validaciones 1301,1,'41220','15/10/2020','16/10/2020',null,null,995,10,0,'00000000-0000-0000-0000-000000000000'              
exec pNLS_Validaciones 1301,1,'417537','16/10/2020','17/10/2020',null,null,995,10,0,'00000000-0000-0000-0000-000000000000'              
exec pNLS_Validaciones 4285,1,'','21/07/2022','22/07/2022','','',22595,11,0,'00000000-0000-0000-0000-000000000000'      
select * from Establecimiento where nombre like '%maxime%'      
*******************************************************************************/                                                      
ALTER PROCEDURE [dbo].[pNLS_Validaciones] -- ojo al pollo.. no es el sp de prod... es un clon....                 
@idUsuario int,                                                        
@FechaSolicitud int,      -- si 1... importa filtrar las fechas y lo demas puede ser opcional                                                     
--              
@CodigoOrden varchar(20),           -- mandatorio                                               
@FechaDesde date,                   -- condicional mandatorio                                      
@FechaHasta date,                   -- condicional mandatorio                                      
@NroOficio varchar(20),             -- mandatorio                                           
@NroDocumento varchar(20),          -- mandatorio              
@IdLaboratorioUsuario int, -- siempre se manda -- es prioritario                                              
--              
@Estado int,                                            
@idEnfermedad int,                                            
@idExamen uniqueidentifier                                            
AS                                                        
if @NroDocumento is null                                                        
 set @NroDocumento=''                                                        
                                                        
if @NroOficio is null                                                        
 set @NroOficio=''                                                        
                                                        
if @CodigoOrden is null                                                        
    set @CodigoOrden=''                                                        
else                
 set @CodigoOrden =  LTRIM(RTRIM(@CodigoOrden))                
-----------------------------------------------------------              
If @Estado Is Null              
 Set @Estado = 0              
              
If @idEnfermedad Is Null              
 Set @idEnfermedad = 0              
              
If @idExamen Is Null              
 Set @idExamen = '00000000-0000-0000-0000-000000000000'              
-----------------------------------------------------------              
If @NroDocumento <> '' or @NroOficio <> '' or @CodigoOrden <> ''              
Begin              
 set @FechaSolicitud = -1              
 set @Estado = 0              
End                 
-----------------------------------------------------------                               
 -- FORZAR A QUE MAXIMO SE BUSQUE INFORMACION DE UN MES                
if @FechaSolicitud = -1 -- SIN CONSIDERAR RANGO DE FECHA -> BUSCAR ENTRE DIA ACTUAL Y UN MES ANTES                
begin                
  set @FechaHasta = getdate()           
set @FechaDesde = DATEADD(MONTH, -1, @FechaHasta)                
end                
 else if (@FechaSolicitud <> -1 and DATEDIFF(day, @FechaDesde, @FechaHasta) > 30) -- SI RANGO SELECCIONADO ES MAYOR A 30 DIAS                
begin                
  set @FechaDesde = DATEADD(MONTH, -1, @FechaHasta)                
end                
                
Declare @vFecha_Hasta Varchar(10)                
Select @vFecha_Hasta = convert(varchar(10),convert(datetime,@FechaHasta)+1,112)                
              
                 
SET NOCOUNT ON                    
      
If [dbo].[fn_UsuarioActivo](@idUsuario,4) >= 1      
Begin      
------------------------------------Agrupacion de laboratorios destino---------------------------------------       
 select idEstablecimiento into #AgrupacionLaboratorio from [dbo].[fNLS_RetornaLaboratoriosAgrupados](@IdLaboratorioUsuario)      
-------------------------------------------------------------------------------------------------------------       
 Create Table #tmp_orden   (               
     Id Int Identity(1,1),              
  idOrden uniqueidentifier null              
 )                
 Create Table #tmp_orden_2 (               
     Id Int Identity(1,1),              
     idOrden uniqueidentifier null              
 )              
--              
If @NroDocumento <> '' or @NroOficio <> '' or @CodigoOrden <> ''              
Begin              
 if @CodigoOrden <> ''               
 begin              
  if exists (select 1 from Orden o with (nolock) where o.codigoOrden LIKE '%' + @CodigoOrden + '%' )                
  begin                
   insert into #tmp_orden_2 (idOrden)                
   select idOrden               
   from Orden o  with (nolock)              
   where o.codigoOrden LIKE '%' + @CodigoOrden + '%'               
     and o.estatus in (2,3)                     
              and o.estado = 1               
  end                
  else                
  begin                
   if exists (select 1 from MuestraCodificacion mc With (Nolock)                
        where    mc.codificacion LIKE '%'+ @CodigoOrden + '%'                            
        or mc.codigoLineal LIKE '%'+ @CodigoOrden + '%'  )                
   begin              
    insert into #tmp_orden_2 (idOrden)                
    select distinct om.idOrden                 
    from OrdenMuestra om  with (nolock)              
    inner join MuestraCodificacion mc with (nolock) on om.idMuestraCod = mc.idMuestraCod                
    where    mc.codificacion LIKE '%'+ @CodigoOrden + '%'                           
       or mc.codigoLineal LIKE '%'+ @CodigoOrden + '%'                
    end                
  end                
 end              
 --              
 if @NroOficio <> ''              
 begin              
  if exists (select 1 from Orden o with (nolock) where o.nroOficio LIKE '%' + @NroOficio + '%' )                
  begin                
   insert into #tmp_orden_2 (idOrden)                
   select idOrden               
   from Orden o with (nolock)              
   where o.nroOficio LIKE '%' + @NroOficio + '%'                
     and o.estatus in (2,3)                     
              and o.estado = 1               
  end              
 end              
 --              
 if @NroDocumento <> ''              
 begin              
  if exists (select 1 from Paciente p with (nolock) where p.nroDocumento = @NroDocumento)                
  begin                
   insert into #tmp_orden_2 (idOrden)                
   select idOrden                
   from Orden o with (nolock)              
   inner join Paciente p with (nolock) on o.idPaciente = p.idPaciente              
where p.nroDocumento = @NroDocumento                
     and o.estatus in (2,3)                     
              and o.estado = 1               
  end              
 end              
 -----------------------------------------------------              
 --filtrar laboratorio              
 -- puede ser redundante pero es necesario que estos datos pertenezcan al laboratorio que hace la consulta              
 --              
 Create Index ix_tmp_orden_2_001 on #tmp_orden_2(idOrden)              
 -- insertar ordenes sin repeticion              
 Insert into #tmp_orden (idOrden)              
 Select Distinct o.idOrden               
 From #tmp_orden_2 o with (nolock)              
 Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                    
    Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @IdLaboratorioUsuario               
   and omr.estatus   = 3               
   and omr.estado    = 1               
   and omr.estatusR  = 3       
and omr.conformeR = 1               
   and omr.estatusP  = 6              
end              
Else    --               
Begin              
    -- aqui se analiza el filtro @FechaSolicitud              
 -- @FechaSolicitud = -1 usar los filtros pero pueden venir todos nulos. en este caso se considera todo el laboratorio              
 --                      para este caso se sugiera que se deberian usar fechas por defecto pues nunca son nulas.              
 if @FechaSolicitud = -1              
 begin              
     -- se trae todo la data de un laboratio. Al dia 18/10/2020 traera maximo 393,000 reg              
     Insert into #tmp_orden (idOrden)              
  Select o.idOrden               
  From Orden o with (nolock)              
  Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                    
  Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)---= @IdLaboratorioUsuario               
    and o.fechaRegistro between @FechaDesde AND @vFecha_Hasta                
    and o.estatus in (2,3)                     
          and o.estado = 1              
    and omr.estatus   = 3               
    and omr.estado    = 1               
    and omr.estatusR  = 3                
    and omr.conformeR = 1               
    and omr.estatusP  = 6              
        Order BY o.fechaRegistro desc              
 end              
 --              
 if @FechaSolicitud = 1 -- filtrar por fecha de solicitud y por laboratorio              
 begin              
     -- Al dia 18/10/2020 solo traera por dia maximo 3,500 reg,               
  -- siendo el promedio maximo 1900              
  -- con una media mensual de 57000 en el peor de los casos              
  -- la media actual de toda la tabla en estos filtros es 60              
  Insert into #tmp_orden (idOrden)              
  Select  o.idOrden               
  From Orden o with (nolock)          
  inner join OrdenExamen oe with (Nolock) on o.idOrden = oe.idOrden and estatusE = @Estado           
  Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                    
  Where o.fechaSolicitud between @FechaDesde And @vFecha_Hasta              
    and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario               
    --              
    and o.estatus in (2,3)                     
          and o.estado = 1              
    and omr.estatus   = 3               
    and omr.estado    = 1               
    and omr.estatusR  = 3                
    and omr.conformeR = 1               
    and omr.estatusP  = 6              
    Order By o.fechaSolicitud  desc              
 end              
 --              
 if @FechaSolicitud = 2 -- filtrar por fechas de coleccion y por laboratorio              
 begin              
 print 'aqui'            
 print @FechaDesde        
 print @vFecha_Hasta        
  Insert into #tmp_orden (idOrden)              
  Select o.idOrden          
  From Orden o With (Nolock)           
  inner join OrdenExamen oe with (Nolock) on o.idOrden = oe.idOrden and estatusE = @Estado            
  Inner Join OrdenMuestra om with (nolock) on o.idOrden = om.idOrden              
  Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                    
  Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario               
    and om.fechaColeccion between @FechaDesde AND @vFecha_Hasta              
    --              
    and o.estatus in (2,3)                     
          and o.estado = 1              
    and omr.estatus   = 3               
    and omr.estado    = 1               
    and omr.estatusR  = 3                
    and omr.conformeR = 1               
    and omr.estatusP  = 6              
    Order By om.fechaColeccion  desc              
 end              
end              
--              
Create Index ix_tmp_orden_000 on #tmp_orden(Id)                
--              
Declare @Control Int              
Select @Control = Count(1) From #tmp_orden              
If @Control > 5000              
Begin              
    Delete #tmp_orden Where Id > 1000              
End                 
--              
Create Index ix_tmp_orden_001 on #tmp_orden(idOrden)              
--------------------------------------------------                
--select @FechaSolicitud,@idExamen,@idEnfermedad,@NroOficio,@Estado,@CodigoOrden                
--                
If @FechaSolicitud = -1  Or @FechaSolicitud = 1 Or @FechaSolicitud = 2              
Begin                
 --------------------------------              
    print 'temp1'                
    --select * from orden o inner join   ordenmuestrarecepcion omr  on o.idOrden = omr.idOrden where o.codigoOrden = '08265AAF121'                
    Select Distinct                  
       o.idOrden, o.idEstablecimiento,                  
       o.fechaSolicitud, o.fechaRegistro,                  
       o.idPaciente,o.codigoOrden,                  
       o.nroOficio, o.estatus,                  
       o.idProyecto, o.estado,                  
       oe.idexamen, oe.idOrdenExamen ,            
       oe.estatusSol,               
       oe.conforme, oe.motivoNoConforme,                    
       oe.codigoExamen,                    
       oe.estatusE,                     
       oe.idEnfermedad,                  
       oe.ingresado, oe.validado  ,          
     omr.estatusP -- que mello... aqui si tengo que revisar modelo pero voy a suponer que el valor es unico por orden                
     Into #tmp_1                
     from Orden o (nolock)                    
     Inner Join #tmp_orden tto On o.idOrden = tto.idOrden              
     inner join OrdenExamen oe with (nolock, index = ix_OrdenExamen_idorDen) on oe.idOrden = o.idOrden   -- EL MEJOR PLAN DE EJECUCION ES CUANDO SE FUERZA EL INDICE (POR AHORA)                 
     Inner Join OrdenMuestraRecepcion omr with (nolock) on o.idOrden = omr.idOrden                    
     Where               
     omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario              
     and oe.estado  = 1                    
     and oe.ingresado = 1                 
     and (oe.estatusE = 10 or oe.estatusE = 11)                
     --and o.codigoOrden = '08265AAF121'                
     and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)                                            
     and (@idExamen is null or @idExamen = '00000000-0000-0000-0000-000000000000' or oe.idExamen = @idExamen)                                               
     and (@Estado is null or @Estado = 0 or oe.estatusE=@Estado)                 
 --                
 create index ix_tmp_0011 on #tmp_1(idOrden)                   
 create index ix_tmp_0021 on #tmp_1(idexamen)                    
 create index ix_tmp_0031 on #tmp_1(idOrdenExamen)                  
 --select count(1) from #tmp_orden with (nolock)              
 --select count(1) from #tmp_1  with (nolock)              
End                
----------------------------------------------------------------              
--select * from #tmp_orden              
--select * from #tmp_1              
----------------------------------------------------------------              
-- Aqui viene el codigo original              
--              
if @FechaSolicitud = -1               
Begin              
    --                
    print 'temp2'              
  select distinct                   
o.idOrden, o.idEstablecimiento,               
     dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen) AS NombEstab, e.codigoUnico, p.nroDocumento,              
     o.fechaSolicitud as fechaSolicitud,                                              
           o.fechaRegistro as fechaRegistro, o.idPaciente,              
     o.codigoOrden AS CodOrden, o.nroOficio,                                                        
           ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,                
           omr.estatusP, -- ojito piojo        
           P.genero,                                                         
           p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                                       
           /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                                    
           o.estatusSol, o.idProyecto,                                                   
           --estatusSol = case when oe.estatusSol = 0 then 'SOLICITA_INGRESO' WHEN oe.estatusSol = 1 then 'SOLICITA_OK' WHEN oe.estatusSol = 2 then 'SOLICITA_NO' END,                              
           isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'') Paciente,                          
           /***************************************************************************************/            
           --dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                                        
           --dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO,        
     dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                                                        
           dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO,                                      
           ex.nombre 'NombreExamen', o.idexamen 'idExamen',o.idordenExamen , ora.convResultado Resultado  ,  ora.resultado JResultado,                                  
           Conforme = CASE WHEN o.conforme = 1 THEN 'RESULTADO CONFORME'ELSE 'NO CONFORME' END ,o.motivoNoConforme                            
           ,mc.codificacion codigoMuestra, o.codigoExamen, ex.descripcion      
     --,oelr.Estado AS Modifica_eessorigen      
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,1) AS ModificaEESSOrigen     
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) AS ModificaResultado         
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,3) AS ModificaPaciente    
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,4) AS ModificaFechaNacimiento  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,5) AS ModificaTipoMuestra  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,6) AS ModificaFechaMuestra  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,7) AS ModificaFechaRecepcion   ,ora.idOrdenResultadoAnalito
     --, case when dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) = 0 then o.estatusSol else dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) end AS ModificaResultado      
    From #tmp_1 o (nolock)                  
    inner join Examen ex (nolock) on o.idexamen = ex.idexamen                     
    inner join UsuarioEnfermedadExamen eu (nolock) on o.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario and eu.idTipo in (2,3)                                     
    inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = o.idExamen                             
    inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                                                         
    inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                                         
    inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.fechaColeccion is not null                              
    inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                                                       
    inner join OrdenMaterial oma (nolock) on     oma.idOrden        = om.idOrden               
                                          and oma.idOrdenMuestra = om.idOrdenMuestra               
                                          and oma.idOrdenExamen  = o.idOrdenExamen               
     -- COMO DIJE NO ME GUSTA ESTE JOIN PERO LO VAMOS A DEJAT AHI                
    left join OrdenMuestraRecepcion omr (nolock) on     oma.idOrdenMaterial = omr.idOrdenMaterial               
                     and oma.idOrden = omr.idOrden              
              and om.idOrden  = omr.idOrden -- verifivsr diseño de bd              
              --                       
    Inner Join OrdenResultadoAnalito ora (nolock) on o.idordenExamen = ora.idordenExamen                                      
    inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                                         
    inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4            
    inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7               
    INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino         
 --left join OrdenExamenLiberacionResultado oelr with(nolock) on o.idOrdenExamen = oelr.IdOrdenExamen                              
    Where               
   omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario       
   and omr.estatusP = 6              
   and om.estado  = 1                 
   and ex.estado  in (1,2)                              
      and oma.estado = 1                 
   Group by o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen), e.codigoUnico, p.nroDocumento,                                                   
            o.fechaSolicitud, o.fechaRegistro, o.idPaciente, o.codigoOrden,               
   o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,                        
   omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,              
   o.idProyecto    ,ex.nombre,o.IDEXAMEN    ,o.idordenExamen       , ora.convResultado  , ora.resultado,                                    
            o.conforme,o.motivoNoConforme   ,                          
            p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,              
   mc.codificacion, o.codigoExamen, ex.descripcion--,oelr.Estado           
   ,omr.idLaboratorioDestino    ,ora.idOrdenResultadoAnalito                   
   Order by fechaRegistro desc                                                         
End                                   
Else               
 If @FechaSolicitud=1                        
 Begin              
  print 'temp3'            
  declare @i int          
  select @i = count(1) from #tmp_1          
  print 'count= '          
  print @i       
          
  declare @i2 int      
  select @i2 = count(1) from #tmp_orden      
   print @i2      
  select distinct                   
               o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen) AS NombEstab, e.codigoUnico,               
               p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                                                        
               o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                                                        
               ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,                
               omr.estatusP,                
               P.genero,           
               p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                                       
               /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                                    
               o.estatusSol, o.idProyecto,                                                   
               --estatusSol = case when o.estatusSol = 0 then 'SOLICITA_INGRESO' WHEN o.estatusSol = 1 then 'SOLICITA_OK' WHEN o.estatusSol = 2 then 'SOLICITA_NO' END,                                            
               isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'') Paciente,                                         
               /***************************************************************************************/                      
               --dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                                        
               --dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO,        
               dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                                                        
               dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO,                                       
               ex.nombre 'NombreExamen', o.idexamen 'idExamen',o.idordenExamen , ora.convResultado Resultado  ,  ora.resultado JResultado,         
               Conforme = CASE WHEN o.conforme = 1 THEN 'RESULTADO CONFORME'ELSE 'NO CONFORME' END ,o.motivoNoConforme                                     
              ,mc.codificacion codigoMuestra, o.codigoExamen, ex.descripcion      
                 --,oelr.Estado AS Modifica_eessorigen      
                 , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,1) AS ModificaEESSOrigen      
                 , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) AS ModificaResultado         
                 , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,3) AS ModificaPaciente    
                 , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,4) AS ModificaFechaNacimiento  
                 , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,5) AS ModificaTipoMuestra  
                 , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,6) AS ModificaFechaMuestra  
                 , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,7) AS ModificaFechaRecepcion ,
               ora.idOrdenResultadoAnalito
                 --, case when dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) = 0 then o.estatusSol else dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) end AS ModificaResultado      
        From  #tmp_1 o (nolock)                  
  inner join Examen ex (nolock) on o.idexamen = ex.idexamen                                        
  inner join UsuarioEnfermedadExamen eu (nolock) on o.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario  and eu.idTipo in (2,3)                                          
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = o.idExamen                                                          
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1                                                        
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                                         
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.fechaColeccion is not null                                      
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                              
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=o.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden        
  left join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                                              
  INNER JOIN OrdenResultadoAnalito ora (nolock) on o.idordenExamen = ora.idordenExamen                              
  inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                                         
  inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                                                          
  inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                                                         
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino          
  --left join OrdenExamenLiberacionResultado oelr with(nolock) on o.idOrdenExamen = oelr.IdOrdenExamen                                                      
 Where               
 omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario          
 and omr.estatusP = 6           
 and om.estado = 1                
   and ex.estado in (1,2)                                                       
   and oma.estado=1          
    Group by o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen), e.codigoUnico, p.nroDocumento,                                  
                o.fechaSolicitud, o.fechaRegistro, o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,                                                  
                omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,o.idProyecto    ,ex.nombre,o.IDEXAMEN    ,o.idordenExamen       , ora.convResultado  , ora.resultado,                                    
                o.conforme,o.motivoNoConforme,                                  
                p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,mc.codificacion, o.codigoExamen, ex.descripcion --,oelr.Estado                  
     ,omr.idLaboratorioDestino    ,ora.idOrdenResultadoAnalito                  
    Order by fechaSolicitud desc                        
    End             
 Else              
 Begin              
  print 'temp4'              
  Select Distinct                 
         o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen) AS NombEstab,               
      e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                                                        
         o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                                                        
         ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,                
         omr.estatusP,                
         P.genero,                                                         
         p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                                                    
               /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                                    
         o.estatusSol,o.idProyecto,                                            
         --estatusSol = case when o.estatusSol = 0 then 'SOLICITA_INGRESO' WHEN o.estatusSol = 1 then 'SOLICITA_OK' WHEN o.estatusSol = 2 then 'SOLICITA_NO' END,                                                        
         /***************************************************************************************/                  
         isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'') Paciente,        
         --dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                                        
         --dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO   ,           
   dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_PENDIENTE,                                                        
           dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,o.idordenexamen,omr.idLaboratorioDestino)EXISTE_VALIDADO,                          
         ex.nombre 'NombreExamen', o.idexamen 'idExamen'          ,o.idordenExamen     , ora.convResultado Resultado  ,    ora.resultado JResultado,                  
         Conforme = CASE WHEN o.conforme = 1 THEN 'RESULTADO CONFORME'ELSE 'NO CONFORME' END ,o.motivoNoConforme                    
   ,mc.codificacion codigoMuestra, o.codigoExamen, ex.descripcion      
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,1) AS ModificaEESSOrigen     
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) AS ModificaResultado         
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,3) AS ModificaPaciente    
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,4) AS ModificaFechaNacimiento  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,5) AS ModificaTipoMuestra  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,6) AS ModificaFechaMuestra  
     , dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,7) AS ModificaFechaRecepcion,
     ora.idOrdenResultadoAnalito
  --, case when dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) = 0 then o.estatusSol else dbo.fNLS_RetornaDatoEstadoLiberacion(o.idOrdenExamen,2) end AS ModificaResultado      
  From #tmp_1 o (nolock)                  
  inner join Examen ex (nolock) on o.idexamen = ex.idexamen       
  inner join UsuarioEnfermedadExamen eu (nolock) on o.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario and eu.idTipo in (2,3)                                           
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = o.idExamen                                                          
  inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento and apu.estado = 1                                                          
  inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                                         
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden  and om.fechaColeccion is not null                                                       
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                                                         
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=o.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                                     
  left join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                                                  
  INNER JOIN OrdenResultadoAnalito ora (nolock) on o.idordenExamen = ora.idordenExamen                                                  
  inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                                         
  inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                                                          
  inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                                                         
  INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino      
  --left join OrdenExamenLiberacionResultado oelr with(nolock) on o.idOrdenExamen = oelr.IdOrdenExamen       
  Where               
    omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdLaboratorioUsuario              
    and om.estado = 1                     
    and ex.estado in (1,2)                  
    and oma.estado = 1                     
  Group by o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,o.idOrdenExamen), e.codigoUnico, p.nroDocumento, o.fechaSolicitud, o.fechaRegistro, o.idPaciente,                                                   
           o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,o.idProyecto                                         
           ,ex.nombre,o.IDEXAMEN  ,o.idordenExamen          , ora.convResultado  , ora.resultado,                                    
           o.conforme,o.motivoNoConforme   ,                     
           p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,              
     mc.codificacion, o.codigoExamen, ex.descripcion --,oelr.Estado                
   ,omr.idLaboratorioDestino       ,ora.idOrdenResultadoAnalito            
  Order by OM.fechaColeccion desc                                                       
 End        
      
End       
Else      
Begin      
 Select  null NombEstab, null CodigoOrden, null nroDocumento, null tipoDocumento, null fechaRegistro, '00000000-0000-0000-0000-000000000000' idOrden, null fechaSolicitud,      
 -99 genero, null fechaNacimiento, null nroOficio, -99 EXISTE_PENDIENTE, -99 EXISTE_VALIDADO, -99 estatusSol, '00000000-0000-0000-0000-000000000000' idExamen,      
 null NombreExamen, '00000000-0000-0000-0000-000000000000' idOrdenExamen, null Resultado, null Conforme, null Paciente, null motivoNoConforme, null codigoMuestra,      
 null codigoExamen, null descripcion, null fechaColeccion, 0 ModificaEESSOrigen, 0 ModificaResultado  , 0 ModificaPaciente,
 0  ModificaFechaNacimiento, 
 0  ModificaTipoMuestra,  
 0  ModificaFechaMuestra, 
 0  ModificaFechaRecepcion,
 '00000000-0000-0000-0000-000000000000' idOrdenResultadoAnalito
End 

sp_helptext fNLS_RetornaDatoEstadoLiberacion


Alter function [dbo].[fNLS_RetornaDatoEstadoLiberacion](@idOrdenExamen uniqueidentifier, @idMotivo int)  
Returns int  
as  
Begin  
 Declare @estado int = 0  
 If @idMotivo > 0  
 Begin  
  select @estado = @idMotivo 
  from OrdenExamenLiberacionResultado  
  where IdOrdenExamen = @idOrdenExamen 
  and   IdMotivo = @idMotivo
  and   estado   = 2
 End  
 Else  
 Begin  
  select @estado = count(1) 
  from OrdenExamenLiberacionResultado  
  where IdOrdenExamen = @idOrdenExamen 
  and Estado > 0  
 End  
Return @estado  
End  


 select *
  from OrdenExamenLiberacionResultado  
  where IdOrdenExamen = '22fbe8ad-f3d6-49de-8347-d8753e9bdfee'
  and IdMotivo = 3


  CREATE function [dbo].[fNLS_RetornaDatoEstadoLiberacion](@idOrdenExamen uniqueidentifier, @idMotivo int)  
Returns int  
as  
Begin  
 Declare @estado int = 0  

  select @estado = Estado 
  from OrdenExamenLiberacionResultado   
  where IdOrdenExamen = @idOrdenExamen 
  and IdMotivo = @idMotivo  

Return @estado  
End




sp_helptext pNLU_UpdateEESSorigenOrden

CREATE PROCEDURE [dbo].[pNLU_UpdateEESSorigenOrden]
(@idOrden uniqueidentifier, @idOrdenExamen uniqueidentifier, @idEstablecimiento int,@idUsuario int)    
as    
--Se registra el historial de la orden    
Insert into HisOrden (idOrden,idEstablecimiento,idProyecto,idPaciente,idAnimal,idCepaBancoSangre,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,    
       estatus,estado,fechaRegistro,idUsuarioRegistro,idSolicitante,tipoO,estadoEdicion,fechaRecepcionRomINS,fechaReevaluacionFicha,idEstablecimientoEnvio)            
Select  idOrden,idEstablecimiento,idProyecto,idPaciente,idAnimal,idCepaBancoSangre,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,    
  estatus,estado,fechaRegistro,idUsuarioRegistro,idSolicitante,tipoO,estadoEdicion,fechaRecepcionRomINS,fechaReevaluacionFicha,idEstablecimientoEnvio      
From Orden     
Where idOrden = @idOrden    
    
--Se genera un nuevo código de Orden    
Declare @codigoOrden varchar(15) = dbo.[Fn_GenerarCodigoPorEstablecimiento](@idEstablecimiento)    
     
--Se realiza el cambio de establecimiento de origen    
update Orden set idEstablecimiento = @idEstablecimiento, codigoOrden = @codigoOrden where idOrden = @idOrden    
    
--Identifica que reporte(s) se descargaron    
Declare @InformeReporte table(id int identity(1,1),idOrdenExamenInforme uniqueidentifier, numeroInforme int, nroSecuencia int)    
insert into @InformeReporte    
select distinct idOrdenExamen,numeroInforme, nrosecuencia from Informe    
where idOrden = @idOrden    
order by numeroInforme desc    
    
Declare @id int = 1, @total int    
set  @total = (select count(1) from @InformeReporte)    
    
While @id <= @total    
Begin    
 Declare @idOrdenExamenInforme uniqueidentifier = (select idOrdenExamenInforme from @InformeReporte where id = @id)    
 Declare @observacion varchar(1000) = (select top 1 observacion from OrdenResultadoAnalito where idOrdenExamen = @idOrdenExamenInforme)    
 Declare @numeroInforme int = (select numeroInforme from @InformeReporte where id = @id)    
 Declare @nroSecuencia int = (select nroSecuencia + 1 from @InformeReporte where id = @id)    
 set @observacion = 'Este informe corregido reemplaza al informe de resultados N° ' + convert(varchar(50),@numeroInforme) +', donde se modificó el lugar de toma de muestra. ' + isnull(@observacion,'')    
     
 update OrdenResultadoAnalito     
 set observacion = @observacion    
 where idOrdenExamen = @idOrdenExamenInforme    
    
 Declare @numero int = (select max(numeroInforme)+1 from Informe)    
 insert into Informe values(@idOrden,@idOrdenExamenInforme,@numero,getdate(),@idUsuario,@nroSecuencia,NULL)    
    
 set @id = @id + 1    
End    
    
update OrdenExamen set estatusSol = 0, fechaEdicion = Getdate(), idUsuarioEdicion = @idUsuario where idOrdenExamen = @idOrdenExamen     
update OrdenExamenLiberacionResultado    
set Estado = 0, FechaCorreccion = getdate(), UsuarioCorreccion = @idUsuario    
where idOrdenExamen = @idOrdenExamen and IdMotivo = 1 and Estado = 2




select * from orden where idOrden = '956698ba-9084-49dd-9c1b-242632ccf46b'
select * from paciente where idPaciente = 'E6DBCA97-0E34-469C-B02B-ADE74F0CE915'
select * from Hispaciente where idPaciente = 'E6DBCA97-0E34-469C-B02B-ADE74F0CE915'


Alter Procedure pNLI_UpdateOrdenPaciente
@idOrden           uniqueidentifier, 
@idOrdenExamen     uniqueidentifier, 
@idOrdenResultado  uniqueidentifier,
@nombre            varchar(100),
@apellidoPaterno   varchar(200),
@apellidoMaterno   varchar(200),
@idUsuario int
As

declare @idPaciente uniqueidentifier

Select top 1 @idPaciente = @idPaciente from Orden where idOrden = @idOrden
--Cargar historial Paciente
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
@idUsuario ,
mcaDatoTutor,
--celular3,
--latitud,
--longitud,
idPais 
from paciente 
where idPaciente = @idPaciente
-- select * from paciente
Update  
    Paciente 
set nombres         = isnull(@nombre,nombres),
    apellidoPaterno = Isnull(@apellidoPaterno,apellidoPaterno),
    apellidoMaterno = Isnull(@apellidoMaterno,apellidoMaterno),
    idUsuarioEdicion = @idUsuario 
where idPaciente    = @idPaciente
--
declare @numeroinformeActual int, @numeroinforme int
----,
Declare @nrosecuencia int = (select Max(nrosecuencia) + 1 from Informe (nolock) where idOrden = @idOrden and idOrdenExamen = @idOrdenExamen)
--
Select @numeroinforme = Max(numeroinforme) + 1 from informe (nolock)
--
select distinct @numeroinformeActual = numeroinforme from Informe (nolock) where idOrden= @idOrden and idOrdenExamen = @idOrdenExamen
-- select * from Informe
Insert into Informe 
select @idOrden,@idOrdenExamen,@numeroinforme,GETDATE(),@idUsuario , @nrosecuencia, null;
--
Update OrdenResultadoAnalito 
set observacion = 'Este informe corregido reemplaza al informe de resultados N° ' + convert(varchar(50),@numeroinformeActual) + ' donde se modificaron datos del paciente.'
where idOrdenResultadoAnalito = @idOrdenResultado





SELECT * FROM ANALITO WHERE NOMBRE LIKE '%PAPILOMA%'
SELECT * from AnalitoOpcionResultado where idAnalito = 'FD1D4C94-60CF-4286-9AD2-66EF14488464'
SELECT * from AnalitoOpcionResultado where idAnalito = 'B02898F7-E366-4289-B5E9-1E41BECE2E21'
'Positivo con genotipo específico de alto riesgo 16'




Update AnalitoOpcionResultado 
set idOpcionParent = '3542', tipo = 3
where idAnalitoOpcionREsultado in (3503,3504,3505,3506,3507)

Update AnalitoOpcionResultado 
set 
idOpcionParent = '3544'
where idAnalitoOpcionREsultado in 
(3525,3526,3527,3528,3529,3530,3531,3532,3533)


select * from AnalitoOpcionResultado where idAnalitoOpcionREsultado  = '532'
Update AnalitoOpcionResultado set idopcionParent = null where idAnalitoOpcionREsultado  = '532'


Update AnalitoOpcionResultado
set 
glosa =  'Positivo con genotipo específico de alto riesgo 26'
where idAnalitoOpcionREsultado = '3508'

select * from AnalitoOpcionResultadoPlataforma where idanalitoOpcionResultado = '3503' 
select * from plataforma


delete AnalitoOpcionResultadoPlataforma   where idanalitoOpcionResultado = '3506' and idPlataforma = 23


Update AnalitoOpcionResultado 
set 
idOpcionParent = '3542'
where idAnalitoOpcionREsultado in 
(3508,3509,3510,3511,3512,3513,3514,3515,3516,3517,3518,3519,3520,3521,3522,3523,
3524,3525,3526,3527,3528,3529,3530,3531,3532,3533)


select glosa = Upper(substring(glosa,9,len(glosa)))
from AnalitoOpcionResultado 
where idOpcionParent = '3542' and estado = 1

Update AnalitoOpcionResultado 
set 
glosa = Upper(substring(glosa,9,len(glosa)))
where idOpcionParent = '3542' and estado = 1

select distinct EstadoEvaluacion from PEEDPanel
select * from PEEDPanel
ALter Table PEEDPanelLaboratorioRecepcion
add NoParticipacion varchar(1000)
add RutaArchivo varchar(500)
 
ALTER TABLE PEEDPanel
DROP COLUMN NoParticipacion;

select * from PEEDPanel WHERE rutaarchivo is not null

Update PEEDPanel set RutaArchivo = ''
select * from PEEDReactivo
select * from PEEDMetodo
select * from PEEDAnalizador
select * from PEEDequipo
select * from PEEDBioquimicaResultado
select * from [dbo].[PEEDAnalito]
select * from PEEDPanelLaboratorioMaterialBioquimica





select 
an.idAnalito,
an.nombreAnalito,  
a.nombreAnalizador,
r.nombreReactivo,
m.nombreMetodo
from PEEDAnalitoReactivoMetodo arm
inner join PEEDReactivo r on arm.idReactivo = r.idReactivo
inner join PEEDAnalizador a on arm.idAnalizador = a.idAnalizador
inner join PEEDMetodo m on arm.idMetodo = m.idMetodo
inner join PEEDAnalito an on arm.idAnalito = an.idAnalito
where 



select * from examen where nombre like '%CD4%'

select count(o.idOrden) 
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden --and oe.idEnfermedad = 1005680        
inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
where 
oe.idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1')
and oe.estatusE = 11 and o.estado > 0 and oe.estado > 0 
and omr.idLaboratorioDestino in (996,23927) 
and year(oe.fechaValidado) = 2022
and not exists(
SELECT '1' FROM OrdenMuestraResultadoRechazo omr2                                             
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
)
and not exists(
SELECT '1' FROM OrdenMuestraRecepcionRechazo omr2                                            
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
)
select * from establecimiento where nombre like '%sexual%'



select * from usuario where apellidopaterno = 'QUISPE'

wquispe@ins.gob.pe



select * from enfermedad where estado = 1
and idEnfermedad  in (1005641,1005643,1005635)



select distinct   oe.estatusE,
o.codigoOrden,mc.codificacion,mc.codigolineal,   
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.Institucion Institucion,              
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,                                                                    
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,      
ed.Establecimiento as EstablecimientoDestino, 
tm.nombre as TipoMuestra,             
ex.nombre nombreExamen, o.fechaRegistro fechahoraRegistroOrden, 
convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
DateName(Month,o.fechaRegistro) fechaMesRegistroOrden,
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,     
convert(varchar(10),om.fechaColeccion,103) fechaColeccion,
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,  
convert(varchar(5),o.horaRecepcionINS,108)  horaRecepcionOrden,                            
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                        
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,     
convert(varchar(10),oe.fechavalidado,103) fechahoravalidado,
DateName(Month,oe.fechavalidado) fechaMesValidado,
convert(varchar(5),oe.fechavalidado,108) as HoraValidado,     
AnalistaAgregaExamen = (select  nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario with (nolock)  where idUsuario= oe.idusuarioAgregaExamen),
FechaAgregaExamen  = convert(varchar(10),oe.fechaAgregaExamen,103),
--(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
-- Then                    
-- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
-- else                    
-- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
-- end) as CriteriosRechazo  ,  
case when oe.estatusE = 11 then 
Replace(RTrim(LTrim(ora.convResultado)),'-','') 
else '' end as convResultado,
 (Case   When (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
When  (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 11 Then 'Resultado Verificado'                    
 --When (Select Count(1)                     
 --   from OrdenMuestraResultadoRechazo d                     
 --   where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
 --    and                    
 --    (Select Count(1)                     
 --   from OrdenMuestraRecepcionRechazo d                     
 --   where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
 --   Then 'Rechazo Laboratorio/Rechazo Rom'                    
  --When (Select Count(1)                     
  --  from OrdenMuestraResultadoRechazo d                     
  --  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  --  Then 'Rechazo Laboratorio'                    
  --When (Select Count(1)                     
  --  from OrdenMuestraRecepcionRechazo d                     
  --  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  --Then 'Rechazo Rom'                
  When omr.conformeP is null Then 'Ingresado por Rom'
  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
  When oe.estatusE=7 Then 'Resultado Pendiente'  
  When oe.estatusE=9 Then 'Rechazo del Verificador'  
  When oe.estatusE=10 Then 'Pendiente de Verificacion' Else ''                   
End) as EstatusResultado  ,oe.estatusE
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden --and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
--inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
--inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
--inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where 
oe.idEnfermedad in (1005641,1005643,1005635)
--and omr.idLaboratorioDestino in(24023, 995)
and o.estado > 0 and oe.estado > 0 

select distinct year(oe.fechaRegistro)
from ordenexamen oe
inner join cv on oe.idOrdenExamen = cv.codigo

select distinct year(oe.fechaRegistro) from ordenexamen oe
inner join cd4 on oe.idOrdenExamen = cd4.codigo


select exef.*, ex.nombre from examen ex
inner join  Enfermedadexamen exef on exef.idexamen = ex.idExamen
where  ex.idExamen = '5C03F9BD-D1D2-4AF1-A409-5644B935FA4E'

exef.idEnfermedad = 1005641
and exef.estado = 1

select * from enfermedad where idEnfermedad= 1005641

select distinct idExamen from ordenExamen where idExamen = '6172268E-7FE5-4542-8CF0-C1ADBCD88AA8'

idenfermedad = 1005641
and 

Update OrdenExamen set 
idEnfermedad = 1005680 where idOrdenExamen in (
'5C03F9BD-D1D2-4AF1-A409-5644B935FA4E'
)

select * from examen where idexamen in (
'5A4A5684-6FF5-48BC-AD05-79C12B66490D',
'928D2283-5D86-4FD3-8984-A8C860BE23AC',
'5BD82B79-8FB7-4A26-B30C-ADD7EA2F2427',
'096E0608-A8F0-4AF6-9B73-BB841655D0B9')

SELECT Resultado,oe.idOrdenExamen,o.idPaciente
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  --and oe.idEnfermedad = 1005680       
--inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen (nolock) where idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2' )
and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
and Year(o.fechaRegistro) = 2022
--and o.idpaciente = '6B791951-80D6-4404-BFCF-040EF242B3DA'
and o.estado > 0 and oe.estado > 0
order by o.idpaciente

select* from orden where idOrden = '6172268E-7FE5-4542-8CF0-C1ADBCD88AA8'

select * from enfermedad where estado = 1
and idEnfermedad  in (1005641,1005643,1005635)



select distinct   oe.estatusE,
o.codigoOrden,mc.codificacion,mc.codigolineal,   
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.Institucion Institucion,              
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,                                                                    
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,      
ed.Establecimiento as EstablecimientoDestino, 
tm.nombre as TipoMuestra,             
ex.nombre nombreExamen, o.fechaRegistro fechahoraRegistroOrden, 
convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
DateName(Month,o.fechaRegistro) fechaMesRegistroOrden,
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,     
convert(varchar(10),om.fechaColeccion,103) fechaColeccion,
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,  
convert(varchar(5),o.horaRecepcionINS,108)  horaRecepcionOrden,                            
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                        
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,     
convert(varchar(10),oe.fechavalidado,103) fechahoravalidado,
DateName(Month,oe.fechavalidado) fechaMesValidado,
convert(varchar(5),oe.fechavalidado,108) as HoraValidado,     
AnalistaAgregaExamen = (select  nombres + ' ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario with (nolock)  where idUsuario= oe.idusuarioAgregaExamen),
FechaAgregaExamen  = convert(varchar(10),oe.fechaAgregaExamen,103),
--(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
-- Then                    
-- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
-- else                    
-- (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                        
--inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
-- WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
-- end) as CriteriosRechazo  ,  
case when oe.estatusE = 11 then 
Replace(RTrim(LTrim(ora.convResultado)),'-','') 
else '' end as convResultado,
 (Case   When (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
When  (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 11 Then 'Resultado Verificado'                    
 --When (Select Count(1)                     
 --   from OrdenMuestraResultadoRechazo d                     
 --   where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
 --    and                    
 --    (Select Count(1)                     
 --   from OrdenMuestraRecepcionRechazo d                     
 --   where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
 --   Then 'Rechazo Laboratorio/Rechazo Rom'                    
  --When (Select Count(1)                     
  --  from OrdenMuestraResultadoRechazo d                     
  --  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  --  Then 'Rechazo Laboratorio'                    
  --When (Select Count(1)                     
  --  from OrdenMuestraRecepcionRechazo d                     
  --  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  --Then 'Rechazo Rom'                
  When omr.conformeP is null Then 'Ingresado por Rom'
  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
  When oe.estatusE=7 Then 'Resultado Pendiente'  
  When oe.estatusE=9 Then 'Rechazo del Verificador'  
  When oe.estatusE=10 Then 'Pendiente de Verificacion' Else ''                   
End) as EstatusResultado  ,oe.estatusE
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden --and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                     
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito x (nolock) where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN EstablecimientoNominal ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
--inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
--inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
--inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where 
oe.idEnfermedad in (1005641,1005643,1005635)
--and omr.idLaboratorioDestino in(24023, 995)
and o.estado > 0 and oe.estado > 0 

select distinct year(oe.fechaRegistro)
from ordenexamen oe
inner join cv on oe.idOrdenExamen = cv.codigo

select distinct year(oe.fechaRegistro) from ordenexamen oe
inner join cd4 on oe.idOrdenExamen = cd4.codigo


select exef.*, ex.nombre from examen ex
inner join  Enfermedadexamen exef on exef.idexamen = ex.idExamen
where
ex.idExamen in  ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1',
'1FA6935A-8EEA-4772-ADDB-177A56AEA70F','9D236239-C1E2-49A0-946A-1A58D578A921','78295781-9BD4-4E1F-888D-23BA8B205897','0562EA1D-3A2F-4A80-B1F5-552D826B22F7',
'D432629C-D876-486A-BBCC-59A562C49ED3','94DAE7F6-D956-41C3-8D0B-74AD24D94553','5A4A5684-6FF5-48BC-AD05-79C12B66490D','E14AA7F9-7AA3-42A6-A305-87E01064AED5',
'67A43177-870D-4DEA-9AF4-8FACAA3384E8','D4C8424B-F44C-4205-AE67-928A28B803E1','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','D7CE6B34-5861-48F7-8F9C-99A262FDC7D5',
'8B4A5E51-6CEA-425F-8789-B2FE7BF7ABE1','53FE349A-44EE-4255-A5F3-B792F9F229DD','45561D2F-AA2D-4CAA-BF4A-DB68DBD9F840','4B146C90-E905-4E7B-B245-DB72E3F9C65F')
order by ex.nombre
and exef.estado = 1 exef.idEnfermedad = 1005641


select * from Enfermedadexamen where idEnfermedad in (1005641,1005643,1005635) and estado = 1 order by 1


449534D1-0F92-46F7-9A14-08A85C9F6DFF
78DD2B6F-21C9-4934-AEDE-4BB60116BDAA
20F6E755-3B07-460E-907F-4ED0EF7E358D


exef.idEnfermedad = 1005641
and exef.estado = 1

select * from enfermedad where idEnfermedad in (1005641,1005643,1005635)

select distinct idExamen from ordenExamen where idEnfermedad = 1005635
select * from ordenexamen where idExamen = '94DAE7F6-D956-41C3-8D0B-74AD24D94553' and idEnfermedad = 1005641
1005635
--Update OrdenExamen set 
--idEnfermedad = 1005635 where idOrdenExamen in ('626EDFBF-B1FD-41F8-87A2-514DC5C3BB99','A2B14167-1F17-4087-A0CE-67E4E2C34A9B')

select * from examen where idexamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1',
'1FA6935A-8EEA-4772-ADDB-177A56AEA70F','9D236239-C1E2-49A0-946A-1A58D578A921','78295781-9BD4-4E1F-888D-23BA8B205897','0562EA1D-3A2F-4A80-B1F5-552D826B22F7',
'D432629C-D876-486A-BBCC-59A562C49ED3','94DAE7F6-D956-41C3-8D0B-74AD24D94553','5A4A5684-6FF5-48BC-AD05-79C12B66490D','E14AA7F9-7AA3-42A6-A305-87E01064AED5',
'67A43177-870D-4DEA-9AF4-8FACAA3384E8','D4C8424B-F44C-4205-AE67-928A28B803E1','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','D7CE6B34-5861-48F7-8F9C-99A262FDC7D5',
'8B4A5E51-6CEA-425F-8789-B2FE7BF7ABE1','53FE349A-44EE-4255-A5F3-B792F9F229DD','45561D2F-AA2D-4CAA-BF4A-DB68DBD9F840','4B146C90-E905-4E7B-B245-DB72E3F9C65F')
and estado = 1
order by descripcion 
1005641	NULL		INFECCIONES POR CITOMEGALOVIRUS
1005643	NULL		HTLV (Virus Linfotrópico Humano)
1005635	19030005	VIH

select * from Orden where idOrden = 'AC69A3A0-1048-433C-86E1-D3D7C45E34BC'

Prueba rápida para Ac de VIH 1 + 2 y Ag p24 VIH1
Prueba rápida para Ac de VIH 1 y 2
Prueba rápida para Ac de VIH 1 y 2
Inmunofluorescencia para Ac de VIH 1
Inmunoblot para Ac de VIH 1 y 2
Inmunofluorescencia para Ac de VIH 1

