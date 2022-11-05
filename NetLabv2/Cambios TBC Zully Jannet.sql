select * from examen order by fecharegistro desc
Panel de Susceptibilidad micobacteriana por el Método para micobacterias de crecimiento lento
select * from examen where nombre like '%fluoro%'
UPdate Examen set nombrecarteraservicio = 'ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A FLUOROQUINOLONAS Y AMINOGLUCÓSIDOS/PÉPTIDOS CÍCLICOS DEL COMPLEJO MYCOBACTERIUM TUBERCULOSIS' where idExamenAgrupado = 5
insert into ExamenAgrupado select 23,'Viruela del Mono', 1,null

select * from examen where idexamen in ('F9D45CBE-2BBF-4368-ADDA-0171A90E5732','CC6400F0-4EC0-44C8-A367-1D294D4595C9') --qa
select * from examen where idexamen in ('ECAC281B-11CF-49D4-96AC-52B8EAF3E185','CC6400F0-4EC0-44C8-A367-1D294D4595C9') --prd
select * from examen where idExamenAgrupado = 11

Select * from ExamenAgrupado

Alter table Examen add nombreCarteraServicio varchar(300) default null

Update Examen set idExamenAgrupado = 11 where idexamen in ('F9D45CBE-2BBF-4368-ADDA-0171A90E5732','CC6400F0-4EC0-44C8-A367-1D294D4595C9')
Update Examen set estado = 2 where idexamen in ('CC6400F0-4EC0-44C8-A367-1D294D4595C9')
Update Examen set estado = 1 where idexamen in ('9B7F5677-2169-4C20-82B1-FBB9B9ACC098')
Update Examen set nombreCarteraServicio = 'Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento para micobacterias' where idExamen = 'F9D45CBE-2BBF-4368-ADDA-0171A90E5732'

 POR EL MÉTODO PARA MICOBACTERIAS DE CRECIMIENTO LENTO
 COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RIFAMPICINA [SUSCEPTIBILIDAD] POR METODO DE AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN SIMULTÁNEA DE LA TUBERCULOSIS

 PANEL DE SUSCEPTIBILIDAD MICOBACTERIANA POR EL METODO PARA MICOBACTERIAS DE CRECIMIENTO LENTO
 Panel de Susceptibilidad micobacteriana por el Método para micobacterias de crecimiento lento


 Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento para micobacterias.
 
 PANEL DE SUSCEPTIBILIDAD DE MYCOBACTERIUM TUBERCULOSIS EN MEDIO LIQUIDO MGIT
 Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento para micobacterias.


 loinc               - Panel de Susceptibilidad micobacteriana por el Método para micobacterias de crecimiento lento	
 Nombre Comun        - Panel de sensibilidad en medio líquido para micobacterias	
 Cartera de Servicio - Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento para micobacterias


 select * from analito where nombre like '%fluoroquinolonas%' and estado = 1
 select * from examenAnalito where idAnalito in ('DF7A8CE8-E00D-4967-81C1-33BC787F1A97','85452880-7E6D-41D5-AB58-9F993EB7AD3D')
 SELECT * FROM analito where idAnalito = '85452880-7E6D-41D5-AB58-9F993EB7AD3D'
 select * from AnalitoOpcionREsultado where idAnalito = 'DF7A8CE8-E00D-4967-81C1-33BC787F1A97'
 Update AnalitoOpcionREsultado set ordenOpcR = 0 where idanalitoOpcionResultado = '3454'
 Update AnalitoOpcionREsultado set ordenOpcR = 1 where idanalitoOpcionResultado = '3452'
 Update AnalitoOpcionREsultado set ordenOpcR = 2 where idanalitoOpcionResultado = '3453'

3452	AMINOGLUCOSIDOS
3453	KANAMICINA
3454	FLUOROQUINOLONAS



sp_helptext pNLS_OportunidadResultadoLabINS

