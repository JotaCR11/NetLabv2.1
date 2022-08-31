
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

select * from Establecimiento where nombre like '%almenara%' and estado = 1
select distinct idEstablecimiento from UsuarioEstablecimiento where idEstablecimiento in (15869,17436,17441,21757,21758,21759)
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
where ue.idEstablecimiento in (21465)
--and u.idUsuario not in (72,160,190,269)
and ue.estado = 1
and u.estado = 1
order by login



select * from Establecimiento where nombre like '%tumbes%'




Select distinct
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
where ue.idEstablecimiento in (17436)
--and ue.estado = 1
--and u.estado = 1
order by login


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