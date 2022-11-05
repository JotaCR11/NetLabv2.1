/*  
sp_helptext pNLS_OportunidadResultadoLabINS
select * from examenagrupado
select* from examen where  idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'
select * from examen where idExamenAgrupado = 11
Update Examen set idExamenAgrupado = 11 where idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'
Update Examen set idExamenAgrupado = null where idExamenAgrupado = 11
select * from ordenExamen where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'
---------
118,'PANEL DE SUSCEPTIBILIDAD MICOBACTERIANA POR EL MÉTODO PARA MICOBACTERIAS DE CRECIMIENTO LENTO'
/Indicador/indexRechazosLab/11
----
select * from rol
select * from menu where nombre like '%Inidicador Rechazos Laboratorio%'
select * from menu where idMenu = 99  
select * from menu where idMenu = 98  
select * from menu where idMenuPadre = 99  
select * from examen where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'  
select * from examenagrupado   
Select * from examen where idExamenAgrupado = 11
select * from establecimiento where nombre like '%TRANSMISIÓN%'  
Update Examen set idExamenAgrupado = 22 where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'  
Update Menu set nombre = 'Tuberculosis ind' where idMenu = 99  
insert into ExamenAgrupado select 22,'Inmunofluorescencia para Ac de VIH 1', 1,null  
insert into menu select 117,'Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento de micobacterias',null,'/Indicador/index/11',60,55,1,getdate(),72,null,null,null
insert into menu select 118,'PANEL DE SUSCEPTIBILIDAD MICOBACTERIANA POR EL MÉTODO PARA MICOBACTERIAS DE CRECIMIENTO LENTO',null,'/Indicador/indexRechazosLab/11',71,3,1,getdate(),72,null,null,null  
Update Menu set nombre = 'PANEL DE SUSCEPTIBILIDAD MICOBACTERIANA POR EL MÉTODO PARA MICOBACTERIAS DE CRECIMIENTO LENTO.' where idMenu = 118  
select * from menu where idMenu = 59  
select * from menu where idMenu = 117
select * from menu where idMenuPadre = 60  
Update Menu set nombre = 'Tuberculosis..' where idMenu = 60 
Update Menu set idMenuPadre = 99  where idMenu = 118
select upper('Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento de micobacterias')
'PANEL DE SENSIBILIDAD A DROGAS ANTITUBERCULOSIS EN MEDIO DE CULTIVO LÍQUIDO CON INDICADOR DE CRECIMIENTO DE MICOBACTERIAS'

insert into menu select 160,'PANEL DE SENSIBILIDAD A DROGAS ANTITUBERCULOSIS EN MEDIO DE CULTIVO LÍQUIDO CON INDICADOR DE CRECIMIENTO DE MICOBACTERIAS',null,'/Indicador/indexRechazosLab/11',99,71,1,getdate(),72,null,null,null
insert into menu select 161,'PANEL DE SENSIBILIDAD A DROGAS ANTITUBERCULOSIS EN MEDIO DE CULTIVO LÍQUIDO CON INDICADOR DE CRECIMIENTO DE MICOBACTERIAS',null,'/Indicador/index/11',60,55,1,getdate(),72,null,null,null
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
  
exec pNLS_OportunidadResultadoLabINS '01/01/2022','31/12/2022',11               
--revisar el count(1) no sirve para todos...           
--5A4A5684-6FF5-48BC-AD05-79C12B66490D          
--select * from examenagrupado    
select * from examen where idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8' 
--select * from examen where idExamenAgrupado = 17    
*/  
Alter Procedure pNLS_OportunidadResultadoLabINS                      
@fechaini datetime,                      
@fechafin datetime,                      
@idExamenAgrupado int                     
As                      
Begin                      
--                      
Declare @nroDiasEntrega int                       
Declare @idLaboratorio int                      
--                  
Select distinct @idLaboratorio = ee.idestablecimiento                      
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                    
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                  
where idExamenAgrupado = @idExamenAgrupado        
                    
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado                   
from ExamenEstablecimiento ee                      
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                      
where idEstablecimiento =  @idLaboratorio                      
and idExamenAgrupado =   @idExamenAgrupado                 
--              
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)             
--
if @idExamenAgrupado = 11          
Begin          
--
set @nroDiasEntrega = 25 --  
-- Select * from establecimiento where nombre like '%micobact%'
--Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)  
Select distinct idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)  
--
Insert into @Indicador                      
select                       
(select Count(1)                      
from OrdenExamen oe (nolock)                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen    
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario            
where                       
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                      
and o.Mes  = Month(convert(varchar(10),oe.fechavalidado,103))                      
and oe.estatusE = 11                      
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                      
and ex.idExamenAgrupado = @idExamenAgrupado),
o.Mes2,                      
o.Anio,                      
o.Mes,                      
sum(o.Oportuno)                      
from (                      
 select
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                      
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                      
 from OrdenExamen oe (nolock)                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                      
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oE.idOrden 
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario 
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idusuarioAgregaExamen not in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991,983,24020))                      
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                      
 union all                      
 select  --ex.idExamenAgrupado,                      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                 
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
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                         
 where oe.estatusE = 11 
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                      
 and ex.idExamenAgrupado = @idExamenAgrupado                                    
 and oe.idusuarioAgregaExamen in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991,983,24020))                      
 Group by ex.idExamenAgrupado,oe.fechavalidado,oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                      
 Union All 
 select 
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,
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
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                         
 where oe.estatusE = 11 
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)
 and ex.idExamenAgrupado = @idExamenAgrupado
 and oe.idusuarioAgregaExamen is null
 and oe.fechaAgregaExamen is null
 and oe.estado > 0
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)
) O                      
where Oportuno is not null and Oportuno > 0                      
Group by o.Mes2,o.Anio, o.Mes                  
order by o.Mes            
--          
End          
else 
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
else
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
PRINT '022'        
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
--        
--        
Select distinct idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo               
from @Indicador
--Select *        
--from @Indicador          
--                     
End


