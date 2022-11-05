select distinct idCriterioRechazo from OrdenMuestraResultadoRechazo where idCriterioRechazo in (67,109,127)
select distinct idCriterioRechazo from OrdenMuestraRecepcionRechazo where idCriterioRechazo in (67,109,127)

select * from examenagrupado
select * from CriterioRechazo 
where idcriteriorechazo in (67,109,127)

select * from Establecimiento where nombre like '%micobac%'
13	CARGA_VIRAL	1
14	CD4/CD8	1
select datename(month,2)
Exec pNLS_RechazoCodificacion '01/01/2021','01/12/2021' ,19

Alter Procedure pNLS_RechazoCodificacion
@fechaini datetime,            
@fechafin datetime,
@idExamenAgrupado int
As            
Begin

Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)  
Declare @Rechazos Table(Anio int,NroMes int,MesNombre varchar(50), Rechazo varchar(100),EstablecimientoOrigen varchar(200), fecha datetime, Usuario varchar(200))
--Declare @fechaini datetime, @fechafin datetime,@idExamenAgrupado int

--set @fechaini = '01/01/2020'
--set @fechafin = '01/07/2021'    
--set @idExamenAgrupado = 18
print '1'
Insert into @Rechazos
select  --usuariollegada
	Year(omrr.fechaRegistro) Anio,            
	Month(omrr.fechaRegistro) Mes,            
	DateName(Month,(omrr.fechaRegistro)) Mes2,
	Rechazo = cr.Glosa,
	EstablecimientoOrigen = (select nombre from Establecimiento  (nolock) where idestablecimiento = o.idestablecimiento  and estado = 1),
	omr.fechaRecepcion,
	Usuario = (select nombres + ', ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario u (nolock) where u.idUsuario = o.idUsuarioRegistro )
	from Orden o (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0
	inner join OrdenMuestraResultadoRechazo omrr  (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
	inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo and cr.estado  = 1
where 
	omr.fechaRecepcion between @fechaini AND dateadd(dd,1,@fechafin)            
	and ex.idExamenAgrupado = @idExamenAgrupado 
	and omrr.idcriteriorechazo in (67,109,127)
	and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
	and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
--
print '2'
Insert into @Indicador      
	select             
	(select count(1)
	from Orden o1 (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 1
	where 
		 omr.fechaRecepcion between @fechaini AND dateadd(dd,1,@fechafin)            
		and o.Anio = Year(omr.fechaRecepcion)            
		and o.NroMes  = Month(omr.fechaRecepcion)
		and ex.idExamenAgrupado = @idExamenAgrupado 
		and o1.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
		and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0 ),            
	o.MesNombre,
	o.Anio,
	o.NroMes,
	--sum(o.NroRechazo)            
	--case when count(o.Rechazo) >= 1 then 1 else 0 end
	count(o.Rechazo)
	from  @Rechazos O            
	--where NroRechazo is not null and NroRechazo > 0            
	Group by o.NroMes,o.Anio, o.MesNombre        
	order by o.Anio,o.NroMes            
--      
--
print '3'
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 /Total))) porcRechazos           
from @Indicador
order by anio,NroMes   
-- Total Rechazos Agrupados
--
select * from @Rechazos order by anio,NroMes ,EstablecimientoOrigen,usuario
print '4'

Select Anio, NroMes,MesNombre,
Count(Rechazo) TotalRechazos,
EstablecimientoOrigen 
from @Rechazos 
group by Anio, NroMes,
EstablecimientoOrigen,MesNombre
-- ranking del mas animal

--SELECT
--	Anio, 
--	NroMes,
--	MesNombre,
--	Count(rechazo) r,
--	Usuario,
--	RANK () OVER ( 
--		--PARTITION BY Usuario
--		--BY Count(Rechazo)
--		ORDER BY Count(1) desc
--		--group by Usuario
--	) usuario_rank
--from @Rechazos 
--group by Usuario,
--    Anio, 
--	NroMes,MesNombre
	--
SELECT
Anio, 
NroMes,
MesNombre,
Count(Rechazo) r,
Usuario	,'' as usuario_rank
from @Rechazos 
group by Usuario,
    Anio, 
	NroMes,
	MesNombre
order by Count(Rechazo) asc
End

N° de muestras rechazadas por incumplimiento de criterios de aceptación x 100 / N° total de muestras recibidas en el ROM



select * from ExamenAgrupado 
5	ENSAYO_SONDA_LINEAL 2L
6	ENSAYO_SONDA_LINEAL 1L

Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)  
declare @fechaini datetime,    @fechafin datetime 

