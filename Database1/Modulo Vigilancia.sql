
SELECT * FROM PROCESOS.AREA
SELECT * FROM PROCESOS.ESTADO
SELECT * FROM PROCESOS.Modulo
SELECT * FROM PROCESOS.USUARIOAREA
SELECT * FROM PROCESOS.FASE
SELECT * FROM PROCESOS.Flujo
SELECT * FROM PROCESOS.FlujoDetalle
SELECT * FROM PROCESOS.Proceso
select * from  PROCESOS.ProcesoDetalle
select * from  PROCESOS.estado
sp_helptext '[PROCESOS].[ObtenerDatosProceso_Origen]'


Alter Procedure [PROCESOS].[ObtenerDatosProceso_Origen](  
@idArea int ,  
@idModulo int,  
@idFase int,  
@fechaDesde datetime,  
@fechaHasta datetime  
)  
as  
SELECT  p.IdProceso,  
  p.IdFlujo,   
  pd.IdFlujoDetalle,  
  fd.IdAreaDestino,   
  fd.IdAreaOrigen,   
  pd.IdProcesoDetalle,  
  p.NombreProceso,   
  p.FechaRegistro FechaRegistroProceso,   
  p.UsuarioRegistro,   
  pd.ObservacionMensaje,   
        pd.ObservacionRuta,   
  EstadoProceso = (select nombreEstado from PROCESOS.estado (nolock) where idEstado = pd.Estado ),   
  pd.FechaRegistro AS fechaRegistroProcesoDetalle,   
  pd.UsuarioRegistro AS UsuarioRegistroProcesoDetalle,   
  fd.Orden nroOrdenFlujoDetalle,          
  areaOrigen.NombreArea AreaOrigen,   
  areaDestino.NombreArea AreaDestino,  
  p.Aprobado,  
  p.IdProcesoPadre,  
  p.Estado  
FROM    PROCESOS.Proceso p INNER JOIN  
        PROCESOS.ProcesoDetalle pd ON p.IdProceso = pd.IdProceso INNER JOIN  
        PROCESOS.Flujo f ON p.IdFlujo = f.IdFlujo INNER JOIN  
        PROCESOS.FlujoDetalle fd ON pd.IdFlujoDetalle = fd.IdFlujoDetalle AND f.IdFlujo = fd.IdFlujo INNER JOIN  
        PROCESOS.Area areaDestino ON fd.IdAreaDestino = areaDestino.IdArea INNER JOIN  
        PROCESOS.Area areaOrigen ON fd.IdAreaOrigen = areaOrigen.IdArea INNER JOIN  
  PROCESOS.Modulo md ON f.IdModulo = md.idModulo  
    
WHERE   (  
  --p.Activo = 1 and pd.Activo = 1  
  --and   
  fd.IdAreaOrigen = @idArea  
  and f.idModulo = @idModulo  
  and f.idFase= @idFase  
  and p.FechaRegistro between @fechaDesde and @fechaHasta +1  
  --and  
  --((p.Aprobado is null and p.IdProcesoPadre is not null)  
  --or p.IdProcesoPadre is null)  
  )  




  
SELECT  p.IdProceso,  
  p.IdFlujo,   
  pd.IdFlujoDetalle,  
  fd.IdAreaDestino,   
  fd.IdAreaOrigen,   
  pd.IdProcesoDetalle,  
  p.NombreProceso,   
  p.FechaRegistro FechaRegistroProceso,   
  p.UsuarioRegistro,   
  pd.ObservacionMensaje,   
        pd.ObservacionRuta,   
  EstadoProceso = (select nombreEstado from estado where idEstado = pd.Estado ),   
  pd.FechaRegistro AS fechaRegistroProcesoDetalle,   
  pd.UsuarioRegistro AS UsuarioRegistroProcesoDetalle,   
  fd.Orden nroOrdenFlujoDetalle,          
  areaOrigen.NombreArea AreaOrigen,   
  areaDestino.NombreArea AreaDestino,  
  p.Aprobado,  
  p.IdProcesoPadre,  
  p.Estado  
FROM    PROCESOS.Proceso p INNER JOIN  
        PROCESOS.ProcesoDetalle pd ON p.IdProceso = pd.IdProceso INNER JOIN  
        PROCESOS.Flujo f ON p.IdFlujo = f.IdFlujo INNER JOIN  
        PROCESOS.FlujoDetalle fd ON pd.IdFlujoDetalle = fd.IdFlujoDetalle AND f.IdFlujo = fd.IdFlujo INNER JOIN  
        PROCESOS.Area areaDestino ON fd.IdAreaDestino = areaDestino.IdArea INNER JOIN  
        PROCESOS.Area areaOrigen ON fd.IdAreaOrigen = areaOrigen.IdArea INNER JOIN  
  PROCESOS.Modulo md ON f.IdModulo = md.idModulo  
    
WHERE   (  
  --p.Activo = 1 and pd.Activo = 1  
  --and   
  fd.IdAreaOrigen = 1  
  and f.idModulo = 4  
  and f.idFase= 1  )