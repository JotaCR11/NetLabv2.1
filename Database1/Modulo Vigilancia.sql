
SELECT * FROM PROCESOS.AREA
SELECT * FROM PROCESOS.ESTADO
SELECT * FROM PROCESOS.Modulo
SELECT * FROM PROCESOS.USUARIOAREA
SELECT * FROM PROCESOS.FASE
SELECT * FROM PROCESOS.Flujo
SELECT * FROM PROCESOS.FlujoDetalle
SELECT * FROM PROCESOS.Proceso
select * from PROCESOS.ProcesoDetalle
select * from PROCESOS.estado

sp_helptext '[PROCESOS].[ObtenerDatosProceso_Origen]'

sp_helptext '[PROCESOS].[CrearArea]'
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
select *  from Procesos.Vigilancia_FORCNSP_158
drop table  Procesos.Vigilancia_FORCNSP_158
Create Table Procesos.Vigilancia_FORCNSP_158
(
idVigilancia        int identity (1,1) NOT NULL,
idProceso           int NOT NULL,
titulo	            varchar(500),
responsable	        varchar(500),
corresponsables     varchar(max),
antecedentes	    varchar(3000),
justificacion	    varchar(2000),
objetivo_general	varchar(600),
objetivo_especifico	varchar(1000),
ambito_aplicacion	varchar(max),
metodologia	        varchar(max),
recoleccion_datos	varchar(max),
definicion_caso	    varchar(max),
criterio_caso	    varchar(max),
criterio_epidemiologico varchar(max),
criterio_laboratorio varchar(max),
criterio_clinico    varchar(max),
clasificacion_caso	varchar(max),
caso_sospechoso	    varchar(max),
caso_probable	    varchar(max),
caso_confirmado	    varchar(max),
tipo_vigilancia	    varchar(max),
fuente_datos	    varchar(1000),
validacion_datos	varchar(max),
medida_bioseguridad	varchar(max),
analisis_datos	    varchar(max),
interpretacion	    varchar(max),
difusion	        varchar(max),
participacion	    varchar(max),
cronograma	        varchar(max),
presupuesto	        varchar(max),
referencia_bibliografica	varchar(500),
FechaRegistro	            datetime,
UsuarioRegistro	            int,
FechaActualizacion	        datetime,
UsuarioActualizacion        int,
PRIMARY KEY (idVigilancia))



    CREATE procedure [PROCESOS].[CrearArea]  
@NombreArea VARCHAR(50)  
as  
begin  
 insert into PROCESOS.Area(NombreArea, FechaRegistro, UsuarioRegistro  
       , IpRegistro, FechaActualizacion, UsuarioActualizacion, IpActualiacion  
       ,Activo)  
      values(@NombreArea, GETDATE(), 0  
        ,'1.1.1.1', GETDATE(), 0, '1.1.1.1'  
        ,1)  
 return;  
end  
select * from PROCESOS.Area
select * from Procesos.Vigilancia_FORCNSP_158
sp_Vigilancia_FORCNSP_158

Alter Procedure Procesos.sp_Vigilancia_FORCNSP_158(
@titulo     varchar(500),
@idProceso     int,
@responsable     varchar(500),
@corresponsables     varchar(max),
@antecedentes     varchar(3000),
@justificacion     varchar(2000),
@objetivo_general     varchar(600),
@objetivo_especifico     varchar(1000),
@ambito_aplicacion     varchar(max),
@metodologia     varchar(max),
@recoleccion_datos     varchar(max),
@definicion_caso     varchar(max),
@criterio_epidemiologico     varchar(max),
@criterio_laboratorio     varchar(max),
@criterio_clinico     varchar(max),
@clasificacion_caso     varchar(max),
@caso_sospechoso     varchar(max),
@caso_probable     varchar(max),
@caso_confirmado     varchar(max),
@tipo_vigilancia     varchar(max),
@fuente_datos     varchar(1000),
@validacion_datos     varchar(max),
@medida_bioseguridad     varchar(max),
@analisis_datos     varchar(max),
@interpretacion     varchar(max),
@difusion     varchar(max),
@participacion     varchar(max),
@cronograma     varchar(max),
@presupuesto     varchar(max),
@referencia_bibliografica     varchar(500),
@UsuarioRegistro     int)
as
Begin
--
Declare @FechaActual datetime = getdate()
--
insert into 
PROCESOS.Proceso (NombreProceso,idFlujo,Activo,fechaRegistro,UsuarioRegistro, IpRegistro,fechaActualizacion,UsuarioActualizacion,IpActualiacion,Aprobado,Estado)
Values (@titulo,2,1,getdate(),@UsuarioRegistro,'0.0.0.0',getdate(),@UsuarioRegistro,'0.0.0.0',1,1)


