select  * from enfermedad where idEnfermedad =1005644
Update Enfermedad set estado = 1 where idEnfermedad =1005644
Update Establecimiento set estado = 1 where idEstablecimiento = 988
Update EstablecimientoInfoCache set estado = 1 where idEstablecimiento = 988
select * from establecimiento where nombre like '%Anatomia%LRN%'
select * from EnfermedadExamen where idEnfermedad = 1005644
select * from examen where idExamen in ('8A0E79F6-84DB-4D5B-84A9-47A963DE9D5E')

select * from ExamenEstablecimiento where idEstablecimiento = 988
insert into ExamenEstablecimiento
select 
'8A0E79F6-84DB-4D5B-84A9-47A963DE9D5E',988,7,7,1,getdate(),72,null,null

sp_helptext pNLS_MostrarAnalitosPorExamen

  
  
  
/*******************************************************************************              
Descripcion: Obtiene los componentes de las pruebas filtrado por las pruebas seleccionadas.            
Creado por: Terceros              
Fecha Creacion: 01/01/2017              
Modificacion: Se agegaron comentarios              
*******************************************************************************/              
CREATE PROCEDURE [dbo].[pNLS_MostrarAnalitosPorExamen]            
 @idOrdenExamen varchar(1000),          
 @GeneroPaciente int           
AS            
            
BEGIN            
            
  SET NOCOUNT ON            
            
Select DISTINCT OE.idOrden, oe.IdExamen,ora.idAnalito, ORA.idOrdenResultadoAnalito, e.nombre Examen, A.nombre Analito,ORA.codigoOpcion, ORA.resultado Resultado,             
LD.glosa Unidad,   
--AVN.glosa ValorReferencia, AVN.valorInferior, AVN.valorSuperior,   
IsNull(ORA.observacion,'')'observacion',ora.orden,isnull(oe.estatusE,0) as estatusE,  
a.tipo,oe.idOrdenExamen ,ORA.idSecuen,case when oe.idEnfermedad = 1005687 then 1 else 0 end as ActivoValorReferencia          
from OrdenResultadoAnalito ORA (nolock)            
inner join OrdenExamen OE (nolock) on ORA.idOrdenExamen = OE.idOrdenExamen            
inner join Examen e (nolock) on oe.idExamen = e.idExamen            
inner join Analito A (nolock) on ORA.idAnalito = A.idAnalito AND A.estado = 1            
inner join ListaDetalle LD (nolock) on A.idListaUnidad = LD.idDetalleLista and LD.idLista = 2            
left join AnalitoValorNormal AVN (nolock) on A.idAnalito = AVN.idAnalito             
and ((a.tipo = 1 and AVN.grupoGenero = @GeneroPaciente) or (a.tipo = 3))            
where OE.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))           
/**AGREGADO SOTERO BUSTAMANTE 24-10-2017 SELECCIONAR EL ULTIMO RESULTADO INGRESADO POR EL VERIFICADOR*/          
AND ORA.idSecuen = (SELECT MAX(idSecuen) FROM OrdenResultadoAnalito WHERE idOrdenResultadoAnalito = ORA.idOrdenResultadoAnalito)          
order by ora.orden            
            
END   


  
  
  
/*******************************************************************************              
Descripcion: Obtiene los componentes de las pruebas filtrado por las pruebas seleccionadas.            
Creado por: Terceros              
Fecha Creacion: 01/01/2017              
Modificacion: Se agegaron comentarios              
*******************************************************************************/              
CREATE PROCEDURE [dbo].[pNLS_MostrarAnalitosPorExamen]            
 @idOrdenExamen varchar(1000),          
 @GeneroPaciente int           
AS            
            
BEGIN            
            
  SET NOCOUNT ON            
            
Select DISTINCT OE.idOrden, oe.IdExamen,ora.idAnalito, ORA.idOrdenResultadoAnalito, e.nombre Examen, A.nombre Analito,ORA.codigoOpcion, ORA.resultado Resultado,             
LD.glosa Unidad,   
--AVN.glosa ValorReferencia, AVN.valorInferior, AVN.valorSuperior,   
IsNull(ORA.observacion,'')'observacion',ora.orden,isnull(oe.estatusE,0) as estatusE,  
a.tipo,oe.idOrdenExamen ,ORA.idSecuen,case when oe.idEnfermedad = 1005687 then 1 else 0 end as ActivoValorReferencia          
from OrdenResultadoAnalito ORA (nolock)            
inner join OrdenExamen OE (nolock) on ORA.idOrdenExamen = OE.idOrdenExamen            
inner join Examen e (nolock) on oe.idExamen = e.idExamen            
inner join Analito A (nolock) on ORA.idAnalito = A.idAnalito AND A.estado = 1            
inner join ListaDetalle LD (nolock) on A.idListaUnidad = LD.idDetalleLista and LD.idLista = 2            
left join AnalitoValorNormal AVN (nolock) on A.idAnalito = AVN.idAnalito             
and ((a.tipo = 1 and AVN.grupoGenero = @GeneroPaciente) or (a.tipo = 3))            
where OE.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))           
/**AGREGADO SOTERO BUSTAMANTE 24-10-2017 SELECCIONAR EL ULTIMO RESULTADO INGRESADO POR EL VERIFICADOR*/          
AND ORA.idSecuen = (SELECT MAX(idSecuen) FROM OrdenResultadoAnalito WHERE idOrdenResultadoAnalito = ORA.idOrdenResultadoAnalito)          
order by ora.orden            
            
END   




select * from examen where nombre like '%informe%'
select * from Examenanalito where idExamen = '8A0E79F6-84DB-4D5B-84A9-47A963DE9D5E'
select * from AnalitoOpcionResultado where idAnalito = '29B6BEA2-05F7-4457-A27D-36388C5B8998' order by idOpcionParent
 

 Insert into AnalitoOpcionResultado
 select '29B6BEA2-05F7-4457-A27D-36388C5B8998',
 'Informe de Resultado',
 0,1,getdate(),72,null,null,6,'29B6BEA2-05F7-4457-A27D-36388C5B8998',
 null,1,null
 
 Update AnalitoOpcionResultado 
 set idopcionParent = 3487
 where idAnalitoOpcionREsultado in(
 3454,3455,3456,3457,3458,3459,3439,
 3440 )





 
select * from AnalitoOpcionResultado where idAnalito = '29B6BEA2-05F7-4457-A27D-36388C5B8998' order by idOpcionParent
select * from AnalitoOpcionResultado where idOpcionParent = '3441'


D6B4A907-D084-490D-911A-19960D38548F
[{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"29B6BEA2-05F7-4457-A27D-36388C5B8998","Value":"3487","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3439","Value":"3441","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3441","Value":"3448","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3440","Value":"3444","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3454","Value":"3461","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3455","Value":"3466","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3456","Value":"3470","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3470","Value":"3480","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"combo","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3439","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3440","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3454","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3455","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3456","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3457","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3458","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3459","Value":"on","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"checkbox","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3484","Value":"ningunno","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"inputtext","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3486","Value":"ningunoooo","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"inputtext","visible":0},{"AnalitoId":"29b6bea2-05f7-4457-a27d-36388c5b8998","Id":"3485","Value":"ningunoooooo","IdOrdenExamen":"61697c0e-dcc8-4c26-ba1d-72b12bf6749a","IdOrdenResultadoAnalito":"d6b4a907-d084-490d-911a-19960d38548f","Tipo":"inputtext","visible":0}]