/*
select * from menu where idMenu = 59
select * from menu where idMenu = 63
select * from menu where idMenuPadre = 63
select * from examen where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'
select * from examenagrupado 
Select * from ordenexamen where idExamenAgrupado = 21
select * from establecimiento where nombre like '%TRANSMISIÓN%'
Update Examen set idExamenAgrupado = 22 where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'
Update Menu set nombre = 'VIH2' where idMenu = 63
insert into ExamenAgrupado select 22,'Inmunofluorescencia para Ac de VIH 1', 1,null
insert into menu select 116,'Inmunofluorescencia para Ac de VIH 1',null,'/Indicador/index/22',63,54,1,getdate(),72,null,null,null
--
select * from usuario where idUsuario in (72,190,1806,2256)
drop table #UsuarioInmuno
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado = 1
Select * from UsuarioEstablecimiento (nolock) where idUsuario = 190 and idEstablecimiento= 23927 in (72,190,1806,2256) idEstablecimiento in(996,23927) and estado = 1
select       *
from OrdenExamen oe (nolock)       
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen  
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario
where  oe.estatusE = 11                                
 and  ex.idExamenAgrupado = 22               
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin) 
*/
/*
Modificado por: Jose Chavez
Cambio: Se agrega nuevo " if @idExamenAgrupado = 21 " para el examen INMUNOBLOT DE VIH
Cambio: Se agrega nuevo " if @idExamenAgrupado = 22 " para el examen Inmunofluorescencia DE VIH

exec pNLS_OportunidadResultadoLabINS '01/01/2021','01/12/2022',21             
--revisar el count(1) no sirve para todos...         
--5A4A5684-6FF5-48BC-AD05-79C12B66490D        
--select * from examenagrupado        
--select * from examen where idExamenAgrupado = 17  
*/
ALTER Procedure pNLS_OportunidadResultadoLabINS                    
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
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                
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
 and ex.idExamenAgrupado = @idExamenAgrupado                           
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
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
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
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
 and oe.idExamenMetodo = 556        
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
o.Mes,                    
sum(o.Oportuno)                    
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
Insert into @Indicador                    
select                     
(select Count(1)                    
from Orden o1 (nolock)       
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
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
  and ex.idExamenAgrupado = 19                  
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995))        
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))       
) o                  
where Oportuno is not null and Oportuno > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Mes                  
--        
End  
else  
if @idExamenAgrupado = 21  
Begin  
--   
set @nroDiasEntrega = 20 --
set @idLaboratorio = 23927  
-- Select * from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)
Select idUsuario into #Usuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)
--
Insert into @Indicador                  
select                   
(select Count(1)            
from OrdenExamen oe (nolock)       
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen  
  inner join #Usuario u on oe.idUsuarioValidado = u.idUsuario
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                  
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   
 and  oe.estatusE = 11                                
 and  ex.idExamenAgrupado = @idExamenAgrupado               
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin) 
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
  inner join #Usuario u on oe.idUsuarioValidado = u.idUsuario
  where oe.estatusE = 11       
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)      
  and ex.idExamenAgrupado = 21  
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))       
) o                  
where Oportuno is not null and Oportuno > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Mes                  
--        
End  


if @idExamenAgrupado = 22  
Begin  
--   
set @nroDiasEntrega = 15 --
set @idLaboratorio = 23927  
--    
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)
--
Insert into @Indicador                  
select                   
(select Count(1)            
from OrdenExamen oe (nolock)       
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen  
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                  
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   
 and  oe.estatusE = 11                                
 and  ex.idExamenAgrupado = @idExamenAgrupado               
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin) 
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
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario
  where oe.estatusE = 11       
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)      
  and ex.idExamenAgrupado = @idExamenAgrupado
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
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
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