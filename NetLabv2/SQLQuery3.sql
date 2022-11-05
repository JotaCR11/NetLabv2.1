select * from menu where idMenu = 59
select * from menu where idMenu = 63
select * from menu where idMenuPadre = 63
select * from ExamenAgrupado
select * from examen where idExamen = '2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1'
select * from examen where nombre like '%Inmunoblot%'
Update Examen set idExamenAgrupado = 21 where idExamen = '2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1'
Update Menu set nombre = 'VIH' where idMenu = 63
insert into ExamenAgrupado select 21,'Inmunoblot para Ac de VIH 1 y 2', 1,null
insert into menu select 158,'Inmunoblot para Ac de VIH 1 y 2',null,'/Indicador/index/21',63,54,1,getdate(),72,null,null,null
select * from ordenexamen where idExamen = '2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1'
select distinct idUsuarioValidado from ordenexamen where idExamen = '2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1'
select * from usuario where idUsuario = 158
Update Examen set idExamenAgrupado = 22 where idExamen = 'D432629C-D876-486A-BBCC-59A562C49ED3'
select * from examen where nombre like '%Inmunofluorescencia%'
Update Menu set nombre = 'VIH' where idMenu = 63
insert into ExamenAgrupado select 22,'Inmunofluorescencia para Ac de VIH 1', 1,null
insert into menu select 159,'Inmunofluorescencia para Ac de VIH 1',null,'/Indicador/index/22',63,55,1,getdate(),72,null,null,null


sp_helptext pNLS_OportunidadResultadoLabINS


--



--exec pNLS_OportunidadResultadoLabINS '01/01/2020','01/12/2020',19                     
--revisar el count(1) no sirve para todos...                 
--5A4A5684-6FF5-48BC-AD05-79C12B66490D                
--select * from examenagrupado                
--select * from examen where idExamenAgrupado = 17    
--exec pNLS_OportunidadResultadoLabINS '01-08-2022','05-08-2022',13              
CREATE Procedure pNLS_OportunidadResultadoLabINS                            
@fechaini datetime,                            
@fechafin datetime,                            
@idExamenAgrupado int                           
As                            
Begin                            
--                            
Declare @nroDiasEntrega int                             
Declare @idLaboratorio int                            
                        
Select distinct @idLaboratorio = ee.idestablecimiento                            
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                          
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS' and e.estado = 1                       
where idExamenAgrupado = @idExamenAgrupado              
                          
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado                         
from ExamenEstablecimiento ee                            
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                            
where idEstablecimiento =  @idLaboratorio                            
and idExamenAgrupado =   @idExamenAgrupado                       
                    
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                   
if @idExamenAgrupado = 13                
Begin                
--        
set @nroDiasEntrega = 20        
--        
Insert into @Indicador                            
select                             
(select Count(1)                            
from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                             
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado                        
and oe.idExamenMetodo = 556                
  and oe.estado > 0                
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            
sum(o.Oportuno)                            
from (                            
    select  oe.idOrden,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                           
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden             
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                   
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                  
 and ex.idExamenAgrupado = @idExamenAgrupado                                   
 and oe.idExamenMetodo = 556                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                            
 Group by oe.idOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                            
 union all                            
 select  oe.idOrden,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idExamenMetodo = 556                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                            
 Group by oe.idOrden,ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                            
 union all                            
 select  oe.idOrden,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                  
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                         
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamenMetodo = 556                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null                    
 and oe.estado > 0                
 Group by oe.idOrden,ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                            
) O                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes                  
--                
End                
else              
If @idExamenAgrupado = 14                
Begin              
--                
Insert into @Indicador                            
select                             
(select Count(1)                            
from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                             
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado                        
and oe.idExamenMetodo = 550                
  and oe.estado > 0                
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            sum(o.Oportuno)                            
from (                            
    select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,               
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                                
 and oe.idExamenMetodo = 550                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                            
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                            
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                            
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3             
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idExamenMetodo = 550                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                            
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                        
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                  
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamenMetodo = 550                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null                    
 and oe.estado > 0                
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                            
) O                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes                  
--              
End              
else        
If @idExamenAgrupado = 17              
Begin                
set @nroDiasEntrega = 5;              
set @idLaboratorio = 995;              
declare @idExamen uniqueidentifier               
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'           
print @idExamenAgrupado              
print @nroDiasEntrega              
print @idLaboratorio          
/*        
select * from examen where idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'        
Select * from usuario where idUsuario in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 995 and estado = 1)     
Select distinct  ee.idestablecimiento , e.nombre                
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                          
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                        
where idExamenAgrupado = 17      
*/    
Insert into @Indicador                            
select                             
(select Count(1)                            
from Orden o1 (nolock)               
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.estado > 0 -- and o1.estado > 1              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
--and ex.idExamenAgrupado = @idExamenAgrupado                   
and oe.idExamen = @idExamen              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            
sum(o.Oportuno)                            
from (                            
    select  --ex.idExamenAgrupado,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
 --and ex.idExamenAgrupado = @idExamenAgrupado       
 and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito f where f.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)                 
 and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                                  
 union all            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 --and ex.idExamenAgrupado = @idExamenAgrupado         
 and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito f where f.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)                            
 and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                                        
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                  
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 --and ex.idExamenAgrupado = @idExamenAgrupado      
 and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito f where f.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)                                       
 and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null                                      
) O                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes                            
--                 
End              
else          
if @idExamenAgrupado = 19          
Begin          
--          
          