Update Usuario set contrasenia = PWDENCRYPT('123') where login = 'kbautista'
/*    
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
*/    
/*    
Modificado por: Jose Chavez    
Cambio: Se agrega nuevo " if @idExamenAgrupado = 21 " para el examen INMUNOBLOT DE VIH    
Cambio: Se agrega nuevo " if @idExamenAgrupado = 22 " para el examen Inmunofluorescencia DE VIH    
    
exec pNLS_OportunidadResultadoLabINS '01/01/2022','31/12/2022',11                 
--revisar el count(1) no sirve para todos...             
--5A4A5684-6FF5-48BC-AD05-79C12B66490D            
--select * from examenagrupado            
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
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10), FechaVerificacion varchar(10))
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
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3 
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
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                        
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
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                    
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 996, 24021))           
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
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                    
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))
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
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                    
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
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                        
and   o.iMes   = Month(convert(varchar(10),oe.fechavalidado,103))                        
and oe.estatusE = 11                        
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                        
and ex.idExamenAgrupado = @idExamenAgrupado                    
and oe.idExamenMetodo = 550 and oe.estado > 0            
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                        
o.Mes,                        
o.Anio,                        
o.iMes,                        
sum(o.Oportuno)                        
from @tbl_001 O                         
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
set @nroDiasEntrega = 20 --    
set @idLaboratorio = 23927      
-- Select * from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)    
Select idUsuario into #Usuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)    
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
--
select * from @tbl_001 order by Mes
--
--                       
End





sp_helptext pNLI_InsertarNuevoExamenAnalista

CREATE PROCEDURE [dbo].[pNLI_InsertarNuevoExamenAnalista]        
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
  set @idExamenMetodo = (Select TOP 1 idExamenMetodo from ExamenMetodo where idExamen =  @idExamen and estado = 1)      
      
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
  SELECT NEWID(),@newIdOrdenExamen,1,@idUsuario,ea.idAnalito,ea.ordenAnalito       
  from ExamenAnalito ea (nolock)  
  where ea.idExamen = @idExamen and estado = 1   
  And ea.OrdenAnalito = (Select Max(eax.ordenAnalito) from ExamenAnalito eax (nolock) where eax.idExamen = @idExamen and ea.estado = 1) --Revisar si el examen tiene mas de un componente o analito jmuga 26-09-2022  
 -- SELECT * FROM ExamenAnalito where idexamen = '9220255f-1b29-455b-ac42-4b14b517f3d3'      
-- and estado =1      
 END        
      
Commit Transaction           
         
END    


SELECT *
  from ExamenAnalito ea (nolock)  
  where ea.idExamen = 'F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC' and estado = 1   
  And ea.OrdenAnalito = (Select Max(eax.ordenAnalito)   from ExamenAnalito eax (nolock) where eax.idExamen = 'F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC' and ea.estado = 1)

Update OrdenExamen set idExamenMetodo = null,ingresado = null,fechaIngreso= null,idUsuarioIngreso = null, estatusE = 7 
where idOrdenexamen in (Select idOrdenExamen 
from OrdenExamen 
where idExamen in ('F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC','27D34187-2FD3-4E65-9BD8-5F4A1E2032DE','1FFF2FD5-D3A5-422C-92C7-7DB2E18F50DF') 
and  idOrden in (
Select Distinct idOrden from OrdenMuestra where idMuestraCod in (
select idMuestRaCod from MuestraCodificacion 
where codificacion in('06194AAAWQ','06170AAGFF','06171AADGW','05618AAAXS','05617AAXPV','16391AAOOP','17024AAWAF','05772AADKA','05619AAAIU','0618644BVK','05787AABZV',
'05835AABDG','106122AAATJ','06161AAAAU','105987ACCVJ','061244ADGQ','06067AAAGL','4061334AFDS','06114AAAAU','05987ACDBG','16630AAAAW','05987ACDBH','06141AACDM','06164AABHI','05670AAAJU',
'05806AABDL','05862AAMSZ','05923AALLO','05946ADYJF','05923AALND','05897AADZU','05853AASNB','05946AEAPU','00461ACBMJ'))))


--'07126AAGVY','05299AAEHI','18237AAGNY','05220AACQF','05251AAGAP','18237AAGOF','05299AAEIV','05258AACDZ','18237AAGQP','18237AAGQQ','05204AASHC','05231AAGKP','06239AAGGW'



Update OrdenResultadoAnalito set idAnalito = 'DF7A8CE8-E00D-4967-81C1-33BC787F1A97', resultado = null, convresultado = null
where idOrdenResultadoAnalito in (select idOrdenResultadoAnalito 
from OrdenResultadoAnalito
Where
idAnalito = '85452880-7E6D-41D5-AB58-9F993EB7AD3D' and
idOrdenExamen in (Select idOrdenExamen 
from OrdenExamen 
where idExamen in ('F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC','27D34187-2FD3-4E65-9BD8-5F4A1E2032DE','1FFF2FD5-D3A5-422C-92C7-7DB2E18F50DF') 
and  idOrden in (
Select Distinct idOrden from OrdenMuestra where idMuestraCod in (
select idMuestRaCod from MuestraCodificacion 
where codificacion in('06186AABVK','06122AAATJ','05987ACCVJ','06124AADGQ','06087AAAGL','06133AAFDS','06164AABHJ')))))


--'06194AAAWQ','06170AAGFF','06171AADGW','05618AAAXS','05617AAXPV','16391AAOOP','17024AAWAF','05772AADKA','05619AAAIU','0618644BVK','05787AABZV','05835AABDG','106122AAATJ',
--'06161AAAAU','105987ACCVJ','061244ADGQ','06067AAAGL','4061334AFDS','06114AAAAU','05987ACDBG','16630AAAAW','05987ACDBH','06141AACDM','06164AABHI','05670AAAJU','05806AABDL','05862AAMSZ','05923AALLO',
--'05946ADYJF','05923AALND','05897AADZU','05853AASNB','05946AEAPU','00461ACBMJ'

--'07126AAGVY','05299AAEHI','18237AAGNY','05220AACQF','05251AAGAP','18237AAGOF','05299AAEIV','05258AACDZ','18237AAGQP','18237AAGQQ','05204AASHC','05231AAGKP','06239AAGGW'


Select * 
from OrdenExamen 
where idExamen in ('F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC','27D34187-2FD3-4E65-9BD8-5F4A1E2032DE','1FFF2FD5-D3A5-422C-92C7-7DB2E18F50DF') 
and  idOrden in (
Select Distinct idOrden from OrdenMuestra where idMuestraCod in (
select idMuestRaCod from MuestraCodificacion 
where codificacion in('06186AABVK')))


('06194AAAWQ','06170AAGFF','06171AADGW','05618AAAXS','05617AAXPV','16391AAOOP','17024AAWAF','05772AADKA','05619AAAIU','0618644BVK','05787AABZV','05835AABDG','106122AAATJ',
'06161AAAAU','105987ACCVJ','061244ADGQ','06067AAAGL','4061334AFDS','06114AAAAU','05987ACDBG','16630AAAAW','05987ACDBH','06141AACDM','06164AABHI','05670AAAJU','05806AABDL','05862AAMSZ','05923AALLO',
'05946ADYJF','05923AALND','05897AADZU','05853AASNB','05946AEAPU','00461ACBMJ')))



  F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC	DF7A8CE8-E00D-4967-81C1-33BC787F1A97	2	1	2022-10-03 17:16:09.570
F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC	85452880-7E6D-41D5-AB58-9F993EB7AD3D	1	1	2019-06-14 09:28:27.920
27D34187-2FD3-4E65-9BD8-5F4A1E2032DE	85452880-7E6D-41D5-AB58-9F993EB7AD3D	1	1	2018-08-20 05:39:31.237
1FFF2FD5-D3A5-422C-92C7-7DB2E18F50DF	85452880-7E6D-41D5-AB58-9F993EB7AD3D	1	1	2018-08-20 05:41:53.290

SELECT top 200 * FROM ordenResultadoAnalito where idAnalito in ('DF7A8CE8-E00D-4967-81C1-33BC787F1A97','85452880-7E6D-41D5-AB58-9F993EB7AD3D') order by fechaREgistro desc

select* from Examen where idExamen in ('F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC','27D34187-2FD3-4E65-9BD8-5F4A1E2032DE','1FFF2FD5-D3A5-422C-92C7-7DB2E18F50DF')

select * from ExamenAnalito where idExamen in ('F4CB1C9D-4D42-410B-ABF1-2250A4B44DEC','27D34187-2FD3-4E65-9BD8-5F4A1E2032DE','1FFF2FD5-D3A5-422C-92C7-7DB2E18F50DF')
ENSAYO DE SONDA LINEAL EN ADN PARA EVALUACION DE LA RESISTENCIA A DROGAS ANTITUBERCULOSAS DE SEGUNDA LINEA
ENSAYO DE SONDA LINEAL EN AISLADOS PARA EVALUACION DE LA RESISTENCIA A DROGAS ANTITUBERCULOSAS DE SEGUNDA LINEA
ENSAYO DE SONDA LINEAL EN ESPUTO PARA EVALUACION DE LA RESISTENCIA A DROGAS ANTITUBERCULOSAS DE SEGUNDA LINEA


SELECT * FROM CRiterioREchazo

select * from ubigeoPaciente where idUbigeo = '210101'

select * from ANalito where nombre = 'MICOBACTERIAS COMUNES (CM)'
select * from ANalito where nombre = 'ESPECIES MICOBACTERIAS ATÍPICAS (AS)'
select * from analitoOpcionREsultado where idAnalito = 'E3B114C8-DE8B-4455-8E88-F6461686636B'
Update analitoOpcionREsultado set estado =  2 where idAnalitoOpcionResultado = '1488'
Update analitoOpcionREsultado set estado =  2 where idAnalitoOpcionResultado = '1475'


select * from analitoOpcionREsultado where idAnalito = 'F1865FE0-6852-4136-8639-5F45A672616E'
select * from analitoOpcionREsultado where ESTADO = 2

Update analitoOpcionREsultado set estado =  2 where idAnalitoOpcionResultado = '1454'

             "num_solicitud"  : "sol_0001",
            "cod_tip_doc_paciente" : "1",  
            "num_doc_paciente"  : "43699165",
            "nombres_paciente"  : "Juan Jose",
            "ape_pat_paciente"  : "MUGA",
            "ape_mat_paciente"  : "RIVERA",
            "mail_paciente"  : "jmuga@ins.gob.pe",
            "celular_paciente"  : "956500380",
            "fec_nac_nacimiento"  :"01/01/1986",
        "pais"  : "86",
        "dir_actual_paciente"  : "S/N",
        "ubigeo_actual_paciente"  :"010101",
        "dir_reniec_paciente" : "S/N",
        "ubigeo_reniec_paciente"  :"010101",
        "sexo"  :"1",
        "eess_origen" : "00024367",
        "eess_destino"  : "00024367",
        "cod_tip_muestra"  :"217",
        "fec_obt_muestra"  :"10/07/2022",
        "fec_sol_examen"  :"10/07/2022",
		"cod_tip_doc_solicitante"  :"1",
        "num_doc_solicitante"  :"43699165",
        "num_col_solicitante"  :"002221",
        "nombres_solicitante"  : "Juan Jose",
        "ape_pat_solicitante"   : "MUGA",
        "ape_mat_solicitante"  : "RIVERA",
        "num_tel_solicitante"  : "956500380",
        "des_mail_solicitante"  : "JMUGA@INS.GOB.PE",
        "cod_renipress_solicitante"  :"00024367",
        "fec_solicitud"  :"30/06/2022",
sp_helptext pNLS_OpcionesByAnalito

/*******************************************************************************      
Descripcion: Obtiene las opciones ingresados por cada analito.      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron TIPO Y DESCRIPCION por SOTERO BUSTAMANTE      
exec pNLS_OpcionesByAnalito '658dd06a-9d49-4539-a43b-5b72354041ea',-1    
*******************************************************************************/       
ALTER PROCEDURE [dbo].[pNLS_OpcionesByAnalito]    
@idAnalito uniqueidentifier,    
@idPlataforma varchar(2) = null        
AS      
BEGIN        
SET NOCOUNT ON        
IF NOT EXISTS(SELECT 'S' FROM AnalitoOpcionResultado a        
    inner join TipoDato ldt on ldt.estado = 1 and ldt.idTipo = a.tipo     
    WHERE a.estado=1 and a.idAnalito = @idAnalito)    
