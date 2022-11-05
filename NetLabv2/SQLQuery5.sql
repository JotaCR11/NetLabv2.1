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