-------------------------------------------
/*
sp_helptext pNLS_RechazoLABINS

exec pNLS_RechazoLABINS '01-01-2019','31-12-20',11  
select * from ExamenAgrupado
SELECT * FROM ExamenMetodo where idExamenMetodo = 550
select * from criteriorechazo order by glosa
Tipo de muestra
Lugar de origen 
Lugar de envío 
Tipo de rechazo
"DUPLICIDAD DE EXAMEN" o "EXAMEN DUPLICADO" o "MUESTRA DUPLICADO" 
79,53,73,
*/
Alter Procedure pNLS_RechazoLABINS              
@fechaini datetime,              
@fechafin datetime      ,  
@idExamenAgrupado int  
As              
Begin              
--    
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)    
declare @idLaboratorio int  
--  
--  
Select @idLaboratorio = ee.idestablecimiento              
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen            
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS' and e.estado = 1          
where idExamenAgrupado = @idExamenAgrupado   
--  
If @idExamenAgrupado = 13  
Begin  
--  
 Insert into @Indicador              
 select               
 (select Count(1)  
 from Orden o1 (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen   
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1   
 where   
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)     
 and ex.idExamenAgrupado = @idExamenAgrupado             
 and oe.idExamenMetodo = 556  
 and o.Anio = Year(o1.fechaRegistro)              
 and o.Mes  = Month(o1.fechaRegistro)   
 and omr.idLaboratorioDestino = @idLaboratorio  
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),              
 o.Mes2,  
 o.Anio,  
 o.Mes,  
 sum(o.Rechazo)              
 from (              
   select    
      Year(omrr.fechaRegistro) Anio,              
      Month(omrr.fechaRegistro) Mes,              
      DateName(Month,(omrr.fechaRegistro)) Mes2,  
      count(omrr.idOrdenMuestraRecepcion) Rechazo  
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
   where   
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
    and ex.idExamenAgrupado = @idExamenAgrupado   
    and oe.idExamenMetodo = 556  
    and omr.idLaboratorioDestino = @idLaboratorio  
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion  
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))  
 ) O       
 where Rechazo is not null and Rechazo > 0              
 Group by o.Mes2,o.Anio, o.Mes          
 order by o.Anio,o.Mes              
--           
 select    
      Year(omrr.fechaRegistro) Anio,               
      DateName(Month,(omrr.fechaRegistro)) Mes,  
      o.codigoOrden, 
      mc.codificacion,
      cr.glosa 'Rechazo',
      tm.nombre 'TipoMuestra',
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento  
   where   
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
    and ex.idExamenAgrupado = @idExamenAgrupado   
    and oe.idExamenMetodo = 556  
    and omr.idLaboratorioDestino = @idLaboratorio  
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
--
End  
else  
If @idExamenAgrupado = 14  
Begin  
--  
 Insert into @Indicador              
 select               
 (select Count(1)  
 from Orden o1 (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen   
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1   
 where   
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)     
 and ex.idExamenAgrupado = @idExamenAgrupado             
 and oe.idExamenMetodo = 550  
 and o.Anio = Year(o1.fechaRegistro)              
 and o.Mes  = Month(o1.fechaRegistro)   
 and omr.idLaboratorioDestino = @idLaboratorio  
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),              
 o.Mes2,  
 o.Anio,  
 o.Mes,  
 sum(o.Rechazo)              
 from (              
   select    
      Year(omrr.fechaRegistro) Anio,              
      Month(omrr.fechaRegistro) Mes,              
      DateName(Month,(omrr.fechaRegistro)) Mes2,  
      count(omrr.idOrdenMuestraRecepcion) Rechazo  
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
   where   
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
    and ex.idExamenAgrupado = @idExamenAgrupado   
    and oe.idExamenMetodo = 550  
    and omr.idLaboratorioDestino = @idLaboratorio  
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion  
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))  
 ) O              
 where Rechazo is not null and Rechazo > 0              
 Group by o.Mes2,o.Anio, o.Mes          
 order by o.Anio,o.Mes      
--  
select    
      Year(omrr.fechaRegistro) Anio,               
      DateName(Month,(omrr.fechaRegistro)) Mes,  
      o.codigoOrden, 
      mc.codificacion,
      cr.glosa 'Rechazo',
      tm.nombre 'TipoMuestra',
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento  
   where   
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
    and ex.idExamenAgrupado = @idExamenAgrupado   
    and oe.idExamenMetodo = 550  
    and omr.idLaboratorioDestino = @idLaboratorio  
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
--
End  
else  
If @idExamenAgrupado = 5  
Begin  
Insert into @Indicador                
select                 
(select Count(1)    
from Orden o1 (nolock)     
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden     
inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden    
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen    
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1  
where     
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)       
and ex.idExamenAgrupado = @idExamenAgrupado   
and o.Anio = Year(omr.fechaRecepcionP)                
and o.Mes  = Month(omr.fechaRecepcionP)     
and omr.idLaboratorioDestino in (983,23922)     
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                
o.Mes2,    
o.Anio,    
o.Mes,    
sum(o.Rechazo)                
from (                
  select  --omr.fechaRecepcionP ,  
     Year(omrr.fechaRegistro) Anio,                
     Month(omrr.fechaRegistro) Mes,                
     DateName(Month,(omrr.fechaRegistro)) Mes2,    
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo    
   from Orden o (nolock)     
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0  
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
  where     
   omr.fechaRecepcionP  between   
   @fechaini   
   --'2021-01-01'  
   AND   
   dateadd(dd,1,@fechafin)     
   --dateadd(dd,1,'2021-07-01')     
   and             
    ex.idExamenAgrupado  = @idExamenAgrupado  
   and omr.idLaboratorioDestino in (983,23922)     
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )  
   and omrr.idUsuarioRegistro in (141,252)  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP   
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))    
) O                
where Rechazo is not null and Rechazo > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Anio,o.Mes       
--
select    
      Year(omrr.fechaRegistro) Anio,               
      DateName(Month,(omrr.fechaRegistro)) Mes,  
      o.codigoOrden, 
      mc.codificacion,
      cr.glosa 'Rechazo',
      tm.nombre 'TipoMuestra',
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento  
   where   
   omr.fechaRecepcionP  between   
   @fechaini   
   --'2021-01-01'  
   AND   
   dateadd(dd,1,@fechafin)     
   --dateadd(dd,1,'2021-07-01')     
   and             
    ex.idExamenAgrupado  = @idExamenAgrupado  
   and omr.idLaboratorioDestino in (983,23922)     
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )  
   and omrr.idUsuarioRegistro in (141,252)  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