set @fechaini = '2021-01-01'
set @fechafin = '2021-01-07'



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
and ex.idExamenAgrupado = 5 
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
    ex.idExamenAgrupado  = 5
   and omr.idLaboratorioDestino = 983  
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )
   and omrr.idUsuarioRegistro in (141,252)
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
   group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion -- ,omr.fechaRecepcionP 
   --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))  
) O              
where Rechazo is not null and Rechazo > 0              
Group by o.Mes2,o.Anio, o.Mes          
order by o.Anio,o.Mes     



Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 /Total))) porcRechazos           
from @Indicador
order by anio,NroMes 


select * from criteriorechazo where idCriterioRechazo in (
select distinct(idCriterioRechazo) 
from Orden o (nolock)   
inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1   and omr.conformeP = 0
inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1   
where omrr.estado = 1
and ex.idExamenAgrupado in(5,6)
)
order by tipo

select  --omr.fechaRecepcionP ,
    distinct  case when count(omrr.idOrdenMuestraRecepcion) >= 1 then 1 else 0 end Rechazos,ex.idExamen,omrr.idOrdenMuestraRecepcion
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
   omr.fechaRecepcionP  between 
   --@fechaini 
   '2021-01-01'
   AND 
   --dateadd(dd,1,@fechafin)   
   dateadd(dd,1,'2021-30-07')   
   and           
    ex.idExamenAgrupado in(5,6)   
   and omr.idLaboratorioDestino = 983  
   and omrr.idcriteriorechazo in (14,16,123,7,10,11,61,8 )
   and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
   and omrr.idOrdenmuestrarecepcion = 'FC0E09DA-54B1-4E31-AEBB-8D206393E1CF'
   group by ex.idExamen,omrr.idOrdenMuestraRecepcion

select * from ordenmuestrarecepcion where idOrdenmuestrarecepcion = 'FC0E09DA-54B1-4E31-AEBB-8D206393E1CF'
select * from OrdenMuestraResultadoRechazo where idOrdenmuestrarecepcion = 'FC0E09DA-54B1-4E31-AEBB-8D206393E1CF'


select * from usuario where idusuario = 141
select * from usuario where apellidoPaterno like '%Raymundez%'
idIndicador	Total	Anio	Mes	NroRechazo	porcRechazos
1	902	2021	Enero	85	9.42
2	812	2021	Febrero	19	2.34
3	774	2021	Marzo	44	5.68
4	817	2021	Abril	48	5.88
5	644	2021	Mayo	44	6.83
6	104	2021	Junio	5	4.81




Declare @Rechazos Table(Anio int,NroMes int,MesNombre varchar(50), Rechazo varchar(100),EstablecimientoOrigen varchar(200), fecha datetime, Usuario varchar(200))

Insert into @Rechazos
select  --usuariollegada
	Year(o.fechaRegistro) Anio,            
	Month(o.fechaRegistro) Mes,            
	DateName(Month,(o.fechaRegistro)) Mes2,
	Rechazo = cr.Glosa,
	EstablecimientoOrigen = (select nombre from Establecimiento  (nolock) where idestablecimiento = o.idestablecimiento  and estado = 1),
	o.fechaRegistro,
	Usuario = (select nombres + ', ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario u (nolock) where u.idUsuario = o.idUsuarioRegistro )
	from Orden o (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0
	inner join OrdenMuestraResultadoRechazo omrr  (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
	inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo and cr.estado  = 1
where 
	omr.fechaRecepcion between @fechaini AND dateadd(dd,1,@fechafin)            
	and ex.idExamenAgrupado = @idExamenAgrupado 
	and omr.idLaboratorioDestino = @idLaboratorio
	and omrr.idcriteriorechazo in (1,3,64,68,69,75,76,101,102,103,104,105,106,107,108,109,113,116,126)
	and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
	and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
--Ediciones
Insert into @Rechazos
select  --usuariollegada
	Year(o.fechaRegistro) Anio,            
	Month(o.fechaRegistro) Mes,            
	DateName(Month,(o.fechaRegistro)) Mes2,
	Rechazo = 'Cambio de Datos',
	EstablecimientoOrigen = (select nombre from Establecimiento  (nolock) where idestablecimiento = ho.idestablecimiento  and estado = 1),
	o.fechaRegistro,
	Usuario = (select nombres + ', ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario u (nolock) where u.idUsuario = o.idUsuarioRegistro )
	from Orden o (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
	inner join HisOrden ho (nolock) on o.idOrden = ho.idOrden
	inner join HisOrdenDatoClinico hodc (nolock) on o.idOrden = ho.idOrden	           
	inner join HisOrdenMuestra hom (nolock) on o.idOrden = hom.idOrden
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1
where 
	o.fechaRegistro between @fechaini AND dateadd(dd,1,@fechafin)            
	and ex.idExamenAgrupado = @idExamenAgrupado 
	and omr.idLaboratorioDestino = @idLaboratorio
	and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
	and o.estado > 0 and o.estatus > 0 and oe.estatus > 0