
---------------------------------------------------------------------------------------------
---USUARIOS RENOVADOS / REGISTRADOS
---------------------------------------------------------------------------------------------
select distinct
u.login,
u.fechaRegistro,
u.fechaRenovacion,
enf.nombre,ex.nombre,
ex.idexamen
from usuario u
inner join UsuarioEnfermedadExamen ue on u.idUsuario = ue.idUsuario 
inner join Enfermedad enf on ue.idEnfermedad = enf.idEnfermedad
inner join examen ex on ue.idExamen = ex.idExamen 
where u.fechaRegistro >= '16/11/2020' and u.fechaRegistro <= '30/06/2021'
and ue.estado = 1
and ex.estado = 1
and enf.estado = 1
order by fechaRenovacion

--Renovaciones Covid
select distinct login,enf.nombre,DateName(month,u.fechaRegistro),DateName(year,u.fechaRegistro)
from usuario u
inner join UsuarioEnfermedadExamen ue on u.idUsuario = ue.idUsuario 
inner join Enfermedad enf on ue.idEnfermedad = enf.idEnfermedad
inner join examen ex on ue.idExamen = ex.idExamen 
where convert(date,u.fechaRegistro) >= '16/11/2020' and Convert(date,u.fechaRegistro) <= '30/06/2021'
and ue.estado = 1
and ex.estado = 1
and enf.estado = 1
and u.fechaRenovacion is null
and ex.idExamen in (
'B0CDFEB3-C764-4E2B-ABED-02E103098376',
'C5F591F3-C858-42CA-8CC8-32B42972F13B',
'F9044905-BF2F-43E8-83F3-410E84ED6FF3',
'365F452F-D5A8-4664-9599-53D8034CAA94',
'634DC0F9-D65D-464C-A14B-84CBF33E890D',
'AC902142-398F-4FF3-8D29-B353329F73F4',
'45AAEE5B-6719-402E-8C73-BC4F813A1F7F',
'9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',
'251C748B-FE7A-466C-B7CD-C92BEEB79FB5')
group by u.fechaRegistro,enf.nombre

select distinct login,enf.nombre,DateName(month,u.fechaRegistro),DateName(year,u.fechaRegistro)
from usuario u
inner join UsuarioEnfermedadExamen ue on u.idUsuario = ue.idUsuario 
inner join Enfermedad enf on ue.idEnfermedad = enf.idEnfermedad
inner join examen ex on ue.idExamen = ex.idExamen 
where convert(date,u.fechaRegistro) >= '16/11/2020' and Convert(date,u.fechaRegistro) <= '30/06/2021'
and ue.estado = 1
and ex.estado = 1
and enf.estado = 1
and u.fechaRenovacion is null
and ex.idExamen not in (
'B0CDFEB3-C764-4E2B-ABED-02E103098376',
'C5F591F3-C858-42CA-8CC8-32B42972F13B',
'F9044905-BF2F-43E8-83F3-410E84ED6FF3',
'365F452F-D5A8-4664-9599-53D8034CAA94',
'634DC0F9-D65D-464C-A14B-84CBF33E890D',
'AC902142-398F-4FF3-8D29-B353329F73F4',
'45AAEE5B-6719-402E-8C73-BC4F813A1F7F',
'9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',
'251C748B-FE7A-466C-B7CD-C92BEEB79FB5')

--Registro Usuarios
select distinct login,enf.nombre,DateName(month,u.fechaRegistro),DateName(year,u.fechaRegistro)
from usuario u
inner join UsuarioEnfermedadExamen ue on u.idUsuario = ue.idUsuario 
inner join Enfermedad enf on ue.idEnfermedad = enf.idEnfermedad
inner join examen ex on ue.idExamen = ex.idExamen 
where convert(date,u.fechaRegistro) >= '16/11/2020' and Convert(date,u.fechaRegistro) <= '30/06/2021'
and ue.estado = 1
and ex.estado = 1
and enf.estado = 1
and u.fechaRenovacion is null
and ex.idExamen in (
'B0CDFEB3-C764-4E2B-ABED-02E103098376',
'C5F591F3-C858-42CA-8CC8-32B42972F13B',
'F9044905-BF2F-43E8-83F3-410E84ED6FF3',
'365F452F-D5A8-4664-9599-53D8034CAA94',
'634DC0F9-D65D-464C-A14B-84CBF33E890D',
'AC902142-398F-4FF3-8D29-B353329F73F4',
'45AAEE5B-6719-402E-8C73-BC4F813A1F7F',
'9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',
'251C748B-FE7A-466C-B7CD-C92BEEB79FB5')