--
end  
else  
If @idExamenAgrupado = 6  
Begin  
Insert into @Indicador                
select                 
(select Count(1)    
from Orden o1 (nolock)     
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden     
inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden    
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen    
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1  
where     
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)       
and ex.idExamenAgrupado = @idExamenAgrupado   
and o.Anio = Year(omr.fechaRecepcionP)                
and o.Mes  = Month(omr.fechaRecepcionP)     
and omr.idLaboratorioDestino = 983    
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                
o.Mes2,    
o.Anio,    
o.Mes,    
sum(o.Rechazo)                
from (                
  select  --omr.fechaRecepcionP ,  
     Year(omrr.fechaRegistro) Anio,                
     Month(omrr.fechaRegistro) Mes,                
     DateName(Month,(omrr.fechaRegistro)) Mes2,    
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo    
   from Orden o (nolock)     
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0  
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
  where     
   omr.fechaRecepcionP  between   
   @fechaini   
   --'2021-01-01'  
   AND   
   dateadd(dd,1,@fechafin)     
   --dateadd(dd,1,'2021-07-01')     
   and             
    ex.idExamenAgrupado  = @idExamenAgrupado  
   and omr.idLaboratorioDestino in (983,23922)    
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )  
   and omrr.idUsuarioRegistro in (141,252)  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP   
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))    
) O                
where Rechazo is not null and Rechazo > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Anio,o.Mes       
--
select    
      Year(omrr.fechaRegistro) Anio,               
      DateName(Month,(omrr.fechaRegistro)) Mes,  
      o.codigoOrden, 
      mc.codificacion,
      cr.glosa 'Rechazo',
      tm.nombre 'TipoMuestra',
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento  
   where   
   omr.fechaRecepcionP  between   
   @fechaini   
   --'2021-01-01'  
   AND   
   dateadd(dd,1,@fechafin)     
   --dateadd(dd,1,'2021-07-01')     
   and             
    ex.idExamenAgrupado  = @idExamenAgrupado  
   and omr.idLaboratorioDestino in (983,23922)     
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )  
   and omrr.idUsuarioRegistro in (141,252)  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
--
end  
else  
If @idExamenAgrupado in (17,18,19)  
Begin  
--  
Insert into @Indicador              
select               
(select Count(1)  
from Orden o1 (nolock)   
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden   
inner join examen ex (nolock) on oe.idExamen = ex.idExamen   
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden  
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden  
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen  
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial  
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1   
where   
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)     
and ex.idExamenAgrupado = @idExamenAgrupado     
and o.Anio = Year(o1.fechaRegistro)              
and o.Mes  = Month(o1.fechaRegistro)   
and omr.idLaboratorioDestino = @idLaboratorio  
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),              
o.Mes2,  
o.Anio,  
o.Mes,  
sum(o.Rechazo)              
from (              
  select    
     Year(omrr.fechaRegistro) Anio,              
     Month(omrr.fechaRegistro) Mes,              
     DateName(Month,(omrr.fechaRegistro)) Mes2,  
     count(omrr.idOrdenMuestraRecepcion) Rechazo  
   from Orden o (nolock)   
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial       
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
  where   
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
   and ex.idExamenAgrupado = @idExamenAgrupado   
   and omr.idLaboratorioDestino = @idLaboratorio  
   and omrr.idcriteriorechazo in (87,122,128,117)  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion  
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))  
) O              
where Rechazo is not null and Rechazo > 0              
Group by o.Mes2,o.Anio, o.Mes          
order by o.Anio,o.Mes      
--
select    
      Year(omrr.fechaRegistro) Anio,               
      DateName(Month,(omrr.fechaRegistro)) Mes,  
      o.codigoOrden, 
      mc.codificacion,
      cr.glosa 'Rechazo',
      tm.nombre 'TipoMuestra',
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento  
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
   and ex.idExamenAgrupado = @idExamenAgrupado   
   and omr.idLaboratorioDestino = @idLaboratorio  
   and omrr.idcriteriorechazo in (87,122,128,117)  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0 
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
--
End  
else
If @idExamenAgrupado = 11  
Begin  
--  select * from establecimiento where nombre like '%micobacteri%'
 Insert into @Indicador              
 select               
 (select Count(1)  
 from Orden o1 (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen   
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1   
 where   
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)     
 and ex.idExamenAgrupado = @idExamenAgrupado    
 and o.Anio = Year(o1.fechaRegistro)              
 and o.Mes  = Month(o1.fechaRegistro)   
 and omr.idLaboratorioDestino in (983,23922)  
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),              
 o.Mes2,  
 o.Anio,  
 o.Mes,  
 sum(o.Rechazo)              
 from (              
   select    
      Year(omrr.fechaRegistro) Anio,              
      Month(omrr.fechaRegistro) Mes,              
      DateName(Month,(omrr.fechaRegistro)) Mes2,  
      count(omrr.idOrdenMuestraRecepcion) Rechazo  
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
   where   
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
    and ex.idExamenAgrupado = @idExamenAgrupado   
    and omr.idLaboratorioDestino in (983,23922) 
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion  
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))  
 ) O       
 where Rechazo is not null and Rechazo > 0              
 Group by o.Mes2,o.Anio, o.Mes          
 order by o.Anio,o.Mes  
 --
    select    
      Year(omrr.fechaRegistro) Anio,               
      DateName(Month,(omrr.fechaRegistro)) Mes,  
      o.codigoOrden, 
      mc.codificacion,
      cr.glosa 'Rechazo',
      tm.nombre 'TipoMuestra',
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento  
   where   
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
    and ex.idExamenAgrupado = @idExamenAgrupado   
    and omr.idLaboratorioDestino in (983,23922) 
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0 
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
 --