BEGIN    
 SELECT a.idAnalito,    
     1 idAnalitoOpcionResultado,     
     a.nombre glosa,    
     a.estado,    
     1 ordenOpcR,     
     tipo,     
     ldt.descripcion TipoRespuesta,     
     a.idAnalito idOpcionParent     
 FROM Analito a        
 inner join TipoDato ldt on ldt.estado = 1 and ldt.idTipo = a.tipo    
 WHERE a.estado=1 and a.idAnalito = @idAnalito;      
END    
ELSE    
 BEGIN    
  If @idPlataforma > 0    
   Begin    
   print ('1')    
     SELECT a.idAnalito,a.idAnalitoOpcionResultado, a.glosa,a.estado,a.ordenOpcR, tipo, descripcion TipoRespuesta, idOpcionParent, idAnalitoCabeceraVariable  , visible   
     FROM AnalitoOpcionResultado a        
     inner join TipoDato ldt on ldt.estado = 1 and ldt.idTipo = a.tipo    
     inner join AnalitoOpcionResultadoPlataforma aorp on a.idAnalitoOpcionResultado = aorp.idAnalitoOpcionResultado and aorp.idPlataforma = @idPlataforma    
     WHERE a.estado in (1,2) and a.idAnalito = @idAnalito    
     order by a.ordenOpcR;     
   End    
  Else    
   Begin    
   print ('2')    
     SELECT a.idAnalito,a.idAnalitoOpcionResultado, a.glosa,a.estado,a.ordenOpcR, tipo, descripcion TipoRespuesta, idOpcionParent, idAnalitoCabeceraVariable, visible ,    
     (select convert(varchar(50),p.Plataforma) +',' AS 'data()'   
      from Plataforma p   
      inner join AnalitoOpcionResultadoPlataforma aorp on p.idPlataforma = aorp.idPlataforma     
      where aorp.idAnalitoOpcionResultado = a.idAnalitoOpcionResultado and aorp.estado = 1 FOR XML PATH('')) Platafroma     
  
     FROM AnalitoOpcionResultado a        
     inner join TipoDato ldt on ldt.estado = 1 and ldt.idTipo = a.tipo    
     WHERE a.estado in (1,2) and a.idAnalito = @idAnalito    
     order by a.ordenOpcR;     
   End   
 END        
