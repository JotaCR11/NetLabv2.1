
Select distinct
login,
documentoIdentidad,
apellidoPaterno,
apellidoMaterno,
nombres,
telefonoContacto,
correo,
tiempoCaducidad,
fechaUltimoAcceso,
fechaCaducidad,
e.nombre 'Establcimiento',
e.codigoUnico

from Usuario u 
inner join 
(select idUsuario, idEstablecimiento 
from UsuarioEstablecimiento where idDisa = 28 and estado = 1) Lm on u.idUsuario = Lm.idUsuario
inner join Establecimiento e on e.idEstablecimiento = Lm.idEstablecimiento
and u.estado = 1
and u.idUsuario not in (72,160,190,269)
order by login


select * from ResultadoMasedCT

select * from Establecimiento where nombre like '%roma%' and estado = 1
select * from UsuarioEstablecimiento where idEstablecimiento in (23796)
select * from usuario where idUsuario in (160,190,269)
select * from orden where idEstablecimiento in (15869,17436,17441,21757,21758,21759)
00023638


Select distinct u.idUsuario,
login,
documentoIdentidad,
apellidoPaterno,
apellidoMaterno,
nombres,
telefonoContacto,
correo,
tiempoCaducidad,
fechaUltimoAcceso,
fechaCaducidad,
e.nombre 'Establcimiento',
e.codigoUnico
from Usuario u 
inner join UsuarioEstablecimiento ue on u.idUsuario = ue.idUsuario
inner join Establecimiento e on e.idEstablecimiento = ue.idEstablecimiento
and u.estado = 1
where ue.idEstablecimiento in (23796)
and u.idUsuario not in (72,160,190,269)
and ue.estado = 1
and u.estado = 1
order by login



select * from Establecimiento where nombre like '%CENTRO MEDICO BLAU%'

23745 = CENTRO MEDICO BLAU



Select distinct u.idUsuario, u.estado,u.estatus,
rol.nombre as Rol,
login,
documentoIdentidad,
apellidoPaterno,
apellidoMaterno,
nombres,
telefonoContacto,
correo,
tiempoCaducidad,
fechaUltimoAcceso,
fechaCaducidad,
e.nombre 'Establcimiento',
e.codigoUnico
from Usuario u 
inner join UsuarioEstablecimiento ue on u.idUsuario = ue.idUsuario
inner join Establecimiento e on e.idEstablecimiento = ue.idEstablecimiento
 and u.idUsuario not in (72,160,190,269)
inner join UsuarioRol urol on u.idUsuario = urol.idUsuario
inner join rol rol on urol.idRol = rol.idrol
where ue.idEstablecimiento in (23736)
and u.idUsuario not in (72,160,190,269)
and ue.estado = 1
and u.estado = 1
and urol.estado = 1
order by login
sp_help ordenExamen
select * from ordenExamen where idUsuarioIngreso = 5686 order by fechaIngreso desc --2022-05-02 00:00:00.000
select * from ordenExamen where idUsuarioValidado = 5686 order by fechaValidado desc --2022-05-02 00:00:00.000
sp_help OrdenMuestraRecepcion
3550
5689
select * from OrdenMuestraRecepcion where usuarioLlegada = 5689 order by fechaRecepcion desc
--por examen


Select distinct
login,
documentoIdentidad,
apellidoPaterno,
apellidoMaterno,
nombres,
telefonoContacto,
correo,
tiempoCaducidad,
fechaUltimoAcceso,
fechaCaducidad,
e.nombre 'Establcimiento',
e.codigoUnico,
Examen = (select nombre from Examen where idExamen = uex.idExamen and nombre like '%sars%' and estado = 1)
from Usuario u 
inner join UsuarioEnfermedadExamen uex on u.idusuario = uex.idUsuario
inner join UsuarioEstablecimiento ue on u.idUsuario = ue.idUsuario
inner join Establecimiento e on e.idEstablecimiento = ue.idEstablecimiento
and u.estado = 1
where ue.idEstablecimiento in (6635)
and u.idUsuario not in (72,160,190,269)
and ue.estado = 1
and u.estado = 1
and uEX.estado = 1
order by login


select * from menu




sp_helptext pINTI_OrdenMaterial2


/**************************************************************************************************************************  
Descripcion:   
Creado por:     
Fecha Creacion:   
**************************************************************************************************************************/    
ALTER PROCEDURE [dbo].[pINTI_OrdenMaterial2]    
@idOrden uniqueidentifier,  
@idMaterial int,  --252  
@idLaboratorio int,    
@idUsuarioRegistro int,    
@idOrdenMuestra uniqueidentifier,  
@idOrdenExamen uniqueidentifier  
AS    
BEGIN      
SET NOCOUNT ON    
--  
DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier , @newIdOrdenMaterial  uniqueidentifier, @fechaActual datetime  
--  
set @fechaActual = getdate();  
--  
SET @newIdOrdenMaterial = NEWID()    
--  
INSERT INTO OrdenMaterial    
(idOrdenMaterial,idOrden,idMaterial,cantidad,idUsuarioRegistro,estatus,idOrdenMuestra,volumenMuestraColectada,    
noPrecisaVolumen,fechaEnvio,horaEnvio,idOrdenExamen,tipo,idlaboratorio)    
VALUES    
(@newIdOrdenMaterial,@idOrden,@idMaterial,1,@idUsuarioRegistro,2,@idOrdenMuestra,1,1,@fechaActual,@fechaActual,@idOrdenExamen,1,@idlaboratorio)  
  
--  
INSERT INTO OrdenExamenOrdenMuestra    
 ([idOrdenExamen],[idOrdenMuestra],[idUsuarioRegistro],[estatus])    
 VALUES    
 (@idOrdenExamen,@idOrdenMuestra,@idUsuarioRegistro,2)    
--  select * from usuario
Update Usuario set fechaUltimoAcceso = getdate() where idUsuario = @idUsuarioRegistro
--
END 

SELECT * FROM USUARIO WHERE login = 'lcontrerasd'
select top 10 * from orden where idUsuarioRegistro = 2517 order by fechaRegistro desc