--              
End 
else
Begin  
--  
Insert into @Indicador              
select               
(select Count(1)  
from Orden o1 (nolock)   
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden   
inner join examen ex (nolock) on oe.idExamen = ex.idExamen   
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden  
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden  
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen  
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial  
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1   
where   
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)     
and ex.idExamenAgrupado = @idExamenAgrupado     
and o.Anio = Year(o1.fechaRegistro)              
and o.Mes  = Month(o1.fechaRegistro)   
and omr.idLaboratorioDestino = @idLaboratorio  
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),              
o.Mes2,  
o.Anio,  
o.Mes,  
sum(o.Rechazo)              
from (              
  select    
     Year(omrr.fechaRegistro) Anio,              
     Month(omrr.fechaRegistro) Mes,              
     DateName(Month,(omrr.fechaRegistro)) Mes2,  
     count(omrr.idOrdenMuestraRecepcion) Rechazo  
   from Orden o (nolock)   
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
  where   
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
   and ex.idExamenAgrupado = @idExamenAgrupado   
   and omr.idLaboratorioDestino = @idLaboratorio  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion  
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))  
) O              
where Rechazo is not null and Rechazo > 0              
Group by o.Mes2,o.Anio, o.Mes          
order by o.Anio,o.Mes      
--  
select    
      Year(omrr.fechaRegistro) Anio,               
      DateName(Month,(omrr.fechaRegistro)) Mes,  
      o.codigoOrden, 
      mc.codificacion,
      cr.glosa 'Rechazo',
      tm.nombre 'TipoMuestra',
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'
    from Orden o (nolock)   
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden   
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento  
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento  
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)              
   and ex.idExamenAgrupado = @idExamenAgrupado   
   and omr.idLaboratorioDestino = @idLaboratorio  
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
   order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))  
--
End  
  
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 / Total))) porcRechazosLab             
from @Indicador              
order by anio,NroMes     
--  

--
End
---------------------------------------------
PANEL DE SENSIBILIDAD A DROGAS ANTITUBERCULOSIS EN MEDIO DE CULTIVO LÍQUIDO CON INDICADOR DE CRECIMIENTO PARA MICOBACTERIAS
ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A RIFAMPICINA E ISONIACIDA DEL COMPLEJO  Mycobacterium tuberculosis
ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A FLUOROQUINOLONAS Y AMINOGLUCÓSIDOS/PÉPTIDOS CÍCLICOS DEL COMPLEJO Mycobacterium tuberculosis)
NOmbre Cartera de Servicio
Ensayo de sonda en línea para la identificación y detección de resistencia a fluoroquinolonas y aminoglucósidos/péptidos cíclicos del complejo Mycobacterium tuberculosis
  
-------------------------------------------  
/*  
sp_helptext pNLS_RechazoLABINS  
  
exec pNLS_RechazoLABINS '01-01-2019','31-12-20',11    
select * from ExamenAgrupado  
SELECT * FROM ExamenMetodo where idExamenMetodo = 550  
  
Tipo de muestra  
Lugar de origen   
Lugar de envío   
Tipo de rechazo  
*/  
Alter Procedure pNLS_RechazoLABINS                
@fechaini datetime,                
@fechafin datetime      ,    
@idExamenAgrupado int    
As                
Begin                
--      
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)      
declare @idLaboratorio int    
--    
--    
Select @idLaboratorio = ee.idestablecimiento                
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen              
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS' and e.estado = 1            
where idExamenAgrupado = @idExamenAgrupado     
--    
If @idExamenAgrupado = 13    
Begin    
--    
 Insert into @Indicador                
 select                 
 (select Count(1)    
 from Orden o1 (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden     
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden    
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen    
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1     
 where     
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)       
 and ex.idExamenAgrupado = @idExamenAgrupado               
 and oe.idExamenMetodo = 556    
 and o.Anio = Year(o1.fechaRegistro)                
 and o.Mes  = Month(o1.fechaRegistro)     
 and omr.idLaboratorioDestino = @idLaboratorio    
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                
 o.Mes2,    
 o.Anio,    
 o.Mes,    
 sum(o.Rechazo)                
 from (                
   select      
      Year(omrr.fechaRegistro) Anio,                
      Month(omrr.fechaRegistro) Mes,                
      DateName(Month,(omrr.fechaRegistro)) Mes2,    
      count(omrr.idOrdenMuestraRecepcion) Rechazo    
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
   where     
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
    and ex.idExamenAgrupado = @idExamenAgrupado     
    and oe.idExamenMetodo = 556    
    and omr.idLaboratorioDestino = @idLaboratorio    
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion    
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))    
 ) O         
 where Rechazo is not null and Rechazo > 0                
 Group by o.Mes2,o.Anio, o.Mes            
 order by o.Anio,o.Mes                
--             
 select      
      Year(omrr.fechaRegistro) Anio,                 
      DateName(Month,(omrr.fechaRegistro)) Mes,    
      o.codigoOrden,   
      mc.codificacion,  
      cr.glosa 'Rechazo',  
      tm.nombre 'TipoMuestra',  
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'  
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo  
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra  
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento    
   where     
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
    and ex.idExamenAgrupado = @idExamenAgrupado     
    and oe.idExamenMetodo = 556    
    and omr.idLaboratorioDestino = @idLaboratorio    
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))    
--  
End    
else    
If @idExamenAgrupado = 14    
Begin    
--    
 Insert into @Indicador                
 select                 
 (select Count(1)    
 from Orden o1 (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden     
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden    
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen    
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1     
 where     
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)       
 and ex.idExamenAgrupado = @idExamenAgrupado               
 and oe.idExamenMetodo = 550    
 and o.Anio = Year(o1.fechaRegistro)                
 and o.Mes  = Month(o1.fechaRegistro)     
 and omr.idLaboratorioDestino = @idLaboratorio    
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                
 o.Mes2,    
 o.Anio,    
 o.Mes,    
 sum(o.Rechazo)                
 from (                
   select      
    Year(omrr.fechaRegistro) Anio,                
      Month(omrr.fechaRegistro) Mes,                
      DateName(Month,(omrr.fechaRegistro)) Mes2,    
      count(omrr.idOrdenMuestraRecepcion) Rechazo    
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
   where     
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
    and ex.idExamenAgrupado = @idExamenAgrupado     
    and oe.idExamenMetodo = 550    
    and omr.idLaboratorioDestino = @idLaboratorio    
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion    
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))    
 ) O                
 where Rechazo is not null and Rechazo > 0                
 Group by o.Mes2,o.Anio, o.Mes            
 order by o.Anio,o.Mes        
