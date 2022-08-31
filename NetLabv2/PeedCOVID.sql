/****** Object:  Table [dbo].[PEEDEvaluacion]    Script Date: 19/11/2020 12:21:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PEEDEvaluacion](
	[IdEvaluacion] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [varchar](200) NULL,
	[IdLaboratorioEvaluador] [int] NULL,
	[IdLaboratorioEvaluado] [int] NULL,
	[Ordenamiento] [int] NULL,
	[IdEnfermedad] [int] NULL,
	[Estado] [int] NULL,
	[FechaRegistro] [datetime] NULL,
	[UsuarioRegistro] [int] NULL,
	[FechaEdicion] [datetime] NULL,
	[UsuarioEdicion] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[IdEvaluacion] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PEEDMaterial]    Script Date: 19/11/2020 12:21:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PEEDMaterial](
	[IdMaterial] [int] IDENTITY(1,1) NOT NULL,
	[IdPanel] [int] NOT NULL,
	[NroCodigo] [varchar](100) NULL,
	[EspecieF] [bit] NULL,
	[EspecieV] [bit] NULL,
	[EspecieNegativo] [bit] NULL,
	[EspeciePeso] [decimal](10, 2) NULL,
	[EstadioFS] [bit] NULL,
	[EstadioFA] [bit] NULL,
	[EstadioVS] [bit] NULL,
	[EstadioVA] [bit] NULL,
	[EstadioNegativo] [bit] NULL,
	[EstadioPeso] [decimal](10, 2) NULL,
	[DensidadFA] [int] NULL,
	[DensidadVA] [int] NULL,
	[DensidadPeso] [decimal](10, 2) NULL,
	[Orden] [int] NULL,
	[Estado] [int] NULL,
	[FechaRegistro] [datetime] NULL,
	[UsuarioRegistro] [int] NULL,
	[FechaEdicion] [datetime] NULL,
	[UsuarioEdicion] [int] NULL,
	[EspecieFEvaluado] [bit] NULL,
	[EspecieVEvaluado] [bit] NULL,
	[EspecieNegativoEvaluado] [bit] NULL,
	[EstadioFSEvaluado] [bit] NULL,
	[EstadioFAEvaluado] [bit] NULL,
	[EstadioVSEvaluado] [bit] NULL,
	[EstadioVAEvaluado] [bit] NULL,
	[EstadioNegativoEvaluado] [bit] NULL,
	[DensidadFAEvaluado] [int] NULL,
	[DensidadVAEvaluado] [int] NULL,
	[FechaRegistroEvaluado] [datetime] NULL,
	[UsuarioRegistroEvaluado] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[IdMaterial] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PEEDPanel]    Script Date: 19/11/2020 12:21:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PEEDPanel](
	[IdPanel] [int] IDENTITY(1,1) NOT NULL,
	[IdEvaluacion] [int] NOT NULL,
	[NroCodigo] [varchar](100) NULL,
	[Ordenamiento] [int] NULL,
	[Estado] [int] NULL,
	[FechaRegistro] [datetime] NULL,
	[UsuarioRegistro] [int] NULL,
	[FechaEdicion] [datetime] NULL,
	[UsuarioEdicion] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[IdPanel] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[PEEDMaterial]  WITH CHECK ADD FOREIGN KEY([IdPanel])
REFERENCES [dbo].[PEEDPanel] ([IdPanel])
GO
ALTER TABLE [dbo].[PEEDPanel]  WITH CHECK ADD FOREIGN KEY([IdEvaluacion])
REFERENCES [dbo].[PEEDEvaluacion] ([IdEvaluacion])
GO
----------------------------------------------------------------------------
create table PEEDMaterialCovid
(
idMaterialCovid int IDENTITY(1,1) NOT NULL,
idPanel int NOT NULL,
NroCodigo varchar(100),
Respuesta varchar(100),
Estado	int,
Orden int,
FechaRegistro	datetime,
UsuarioRegistro	int,
FechaEdicion	datetime,
UsuarioEdicion	int,
PRIMARY KEY CLUSTERED 
(
	[idMaterialCovid] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
--------------------------------------


select * from menu
pNLS_LoginUsuario

Insert into Menu
Select 87,'PEED','PEED Menu Padre',NULL,NULL,1,1,getdate(),72,null,null,null
Insert into Menu
select 88,'Configuracion PEED','Configuracion de PEED','/peed/evaluacion',87,2,1,getdate(),72,null,null,null
Insert into Menu
select 89,'Registro PEED','Ingreso de Resultados de de PEED','/peed/RegistroEvaluacion',87,3,1,getdate(),72,null,null,null

--Alter table Rol add idCategoriaUsuario	int
select * from establecimiento where nombre like '%INS%'  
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
select top 2 * from usuario where estatus = 0  
  
  
exec pNLS_LoginUsuario 'mmejia','','' --incorrecto  
select * from usuario where idusuario = 2  
exec pNLS_LoginUsuario2 'test','123' --correcto y caducado, se desactiva  
select * from usuario where idusuario = 2  
exec pNLS_LoginUsuario2 'test','123'  
exec pNLS_LoginUsuario2 'admin','123' --caducado  
  
exec pNLS_LoginUsuario2 'jchavez', ''  
exec pNLS_LoginUsuario2 'jchavez', null  
exec pNLS_LoginUsuario2 'jchavez', 'alianzalima'  
exec pNLS_LoginUsuario2 'jchavez', 'alianza'  
*******************************************************************************/     
ALTER PROCEDURE [dbo].[pNLS_LoginUsuario]      
@login varchar(50),      
@pass varchar(50),    
@ipaddress varchar(50) = ''    
AS      
BEGIN      
 SET NOCOUNT ON          
 Declare @fechaActual datetime  
 select @fechaActual = getdate()  
  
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
 select @IdUsuario = idUsuario, @login = [Login], @idTipoUsuario = idTipoUsuario,  
   @NombreUsuario = apellidoPaterno+' '+apellidoMaterno+' '+nombres ,  
   @Estatus = Estatus, @documentoIdentidad = documentoIdentidad, @iniciales = iniciales,  
   @codigoColegio = codigoColegio, @RNE = RNE, @correo = correo,  
   @estado = estado, @fechaIngreso = fechaIngreso, @tiempoCaducidad = tiempoCaducidad,  
   @cargo = cargo, @telefonoContacto = telefonoContacto, @idProfesion = idProfesion,      
   --@firmadigital = firmadigital,   
   @nombres = nombres, @apellidoPaterno =  apellidoPaterno, @apellidoMaterno = apellidoMaterno,  
   -- para validaciones  
   @contrasenia = contrasenia,  
   @fechaCaducidad = fechaCaducidad,  
   @CategoriasUsuario = 0,  
   @UsuarioCategoriaSeleccionado = 1  
 FROM dbo.Usuario with (nolock) WHERE [Login] = @login  
  
 declare @Respuesta int  
 set @Respuesta = 5 --usuario y pw correcto  
   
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
    set @Respuesta = 3  
   end  
   else if @estado = 1 and @Estatus = 0 and @fechaCaducidad is null --usuario nuevo  
   begin  
    set @Respuesta = 2  
   end  
   else if @estado = 0 and @Estatus = 0 --usuario desactivado  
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
  Select 1 as Respuesta,  0 idUsuario,  '' [Login],  
    ''  NombreUsuario, 0 Estatus,   '' documentoIdentidad,  
    '' nombres,   '' iniciales,  '' codigoColegio,  
    '' RNE,    '' correo,   0 estado,  
    '' fechaIngreso, 0 tiempoCaducidad, '' cargo,  
    '' telefonoContacto,0 idProfesion,  '' nombres,  
    '' apellidoPaterno, '' apellidoMaterno  
    --, CONVERT(VARBINARY(500), 'xxxxxxxxxx') firmadigital       
  RETURN  
 END  
  
 if @Respuesta = 3 and @Estatus = 1 --actualizar usuario caducado  
 begin  
  UPDATE Usuario SET estatus=0 where [Login] = @login  
 end  
 else  
 begin  
  --SELECT @IdUsuario = idUsuario FROM USUARIO (nolock) WHERE estado=1 and estatus in (1,2) and  [Login] = @login and pwdcompare(@pass, contrasenia,0)=1      
  UPDATE Usuario SET fechaUltimoAcceso=@fechaActual where idUsuario =  @IdUsuario     
 end  
  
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
  
    
 end  
  
 select @Respuesta Respuesta, @IdUsuario IdUsuario, @login AS 'login', @idTipoUsuario idTipoUsuario, @NombreUsuario NombreUsuario, @Estatus Estatus,   
   @documentoIdentidad documentoIdentidad, @iniciales iniciales, @codigoColegio codigoColegio, @RNE RNE, @correo correo, @estado estado, @fechaIngreso fechaIngreso, @tiempoCaducidad tiempoCaducidad, @cargo cargo,  
   @telefonoContacto telefonoContacto, @idProfesion idProfesion,      
   --@firmadigital firmadigital,   
   @nombres nombres, @apellidoPaterno apellidoPaterno, @apellidoMaterno apellidoMaterno, @fechaCaducidad fechaCaducidad  
   , @CategoriasUsuario categoriasUsuario -- Randy Gordon  
   , @UsuarioCategoriaSeleccionado UsuarioCategoriaSeleccionado  