set @nroDiasEntrega = 5          
set @idLaboratorio = 995          
--            
Insert into @Indicador                          
select                           
(select Count(1)                    
from OrdenExamen oe (nolock)               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                       
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and                      
  oe.estatusE = 11                          
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                       
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995))              
),                          
o.Mes2,                          
o.Anio,                          
o.Mes,                          
sum(o.Oportuno)                          
from (                          
     select o.codigoOrden,                         
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                     
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno              
  from Orden o (nolock)              
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                 
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen               
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
  where oe.estatusE = 11               
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)      
  and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito f where f.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)                         
  and ex.idExamenAgrupado = 19                          
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995))                
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))               
) o                          
where Oportuno is not null and Oportuno >= 0                          
Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes                          
--                
End          
else          
Begin               
PRINT '0'              
Insert into @Indicador                            
select                             
(select Count(1)                            
from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.estado > 0                
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado                   
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            
sum(o.Oportuno)                            
from (                            
    select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                     and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.estado > 0                
 and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito f where f.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)                 
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                            
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                            
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3               
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.estado > 0                
 and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito f where f.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)                 
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                            
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                            
 union all                            
 select  --ex.idExamenAgrupado,                   
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                   
  Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                  
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                            
 and oe.estado > 0                
 and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito f where f.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)                 
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null                            
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                            
) O                            
where Oportuno is not null and Oportuno >= 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes                            
--                 
End               
--select * from @Indicador                
--              
--              
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                            
from @Indicador                    
--Select *              
--from @Indicador                
--                           
End




sp_helptext pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert


/*******************************************************************************                                      
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                              
Creado por: Juan Muga.                            
Fecha Creacion: 28/06/2019                                
select * from examen where descripcion like '%xpert%'            
select * from ordenexamen where idexamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'             
*******************************************************************************/                            
exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert        '00R16ACXXS','C5F591F3-C858-42CA-8CC8-32B42972F13B'                 
CREATE Procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert]                            
@codigoExamen VARCHAR(100),                  
@idExamen varchar(100)                    
AS                                      
BEGIN                              
--      
select oe2.idOrden,idOrdenExamen,codigoExamen,estatusE,idExamen into #tmp_OrdenExamen  
from ordenexamen oe2 (nolock)                 
inner join OrdenMuestra (nolock) om2 on om2.idOrden = oe2.idOrden  
inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod               
where oe2.idexamen = @idExamen and (oe2.codigoExamen = @codigoExamen or mc2.codificacion = @codigoExamen )and oe2.estatusE = 7  
  
  
  
--select idOrdenExamen,codigoExamen,estatusE,idExamen   
--from ordenexamen oe2 (nolock)                 
--inner join OrdenMuestra (nolock) om2 on om2.idOrden = oe2.idOrden  
--inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod               
--where oe2.idexamen = '' and oe2.codigoExamen = '' and oe2.estatusE = 7 or mc2.codificacion = ''  
  
  
--                 
declare @maxfec datetime = (select max(ora2.fechaRegistro)   
      from #tmp_OrdenExamen (nolock) oe2                      
      inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen)             
        
  
select DISTINCT oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado                     
from #tmp_OrdenExamen (nolock) oe                          
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen                            
inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden               
inner join OrdenExamenOrdenMuestra (nolock) oexom on oe.idOrdenExamen = oexom.idOrdenExamen            
inner join OrdenMuestra (nolock) om on om.idOrdenMuestra = oexom.idOrdenMuestra                      
inner join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod              
where (oe.codigoExamen =  @codigoExamen            
   or mc.codificacion =  @codigoExamen)                
and oe.idExamen = @idExamen                 
and ora.estado = 1                       
--and ora.resultado is null                
and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)                
--and (omr.idUsuarioValidarMuestra in (111,1299,1300))         
and ora.fechaRegistro = @maxfec              
End


Update OrdenExamen set estatusE = 7, idUsuarioIngreso = null, ingresado = null,idExamenMetodo = null,fechaIngreso = null where codigoExamen in ('00R16ACXXR','00R16ACXXT','00R16ACXXU','00R16ACXXS')
sp_helptext pNLI_ResultadoMasedCT
select * from ApiSimedParametroHis order by id

Create table FluoroforoCt
(id int identity(1,1),
codigo varchar(20),
FAM varchar(20),Cy5 varchar(20),Quasar_705 varchar(20),Cal_Red_610 varchar(20),HEX varchar(20),Texas_Red varchar(20),SYBR varchar(20),TET varchar(20),CALORANGE_560 varchar(20),CALGOLD_540 varchar(20),VIC varchar(20),ROX varchar(20),TEX615 varchar(20),QUASAR_670 varchar(20),Cy5_5 varchar(20), analizador varchar(20)
)
-- =============================================  
-- Author:      Juan Muga  
-- Create Date: 21-10-2022 
-- Description: Registro de CT   
-- =============================================  
CREATE Procedure pNLI_FluoroforoCt  
(  
@codigo varchar(12),  
@FAM varchar(10),  
@Cy5 varchar(10),  
@Quasar_705 varchar(10),  
@Cal_Red_610 varchar(10),  
@HEX varchar(10),  
@Texas_Red varchar(10),  
@SYBR varchar(10),  
@TET varchar(10),  
@CALORANGE_560 varchar(10),  
@CALGOLD_540 varchar(10),  
@VIC varchar(10),  
@ROX varchar(10),  
@TEX615 varchar(10),  
@QUASAR_670 varchar(10),  
@Cy5_5 varchar(10)  ,
@analizador varchar(20)
)  
AS  
Begin  
--  sp_help ResultadoMasedCT
SET NOCOUNT ON  
--  
if Not Exists(select '1' from FluoroforoCt where codigo = @codigo)  
Begin  
 Insert into FluoroforoCt  
 (codigo,FAM,Cy5,Quasar_705,Cal_Red_610,HEX,Texas_Red,SYBR,TET,CALORANGE_560,CALGOLD_540,VIC,ROX,TEX615,QUASAR_670,Cy5_5, analizador)  
 values( @codigo,  
   @FAM,  
   @Cy5,  
   @Quasar_705,  
   @Cal_Red_610,  
   @HEX,  
   @Texas_Red,  
   @SYBR,  
   @TET,  
   @CALORANGE_560,  
   @CALGOLD_540,  
   @VIC,  
   @ROX,  
   @TEX615,  
   @QUASAR_670,  
   @Cy5_5,@analizador)  