--    
select      
      Year(omrr.fechaRegistro) Anio,                 
      DateName(Month,(omrr.fechaRegistro)) Mes,    
      o.codigoOrden,   
      mc.codificacion,  
      cr.glosa 'Rechazo',  
      tm.nombre 'TipoMuestra',  
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'  
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo  
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra  
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento    
   where     
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
    and ex.idExamenAgrupado = @idExamenAgrupado     
    and oe.idExamenMetodo = 550    
    and omr.idLaboratorioDestino = @idLaboratorio    
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))    
--  
End    
else    
If @idExamenAgrupado = 5    
Begin    
Insert into @Indicador                  
select                   
(select Count(1)      
from Orden o1 (nolock)       
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden       
inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden      
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen      
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial      
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1    
where       
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)         
and ex.idExamenAgrupado = @idExamenAgrupado     
and o.Anio = Year(omr.fechaRecepcionP)                  
and o.Mes  = Month(omr.fechaRecepcionP)       
and omr.idLaboratorioDestino in (983,23922)       
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                  
o.Mes2,      
o.Anio,      
o.Mes,      
sum(o.Rechazo)                  
from (                  
  select  --omr.fechaRecepcionP ,    
     Year(omrr.fechaRegistro) Anio,                  
     Month(omrr.fechaRegistro) Mes,                  
     DateName(Month,(omrr.fechaRegistro)) Mes2,      
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo      
   from Orden o (nolock)       
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0    
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
  where       
   omr.fechaRecepcionP  between     
   @fechaini     
   --'2021-01-01'    
   AND     
   dateadd(dd,1,@fechafin)       
   --dateadd(dd,1,'2021-07-01')       
   and               
    ex.idExamenAgrupado  = @idExamenAgrupado    
   and omr.idLaboratorioDestino in (983,23922)       
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )    
   and omrr.idUsuarioRegistro in (141,252)    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP     
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))      
) O                  
where Rechazo is not null and Rechazo > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Anio,o.Mes         
--  
select      
      Year(omrr.fechaRegistro) Anio,                 
      DateName(Month,(omrr.fechaRegistro)) Mes,    
      o.codigoOrden,   
      mc.codificacion,  
      cr.glosa 'Rechazo',  
      tm.nombre 'TipoMuestra',  
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'  
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo  
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra  
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento    
   where     
   omr.fechaRecepcionP  between     
   @fechaini     
   --'2021-01-01'    
   AND     
   dateadd(dd,1,@fechafin)       
   --dateadd(dd,1,'2021-07-01')       
   and               
    ex.idExamenAgrupado  = @idExamenAgrupado    
   and omr.idLaboratorioDestino in (983,23922)       
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )    
   and omrr.idUsuarioRegistro in (141,252)    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))    
--  
end    
else    
If @idExamenAgrupado = 6    
Begin    
Insert into @Indicador                  
select                   
(select Count(1)      
from Orden o1 (nolock)       
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden       
inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden      
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen      
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial      
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1    
where       
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)         
and ex.idExamenAgrupado = @idExamenAgrupado     
and o.Anio = Year(omr.fechaRecepcionP)                  
and o.Mes  = Month(omr.fechaRecepcionP)       
and omr.idLaboratorioDestino = 983      
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                  
o.Mes2,      
o.Anio,      
o.Mes,      
sum(o.Rechazo)                  
from (                  
  select  --omr.fechaRecepcionP ,    
     Year(omrr.fechaRegistro) Anio,                  
     Month(omrr.fechaRegistro) Mes,                  
     DateName(Month,(omrr.fechaRegistro)) Mes2,      
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo      
   from Orden o (nolock)       
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0    
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
  where       
   omr.fechaRecepcionP  between     
   @fechaini     
   --'2021-01-01'    
   AND     
   dateadd(dd,1,@fechafin)       
   --dateadd(dd,1,'2021-07-01')       
   and               
    ex.idExamenAgrupado  = @idExamenAgrupado    
   and omr.idLaboratorioDestino in (983,23922)      
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )    
   and omrr.idUsuarioRegistro in (141,252)    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP     
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))      
) O                  
where Rechazo is not null and Rechazo > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Anio,o.Mes         
--  
select      
      Year(omrr.fechaRegistro) Anio,                 
      DateName(Month,(omrr.fechaRegistro)) Mes,    
      o.codigoOrden,   
      mc.codificacion,  
      cr.glosa 'Rechazo',  
      tm.nombre 'TipoMuestra',  
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'  
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo  
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra  
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento    
   where     
   omr.fechaRecepcionP  between     
   @fechaini     
   --'2021-01-01'    
   AND     
   dateadd(dd,1,@fechafin)       
   --dateadd(dd,1,'2021-07-01')       
   and               
    ex.idExamenAgrupado  = @idExamenAgrupado    
   and omr.idLaboratorioDestino in (983,23922)       
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )    
   and omrr.idUsuarioRegistro in (141,252)    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))    