END 



sp_helptext pNLS_ReportexOrden_DatosExamenes
Select * from examen where nombreCarteraServicio is not null
Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento para micobacterias
Update Examen set idExamenAgrupado = 11, nombreCarteraServicio = Upper('Panel de sensibilidad a drogas antituberculosis en medio de cultivo líquido con indicador de crecimiento de micobacterias')
where idExamen = 'ECAC281B-11CF-49D4-96AC-52B8EAF3E185'
select * from examen order by fecharegistro desc
/*******************************************************************************                      
Descripcion: Obtiene informacion de la orden y los datos de las pruebas.                      
Creado por: Terceros                      
Fecha Creacion: 01/01/2017                      
Modificacion: Se agegaron comentarios                   
     Se visualiza la muestra primaria del examen - Marcos MejifechaValidadoa 04-11-2019      
  Se modifica tabala exameninacal, se agrga nueva funcion - Inacal = (select dbo.fNLS_ExamenInacal(IsNull(oe.fechaValEdicion,oe.fechaValidado),ex.idExamen,em.idExamenMetodo)) - JMUGA 21092021    
EXEC pNLS_ReportexOrden_DatosExamenes '5A753CAF-0485-43DB-BF74-C3DA847390BF',2100,'3CEABF32-83F9-42EC-A78C-F6789457D9FC'                
*******************************************************************************/                      
ALTER PROCEDURE [dbo].[pNLS_ReportexOrden_DatosExamenes]    
@idOrden uniqueidentifier,                      
@idLaboratorioDestino int,                      
@idOrdenExamen varchar(1000)                      
AS                      
BEGIN                    
                
 Declare @idTipoMuestraPrimaria int, @tipoExamen int, @TipoMuestraPrimaria varchar(50)    
    
 Select @tipoExamen = COUNT(1) from OrdenExamen     
 where idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))     
 and idEnfermedad = 1005634      
 and idTipoMuestra in (75,142,143)    
   
 if  @tipoExamen >0   
 Begin  
    select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre    
 from OrdenExamen oe (nolock)    
 inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and conformeP = 1        
 inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra        
 where  idOrdenMuestraRecepcion in         
 (select isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)    
    from OrdenExamen oe     
    inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
    inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial        
    where oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ',')))   
 End  
 else  
 Begin  
 select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre    
 --select tm.idTipoMuestra, tm.nombre    
 from OrdenExamen oe (nolock)    
 inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
 inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra        
 where  oe.idOrdenExamen  in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))   
 End  
  