End  
--  
End

sp_helptext pNLU_UpdateEESSorigenOrden
CREATE PROCEDURE [dbo].[pNLU_UpdateEESSorigenOrden]  
@idOrden uniqueidentifier,  
@idOrdenExamen uniqueidentifier,  
@idEstablecimiento int,  
@idUsuario int  
as  
--Se registra el historial de la orden  
Insert into HisOrden (idOrden,idEstablecimiento,idProyecto,idPaciente,idAnimal,idCepaBancoSangre,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,  
       estatus,estado,fechaRegistro,idUsuarioRegistro,idSolicitante,tipoO,estadoEdicion,fechaRecepcionRomINS,fechaReevaluacionFicha,idEstablecimientoEnvio)          
Select  idOrden,idEstablecimiento,idProyecto,idPaciente,idAnimal,idCepaBancoSangre,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,  
  estatus,estado,fechaRegistro,idUsuarioRegistro,idSolicitante,tipoO,estadoEdicion,fechaRecepcionRomINS,fechaReevaluacionFicha,idEstablecimientoEnvio    
From Orden   
Where idOrden = @idOrden  
  
--Se genera un nuevo código de Orden  
Declare @codigoOrden varchar(15) = dbo.[Fn_GenerarCodigoPorEstablecimiento](@idEstablecimiento)  
   
--Se realiza el cambio de establecimiento de origen  
update Orden set idEstablecimiento = @idEstablecimiento, codigoOrden = @codigoOrden where idOrden = @idOrden  
  
--Identifica que reporte(s) se descargaron  
Declare @InformeReporte table(id int identity(1,1),idOrdenExamenInforme uniqueidentifier, numeroInforme int, nroSecuencia int)  
insert into @InformeReporte  
select distinct idOrdenExamen,numeroInforme, nrosecuencia from Informe  
where idOrden = @idOrden  
order by numeroInforme desc  
  
Declare @id int = 1, @total int  
set  @total = (select count(1) from @InformeReporte)  
  
While @id <= @total  
Begin  
 Declare @idOrdenExamenInforme uniqueidentifier = (select idOrdenExamenInforme from @InformeReporte where id = @id)  
 Declare @observacion varchar(1000) = (select top 1 observacion from OrdenResultadoAnalito where idOrdenExamen = @idOrdenExamenInforme)  
 Declare @numeroInforme int = (select numeroInforme from @InformeReporte where id = @id)  
 Declare @nroSecuencia int = (select nroSecuencia + 1 from @InformeReporte where id = @id)  
 set @observacion = 'Este informe corregido reemplaza al informe de resultados N° ' + convert(varchar(50),@numeroInforme) 
 +', donde se modificó el lugar de toma de muestra. ' + @observacion  
   


select *
from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA'

 update OrdenResultadoAnalito   
 set observacion = @observacion  
 where idOrdenExamen = @idOrdenExamenInforme  
  
 Declare @numero int = (select max(numeroInforme)+1 from Informe)  
 insert into Informe values(@idOrden,@idOrdenExamenInforme,@numero,getdate(),@idUsuario,@nroSecuencia,NULL)  
  
 set @id = @id + 1  
End  
  
update OrdenExamen set estatusSol = 0, fechaEdicion = Getdate(), idUsuarioEdicion = @idUsuario where idOrdenExamen = @idOrdenExamen   
update OrdenExamenLiberacionResultado  
set Estado = 0, FechaCorreccion = getdate(), UsuarioCorreccion = @idUsuario  
where idOrdenExamen = @idOrdenExamen and IdMotivo = 1 and Estado = 2




select *
--Convert(int,Campo3) idTipoMuestra,Campo4,Campo5 
from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA'


sp_helptext pNLS_OpcionesByAnalito

/*******************************************************************************        
Descripcion: Obtiene las opciones ingresados por cada analito.        
Creado por: Terceros        
Fecha Creacion: 01/01/2017        
Modificacion: Se agegaron TIPO Y DESCRIPCION por SOTERO BUSTAMANTE        
Se agregó nuevo AnalitoOpcionResultado estado: 2 JMuga 10-10-2022
exec pNLS_OpcionesByAnalito '658dd06a-9d49-4539-a43b-5b72354041ea',NULL    
*******************************************************************************/         
ALTER PROCEDURE [dbo].[pNLS_OpcionesByAnalito]      
@idAnalito uniqueidentifier,      
@idPlataforma varchar(2) = null          
AS        
BEGIN          
SET NOCOUNT ON          
IF NOT EXISTS(SELECT 'S' FROM AnalitoOpcionResultado a  (nolock)         
    inner join TipoDato ldt on ldt.estado = 1 and ldt.idTipo = a.tipo       
    WHERE a.estado in (1,2) and a.idAnalito = @idAnalito)      
