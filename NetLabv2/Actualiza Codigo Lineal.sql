 declare @lineal table (id uniqueidentifier, lineal varchar(12))      
   
 insert into @lineal      
 select distinct oe.idOrdenExamen, codigoLineal       
 --select count(1)  
 from OrdenExamen oe with (nolock)  
 inner join OrdenMuestra om with (nolock) on oe.idOrden = om.idOrden      
 inner join MuestraCodificacion mc with (nolock) on om.idMuestraCod = mc.idMuestraCod      
 where codigoLineal is not null and codigoExamen is null      
 --      
 if Exists(Select '1' from @lineal)      
  update oe      
   set codigoExamen = l.lineal      
  from OrdenExamen oe       
  inner join @lineal l on oe.idOrdenExamen = l.id      
  where oe.idOrdenExamen = l.id      
 --Fin      

 exec pNLU_ActualizarOrdenExamenCodigoExamenNull

 select * from EstadoReniec
 select * from SolicitudSalidaMuestra
 where codigoFormato = 'HTERRONES202012161249'