END 


pNLS_MenuItemsByUser

EXEC pNLS_MenuItemsByUser 72
/*******************************************************************************  
Descripcion: Devuelve informacion de los permisos del usuario para el menu  
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
ALTER PROCEDURE [dbo].[pNLS_MenuItemsByUser]  
@idUser int  ,
@idCategoriaUsuario int = 1  
AS  
BEGIN  
SET NOCOUNT ON  
  
SELECT DISTINCT  M.* 
FROM Menu M  
INNER JOIN MenuRol MR ON M.idMenu = MR.idMenu   
INNER JOIN Rol R ON MR.idRol = R.idRol  
INNER JOIN UsuarioRol UR ON R.idRol = UR.idRol   
INNER JOIN Usuario U ON UR.idUsuario = U.idUsuario   
WHERE U.idUsuario = @idUser and M.estado = 1 and R.estado = 1 and UR.estado = 1 and MR.estado = 1 --and r.idCategoriaUsuario = 1
order by idMenuPadre, M.orden  
END  


SELECT * FROM ROL  
Update rol set idCategoriaUsuario = 1 

select * from menu
insert into menu
Select 90, 'PEEC Coronavirus',null,null,null,56,1,getdate(),72,null,null,null
select * from rol
Update rol set tipo = 1,idCategoriaUsuario = 2 where idrol = 55
Update Menu set url = '/peed/RegistroEvaluacion/1', idMenuPadre = 90 where idMenu = 76
/Indicador/indexRechazos/6
select * from PEEDEvaluacion

select * from PEEDPanelLaboratorio
select * from PEEDPanel
select * from PEEDPanelLaboratorioMaterialCovid

sp_RENAME 
EXEC sp_RENAME 'PEEDPanelLaboratorioMaterialCovid.IdPanelLaboratorioMaterial' , 'IdPanelLaboratorioMaterialCovid', 'COLUMN'


delete PEEDPanelLaboratorio Where idPanelLaboratorio in(35)

UsuarioRegistroEvaluado
FechaRegistro
UsuarioRegistro
FechaEdicion
UsuarioEdicion
Create Table PEEDPanelLaboratorioMaterialCovid(
IdPanelLaboratorioMaterial int IDENTITY(1,1) NOT NULL, 
IdPanelLaboratorio int NOT NULL,
idMaterialCovid int NOT NULL,
NroCodigo varchar(100) NULL,
Orden int,
Respuesta varchar(100),
FechaRegistroEvaluado datetime,
UsuarioRegistroEvaluado int,
FechaRegistro datetime,
UsuarioRegistro int,
FechaEdicion datetime,
UsuarioEdicion int
)
ALTER TABLE [dbo].[PEEDPanelLaboratorioMaterialCovid]  WITH CHECK ADD FOREIGN KEY([IdMaterialCovid])
REFERENCES [dbo].[PEEDMaterialCovid] ([IdMaterialCovid])
GO
ALTER TABLE [dbo].[PEEDPanelLaboratorioMaterialCovid]  WITH CHECK ADD FOREIGN KEY([IdPanelLaboratorio])
REFERENCES [dbo].[PEEDPanelLaboratorio] ([IdPanelLaboratorio])
GO


select * from establecimiento where idestablecimiento in (23732,23746)
select * from establecimiento where nombre like '%virus%'
select * from establecimiento where nombre like '%synlab%'
select  *from establecimiento where idLaboratorio in (100,110) 
 SELECT e.idEstablecimiento,  
     e.nombre,   
     e.direccion,  
     e.NombreEstablecimiento,   
     e.ubigeo,  
     e.codigoUnico,  
     e.clasificacion,   
     e.idLaboratorio as idLabIns  
 FROM EstablecimientoInfoCache e (nolock)  
 left outer join EstablecimientoRanking r on e.idEstablecimiento = r.idestablecimiento     
 WHERE   
 e.estado = 1   
 and e.idLaboratorio in (0,1,2,100,110)  

  
select * from PEEDEvaluacion
select * from PEEDPanel
select * from PEEDMaterialCovid
select  * from PEEDPanelLaboratorioMaterialCovid  

 Filtros:
 Por Establecimiento:
 usuarios
 codigo muestra
 ordenes reg
 resultados ingresados
 resultados verificados