-- select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre    
--from OrdenExamen oe (nolock)    
--inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
--inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and conformeP = 1        
--inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra        
--where idOrdenMuestraRecepcion in         
--   (select isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)    
--   from OrdenExamen oe     
--   inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
--   inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial        
--   where oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ',')))     
    
 ----    sp_help examen
 select distinct o.idOrden, o.idEstablecimiento,-- tm.nombre as TipoMuestra,     
 case when @tipoExamen > 0 and @idTipoMuestraPrimaria in (75,142,143) and oe.idEnfermedad = 1005634 then [dbo].[fNLS_DevuelveValorDatoClinico](@idOrden,500,1005634,159)   
 else @TipoMuestraPrimaria end as TipoMuestraPrimaria,      
 tm.nombre as TipoMuestraProcesada,       
 u.idProfesion,u2.idProfesion,                  
 --(select glosa from ListaDetalle where idLista = 12 and idDetalleLista = u.idProfesion),                
 --(select glosa from ListaDetalle where idLista = 12 and idDetalleLista = u2.idProfesion),                
 --' - Nro Colegiatura: ' + Convert(varchar(10),Isnull(u.codigoColegio,'')),                
 --' - Nro Colegiatura: ' + Convert(varchar(10),Isnull(u2.codigoColegio,'')),                
 enf.nombre Enfermedad,               
 Case 
    When ex.idexamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','5A4A5684-6FF5-48BC-AD05-79C12B66490D') 
    Then ex.nombre + ' ' + em.Glosa  
    when ex.nombreCarteraServicio is not null then ex.nombreCarteraServicio
    else ex.nombre End nombreExamen,              
 a.nombre AS Componente,              
 ora.Resultado,              
 ValorReferencia = AVN.glosa ,                      
 (select isnull(glosa2,'') from ListaDetalle where idLista = 12 and idDetalleLista = u.idProfesion) + ' ' + u.nombres + ' ' + u.apellidoPaterno + ' ' + u.apellidoMaterno                 
 + ' - '  +   (CASE                 
        WHEN u.idProfesion = 1 THEN 'CMP '                
        WHEN u.idProfesion = 2 THEN 'COP '                
        WHEN u.idProfesion = 3 THEN 'CBP '                
        WHEN u.idProfesion = 6 THEN 'CEP '                
        WHEN u.idProfesion = 7 THEN 'CTMP '                
        ELSE '' END) +                 
  Convert(varchar(10),Isnull(u.codigoColegio,'')) AS Analista,                      
 (select isnull(glosa2,'') from ListaDetalle where idLista = 12 and idDetalleLista = u2.idProfesion)  + ' ' + u2.nombres + ' ' + u2.apellidoPaterno + ' ' + u2.apellidoMaterno                 
    + ' - '  +   (CASE                 
        WHEN u2.idProfesion = 1 THEN 'CMP '                
        WHEN u2.idProfesion = 2 THEN 'COP '                
        WHEN u2.idProfesion = 3 THEN 'CBP '                
        WHEN u2.idProfesion = 6 THEN 'CEP '                
        WHEN u2.idProfesion = 7 THEN 'CTMP '      
        ELSE '' END) +Convert(varchar(10),Isnull(u2.codigoColegio,'')) AS Verificador,                      
                      
 CASE                      
  WHEN exists (select 's' from OrdenResultadoAnalito where idOrdenExamen = @idOrdenExamen and idSecuen > 1)                      
  THEN convert(varchar(10),ora.fechaRegistro,103)+' - '+ convert(varchar(5),ora.fechaRegistro,108)                       
  ELSE convert(varchar(10),oe.fechaValidado,103)+' - '+ convert(varchar(5),oe.fechaValidado,108) END as FechaHoraEmision,                      
  oe.fechaValidado,    
 convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion ,                    
 ora.idsecuen NroSecuencia, oe.estatusSol,    ora.interpretacion,    
 case when ld.idDetalleLista = 0 then null else LD.glosa end Unidad,    
 nroInforme = (Select top 1 numeroinforme from Informe where idorden = o.idorden and idordenexamen = oe.idordenexamen and nrosecuencia = ora.idsecuen and numeroinforme is not null),                  
 Case When ex.idexamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1','5A4A5684-6FF5-48BC-AD05-79C12B66490D') Then '' else em.Glosa end as Metodo ,            
 ex.iPruebaRapida,oepr.nombreEjecutor, plt.Plataforma, ex.idexamen, ex.idExamenAgrupado,         
     
 --Case When ex.idexamen in (select idExamen from ExamenInacal) Then 1       
 --     when ex.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' and em.idExamenMetodo = 556 then 1 Else 0 end as Inacal                   
 Inacal = (select dbo.fNLS_ExamenInacal(IsNull(oe.fechaValEdicion,oe.fechaValidado),ex.idExamen,em.idExamenMetodo)),  
 case when ex.idExamen = '0562EA1D-3A2F-4A80-B1F5-552D826B22F7' then dbo.fNLS_DevuelveValorDatoClinico(o.idOrden,691,1005635,79) else '' end as NroMuestra       
 from Orden o (nolock)                      
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                    
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                       
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad                       
 left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo                       
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen                      
 --inner join Informe inf (nolock) on inf.idorden = o.idorden and inf.idordenexamen = ora.idordenexamen                    
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito                      
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1                    
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                       
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                       
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden                       
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                       
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden                      
 inner join TipoMuestra tm (nolock) on tm.idTipoMuestra =  om.idTipoMuestra--ISNULL(@idTipoMuestra,OM.idTipoMuestra)                      
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino                      
 JOIN dbo.Usuario u (NOLOCK) ON isnull(oe.idUsuarioIngEdicion,oe.idUsuarioIngreso) = u.idUsuario                      
 JOIN dbo.Usuario u2 (NOLOCK) ON oe.idUsuarioValidado = u2.idUsuario                      
 left join Paciente p (nolock) on p.idPaciente = o.idPaciente                       
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito                      
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))                      
 left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7             
 left join OrdenEjecutorPruebaRapida oepr on o.idOrden = oepr.idOrden                    
 left join Plataforma plt (nolock) on oe.idPlataforma = plt.idPlataforma          
 inner join ListaDetalle LD (nolock) on A.idListaUnidad = LD.idDetalleLista and LD.idLista = 2          
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1                      
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6                      
 and oe.validado = 1 and o.idOrden = @idOrden                      
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento (nolock) where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))                     
 and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))                      
 order by TipoMuestraPrimaria                       