BEGIN      
 SELECT a.idAnalito,      
     1 idAnalitoOpcionResultado,       
     a.nombre glosa,      
     a.estado,      
     1 ordenOpcR,       
     tipo,       
     ldt.descripcion TipoRespuesta,       
     a.idAnalito idOpcionParent ,'1' as visible      
 FROM Analito a   (nolock)        
 inner join TipoDato ldt  (nolock) on ldt.estado = 1 and ldt.idTipo = a.tipo      
 WHERE a.estado=1 and a.idAnalito = @idAnalito;        
END      
ELSE      
 BEGIN      
  If @idPlataforma > 0      
   Begin      
   print ('1')      
     SELECT a.idAnalito,a.idAnalitoOpcionResultado, a.glosa,a.estado,a.ordenOpcR, tipo, descripcion TipoRespuesta, idOpcionParent, idAnalitoCabeceraVariable      
     , visible     
     FROM AnalitoOpcionResultado a    (nolock)       
     inner join TipoDato ldt  (nolock) on ldt.estado = 1 and ldt.idTipo = a.tipo      
     inner join AnalitoOpcionResultadoPlataforma aorp  (nolock) on a.idAnalitoOpcionResultado = aorp.idAnalitoOpcionResultado and aorp.idPlataforma = @idPlataforma      
     WHERE a.estado in (1,2) and a.idAnalito = @idAnalito      
     order by a.ordenOpcR;       
   End      
  Else      
   Begin      
   print ('2')      
     SELECT a.idAnalito,a.idAnalitoOpcionResultado, a.glosa,a.estado,a.ordenOpcR, tipo, descripcion TipoRespuesta, idOpcionParent, idAnalitoCabeceraVariable,    
     visible ,      
     (select convert(varchar(50),p.Plataforma) +',' AS 'data()'     
      from Plataforma p  (nolock)    
      inner join AnalitoOpcionResultadoPlataforma aorp  (nolock) on p.idPlataforma = aorp.idPlataforma       
      where aorp.idAnalitoOpcionResultado = a.idAnalitoOpcionResultado and aorp.estado = 1 FOR XML PATH('')) Platafroma       
    
     FROM AnalitoOpcionResultado a    (nolock)       
     inner join TipoDato ldt  (nolock)on ldt.estado = 1 and ldt.idTipo = a.tipo      
     WHERE a.estado in (1,2) and a.idAnalito = @idAnalito      
     order by a.ordenOpcR;       
   End     
 END          
END 


sp_helptext pNLI_InsertarNuevoExamenVerificador

Select * from Analito       where idAnalito in ('85452880-7E6D-41D5-AB58-9F993EB7AD3D','07BE94C0-8F47-47E0-9C00-B6B5AA4390D1')
Select * from Examenanalito where idAnalito in ('85452880-7E6D-41D5-AB58-9F993EB7AD3D','07BE94C0-8F47-47E0-9C00-B6B5AA4390D1') order by idanalito
Delete OrdenResultadoAnalito where idOrdenREsultadoAnalito = '1799A110-31D3-4C95-98D4-34E7AB40E4B5'

ALTER PROCEDURE [dbo].[pNLI_InsertarNuevoExamenVerificador]          
@Lista varchar(max),  
@idEstablecimiento int,  
@idUsuario int,  
@idProyecto int = null,  
@valorct varchar(10) = null  
AS            
BEGIN            
 SET NOCOUNT ON                