--  
end    
else    
If @idExamenAgrupado in (17,18,19)    
Begin    
--    
Insert into @Indicador                
select                 
(select Count(1)    
from Orden o1 (nolock)     
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden     
inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden    
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen    
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1     
where     
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)       
and ex.idExamenAgrupado = @idExamenAgrupado       
and o.Anio = Year(o1.fechaRegistro)                
and o.Mes  = Month(o1.fechaRegistro)     
and omr.idLaboratorioDestino = @idLaboratorio    
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                
o.Mes2,    
o.Anio,    
o.Mes,    
sum(o.Rechazo)                
from (                
  select      
     Year(omrr.fechaRegistro) Anio,                
     Month(omrr.fechaRegistro) Mes,                
     DateName(Month,(omrr.fechaRegistro)) Mes2,    
     count(omrr.idOrdenMuestraRecepcion) Rechazo    
   from Orden o (nolock)     
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial         
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
  where     
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
   and ex.idExamenAgrupado = @idExamenAgrupado     
   and omr.idLaboratorioDestino = @idLaboratorio    
   and omrr.idcriteriorechazo in (87,122,128,117)    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion    
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))    
) O                
where Rechazo is not null and Rechazo > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Anio,o.Mes        
--  
select      
      Year(omrr.fechaRegistro) Anio,                 
      DateName(Month,(omrr.fechaRegistro)) Mes,    
      o.codigoOrden,   
      mc.codificacion,  
      cr.glosa 'Rechazo',  
      tm.nombre 'TipoMuestra',  
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'  
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo  
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra  
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento    
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
   and ex.idExamenAgrupado = @idExamenAgrupado     
   and omr.idLaboratorioDestino = @idLaboratorio    
   and omrr.idcriteriorechazo in (87,122,128,117)    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0   
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))    
--  
End    
else  
If @idExamenAgrupado = 11    
Begin    
--  select * from establecimiento where nombre like '%micobacteri%'  
 Insert into @Indicador                
 select                 
 (select Count(1)    
 from Orden o1 (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden     
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden    
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen    
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1     
 where     
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)       
 and ex.idExamenAgrupado = @idExamenAgrupado      
 and o.Anio = Year(o1.fechaRegistro)                
 and o.Mes  = Month(o1.fechaRegistro)     
 and omr.idLaboratorioDestino in (983,23922)    
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                
 o.Mes2,    
 o.Anio,    
 o.Mes,    
 sum(o.Rechazo)                
 from (                
   select      
      Year(omrr.fechaRegistro) Anio,                
      Month(omrr.fechaRegistro) Mes,                
      DateName(Month,(omrr.fechaRegistro)) Mes2,    
      count(omrr.idOrdenMuestraRecepcion) Rechazo    
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
   where     
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
    and ex.idExamenAgrupado = @idExamenAgrupado     
    and omr.idLaboratorioDestino in (983,23922)   
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
    and omrr.idCriterioRechazo not in(79,53,73)
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion    
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))    
 ) O         
 where Rechazo is not null and Rechazo > 0                
 Group by o.Mes2,o.Anio, o.Mes            
 order by o.Anio,o.Mes    
 --  
    select      
      Year(omrr.fechaRegistro) Anio,                 
      DateName(Month,(omrr.fechaRegistro)) Mes,    
      o.codigoOrden,   
      mc.codificacion,  
      cr.glosa 'Rechazo',  
      tm.nombre 'TipoMuestra',  
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'  
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo  
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra  
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento    
   where     
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
    and ex.idExamenAgrupado = @idExamenAgrupado     
    and omr.idLaboratorioDestino in (983,23922)   
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0   
    and omrr.idCriterioRechazo not in(79,53,73)
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))    
 --  
--                
End   
else  
Begin    
--    
Insert into @Indicador                
select                 
(select Count(1)    
from Orden o1 (nolock)     
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden     
inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden    
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden    
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen    
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial    
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1     
where     
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)       
and ex.idExamenAgrupado = @idExamenAgrupado       
and o.Anio = Year(o1.fechaRegistro)                
and o.Mes  = Month(o1.fechaRegistro)     
and omr.idLaboratorioDestino = @idLaboratorio    
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                
o.Mes2,    
o.Anio,    
o.Mes,    
sum(o.Rechazo)                
from (                
  select      
     Year(omrr.fechaRegistro) Anio,                
     Month(omrr.fechaRegistro) Mes,                
     DateName(Month,(omrr.fechaRegistro)) Mes2,    
     count(omrr.idOrdenMuestraRecepcion) Rechazo    
   from Orden o (nolock)     
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden     
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
  where     
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
   and ex.idExamenAgrupado = @idExamenAgrupado     
   and omr.idLaboratorioDestino = @idLaboratorio    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion    
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))    
) O                
where Rechazo is not null and Rechazo > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Anio,o.Mes        
--    
select      
      Year(omrr.fechaRegistro) Anio,                 
      DateName(Month,(omrr.fechaRegistro)) Mes,    
      o.codigoOrden,   
      mc.codificacion,  
      cr.glosa 'Rechazo',  
      tm.nombre 'TipoMuestra',  
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'  
    from Orden o (nolock)     
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden     
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod  
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo  
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra  
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento    
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                
   and ex.idExamenAgrupado = @idExamenAgrupado     
   and omr.idLaboratorioDestino = @idLaboratorio    
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
   order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))    
--  
End    
    
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 / Total))) porcRechazosLab               
from @Indicador                
order by anio,NroMes       
--    
  
--  
End







-------------------------------------------    
/*    
sp_helptext pNLS_RechazoLABINS    
    
exec pNLS_RechazoLABINS '01-01-2022','31-12-2022',11      
select * from ExamenAgrupado    
SELECT * FROM ExamenMetodo where idExamenMetodo = 550    
    
Tipo de muestra    
Lugar de origen     
Lugar de envío     
Tipo de rechazo    
*/    
Alter Procedure pNLS_RechazoLABINS                  
@fechaini datetime,                  
@fechafin datetime      ,      
@idExamenAgrupado int      
As                  
Begin                  
--        
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)        
declare @idLaboratorio int      
--      
--      
Select @idLaboratorio = ee.idestablecimiento                  
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS' and e.estado = 1              
where idExamenAgrupado = @idExamenAgrupado       
--      
If @idExamenAgrupado = 13      
Begin      
--      
 Insert into @Indicador                  
 select                   
 (select Count(1)      
 from Orden o1 (nolock)       
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden       
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden      
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen      
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial      
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1       
 where       
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)         
 and ex.idExamenAgrupado = @idExamenAgrupado                 
 and oe.idExamenMetodo = 556      
 and o.Anio = Year(o1.fechaRegistro)                  
 and o.Mes  = Month(o1.fechaRegistro)       
 and omr.idLaboratorioDestino = @idLaboratorio      
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                  
 o.Mes2,      
 o.Anio,      
 o.Mes,      
 sum(o.Rechazo)                  
 from (                  
   select        
      Year(omrr.fechaRegistro) Anio,                  
      Month(omrr.fechaRegistro) Mes,                  
      DateName(Month,(omrr.fechaRegistro)) Mes2,      
      count(omrr.idOrdenMuestraRecepcion) Rechazo      
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
   where       
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
    and ex.idExamenAgrupado = @idExamenAgrupado       
    and oe.idExamenMetodo = 556      
    and omr.idLaboratorioDestino = @idLaboratorio      
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion      
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))      
 ) O           
 where Rechazo is not null and Rechazo > 0                  
 Group by o.Mes2,o.Anio, o.Mes              
 order by o.Anio,o.Mes                  
