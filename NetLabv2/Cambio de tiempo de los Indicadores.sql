
/*
5	ENSAYO_SONDA_LINEAL 2L
6	ENSAYO_SONDA_LINEAL 1L
select * from ExamenAgrupado 
select Distinct Anio from Indicador.Tbc_Genotype1
select Distinct Anio from Indicador.Tbc_Genotype2

declare  @idExamenAgrupado int = 13                          

declare @fechaini datetime = '01/01/2022'                         
declare @fechafin datetime = '31/12/2022' 

declare @nroDiasEntrega int = 20
      
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                 
--  
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10), FechaVerificacion varchar(10)) 
 --
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                                 
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 996, 24021))    
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden 
 and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where  
 oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991, 996, 24021))   
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,         
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
  from Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
  where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                  
 and oe.estado > 0              
--  
--  
Insert into @Indicador                          
select   
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
     o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and  o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                 
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,24021))),                          
o.Mes,                          
o.Anio,                          
o.iMes,                        
sum(o.Oportuno)                          
from @tbl_001 o  
where Oportuno is not null and Oportuno > 0                          
Group by o.iMes,o.Anio, o.Mes                       
order by o.iMes    
--select * from Indicador.VIH_CargaViralCobas6800 where Anio = 2022
--drop table Indicador.Tbc_Genotype2
--delete Indicador.Tbc_Genotype2 where Anio = 2021
--insert into Indicador.Tbc_Genotype2
----create schema Indicador
set identity_insert Indicador.VIH_CargaViralCobas6800 oFF

insert into Indicador.VIH_CargaViralCobas6800
Select distinct Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo   
--into Indicador.VIH_CargaViralCobas6800
from @Indicador    
--  

sp_helptext pNLS_OportunidadResultadoLabINS    
select * from examenagrupado    
select* from examen where  idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'    
select * from examen where idExamenAgrupado = 11    
Update Examen set idExamenAgrupado = 11 where idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'    
Update Examen set idExamenAgrupado = null where idExamenAgrupado = 11    
select * from ordenExamen where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'    
---------    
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

Modificado por: Jose Chavez      
Cambio: Se agrega nuevo " if @idExamenAgrupado = 21 " para el examen INMUNOBLOT DE VIH      
Cambio: Se agrega nuevo " if @idExamenAgrupado = 22 " para el examen Inmunofluorescencia DE VIH      
      
exec pNLS_OportunidadResultadoLabINS '01/01/2022','21/02/2023',13                   
revisar el count(1) no sirve para todos...               
5A4A5684-6FF5-48BC-AD05-79C12B66490D              
select * from examenagrupado              
select * from examen where idExamenAgrupado = 17        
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
Declare @AnioIni int, @Mes int
--
set @AnioIni = Year (@fechaini)
set @Mes     = Month(@fechaini)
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
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10),
 FechaVerificacion varchar(10))  
--    
if @idExamenAgrupado = 11              
Begin              
--    
set @nroDiasEntrega = 25   
--      
-- Select * from establecimiento where nombre like '%micobact%'    
-- Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)      
Select distinct idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)      
--  
Insert into @tbl_001  
 select    
   o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11   
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idusuarioAgregaExamen not in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991,983,24020))                          
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                          
 union all                          
 select  --ex.idExamenAgrupado,                          
   o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,             
   Month(convert(varchar(10),oe.fechavalidado,103)),                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion   
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden              
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                       
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                     
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                                        
 and oe.idusuarioAgregaExamen in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991,983,24020))                          
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                          
 Union All     
 select     
    o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,             
   Month(convert(varchar(10),oe.fechavalidado,103)),                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,     
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion           
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                 
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                     
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario               
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
 left  join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)    
 and ex.idExamenAgrupado = @idExamenAgrupado    
 and oe.idusuarioAgregaExamen is null    
 and oe.fechaAgregaExamen is null    
 and oe.estado > 0     
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                
where                           
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                          
and o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado),    
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.iMes,o.Anio, o.Mes                      
order by o.iMes                
--  
End              
else   
if @idExamenAgrupado = 13              
Begin              
--  
Insert into @tbl_001  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden 
 and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 
 and oe.fechavalidado between '01/01/2023' AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                                 
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 996, 24021))    
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where  
 oe.estatusE = 11 and  oe.fechavalidado between '01/01/2023' AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991, 996, 24021))   
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,         
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
  from Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
  where oe.estatusE = 11 
 and  oe.fechavalidado between '01/01/2023' AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                  
 and oe.estado > 0              
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                           
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                          
and o.iMes = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between '01/01/2023' AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                      
and oe.idExamenMetodo = 556 and oe.estado > 0              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)),                          
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                
-- 
End              
else            
If @idExamenAgrupado = 14   --CD4/CD8           
Begin            
--             
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                              
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991, 996, 24021))             
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion                        
union all  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
        
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 996, 24021))  
  Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion    
union all  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                  
 and oe.estado > 0               
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion          
--
--
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                           
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and   o.iMes   = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                      
and oe.idExamenMetodo = 550 and oe.estado > 0              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))),                          
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes,o.Anio, o.iMes                      
order by o.iMes                
--            
End            
else            
If @idExamenAgrupado = 17    --        
Begin              
declare @idExamen uniqueidentifier     
set @nroDiasEntrega = 5;            
set @idLaboratorio = 995;                    
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'            
         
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
set @nroDiasEntrega = 2        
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
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))            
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
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995,24023))              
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
set @nroDiasEntrega = 20     
set @idLaboratorio = 23927    
--
Select idUsuario into #Usuario 
from UsuarioEstablecimiento (nolock) 
where idEstablecimiento in (996,23927) and estado in(1,2,3)      
--      
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 21        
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
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                            
--              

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
     
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 22    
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
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                       
--              
End        
else    
if @idExamenAgrupado in (5,6)    
Begin             
PRINT '022'    
--           
Insert into @tbl_001  
select  --ex.idExamenAgrupado,                          
    o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)),          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end,  
   UbigeoEstablecimientoOrigen.Establecimiento,  
   UbigeoEstablecimientoEnvio.Establecimiento,  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103),  
   convert(varchar(10),oe.fechavalidado,103)  
 from Orden(nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3        
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                            
 where oe.estatusE = 11  
 and oe.fechavalidado  between '01/01/2023' AND dateadd(dd,1,@fechafin)                       
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 983,24020))                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion ,omr.fechaRecepcion ,oe.fechaAgregaExamen                   
 union all                          
 select  o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103),  
   convert(varchar(10),oe.fechavalidado,103)  
 from Orden(nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                             
 where oe.estatusE = 11   
 and oe.fechavalidado between '01/01/2023' AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (983,24020))                      
 and oe.idusuarioAgregaExamen in (Select idUsuario from UsuarioEstablecimiento  (nolock) where idEstablecimiento in (991,983,24020))                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,
UbigeoEstablecimientoEnvio.Establecimiento ,mc.codificacion  ,omr.fechaRecepcion ,oe.fechaAgregaExamen                      
 union all  
 select  o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,  
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion                
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                             
 where oe.estatusE = 11   
 and oe.fechavalidado between '01/01/2023' AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103),                     UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion,omr.fechaRecepcion,oe.fechaAgregaExamen  
--  
Insert into @Indicador                          
select   
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
     o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and  o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0              
and oe.fechavalidado between '01/01/2023' AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                 
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020))),                          
o.Mes,                          
o.Anio,                          
o.iMes,                        
sum(o.Oportuno)                          
from @tbl_001 o  
where Oportuno is not null and Oportuno > 0                          
Group by o.iMes,o.Anio, o.Mes                       
order by o.iMes                          
--
--
End  
--            
  

Select distinct 
        idIndicador,
        Total,Anio,Mes,NroOportuno,
        Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total)))porcOportunidad,
        @nroDiasEntrega tiempoCatalogo                   
from @Indicador  
--
--  
select * from @tbl_001 order by Anio,iMes  
--
--  select Convert(date,'01'+ '-' + Convert(varchar,MONTH(mes + '1,1'),2) + '-' + Convert(varchar,Anio,4)) from Indicador.Tbc_Genotype1

    If @idExamenAgrupado = 5
    Begin
    select idIndicador, Total, Anio, Mes, NroOportuno,porcOportunidad,tiempoCatalogo 
    from Indicador.Tbc_Genotype2
    where 
    Convert(date,'01'+ '-' + Convert(varchar,MONTH(mes + '1,1'),2) + '-' + Convert(varchar,Anio,4)) >= @fechaini
    and
    Convert(date,'01'+ '-' + Convert(varchar,MONTH(mes + '1,1'),2) + '-' + Convert(varchar,Anio,4)) <= @fechafin
    order by anio, MONTH(mes + '1,1')
    end
    if @idExamenAgrupado = 6
    Begin
     print '6'
    select idIndicador, Total, Anio, Mes, NroOportuno,porcOportunidad,tiempoCatalogo 
    from Indicador.Tbc_Genotype1
    where 
    Convert(date,'01'+ '-' + Convert(varchar,MONTH(mes + '1,1'),2) + '-' + Convert(varchar,Anio,4)) >= @fechaini
    and
    Convert(date,'01'+ '-' + Convert(varchar,MONTH(mes + '1,1'),2) + '-' + Convert(varchar,Anio,4)) <= @fechafin
    order by anio, MONTH(mes + '1,1')
    End
    --
    if @idExamenAgrupado = 13
    Begin
    select idIndicador, Total, Anio, Mes, NroOportuno,porcOportunidad,tiempoCatalogo 
    from Indicador.VIH_CargaViralCobas6800
    where 
    Convert(date,'01'+ '-' + Convert(varchar,MONTH(mes + '1,1'),2) + '-' + Convert(varchar,Anio,4)) >= @fechaini
    and
    Convert(date,'01'+ '-' + Convert(varchar,MONTH(mes + '1,1'),2) + '-' + Convert(varchar,Anio,4)) <= @fechafin
    order by anio, MONTH(mes + '1,1')
    End
--
End  
select * from Indicador.VIH_CargaViralCobas6800