Declare @cIdProceso int = (Select max(idProceso) from Procesos.Proceso)

INSERT INTO PROCESOs.ProcesoDetalle
SELECT @cIdProceso,5,NULL,NULL,1,1,GETDATE(),@UsuarioRegistro,'',GETDATE(),@UsuarioRegistro,''
/*
SELECT * FROM PROCESOS.ProcesoDetalle
insert into 
PROCESOS.Proceso (NombreProceso,idFlujo,Activo,fechaRegistro,UsuarioRegistro, IpRegistro,fechaActualizacion,UsuarioActualizacion,IpAcutalizacion,Aprobado,Estado)
Values ('NUEVO',2,1,getdate(),72,'0.0.0.0')
*/


if Exists(select '1' from Procesos.Vigilancia_FORCNSP_158 where idProceso = @cIdProceso)
begin 
 Update Procesos.Vigilancia_FORCNSP_158 set 
        idProceso=@idProceso     ,
        titulo=@titulo     ,
        responsable=@responsable     ,
        corresponsables=@corresponsables     ,
        antecedentes=@antecedentes     ,
        justificacion=@justificacion     ,
        objetivo_general=@objetivo_general     ,
        objetivo_especifico=@objetivo_especifico     ,
        ambito_aplicacion=@ambito_aplicacion     ,
        metodologia=@metodologia     ,
        recoleccion_datos=@recoleccion_datos     ,
        definicion_caso=@definicion_caso     ,
        criterio_epidemiologico=@criterio_epidemiologico     ,
        criterio_laboratorio=@criterio_laboratorio     ,
        criterio_clinico=@criterio_clinico     ,
        clasificacion_caso=@clasificacion_caso     ,
        caso_sospechoso=@caso_sospechoso     ,
        caso_probable=@caso_probable     ,
        caso_confirmado=@caso_confirmado     ,
        tipo_vigilancia=@tipo_vigilancia     ,
        fuente_datos=@fuente_datos     ,
        validacion_datos=@validacion_datos     ,
        medida_bioseguridad=@medida_bioseguridad     ,
        analisis_datos=@analisis_datos     ,
        interpretacion=@interpretacion     ,
        difusion=@difusion     ,
        participacion=@participacion     ,
        cronograma=@cronograma     ,
        presupuesto=@presupuesto     ,
        referencia_bibliografica=@referencia_bibliografica     ,
        FechaActualizacion=@FechaActual,
        UsuarioActualizacion = @UsuarioRegistro
 where idProceso = @cIdProceso
