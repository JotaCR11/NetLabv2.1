--Rechaazar orden recepcion
select * from orden where idOrden = 'D4DCC929-8307-4885-B92E-76E9DD78C911'
select idOrden from ORden where codigoOrden in('07637AAA908','07637AAA930','07637AAA932','07637AAA944')
select * from ordenexamen where idorden in(
select idOrden  from 
ordenmuestra om 
inner join 
MuestraCodificacion mc on mc.idMuestraCod = om.idMuestraCod
where mc.codificacion in
('05993AACTY','05993AAAKQ'))
----
select * from OrdenMuestraRecepcion
where idOrden in (
Select idOrdenExamen where 
select idOrden from Orden where codigoOrden in ('27295ABE350','27295AAZ457','27295AAZ896','27295ABH171','27295AAA455','27295ABH684','27295ABB100','27295AAS135'))

from Orden
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680   
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
--
update OrdenMuestraRecepcion 
set conformeR = 0 
where idOrdenMuestraRecepcion in (
'9B328A29-D6B1-4C30-9537-F97C77166210','BE6C5FE6-9253-4773-A60B-DC429F5C2F69','DDBB8E5E-2DA5-405B-BE1A-0E61B20D944B','549596C7-3458-4A9D-9B42-5682C556FA3F','E0939D46-33BF-4EC6-A843-968DDE7BFED3','19B4D45B-2D52-4B3A-82B7-6AAD5768B387',
'8BA6D962-77E1-473F-BDE4-CB2DF7C6F5A9')


delete ordenresultadoanalito where idOrdenExamen in 
(
(select idOrdenExamen from ordenexamen where idorden in (select idOrden from 
ordenmuestra om 
inner join 
MuestraCodificacion mc on mc.idMuestraCod = om.idMuestraCod
where mc.codificacion in
('05993AACTY','05993AAAKQ'))))

insert into OrdenMuestraRecepcionRechazo 
select idOrdenMuestraRecepcion,75,1,getdate(),75,null,null
from OrdenMuestraRecepcion 
where idOrdenMuestraRecepcion in (
'9B328A29-D6B1-4C30-9537-F97C77166210','BE6C5FE6-9253-4773-A60B-DC429F5C2F69','DDBB8E5E-2DA5-405B-BE1A-0E61B20D944B','549596C7-3458-4A9D-9B42-5682C556FA3F','E0939D46-33BF-4EC6-A843-968DDE7BFED3','19B4D45B-2D52-4B3A-82B7-6AAD5768B387',
'8BA6D962-77E1-473F-BDE4-CB2DF7C6F5A9')

--FinRechazar
select * from usuario where login like '%chanduvi%'
SELECT * FROM CriterioRechazo




select *
from OrdenMuestraRecepcion 
where idOrden in(select idOrden from 
ordenmuestra om 
inner join 
MuestraCodificacion mc on mc.idMuestraCod = om.idMuestraCod
where mc.codificacion in
('00340AABIT','01231AAEWT'))