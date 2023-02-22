/*(apellidoPaterno + ' ' + apellidoMaterno + ' ' + u.nombres) Usuario, SUBSTRING(apellidoPaterno,1,1)  + ' ' + SUBSTRING(apellidoMaterno,1,1) + ' ' + SUBSTRING(u.nombres,1,1),
(select nombre +',' AS 'data()' from Rol r inner join UsuarioRol ur on r.idRol = ur.idRol where ur.idUsuario = u.idUsuario and r.estado = 1 and ur.estado = 1 FOR XML PATH('')) Perfil, 
e.nombre EESS,
ld.glosa Jurisdiccion, convert(varchar(10),u.fechaRegistro,103) FechaCreacion, convert(varchar(10),u.fechaCaducidad,103) FechaCaducidad, u.estado, u.estatus*/
select 
count(u.idUsuario) Total,
month(u.fechaRegistro) Mes
from Usuario u 
--inner join UsuarioEstablecimiento ue on u.idUsuario = ue.idUsuario and ue.estado = 1
--inner join Establecimiento e on ue.idEstablecimiento = e.idEstablecimiento 
--inner join ListaDetalle ld on u.idTipoAcceso = ld.idDetalleLista and idLista = 20
where year(u.fechaRegistro) = '2022' --and u.idUsuarioRegistro = 190
group by month(u.fechaRegistro)
order by month(u.fechaRegistro)
--
/*(apellidoPaterno + ' ' + apellidoMaterno + ' ' + u.nombres) Usuario,SUBSTRING(apellidoPaterno,1,1)  + ' ' + SUBSTRING(apellidoMaterno,1,1) + ' ' + SUBSTRING(u.nombres,1,1),
(select nombre +',' AS 'data()' from Rol r inner join UsuarioRol ur on r.idRol = ur.idRol where ur.idUsuario = u.idUsuario and r.estado = 1 and ur.estado = 1 FOR XML PATH('')) Perfil, 
e.nombre EESS,
ld.glosa Jurisdiccion, convert(varchar(10),u.fechaRegistro,103) FechaCreacion,convert(varchar(10),u.fechaRenovacion,103) fechaRenovacion, convert(varchar(10),u.fechaCaducidad,103) FechaCaducidad*/
select 
count(u.idUsuario),
month(u.fechaRenovacion)
from Usuario u 
--inner join UsuarioEstablecimiento ue on u.idUsuario = ue.idUsuario and ue.estado = 1
--inner join Establecimiento e on ue.idEstablecimiento = e.idEstablecimiento 
--inner join ListaDetalle ld on u.idTipoAcceso = ld.idDetalleLista and idLista = 20
where year(u.fechaRenovacion) = '2022' --and u.idUsuarioEdicion = 190 --and u.idUsuario not in (1,269,72,160,162,190,367,215,2480)
group by month(u.fechaRenovacion)
order by month(u.fechaRenovacion)