--               
 select        
      Year(omrr.fechaRegistro) Anio,                   
      DateName(Month,(omrr.fechaRegistro)) Mes,      
      o.codigoOrden,     
      mc.codificacion,    
      cr.glosa 'Rechazo',    
      tm.nombre 'TipoMuestra',    
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'    
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo    
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra    
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento      
   where       
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
    and ex.idExamenAgrupado = @idExamenAgrupado       
    and oe.idExamenMetodo = 556      
    and omr.idLaboratorioDestino = @idLaboratorio      
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))      
--    
End      
else      
If @idExamenAgrupado = 14      
Begin      
--      
 Insert into @Indicador                  
 select                   
 (select Count(1)      
 from Orden o1 (nolock)       
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden       
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden      
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen      
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial      
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1       
 where       
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)         
 and ex.idExamenAgrupado = @idExamenAgrupado                 
 and oe.idExamenMetodo = 550      
 and o.Anio = Year(o1.fechaRegistro)     
 and o.Mes  = Month(o1.fechaRegistro)       
 and omr.idLaboratorioDestino = @idLaboratorio      
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                  
 o.Mes2,      
 o.Anio,      
 o.Mes,      
 sum(o.Rechazo)                  
 from (                  
   select        
    Year(omrr.fechaRegistro) Anio,                  
      Month(omrr.fechaRegistro) Mes,                  
      DateName(Month,(omrr.fechaRegistro)) Mes2,      
      count(omrr.idOrdenMuestraRecepcion) Rechazo      
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
   where       
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
    and ex.idExamenAgrupado = @idExamenAgrupado       
    and oe.idExamenMetodo = 550      
    and omr.idLaboratorioDestino = @idLaboratorio      
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion      
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))      
 ) O                  
 where Rechazo is not null and Rechazo > 0                  
 Group by o.Mes2,o.Anio, o.Mes              
 order by o.Anio,o.Mes          
--      
select        
      Year(omrr.fechaRegistro) Anio,                   
      DateName(Month,(omrr.fechaRegistro)) Mes,      
      o.codigoOrden,     
      mc.codificacion,    
      cr.glosa 'Rechazo',    
      tm.nombre 'TipoMuestra',    
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'    
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo    
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra    
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento      
   where       
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
    and ex.idExamenAgrupado = @idExamenAgrupado       
    and oe.idExamenMetodo = 550      
    and omr.idLaboratorioDestino = @idLaboratorio      
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))      
--    
End      
else      
If @idExamenAgrupado = 5      
Begin      
Insert into @Indicador                    
select                     
(select Count(1)        
from Orden o1 (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1      
where         
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
and ex.idExamenAgrupado = @idExamenAgrupado       
and o.Anio = Year(omr.fechaRecepcionP)                    
and o.Mes  = Month(omr.fechaRecepcionP)         
and omr.idLaboratorioDestino in (983,23922)         
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
o.Mes2,        
o.Anio,        
o.Mes,        
sum(o.Rechazo)                    
from (                    
  select  --omr.fechaRecepcionP ,      
     Year(omrr.fechaRegistro) Anio,                    
     Month(omrr.fechaRegistro) Mes,                    
     DateName(Month,(omrr.fechaRegistro)) Mes2,        
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo        
   from Orden o (nolock)         
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0      
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
  where         
   omr.fechaRecepcionP  between       
   @fechaini       
   --'2021-01-01'      
   AND       
   dateadd(dd,1,@fechafin)         
   --dateadd(dd,1,'2021-07-01')         
   and                 
    ex.idExamenAgrupado  = @idExamenAgrupado      
   and omr.idLaboratorioDestino in (983,23922)         
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )      
   and omrr.idUsuarioRegistro in (141,252)      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP       
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
) O                    
where Rechazo is not null and Rechazo > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Anio,o.Mes           
--    
select        
      Year(omrr.fechaRegistro) Anio,                   
      DateName(Month,(omrr.fechaRegistro)) Mes,      
      o.codigoOrden,     
      mc.codificacion,    
      cr.glosa 'Rechazo',    
      tm.nombre 'TipoMuestra',    
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'    
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo    
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra    
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento      
   where       
   omr.fechaRecepcionP  between       
   @fechaini       
   --'2021-01-01'      
   AND       
   dateadd(dd,1,@fechafin)         
   --dateadd(dd,1,'2021-07-01')         
   and                 
    ex.idExamenAgrupado  = @idExamenAgrupado      
   and omr.idLaboratorioDestino in (983,23922)         
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )      
   and omrr.idUsuarioRegistro in (141,252)      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))      
--    
end      
else      
If @idExamenAgrupado = 6      
Begin      
Insert into @Indicador                    
select                     
(select Count(1)        
from Orden o1 (nolock)         
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden         
inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden        
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden        
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen        
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial        
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1    and omr.conformeP = 1      
where         
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)           
and ex.idExamenAgrupado = @idExamenAgrupado       
and o.Anio = Year(omr.fechaRecepcionP)                    
and o.Mes  = Month(omr.fechaRecepcionP)         
and omr.idLaboratorioDestino = 983        
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                    
o.Mes2,        
o.Anio,        
o.Mes,        
sum(o.Rechazo)                    
from (                    
  select  --omr.fechaRecepcionP ,      
     Year(omrr.fechaRegistro) Anio,                    
     Month(omrr.fechaRegistro) Mes,                    
     DateName(Month,(omrr.fechaRegistro)) Mes2,        
     case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazo        
   from Orden o (nolock)         
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                                 
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0      
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1        
  where         
   omr.fechaRecepcionP  between       
   @fechaini       
   --'2021-01-01'      
   AND       
   dateadd(dd,1,@fechafin)         
   --dateadd(dd,1,'2021-07-01')         
   and                 
    ex.idExamenAgrupado  = @idExamenAgrupado      
   and omr.idLaboratorioDestino in (983,23922)        
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )      
   and omrr.idUsuarioRegistro in (141,252)      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0        
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP       
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))        
) O                    
where Rechazo is not null and Rechazo > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Anio,o.Mes           
--    
select        
      Year(omrr.fechaRegistro) Anio,                   
      DateName(Month,(omrr.fechaRegistro)) Mes,      
      o.codigoOrden,     
      mc.codificacion,    
      cr.glosa 'Rechazo',    
      tm.nombre 'TipoMuestra',    
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'    
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo    
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra    
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento      
   where       
   omr.fechaRecepcionP  between       
   @fechaini       
   --'2021-01-01'      
   AND       
   dateadd(dd,1,@fechafin)         
   --dateadd(dd,1,'2021-07-01')         
   and                 
    ex.idExamenAgrupado  = @idExamenAgrupado      
   and omr.idLaboratorioDestino in (983,23922)         
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )      
   and omrr.idUsuarioRegistro in (141,252)      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))      
