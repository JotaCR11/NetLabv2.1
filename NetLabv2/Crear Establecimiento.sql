select top 1 * from establecimiento where codigoUnico ='00028917'
select *  from establecimiento where nombre like '%PIURA%'
select * from ubigeo where descripcion LIKE '%SAN MIGUEL%'
select * from ubigeo where idUbigeo = '021207'
select * from ubigeo where idUbigeo like '0212%'
select * from ubigeo where idUbigeo like '02%'
150100
select * from disa where nombreDISA like '%callao%'
select * from Institucion
Insert into establecimiento
select 23792,21, '00026028', 'VILLA SALUD','CENTROS MEDICOS ESPECIALIZADOS','150132','CALLE A - ASOC VICTOR RAUL HAYA DE LA TORRE 2 3',
28,0,0,3,'-11.95880708','-76.98639727',1,NULL,	NULL	,NULL	,NULL	,NULL	,1	,getdate(),	NULL,	NULL,	NULL	,2	,null


Update Establecimientoinfocache set Nombre = '00028902 - PREVENTORIO MUNICIPAL DE SALUD- Departamento:Lima Provincia:Lima Distrito:San Miguel' where codigoUnico in ('00028902')


select * from Establecimientoinfocache where codigoUnico in ('00012533','00028902')
select * from Establecimiento where codigoUnico in ('00012533','00028902')
select * from establecimiento where idestablecimiento = 995
select * from Establecimientoinfocache where idestablecimiento = 23845

select MAX(IDESTABLECIMIENTO) from establecimiento where idestablecimiento = 23845
select * from Establecimientoinfocache where idestablecimiento = 23845
 exec ActualizarTablaEstablecimientoRanking
Insert into Establecimientoinfocache
select 23901, 'PREVENTORIO MUNICIPAL DE SALUD- Departamento:Lima Provincia:Lima Distrito:San Miguel','00028902','AVENIDA FEDERICO GALLESE NÚMERO 370 -Departamento:Lima Provincia:Lima Distrito:San Miguel',1,'PREVENTORIO MUNICIPAL DE SALUD',	'CENTROS MEDICOS ESPECIALIZADOS',2	,'150136'

insert into establecimiento (idestablecimiento,codigoinstitucion,codigounico,nombre,clasificacion,ubigeo,direccion,iddisa,idred,idmicrored,idcategoria,latitud,longitud,tipo,estado,fecharegistro,idUsuarioRegistro,idLaboratorio) values
(23901,21,'00029734','SISTEMA DE ATENCIÓN MÓVIL DE URGENCIA CAJAMARCA - SAMU CAJAMARCA','CENTROS MEDICOS ESPECIALIZADOS','060101',
'AVENIDA MARIO URTEAGA NÚMERO 500',24,0,0,null,'-7.154854','-78.513460',1,1,GETDATE(),72,2)

Insert into EstablecimientoInfoCache  
SELECT  
        e.idEstablecimiento,  
        e.codigoUnico + '-'  
        + e.nombre  
        + '- Departamento:' + dbo.fn_GetDepartamentoDescripcionByUbigeo(e.ubigeo)  
        + '- Provincia:'    + dbo.fn_GetProvinciaDescripcionByUbigeo(e.ubigeo)  
        + '- Distrito:'     + dbo.fn_GetDistritoDescripcionByUbigeo(e.ubigeo) nombre,  
e.codigoUnico,  
e.direccion,1, 'VILLA SALUD','CENTROS MEDICOS ESPECIALIZADOS',2, '150132'
FROM vwUsuarioEstablecimiento e (nolock)  
Where e.idEstablecimiento = 23845