---------------------------------------------------------------------------------------------
---INFORMES IMPORESOS
---------------------------------------------------------------------------------------------

SELECT count(numeroInforme),enf.nombre,DateName(month,i.fechaImpresion)Mes,DateName(year,i.fechaImpresion)
FROM Informe i
inner join OrdenExamen oe on i.idOrdenExamen = oe.idOrdenExamen
inner join EnfermedadExamen ee on oe.idExamen = ee.idExamen
inner join Enfermedad enf on ee.idEnfermedad = enf.idEnfermedad
where 
convert(date,i.fechaImpresion) >= '16/11/2020' and Convert(date,i.fechaImpresion) <= '30/06/2021'
and oe.idExamen not in ('B0CDFEB3-C764-4E2B-ABED-02E103098376','C5F591F3-C858-42CA-8CC8-32B42972F13B','F9044905-BF2F-43E8-83F3-410E84ED6FF3','365F452F-D5A8-4664-9599-53D8034CAA94','634DC0F9-D65D-464C-A14B-84CBF33E890D',
'AC902142-398F-4FF3-8D29-B353329F73F4','45AAEE5B-6719-402E-8C73-BC4F813A1F7F','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','251C748B-FE7A-466C-B7CD-C92BEEB79FB5')
and ee.estado = 1
group by enf.nombre,DateName(month,i.fechaImpresion),DateName(year,i.fechaImpresion),
enf.nombre
order by DateName(year,i.fechaImpresion),DateName(month,i.fechaImpresion)

SELECT *
FROM Informe i
inner join OrdenExamen oe on i.idOrdenExamen = oe.idOrdenExamen
inner join EnfermedadExamen ee on oe.idExamen = ee.idExamen
inner join Enfermedad enf on ee.idEnfermedad = enf.idEnfermedad
where 
convert(date,i.fechaImpresion) >= '16/11/2020' and Convert(date,i.fechaImpresion) <= '30/06/2021'
and oe.idExamen not in ('B0CDFEB3-C764-4E2B-ABED-02E103098376','C5F591F3-C858-42CA-8CC8-32B42972F13B','F9044905-BF2F-43E8-83F3-410E84ED6FF3','365F452F-D5A8-4664-9599-53D8034CAA94','634DC0F9-D65D-464C-A14B-84CBF33E890D',
'AC902142-398F-4FF3-8D29-B353329F73F4','45AAEE5B-6719-402E-8C73-BC4F813A1F7F','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','251C748B-FE7A-466C-B7CD-C92BEEB79FB5')
and enf.nombre = 'INFECCION POR NUEVO CORONAVIRUS (2019-NCOV)'
and ee.estado = 1
order by DateName(month,i.fechaImpresion)

select * from ordenexamen where idordenexamen = 'ca4ebb17-033f-490f-9913-05ad4143bbc0'
select * from examen where idexamen = '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667'
select * from EnfermedadExamen where idexamen = '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667'
---------------------------------------------------------------------------------------------
--- CORREOS ENVIADOS A SOLICITANTES POR RESULTADO VERIFICADO
---------------------------------------------------------------------------------------------

SELECT count(codigoOrden),enf.nombre,DateName(month,oe.fechaValidado)Mes,DateName(year,oe.fechaValidado)
FROM 
Orden o 
inner join OrdenExamen oe on o.idOrden = oe.idOrden
inner join EnfermedadExamen ee on oe.idExamen = ee.idExamen
inner join Enfermedad enf on ee.idEnfermedad = enf.idEnfermedad
inner join Solicitante s on o.solicitante = s.IdSolicitnte
where correo is not null and 
convert(date,oe.fechaValidado) >= '16/11/2020' and Convert(date,oe.fechaValidado) <= '30/06/2021'
and oe.idExamen in ('B0CDFEB3-C764-4E2B-ABED-02E103098376','C5F591F3-C858-42CA-8CC8-32B42972F13B','F9044905-BF2F-43E8-83F3-410E84ED6FF3','365F452F-D5A8-4664-9599-53D8034CAA94','634DC0F9-D65D-464C-A14B-84CBF33E890D',
'AC902142-398F-4FF3-8D29-B353329F73F4','45AAEE5B-6719-402E-8C73-BC4F813A1F7F','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','251C748B-FE7A-466C-B7CD-C92BEEB79FB5')
and ee.estado = 1
group by enf.nombre,DateName(month,oe.fechaValidado),DateName(year,oe.fechaValidado),
enf.nombre
order by DateName(year,oe.fechaValidado),DateName(month,oe.fechaValidado)