End
else
Begin
    Insert into Procesos.Vigilancia_FORCNSP_158(
    idProceso,titulo,responsable,corresponsables,antecedentes,justificacion,objetivo_general,objetivo_especifico,ambito_aplicacion,metodologia,recoleccion_datos,definicion_caso,
    criterio_epidemiologico, criterio_laboratorio,criterio_clinico,clasificacion_caso,caso_sospechoso,caso_probable,caso_confirmado,tipo_vigilancia,fuente_datos,validacion_datos,medida_bioseguridad,analisis_datos,interpretacion,
    difusion,participacion,cronograma,presupuesto,referencia_bibliografica,FechaRegistro,UsuarioRegistro) 
    values( 
    @cIdProceso,@titulo     ,@responsable     ,@corresponsables     ,@antecedentes     ,@justificacion     ,@objetivo_general     ,@objetivo_especifico     ,@ambito_aplicacion     ,
    @metodologia     ,@recoleccion_datos     ,@definicion_caso     ,@criterio_epidemiologico, @criterio_laboratorio, @criterio_clinico     ,@clasificacion_caso     ,@caso_sospechoso     ,@caso_probable     ,@caso_confirmado     ,
    @tipo_vigilancia     ,@fuente_datos     ,@validacion_datos     ,@medida_bioseguridad     ,@analisis_datos     ,@interpretacion     ,@difusion     ,@participacion     ,
    @cronograma     ,@presupuesto     ,@referencia_bibliografica     ,@FechaActual     ,@UsuarioRegistro)
End

End



select * from procesos.area
select * from procesos.modulo
select * from procesos.fase
select * from PROCESOS.proceso
select * from procesos.procesodetalle where idProcesoDetalle = 12
exec PROCESOS.ObtenerDatosProceso_Origen 9,4,1,'01/01/2020','12/03/2023'