END 


sp_helptext pNLS_NewReporteResultadoByExamen_Detalle

/*******************************************************************************  
Descripcion: Obtiene informacion del detalle de los resultados para el reporte de resultados   
Creado por: Terceros  
Fecha Creacion: 01/01/2017  
Modificacion: Se agegaron comentarios  
*******************************************************************************/  
CREATE PROCEDURE [dbo].[pNLS_NewReporteResultadoByExamen_Detalle]  
@idOrden uniqueidentifier,  
@idExamen uniqueidentifier  
AS  
BEGIN  
   
 SELECT   
  mc.codificacion,   
  tm.nombre,  
  a.nombre AS analito,  
  ora.resultado,  
  avn.valorInferior,  
  avn.valorSuperior,  
  ora.observacion  
 FROM dbo.Orden o (NOLOCK)  
 JOIN dbo.OrdenExamen oe (NOLOCK) ON oe.idOrden = o.idOrden  
 JOIN dbo.OrdenMuestra om (NOLOCK) ON om.idOrden = o.idOrden  
 JOIN dbo.OrdenExamenOrdenMuestra oeom (NOLOCK) ON oeom.idOrdenExamen = oe.idOrdenExamen AND oeom.idOrdenMuestra = om.idOrdenMuestra  
 JOIN dbo.MuestraCodificacion mc (NOLOCK) ON mc.idMuestraCod = om.idMuestraCod  
 JOIN dbo.TipoMuestra tm (NOLOCK) ON tm.idTipoMuestra = om.idTipoMuestra  
 JOIN dbo.Examen e (NOLOCK) ON e.idExamen = oe.idExamen  
 JOIN dbo.ExamenMetodo em (NOLOCK) ON em.idExamen = e.IdExamen  
 JOIN dbo.Enfermedad e2 (NOLOCK) ON e2.idEnfermedad = oe.idEnfermedad  
 JOIN dbo.OrdenResultadoAnalito ora (NOLOCK) ON ora.idOrdenExamen = oe.idOrdenExamen  
 JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito  
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito  
 WHERE o.idOrden = @idOrden AND e.idExamen = @idExamen AND oe.validado = 1  
 Group by  mc.codificacion,   
    tm.nombre,  
    a.nombre,  
    ora.resultado,  
    avn.valorInferior,  
    avn.valorSuperior,  
    ora.observacion  