--            
 if @valorct is null  
  set @idProyecto = null  
  
 BEGIN TRANSACTION            
    
  DECLARE @GETDATE DATETIME    
  SELECT @GETDATE = GETDATE()    
  --f33a248e-503c-46f3-a2d1-11fcef7b5c67|991|1005634|27d34187-2fd3-4e65-9bd8-5f4a1e2032de|75|15/01/2019|15:03|183|0|1|1|1      
  Declare @Tabla table (id int identity(1,1),valor varchar(50))            
  insert @Tabla Select * From fnSplitString(@Lista,'|')              
              
  Declare @idOrden uniqueidentifier            
  Declare @idLaboratorio int            
  Declare @idEnfermedad int            
  Declare @idExamen uniqueidentifier            
  Declare @idTipoMuestra int            
  Declare @fechaColeccion varchar(20)            
  Declare @horaColeccion varchar(20)            
  Declare @idMaterial int             
  Declare @noPrecisaVolumen int              
  Declare @volumen decimal(18,2)            
  Declare @cantidad int            
  Declare @tipoMaterial int            
             
  DECLARE @newIdOrdenExamen uniqueidentifier              
  DECLARE @newIdOrdenMuestra uniqueidentifier                 
  DECLARE @newIdOrdenMaterial uniqueidentifier            
  DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier                 
  DECLARE @newIdOrdenResultadoAnalito uniqueidentifier                
  --DECLARE @tablaAnalito table (idExamen varchar(50),idAnalito varchar(50),ordenAnalito int)            
  DECLARE @idOrdenExAnt varchar (50)            
  DECLARE @idMuestraCod uniqueidentifier,@codificacion varchar(50)           
          
  set @idOrden   = (select valor from @Tabla where id = 1)            
  set @idLaboratorio  = (select valor from @Tabla where id = 2)            
  set @idEnfermedad  = (select valor from @Tabla where id = 3)            
  set @idExamen   = (select valor from @Tabla where id = 4)            
  set @idTipoMuestra  = (select valor from @Tabla where id = 5)            
  --set @fechaColeccion  = (select valor from @Tabla where id = 6)            
  --set @horaColeccion  = (select valor from @Tabla where id = 7)            
  set @idMaterial   = (select idMaterial from Material where idtipomuestra = @idTipoMuestra and estado = 1)            
  set @noPrecisaVolumen =   (select valor from @Tabla where id = 9)            
  set @volumen   =   (select valor from @Tabla where id = 10)            
  set @cantidad   =   (select valor from @Tabla where id = 11)            
  set @tipoMaterial  =   (select valor from @Tabla where id = 12)            
               
  IF @idEstablecimiento <> @idLaboratorio      
  BEGIN  
   print '1'      
   /*ACTUALZAMOS TABLA ORDEN**/            
   UPDATE Orden            
    SET tipoO = 1            
   WHERE idOrden = @idOrden              
              
   /*INSERTAMOS TABLA ORDENEXAMEN**/            
   SET @newIdOrdenExamen = NEWID()             
   INSERT INTO OrdenExamen (idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,            
   fechaRegistro,idUsuarioRegistro,fechaAgregaExamen,idUsuarioAgregaExamen,idproyecto, valorct)            
   SELECT TOP 1        
   @newIdOrdenExamen,     
   @idOrden,     
   @idEnfermedad,     
   @idTipoMuestra,     
   @idExamen, 7,  1,  1,             
   fechaRegistro, idUsuarioRegistro, @GETDATE,@idUsuario  
   ,@idProyecto, @valorct  
   FROM OrdenExamen      
   WHERE idOrden =  @idOrden       
   and estatusE >= 10            
   and fechaIngreso = (select MIN(fechaIngreso) from OrdenExamen where idOrden = @idOrden and estatusE >= 10)--)            
                     
   /*INSERTAMOS TABLA ORDENMUESTRA**/        
   SET @newIdOrdenMuestra = NEWID()              
   -- If Not Exists(Select 's' from OrdenMuestra where idOrden = @idOrden and idTipoMuestra = @idTipoMuestra)   
   --begin      
   --print'-3'    
   --   exec dbo.pNLI_GenerarCodigosMuestra @idLaboratorio,@codificacion OUTPUT      
   --   exec dbo.pNLI_MuestraCodificacion @idLaboratorio,@codificacion,@idUsuario      
   --   print @codificacion      
   Select top 1 @idMuestraCod = idMuestraCod from OrdenMuestra where idOrden = @idOrden and idmuestraCod is not null--and idTipoMuestra = @idTipoMuestra    
   INSERT INTO OrdenMuestra (idOrdenMuestra,idOrden,idTipoMuestra,idProyecto,idMuestraCod,fechaColeccion,horaColeccion,             
   numero,seriado,estatus,estado,fechaRegistro,idUsuarioRegistro,fechaEdicion,idUsuarioEdicion)            
                      
   SELECT TOP 1  @newIdOrdenMuestra,@idOrden,@idTipoMuestra,idProyecto,@idMuestraCod,fechaColeccion,horaColeccion,numero,            
   seriado,1,1,fechaRegistro,idUsuarioRegistro,@GETDATE,@idUsuario       
   from OrdenMuestra       
   WHERE idOrden = @idOrden and idmuestraCod is not null    
   and fechaColeccion = (select MIN(fechaColeccion)from OrdenMuestra where idOrden = @idOrden and idmuestraCod is not null)             
          
   --Update MuestraCodificacion Set Estado =1 where idMuestraCod = @idMuestraCod      
   /*INSERTAMOS OrdenExamenOrdenMuestra*/            
   INSERT INTO OrdenExamenOrdenMuestra (idOrdenExamen, idOrdenMuestra, estatus, estado,fechaRegistro, idUsuarioRegistro)            
   VALUES      (@newIdOrdenExamen,@newIdOrdenMuestra,1,1,@GETDATE,@idUsuario)             
              
   /*INSERTAMOS TABLA ORDENMATERIAL**/            
   set @newIdOrdenMaterial = NEWID()            
   INSERT INTO OrdenMaterial (idOrdenMaterial, idOrden, idOrdenMuestra, idOrdenExamen, idMaterial, idLaboratorio, Tipo, fechaEnvio, horaEnvio, cantidad,             
   volumenMuestraColectada, noPrecisaVolumen, estatus, estado, fechaRegistro, idUsuarioRegistro, fechaEdicion, idUsuarioEdicion)            
                  
   SELECT   TOP 1     @newIdOrdenMaterial,@idOrden,@newIdOrdenMuestra,@newIdOrdenExamen,@idMaterial,@idLaboratorio,tipo,fechaEnvio,horaEnvio,            
   @cantidad,@volumen,@noPrecisaVolumen,1,1,fechaRegistro,idUsuarioRegistro,@GETDATE,@idUsuario       
   FROM OrdenMaterial       
   WHERE idOrden=@idOrden and fechaEnvio = (select MIN(fechaEnvio) from OrdenMaterial where idOrden = @idOrden)            
              
   /*INSERTAMOS TABLA ORDENMUESTRARECEPCION**/            
   SET @newIdOrdenMuestraRecepcion = NEWID()            
   INSERT INTO OrdenMuestraRecepcion (idOrdenMuestraRecepcion, idOrden, idOrdenMaterial, fechaRecepcion, horaRecepcion, idLaboratorioOrigen, idLaboratorioDestino, fechaEnvio,             
   horaEnvio, estatusR, estatus, estado,fechaRegistro, idUsuarioRegistro,idOrdenMuestraRecepcionAnterior)            
                  
   SELECT TOP 1    @newIdOrdenMuestraRecepcion,@idOrden,@newIdOrdenMaterial,      
   @GETDATE,horaRecepcion,@idEstablecimiento,@idLaboratorio,      
   @GETDATE,horaEnvio,2,1,1,@GETDATE,@idUsuario,idOrdenMuestraRecepcion       
   FROM OrdenMuestraRecepcion      
   where idOrden = @idOrden and fechaRecepcion = (select MIN(fechaRecepcion) from OrdenMuestraRecepcion where idOrden = @idOrden and estatusP=6 )            
              
   /*InsertOrdenResultadoAnalito*/            
              
   INSERT INTO OrdenResultadoAnalito(idOrdenResultadoAnalito, idOrdenExamen,idSecuen,idUsuarioRegistro,idAnalito,orden)            
   SELECT  NEWID(),@newIdOrdenExamen,1,@idUsuario,idAnalito,ordenAnalito       
   from ExamenAnalito       
   where idExamen = @idExamen           
   and estado = 1  
   and ordenAnalito =(SELECT Max(ordenAnalito) FROM ExamenAnalito where idexamen = @idExamen and estado =1)             
 END  
  ELSE  
  BEGIN  
   print '2'  
   /*ACTUALZAMOS TABLA ORDEN**/  
   UPDATE Orden  
    SET tipoO = 1  
   WHERE idOrden = @idOrden  
              
   /*INSERTAMOS TABLA ORDENEXAMEN**/            
   SET @newIdOrdenExamen = NEWID()             
   INSERT INTO OrdenExamen (idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,            
   fechaRegistro,idUsuarioRegistro,fechaAgregaExamen,idUsuarioAgregaExamen,idproyecto, valorct)            
           
   SELECT  TOP 1        @newIdOrdenExamen, @idOrden, @idEnfermedad, @idTipoMuestra, @idExamen, 7,  1,  1,             
   fechaRegistro, idUsuarioRegistro, @GETDATE,@idUsuario  
   ,@idProyecto, @valorct  
   FROM OrdenExamen       
   WHERE idOrden = @idOrden     
   and estatusE >= 10              
   and fechaIngreso = (select MIN(fechaIngreso)from OrdenExamen where idOrden = @idOrden and estatusE >= 10     )             
              
   /*INSERTAMOS TABLA ORDENMUESTRA**/       
   SET @newIdOrdenMuestra = NEWID()       
   INSERT INTO OrdenMuestra (idOrdenMuestra,idOrden,idTipoMuestra,idProyecto,idMuestraCod,fechaColeccion,horaColeccion,             
   numero,seriado,estatus,estado,fechaRegistro,idUsuarioRegistro,fechaEdicion,idUsuarioEdicion)            
                      
   SELECT TOP 1 @newIdOrdenMuestra,@idOrden,@idTipoMuestra,idProyecto,      
   idMuestraCod,      
   fechaColeccion,horaColeccion,numero,            
   seriado,1,1,fechaRegistro,idUsuarioRegistro,@GETDATE,@idUsuario    
   from OrdenMuestra       
   WHERE idOrden = @idOrden and idmuestraCod is not null    
   and fechaColeccion = (select MIN(fechaColeccion)from OrdenMuestra     
   where idOrden = @idOrden and idmuestraCod is not null)    
   --and idTipoMuestra = @idTipoMuestra)     
    
   --and idTipoMuestra = 75-- @idTipoMuestra        
   /*INSERTAMOS OrdenExamenOrdenMuestra*/            
   INSERT INTO OrdenExamenOrdenMuestra (idOrdenExamen, idOrdenMuestra, estatus, estado,fechaRegistro, idUsuarioRegistro)            
   VALUES      (@newIdOrdenExamen,@newIdOrdenMuestra,1,1,@GETDATE,@idUsuario)             
              
              
   /*INSERTAMOS TABLA ORDENMATERIAL**/            
   set @newIdOrdenMaterial = NEWID()            
   INSERT INTO OrdenMaterial (idOrdenMaterial, idOrden, idOrdenMuestra, idOrdenExamen, idMaterial, idLaboratorio, Tipo, fechaEnvio, horaEnvio, cantidad,             
   volumenMuestraColectada, noPrecisaVolumen, estatus, estado, fechaRegistro, idUsuarioRegistro, fechaEdicion, idUsuarioEdicion)            
                  
   SELECT  TOP 1         @newIdOrdenMaterial,@idOrden,@newIdOrdenMuestra,@newIdOrdenExamen,@idMaterial,@idLaboratorio,tipo,fechaEnvio,horaEnvio,            
   @cantidad,@volumen,@noPrecisaVolumen,1,1,fechaRegistro,idUsuarioRegistro,@GETDATE,@idUsuario FROM OrdenMaterial WHERE idOrden=@idOrden            
   and fechaEnvio = (select MIN(fechaEnvio) from OrdenMaterial where idOrden = @idOrden)            
                       
   /*INSERTAMOS TABLA ORDENMUESTRARECEPCION**/            
   SET @newIdOrdenMuestraRecepcion = NEWID()            
   INSERT INTO OrdenMuestraRecepcion (idOrdenMuestraRecepcion, idOrden, idOrdenMaterial,conformeR, fechaRecepcion, horaRecepcion,       
   idLaboratorioOrigen, idLaboratorioDestino, fechaEnvio,             
   horaEnvio,fechaRecepcionP,horaRecepcionP,idUsuarioRecepcionP,conformeP,      
   fechaValidarMuestra,idUsuarioValidarMuestra, estatusR,estatusP, estatus,      
   estado,fechaRegistro, idUsuarioRegistro,idOrdenMuestraRecepcionAnterior)            
                  
   SELECT TOP 1  @newIdOrdenMuestraRecepcion,@idOrden,@newIdOrdenMaterial,1,@GETDATE,horaRecepcion,@idEstablecimiento,@idLaboratorio,@GETDATE,            
   convert(varchar(10), @GETDATE, 108),@GETDATE,convert(varchar(10), @GETDATE, 108),      
   @idUsuario,1,@GETDATE,@idUsuario,3,6,3,1,@GETDATE,@idUsuario,idOrdenMuestraRecepcion       
   FROM OrdenMuestraRecepcion       
   where idOrden        = @idOrden and estatusP=6            
   and fechaRecepcion = (select MIN(fechaRecepcion) from OrdenMuestraRecepcion where idOrden = @idOrden and estatusP=6 )            
              
   /*InsertOrdenResultadoAnalito*/            
   --                    
   INSERT INTO OrdenResultadoAnalito(idOrdenResultadoAnalito, idOrdenExamen,idSecuen,idUsuarioRegistro,idAnalito,orden)            
   SELECT NEWID(),@newIdOrdenExamen,1,@idUsuario,idAnalito,ordenAnalito       
   from ExamenAnalito       
   where idExamen = @idExamen        
   and estado = 1    
   and ordenAnalito =(SELECT Max(ordenAnalito) FROM ExamenAnalito where idexamen = @idExamen and estado =1)    
  END  