--    
end      
else      
If @idExamenAgrupado in (17,18,19)      
Begin      
--      
Insert into @Indicador                  
select                   
(select Count(1)      
from Orden o1 (nolock)       
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden       
inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden      
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen      
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial      
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1       
where       
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)         
and ex.idExamenAgrupado = @idExamenAgrupado         
and o.Anio = Year(o1.fechaRegistro)                  
and o.Mes  = Month(o1.fechaRegistro)       
and omr.idLaboratorioDestino = @idLaboratorio      
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                  
o.Mes2,      
o.Anio,      
o.Mes,      
sum(o.Rechazo)                  
from (                  
  select        
     Year(omrr.fechaRegistro) Anio,                  
     Month(omrr.fechaRegistro) Mes,                  
     DateName(Month,(omrr.fechaRegistro)) Mes2,      
     count(omrr.idOrdenMuestraRecepcion) Rechazo      
   from Orden o (nolock)       
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial           
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
  where       
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
   and ex.idExamenAgrupado = @idExamenAgrupado       
   and omr.idLaboratorioDestino = @idLaboratorio      
   and omrr.idcriteriorechazo in (87,122,128,117)      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion      
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))      
) O                  
where Rechazo is not null and Rechazo > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Anio,o.Mes          
--    
select        
      Year(omrr.fechaRegistro) Anio,                   
      DateName(Month,(omrr.fechaRegistro)) Mes,      
      o.codigoOrden,     
      mc.codificacion,    
      cr.glosa 'Rechazo',    
      tm.nombre 'TipoMuestra',    
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'    
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo    
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra    
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento      
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
   and ex.idExamenAgrupado = @idExamenAgrupado       
   and omr.idLaboratorioDestino = @idLaboratorio      
   and omrr.idcriteriorechazo in (87,122,128,117)      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0     
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))      
--    
End      
else    
If @idExamenAgrupado = 11      
Begin      
--  select * from establecimiento where nombre like '%micobacteri%'    
 Insert into @Indicador                  
 select                   
 (select Count(1)      
 from Orden o1 (nolock)       
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden       
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden      
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen      
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial      
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1       
 where       
 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)         
 and ex.idExamenAgrupado = @idExamenAgrupado        
 and o.Anio = Year(o1.fechaRegistro)                  
 and o.Mes  = Month(o1.fechaRegistro)       
 and omr.idLaboratorioDestino in (983,23922)      
 and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                  
 o.Mes2,      
 o.Anio,      
 o.Mes,      
 sum(o.Rechazo)                  
 from (                  
   select     distinct   
      Year(omrr.fechaRegistro) Anio,                  
      Month(omrr.fechaRegistro) Mes,                  
      DateName(Month,(omrr.fechaRegistro)) Mes2,      
      count(omrr.idOrdenMuestraRecepcion) Rechazo      
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
   where       
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
    and ex.idExamenAgrupado = @idExamenAgrupado       
    and omr.idLaboratorioDestino in (983,23922)     
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
    and omrr.idCriterioRechazo not in(79,53,73)  
    group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion      
    --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))      
 ) O           
 where Rechazo is not null and Rechazo > 0                  
 Group by o.Mes2,o.Anio, o.Mes              
 order by o.Anio,o.Mes      
 --    
    select        
      Year(omrr.fechaRegistro) Anio,                   
      DateName(Month,(omrr.fechaRegistro)) Mes,      
      o.codigoOrden,     
      mc.codificacion,    
      cr.glosa 'Rechazo',    
      tm.nombre 'TipoMuestra',    
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'    
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo    
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra    
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento      
   where       
    omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
    and ex.idExamenAgrupado = @idExamenAgrupado       
    and omr.idLaboratorioDestino in (983,23922)     
    and o.estado > 0 and o.estatus > 0 and oe.estatus > 0     
    and omrr.idCriterioRechazo not in(79,53,73)  
    order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))      
 --    
--                  
End     
else    
Begin      
--      
Insert into @Indicador                  
select                   
(select Count(1)      
from Orden o1 (nolock)       
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden       
inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden      
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen      
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial      
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1       
where       
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)         
and ex.idExamenAgrupado = @idExamenAgrupado         
and o.Anio = Year(o1.fechaRegistro)                  
and o.Mes  = Month(o1.fechaRegistro)       
and omr.idLaboratorioDestino = @idLaboratorio      
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),                  
o.Mes2,      
o.Anio,      
o.Mes,      
sum(o.Rechazo)                  
from (                  
  select        
     Year(omrr.fechaRegistro) Anio,                  
     Month(omrr.fechaRegistro) Mes,                  
     DateName(Month,(omrr.fechaRegistro)) Mes2,      
     count(omrr.idOrdenMuestraRecepcion) Rechazo      
   from Orden o (nolock)       
   inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
   inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1      
  where       
   omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
   and ex.idExamenAgrupado = @idExamenAgrupado       
   and omr.idLaboratorioDestino = @idLaboratorio      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0      
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion      
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))      
) O                  
where Rechazo is not null and Rechazo > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Anio,o.Mes          
--      
select        
      Year(omrr.fechaRegistro) Anio,                   
      DateName(Month,(omrr.fechaRegistro)) Mes,      
      o.codigoOrden,     
      mc.codificacion,    
      cr.glosa 'Rechazo',    
    tm.nombre 'TipoMuestra',    
      UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
      UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio'    
    from Orden o (nolock)       
    inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
    inner join examen ex (nolock) on oe.idExamen = ex.idExamen                               
    inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
    inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
    inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod    
    inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
    and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
    inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
    and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1      
    inner join OrdenMuestraResultadoRechazo omrr (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1    
    inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo    
    inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra    
    inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
    left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento      
   where  omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)                  
   and ex.idExamenAgrupado = @idExamenAgrupado       
   and omr.idLaboratorioDestino = @idLaboratorio      
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0    
   order by  Year(omrr.fechaRegistro),  DateName(Month,(omrr.fechaRegistro))      
--    
End      
      
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 / Total))) porcRechazosLab                 
from @Indicador                  
order by anio,NroMes         
--      
    
--    
End