select * from ubigeo where descripcion = 'LA MOLINA'
select * from ubigeo where descripcion LIKE '%AYACUCHO%'
select * from disa where nombreDISA like '%ESTE%'
select * from Institucion
SELECT * FROM Establecimiento Where idEstablecimiento = 23845
SELECT LEN ('LABORATORIO DE SALUD PUBLICA Y CONTROL AMBIENTAL DE LA UNIDAD EJECUTORA SALUD SUR AYACUCHO')
--
declare @idestablecimiento int = (select max(idestablecimiento) + 1 from Establecimiento)
--
Insert Into establecimiento (idestablecimiento,codigoinstitucion,codigounico,nombre,clasificacion,ubigeo,direccion,iddisa,idred,
idmicrored,idcategoria,latitud,longitud,tipo,estado,fecharegistro,idUsuarioRegistro,idLaboratorio,ruc) 
values
(@idestablecimiento,12,'LBAMBAYA','LABORATORIO DE SALUD PUBLICA Y CONTROL AMBIENTAL DE LA UNIDAD EJECUTORA SALUD SUR AYACUCHO',' ','050101',
'S/N',4,0,0,0,'','',1,1,GETDATE(),72,2,'')
--
Insert into EstablecimientoInfoCache  
SELECT  
        e.idEstablecimiento,  
        e.codigoUnico + '-'  
        + e.nombre  
        + '- Departamento:' + dbo.fn_GetDepartamentoDescripcionByUbigeo(e.ubigeo)  
        + '- Provincia:'    + dbo.fn_GetProvinciaDescripcionByUbigeo(e.ubigeo)  
        + '- Distrito:'     + dbo.fn_GetDistritoDescripcionByUbigeo(e.ubigeo) nombre,  
e.codigoUnico,  
e.direccion,1, 'LABAMBAYA - LABORATORIO DE SALUD PUBLICA Y CONTROL AMBIENTAL DE LA UNIDAD EJECUTORA SALUD SUR AYACUCHO',' ',2, '050101',NULL,NULL
FROM vwUsuarioEstablecimiento e (nolock)  
Where e.idEstablecimiento = @idestablecimiento

INSERT INTO establecimientoNominal
SELECT  
        e.idEstablecimiento,  
        e.codigoUnico, 
        e.nombre,
		i.nombreInstitucion,
        d.nombreDISA,r.nombreRed,mr.nombreMicroRed,
		dbo.fn_GetDepartamentoDescripcionByUbigeo(e.ubigeo)  
       ,dbo.fn_GetProvinciaDescripcionByUbigeo(e.ubigeo)  
        ,dbo.fn_GetDistritoDescripcionByUbigeo(e.ubigeo)
FROM Establecimiento e (nolock)  
inner join Institucion i on i.codigoInstitucion = e.codigoInstitucion
inner join Disa d (nolock) on e.idDISA = d.idDISA        
inner join Red r (nolock) on e.idRed = r.idred and e.iddisa = r.idDISA        
inner join MicroRed mr (nolock) on e.idMicroRed = mr.idMicroRed and e.iddisa = mr.idDISA and e.idRed = mr.idred        
Where e.idEstablecimiento = @idestablecimiento
--
exec ActualizarTablaEstablecimientoRanking

select * from establecimientoNominal where codigoUnico   = '00027694'
delete establecimientoNominal where codigoUnico   = '00027694'
select * from paciente where nrodocumento = '42208728'


select * from paciente order by nombres where nrodocumento = '42208728'


- Nombre y Apellido:  MANUEL LUIS LOPEZ MAKINO
- Nro. de Documento: 44132400
- Tipo de Documento: DNI
- Profesión: MEDICO OCUPACIONAL
- Nro. de teléfono/Celular: 953960624
- Correo corporativo: mlopez@ins.gob.pe
- Renipress del Establecimiento: USST - OPE - OGA





select * from ubigeo where descripcion = 'SAN JUAN DE MIRAFLORES'
--Update establecimiento set ubigeo = '150103'  where codigoUnico = '00028082'
--delete EstablecimientoInfoCache where codigoUnico = '00028082'

select * from establecimiento where nombre like '%SCORZA%' codigoUnico = '00004372'
Update establecimiento set codigoInstitucion =  17 where codigoUnico = '00028082'

select * from usuario where login = 'sgutierre'
select * from UsuarioEstablecimiento where idUsuario = 160 and idEstablecimiento = 23875

Delete UsuarioEstablecimiento where idUsuario = 160 and idEstablecimiento = 23875 and codigoInstitucion = 12


select * from institucion where codigoInstitucion = 
select * from disa where iddisa =30
17

select * from ExamenEstablecimiento
insert into ExamenEstablecimiento
select idExamen,3517,1,1,1,getdate(),72,null,null
from examen 
where nombre like '%ZIEHL-NEELSEN%'


idExamen
idEstablecimiento
diasEmisionResultado
diasEntregaResultado
estado
fechaRegistro
idUsuarioRegistro
fechaEdicion
idUsuarioEdicion

select * from orden where idestablecimiento = 23934
Update Establecimiento set estado = 0  where idestablecimiento = 23934
Update EstablecimientoInfoCache set estado = 0  where idestablecimiento = 23934
select * from establecimiento where idestablecimiento = 23934