END  
  
  sp_helptext pNLI_AnalitoOpcion


  
  
  
/*******************************************************************************   
Descripcion: Registra información de Analitos y sus opciones.    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Modificacion: Se agegaron @idTipo  Insertar tipo de opciones por SOTERO BUSTAMANTE  
Fecha Creacion: 01/01/2018     
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLI_AnalitoOpcion]    
@idAnalito uniqueidentifier,    
@glosa varchar(500),    
@orden varchar(3),    
@idUsuarioRegistro int,  
@idopcionParent varchar(50),  
@idTipo int,  
@plataforma varchar(20)    
AS    
BEGIN    
--  
SET NOCOUNT ON    
--  
 IF rtrim(ltrim(@glosa))!='' and LEN(rtrim(ltrim(@glosa)))>0    
 BEGIN    
  IF NOT EXISTS(SELECT 1 FROM AnalitoOpcionResultado WHERE idAnalito=@idAnalito AND glosa=rtrim(ltrim(@glosa)))    
  BEGIN    
   INSERT INTO AnalitoOpcionResultado    
   (idAnalito,idOpcionParent,glosa,ordenOpcR,tipo,idUsuarioRegistro)    
   VALUES    
   --(@idAnalito,IsNull(@idopcionParent,@idAnalito),UPPER(rtrim(ltrim(@glosa))),@orden,@idTipo,@idUsuarioRegistro)    
   (@idAnalito,IsNull(@idopcionParent,@idAnalito),rtrim(ltrim(@glosa)),@orden,@idTipo,@idUsuarioRegistro)   
     
   Declare @idAnalitoOpcionResultado int = (select top 1 idAnalitoOpcionResultado from AnalitoOpcionResultado where idAnalito = @idAnalito and glosa = @glosa and estado = 1)  
   If not exists(select 'm' from AnalitoOpcionResultadoPlataforma where idAnalitoOpcionResultado = @idAnalitoOpcionResultado and estado = 1)  
   Begin  
    INSERT INTO AnalitoOpcionResultadoPlataforma  
 SELECT @idAnalitoOpcionResultado,convert(int,Item),1,getdate(),@idUsuarioRegistro,null,null FROM dbo.fNLS_SplitString(@plataforma, ',')  
   End  
  END    
 END    
END  





sp_helptext pNLS_ExamenByNombreAndLaboratorioAndTmuestra

/*******************************************************************************  
Descripcion: Obtiene informacion de las examenes activas filtradas por Nombre.  
Creado por: Juan Muga  
Fecha Creacion: 06/11/2018  
select * from orden where codigoOrden = '05987AAA164'  
select * from ordenexamen where idOrden = 'F7A65BA5-960A-4A33-80B9-A8DF275AB792'  
select * from enfermedad   
Exec pNLS_ExamenByNombreAndLaboratorioAndTmuestra 'panel','2f28dc74-7f04-44df-9fef-f1ba72706d7d',1005634  
*******************************************************************************/  
CREATE Procedure [dbo].[pNLS_ExamenByNombreAndLaboratorioAndTmuestra]    
@nombre varchar(50),    
@idOrden uniqueidentifier,  
@idEnfermedad int  
AS        
BEGIN        
 SET NOCOUNT ON  
 --  
  SELECT  Distinct e.idExamen,          
  substring(LTRIM(RTRIM(e.DESCRIPCION)),0,180) as 'nombre'    ,             
  'LOINC: '+isnull(CAST(LTRIM(RTRIM(e.LOINC))       
  AS VARCHAR(10)),'') +     ' - CPT: ' + isnull(CAST(LTRIM(RTRIM(CPT)) AS VARCHAR(8)),'')+          
  ' - '+ LTRIM(RTRIM(e.descripcion)) as 'descripcion'       
  from Examen e    
  INNER JOIN EnfermedadExamen ee ON e.idExamen = ee.idExamen  and e.estado = 1  AND (e.idGenero =  1  OR e.idGenero = 3)      
  inner JOIN ExamenAnalito ea on e.idexamen = ea.idexamen and ea.estado = 1  
  inner JOIN ExamenMetodo em on e.idexamen = em.idexamen and em.estado = 1        
  inner JOIN ExamenTipoMuestra etm on e.idexamen = etm.idexamen and etm.estado = 1  
  INNER JOIN TipoMuestra tm on etm.idTipoMuestra = tm.idTipoMuestra and tm.estado = 1  
  inner join TipoMuestraCriterioRechazo tmcr on tmcr.idTipoMuestra = tm.idTipoMuestra and tmcr.estado = 1  
  inner join PresentacionMuestra pm on pm.idTipoMuestra =tm.idTipoMuestra and pm.estado = 1  
  inner JOIN AreaProcesamientoExamen ape on e.idexamen = ape.idexamen and ape.estado = 1  
  --inner join (select idEnfermedad,idExamen,idTipoMuestra   
  --   from ordenexamen   
  --   where idorden = @idOrden) OrdenExamen   
  --on tm.idtipoMuestra = OrdenExamen.idTipoMuestra and ee.idEnfermedad = OrdenExamen.idEnfermedad  
  where LTRIM(RTRIM(e.descripcion)) LIKE '%'+LTRIM(RTRIM(@nombre))+'%'  
  and ee.idEnfermedad = @idEnfermedad  
 --  
 END   