CREATE Procedure [PROCESOS].[ObtenerDatosProceso_Origen](    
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


  SELECT ID, NAME,SURNAME, USERNAME, PASSWORD, ACTIVE FROM PROCESOS.Users


  exec [PROCESOS].[ObtenerAreasPorUsuario] 72

  SP_helptext 'PROCESOS.ObtenerAreasPorUsuario'

alter procedure [PROCESOS].[ObtenerAreasPorUsuario]  
@idUsuario int  
as  
begin  
 Select distinct a.IdArea,  
   a.NombreArea  
 From PROCESOS.Area a with(nolock)  
 Inner Join PROCESOS.UsuarioArea ua with(nolock)  
 on a.IdArea = ua.IdArea  
 Where ua.IdUsuario = @idUsuario  
end  


select * from PROCESOS.UsuarioArea
select *  From PROCESOS.Area

insert into PROCESOS.UsuarioArea
select 72,idArea, getdate(),72,'0.0.0',getdate(),72,'0.0.0'
from PROCESOS.Area where idArea >= 8




exec PROCESOS.ObtenerDatosProceso_Finalizado
alter Procedure [PROCESOS].[ObtenerDatosProceso_Finalizado]    
as    
SELECT distinct p.IdProceso,       
  p.NombreProceso,     
  convert(varchar(10),p.FechaRegistro) FechaRegistroProceso,     
  UsuarioRegistro = 'Juan Jose Muga Rivera'--p.UsuarioRegistro
FROM    PROCESOS.Proceso p INNER JOIN    
        PROCESOS.ProcesoDetalle pd ON p.IdProceso = pd.IdProceso INNER JOIN    
        PROCESOS.Flujo f ON p.IdFlujo = f.IdFlujo INNER JOIN    
        PROCESOS.FlujoDetalle fd ON pd.IdFlujoDetalle = fd.IdFlujoDetalle AND f.IdFlujo = fd.IdFlujo INNER JOIN    
        PROCESOS.Area areaDestino ON fd.IdAreaDestino = areaDestino.IdArea INNER JOIN    
        PROCESOS.Area areaOrigen ON fd.IdAreaOrigen = areaOrigen.IdArea INNER JOIN    
  PROCESOS.Modulo md ON f.IdModulo = md.idModulo   
Where p.Aprobado = 1
and   fd.Orden = (select Max(x.Orden) from PROCESOS.FlujoDetalle x where x.IdFlujoDetalle = pd.IdFlujoDetalle AND x.IdFlujo = fd.IdFlujo)
AND   md.idModulo = 4


select * from Procesos.Proceso where idFlujo = 2


sp_helptext 'PROCESOS.ObtenerAreaRolPorUsuario'

CREATE procedure [PROCESOS].[ObtenerAreaRolPorUsuario]  
@idUsuario int  
as  
begin  
 Select a.IdArea,  
   a.NombreArea,  
   r.IdRol,  
   r.Nombre NombreRol  
 From PROCESOS.UsuarioAreaRol uar with(nolock)  
 inner join PROCESOS.Area a with(nolock)  
 on uar.IdArea = a.IdArea  
 inner join [PROCESOS].[Rol] r with(nolock)  
 on uar.IdRol = r.IdRol  
 Where uar.IdUsuario = 72 
end





sp_helptext 'PROCESOS.ObtenerDatosProceso_Origen'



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
  EstadoProceso = (select nombreEstado from PROCESOS.estado (nolock) where idEstado = p.Estado ),     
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
  --and Exists (
  --select * from Procesos.Vigilancia_FORCNSP_158 where idProceso = p.idProceso
  --)

  SELECT * FROM PROCESOs.ProcesoDetalle
  SELECT * FROM PROCESOs.Proceso
  INSERT INTO PROCESOs.ProcesoDetalle
  SELECT 23,1,NULL,NULL,1,1,GETDATE(),72,'',GETDATE(),72,''

  SELECT * FROM    PROCESOS.Proceso p INNER JOIN    
        PROCESOS.ProcesoDetalle pd ON p.IdProceso = pd.IdProceso INNER JOIN    
        PROCESOS.Flujo f ON p.IdFlujo = f.IdFlujo INNER JOIN    
        PROCESOS.FlujoDetalle fd ON pd.IdFlujoDetalle = fd.IdFlujoDetalle AND f.IdFlujo = fd.IdFlujo INNER JOIN    
        PROCESOS.Area areaDestino ON fd.IdAreaDestino = areaDestino.IdArea INNER JOIN    
        PROCESOS.Area areaOrigen ON fd.IdAreaOrigen = areaOrigen.IdArea INNER JOIN    
        PROCESOS.Modulo md ON f.IdModulo = md.idModulo    
WHERE p.idProceso = 23

Update PROCESOS.ProcesoDetalle set idflujodetalle = 5 where idProcesoDEtalle = 66


sp_helptext 'PROCESOS.obtenerDatosProceso'


/*  
exec [PROCESOS].[ObtenerDatosProceso] 25
*/  
  
CREATE Procedure [PROCESOS].[ObtenerDatosProceso](  
@idProceso int  
)  
as  
SELECT  p.IdProceso,  
  p.IdFlujo,   
  pd.IdFlujoDetalle,  
  fd.IdAreaDestino,   
  (select Nombre from Establecimiento with(nolock) where idEstablecimiento = fd.IdAreaDestino) NombreAreaDestino,  
  fd.IdAreaOrigen,  
  (select Nombre from Establecimiento with(nolock) where idEstablecimiento = fd.IdAreaOrigen) NombreAreaOrigen,  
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
  areaDestino.NombreArea AreaDestino   
FROM    PROCESOS.Proceso p INNER JOIN  
        PROCESOS.ProcesoDetalle pd ON p.IdProceso = pd.IdProceso INNER JOIN  
        PROCESOS.Flujo f ON p.IdFlujo = f.IdFlujo INNER JOIN  
        PROCESOS.FlujoDetalle fd ON pd.IdFlujoDetalle = fd.IdFlujoDetalle AND f.IdFlujo = fd.IdFlujo INNER JOIN  
        PROCESOS.Area areaDestino ON fd.IdAreaDestino = areaDestino.IdArea INNER JOIN  
        PROCESOS.Area areaOrigen ON fd.IdAreaOrigen = areaOrigen.IdArea INNER JOIN  
        PROCESOS.Modulo md ON f.IdModulo = md.idModulo  
    
WHERE   (  
  p.IdProceso = @idProceso  
  --and p.Activo = 1 and pd.Activo = 1  
  )  