Declare @mes int, @anio int
set  @mes = 1
set @anio = 2023


select Count(o.codigoOrden) Total , Month(o.fechaRegistro) Mes,
enf.nombre Enfermedad, estabOrigen.Establecimiento, estabOrigen.Departamento into #total
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and o.estado > 0 and oe.estatusSol = 0  
inner join enfermedad enf (nolock) on oe.idEnfermedad = enf.idEnfermedad
inner join examen exa (nolock) on oe.idExamen = exa.idExamen
inner join EstablecimientoNominal estabOrigen (nolock) on o.idEstablecimiento = estabOrigen.idEstablecimiento    
where 
Month(o.fechaRegistro) >= @mes and
Year(o.fechaRegistro) = @anio and
 o.idUsuarioRegistro in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = 991 and idUsuario not in (1,72,105,160,190,214,215,367))
and exa.idExamenAgrupado not in (19)
--and estabOrigen.Departamento = 'ANCASH'
--and enf.Nombre = 'INFECCIONES RESPIRATORIAS'
--and estabOrigen.Establecimiento = 'CENTRO DE SALUD PALMIRA'
Group by Month(o.fechaRegistro),enf.nombre,estabOrigen.Establecimiento, estabOrigen.Departamento
order by estabOrigen.Departamento,enf.nombre  

select Count(o.codigoOrden) Total , Month(o.fechaRegistro) Mes,
enf.nombre Enfermedad, estabOrigen.Establecimiento, estabOrigen.Departamento into #Rechazos
 from Orden o (nolock)     
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden       
 inner join enfermedad enf (nolock) on oe.idEnfermedad = enf.idEnfermedad
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                             
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0    
 inner join OrdenMuestraResultadoRechazo omrr  (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1 
inner join EstablecimientoNominal estabOrigen (nolock) on o.idEstablecimiento = estabOrigen.idEstablecimiento    
where     
Month(o.fechaRegistro) >= @mes and
Year(o.fechaRegistro) = @anio and
 o.idUsuarioRegistro in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = 991 and idUsuario not in (1,72,105,160,190,214,215,367))
and ex.idExamenAgrupado not in (19)
--and estabOrigen.Departamento = 'ANCASH'
--and enf.Nombre = 'INFECCIONES RESPIRATORIAS'
--and estabOrigen.Establecimiento = 'CENTRO DE SALUD PALMIRA'
Group by Month(o.fechaRegistro),enf.nombre,estabOrigen.Establecimiento, estabOrigen.Departamento
order by estabOrigen.Departamento,enf.nombre  


select 
t.Total TotalMuestrasingresadasROMINS,
Case When t.Mes = 1 Then 'Enero'
     When t.Mes = 2 Then 'Febrero'
     When t.Mes = 3 Then 'Marzo'
     When t.Mes = 4 Then 'Abril'
     When t.Mes = 5 Then 'Mayo'     
     When t.Mes = 6 Then 'Junio'
     When t.Mes = 7 Then 'Julio'
     When t.Mes = 8 Then 'Agosto'
     When t.Mes = 9 Then 'Septiembre'
     When t.Mes = 10 Then 'Octubre'
     When t.Mes = 11 Then 'Noviembre'
     When t.Mes = 12 Then 'Diciembre' 
else '' end Mes,
t.Establecimiento,
t.Enfermedad,
t.Departamento,
IsNull(r.Total,0) TotalRechazos,
Convert(varchar(20),Case When IsNull(r.Total,0) > 0 then (r.Total * 100)/ t.Total else 0 end) + '%' 
from 
#total t 
left join #Rechazos r on t.Enfermedad = r.Enfermedad and t.Mes = r.Mes and t.Departamento = r.Departamento and t.Establecimiento = r.Establecimiento
Order by t.Mes,
t.Enfermedad,
t.Departamento

--
--Total de muestras ingresadas en el ROM menos COVID
select 
Sum(t.Total) TotalMuestrasingresadasROMINS,
Case When t.Mes = 1 Then 'Enero'
     When t.Mes = 2 Then 'Febrero'
     When t.Mes = 3 Then 'Marzo'
     When t.Mes = 4 Then 'Abril'
     When t.Mes = 5 Then 'Mayo'   
     When t.Mes = 6 Then 'Junio'
     When t.Mes = 7 Then 'Julio'
     When t.Mes = 8 Then 'Agosto'
     When t.Mes = 9 Then 'Septiembre'
     When t.Mes = 10 Then 'Octubre'
     When t.Mes = 11 Then 'Noviembre'
     When t.Mes = 12 Then 'Diciembre' 
else '' end Mes,
t.Departamento
from 
#total t 
group by t.Mes,t.Departamento
Order by t.Mes,t.Departamento


--
--Total de muestras ingresadas en el ROM menos COVID agrupado por Enfermedad
select 
Case When t.Mes = 1 Then 'Enero'
     When t.Mes = 2 Then 'Febrero'
     When t.Mes = 3 Then 'Marzo'
     When t.Mes = 4 Then 'Abril'
     When t.Mes = 5 Then 'Mayo'   
     When t.Mes = 6 Then 'Junio'
     When t.Mes = 7 Then 'Julio'
     When t.Mes = 8 Then 'Agosto'
     When t.Mes = 9 Then 'Septiembre'
     When t.Mes = 10 Then 'Octubre'
     When t.Mes = 11 Then 'Noviembre'
     When t.Mes = 12 Then 'Diciembre' 
else '' end Mes, t.Enfermedad
,Sum(t.Total) TotalMuestrasingresadasROMINS,
t.Departamento
from 
#total t 
group by t.Mes,t.Departamento, t.Enfermedad
Order by t.Mes,t.Departamento, t.Enfermedad


drop table #total
drop table #Rechazos