--        
 Commit Transaction        
END










ALTER PROCEDURE [dbo].[pNLI_InsertarNuevoExamenAnalista]      
 @Lista varchar(max),      
 @idEstablecimiento int,      
 @idUsuario int      
AS      
BEGIN      
SET NOCOUNT ON          
      
 BEGIN TRANSACTION      
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 Declare @Tabla table (id int identity(1,1),valor varchar(50))      
 insert @Tabla Select * From fnSplitString(@Lista,'|')      
       
        
 Declare @idOrden uniqueidentifier      
 Declare @idLaboratorio int      
 Declare @idEnfermedad int      
 Declare @idExamen uniqueidentifier      
 Declare @idTipoMuestra int      
 Declare @fechaColeccion DATETIME    
 Declare @horaColeccion TIME(7)      
 Declare @idMaterial int       
 Declare @noPrecisaVolumen int        
 Declare @volumen decimal(18,2)      
 Declare @cantidad int      
 Declare @tipoMaterial int      
       
 DECLARE @newIdOrdenExamen uniqueidentifier        
 DECLARE @newIdOrdenMuestra uniqueidentifier           
 DECLARE @newIdOrdenMaterial uniqueidentifier      
 DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier           
 DECLARE @newIdOrdenResultadoAnalito uniqueidentifier          
 --DECLARE @tablaAnalito table (idExamen varchar(50),idAnalito varchar(50),ordenAnalito int)      
 DECLARE @idOrdenExAnt varchar (50)      
 --Select * From fnSplitString('ebe5774c-0917-48eb-8033-96be40a3e582|991|1005634|f38268a5-96fc-4391-b357-2ee9af4cff8e|46|26/04/2018|17:10|0|0|1|1|1','|')      
     
  set @idOrden   = (select valor from @Tabla where id = 1)             --1602d3b9-a9c6-4b11-a79a-049e28672688    
  set @idLaboratorio  = (select valor from @Tabla where id = 2)        --983    
  set @idEnfermedad  = (select valor from @Tabla where id = 3)         --1005634      
  set @idExamen   = (select valor from @Tabla where id = 4)             --794cdf39-536b-45e6-b5e8-de800da2ae22    
  set @idTipoMuestra  = (select valor from @Tabla where id = 5)   --75    
  --set @fechaColeccion  = (select valor from @Tabla where id = 6)      
  --set @horaColeccion  = (select valor from @Tabla where id = 7)      
  set @idMaterial   = (select valor from @Tabla where id = 8)   --0 Nunca cambia    
  set @noPrecisaVolumen =   (select valor from @Tabla where id = 9)  --0 Nunca cambia    
  set @volumen   =   (select valor from @Tabla where id = 10)   --1    
  set @cantidad   =   (select valor from @Tabla where id = 11)   --1    
  set @tipoMaterial  =   (select valor from @Tabla where id = 12)  --1    
        
 --select * from @Tabla    
         
        
  BEGIN      
        
  /*ACTUALZAMOS TABLA ORDEN**/      
  UPDATE Orden      
  SET tipoO = 1      
  WHERE idOrden = @idOrden        
        
  /*INSERTAMOS TABLA ORDENEXAMEN**/      
  SET @newIdOrdenExamen = NEWID()       
    
  Declare @idExamenMetodo int    
  set @idExamenMetodo = (Select top 1 idExamenMetodo from ExamenMetodo where idExamen =  @idExamen and estado = 1)    
    
  Declare @codigoExamen varchar(12) = (select top 1 codigoLineal from MuestraCodificacion where idMuestraCod in   
           (select idMuestraCod from OrdenMuestra where idOrdenMuestra in  
            (select idOrdenMuestra from OrdenExamenOrdenMuestra where idOrdenExamen in  
             (select idOrdenExamen from OrdenExamen where idOrden = @idOrden))))  
  
  INSERT INTO OrdenExamen (idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,idExamenMetodo,estatusE,estatus,estado,      
         fechaRegistro,idUsuarioRegistro,fechaAgregaExamen,idUsuarioAgregaExamen,codigoExamen)      
               
      SELECT  TOP 1  @newIdOrdenExamen, @idOrden, @idEnfermedad, @idTipoMuestra, @idExamen, @idExamenMetodo,7,  1,  1,       
      fechaRegistro, idUsuarioRegistro, @GETDATE,@idUsuario,@codigoExamen     
   FROM OrdenExamen     
   WHERE idOrden = @idOrden    
  -- and idtipomuestra= @idTipoMuestra    
   and estatusE >= 7            
               
  /*INSERTAMOS TABLA ORDENMUESTRA**/      
  SET @newIdOrdenMuestra = NEWID()      
         INSERT INTO OrdenMuestra (idOrdenMuestra,idOrden,idTipoMuestra,idProyecto,idMuestraCod,fechaColeccion,horaColeccion,       
                                   numero,seriado,estatus,estado,fechaRegistro,idUsuarioRegistro,fechaEdicion,idUsuarioEdicion)     
         SELECT TOP 1  @newIdOrdenMuestra,@idOrden,@idTipoMuestra,idProyecto,idMuestraCod,fechaColeccion,horaColeccion,numero,      
         seriado,1,1,fechaRegistro,@idUsuario,@GETDATE,@idUsuario     
   from OrdenMuestra     
   WHERE idOrden = @idOrden     
   --and idTipoMuestra = @idTipoMuestra    
        
  /*INSERTAMOS OrdenExamenOrdenMuestra*/      
  INSERT INTO OrdenExamenOrdenMuestra (idOrdenExamen, idOrdenMuestra, estatus, estado,fechaRegistro, idUsuarioRegistro)      
      VALUES      (@newIdOrdenExamen,@newIdOrdenMuestra,1,1,@GETDATE,@idUsuario)       
        
  /*INSERTAMOS TABLA ORDENMATERIAL**/      
  set @idMaterial = (Select Top 1 idMaterial from Material where idTipoMuestra = @idTipoMuestra and estado = 1)    
  set @newIdOrdenMaterial = NEWID()      
      INSERT INTO OrdenMaterial (idOrdenMaterial, idOrden, idOrdenMuestra, idOrdenExamen, idMaterial, idLaboratorio, Tipo, fechaEnvio, horaEnvio, cantidad,       
                                 volumenMuestraColectada, noPrecisaVolumen, estatus, estado, fechaRegistro, idUsuarioRegistro, fechaEdicion, idUsuarioEdicion)      
    
      SELECT TOP 1   @newIdOrdenMaterial,@idOrden,@newIdOrdenMuestra,@newIdOrdenExamen,@idMaterial,@idLaboratorio,tipo,@GETDATE,convert(varchar(10), @GETDATE, 108),      
                     @cantidad,@volumen,@noPrecisaVolumen,1,1,fechaRegistro,idUsuarioRegistro,@GETDATE,@idUsuario           
   FROM OrdenMaterial    
   WHERE     
    idOrden = @idOrden      
   --and idMaterial = @idMaterial    
        
  /*INSERTAMOS TABLA ORDENMUESTRARECEPCION**/      
  SET @newIdOrdenMuestraRecepcion = NEWID()      
  INSERT INTO OrdenMuestraRecepcion (idOrdenMuestraRecepcion, idOrden, idOrdenMaterial, conformeR,fechaRecepcion, horaRecepcion, idLaboratorioOrigen,   
     idLaboratorioDestino, fechaEnvio, horaEnvio,FechaRecepcionP,         
     HorarecepcionP,idUsuarioRecepcionP,conformeP,    
              fechavalidarMuestra,IdUsuariovalidarMuestra,estatusR, estatusP,estatus, estado,fechaRegistro, idUsuarioRegistro,idOrdenMuestraRecepcionAnterior)      
            
      SELECT TOP 1    @newIdOrdenMuestraRecepcion,    
       @idOrden,    
       @newIdOrdenMaterial,    
       1,    
       @GETDATE,    
       convert(varchar(10), @GETDATE, 108),    
       @idEstablecimiento,    
       @idLaboratorio,    
       @GETDATE,      
       convert(varchar(10), @GETDATE, 108),    
       @GETDATE,      
       convert(varchar(10), @GETDATE, 108),    
       @idUsuario,1,@GETDATE,@idUsuario,    
       3,6,3,1,@GETDATE,@idUsuario,idOrdenMuestraRecepcion     
   FROM OrdenMuestraRecepcion where idOrden = @idOrden       
             and fechaRecepcion = (select MIN(fechaRecepcion) from OrdenMuestraRecepcion where idOrden = @idOrden)     
        
  /*InsertOrdenResultadoAnalito*/      
  --Declare @idAnalito uniqueidentifier    
  --set @idAnalito = (Select idAnalito from ExamenAnalito where idExamen = '9220255f-1b29-455b-ac42-4b14b517f3d3' and estado = 1);    
  --DECLARE @TotalidSecuencia  int    
  --set @TotalidSecuencia = (Select idAnalito from ExamenAnalito where idExamen = '9220255f-1b29-455b-ac42-4b14b517f3d3' and estado = 1)    
  INSERT INTO OrdenResultadoAnalito(idOrdenResultadoAnalito, idOrdenExamen,idSecuen,idUsuarioRegistro,idAnalito,orden)        
  SELECT NEWID(),@newIdOrdenExamen,1,@idUsuario,idAnalito,ordenAnalito     
  from ExamenAnalito     
  where idExamen = @idExamen and estado = 1 and ordenAnalito =(SELECT Max(ordenAnalito) FROM ExamenAnalito where idexamen = @idExamen and estado =1)    
 -- SELECT * FROM ExamenAnalito where idexamen = '27D34187-2FD3-4E65-9BD8-5F4A1E2032DE' and estado =1    
 END      
    
Commit Transaction         
       
END


