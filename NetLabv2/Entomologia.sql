select * from entomologia.Especie
select * from Entomologia.Estado
select * from Entomologia.EstadoVector
select * from Entomologia.MotivoRechazo
select * from Entomologia.Orden
select * from Entomologia.OrdenRecepcion --tipoRecepcion: Si el estadoRecepcion = 5 entonces tipoRecepcion = Motivo Rechazo sino tipoRecepcion = 0
select * from Entomologia.OrdenResultado
select * from Entomologia.TipoColeccion
select * from Entomologia.TipoVector

Alter table Entomologia.OrdenResultado add codigoMuestra varchar(20)
sp_help 'Entomologia.Orden'

Insert into Entomologia.MotivoRechazo
select 1, 'Empaque dañado',1
Insert into Entomologia.MotivoRechazo
select 2, 'Empaque vacio',1



Alter Procedure Entomologia.ListarOrdenesEntomologia
(
@codigoOrden varchar(20),
@Estado int,
@fechaIni datetime,
@fechaFin datetime
)
As
Begin
Select o.codigoOrden,o.nroOficio , eessEnvio.Establecimiento, o.fechaRegistro,o.fechaIngresoINS,o.totalVectores,e.descripcion 'Estado'
from Entomologia.Orden o (nolock)
left  join Entomologia.OrdenRecepcion orep (nolock) on orep.idOrden = o.idOrden
inner Join Entomologia.Estado e (nolock) on orep.estadoRecepcion = e.idEstado
inner join EstablecimientoNominal eessEnvio (nolock) on o.idEstablecimientoEnvio = eessEnvio.idEstablecimiento
where  (@codigoOrden = '' or @codigoOrden is null or o.codigoOrden = @codigoOrden )
and    (@Estado = 0 or @Estado is null or estadoRecepcion = @Estado)
and    (o.fechaRegistro >= @fechaIni and o.fechaRegistro <= @fechaFin)
and e.activo = 1
End



Select Count(1) from Entomologia.OrdenRecepcion orep (nolock) where idOrden = @idOrden and estadoRecepcion = 5
Select * from Entomologia.OrdenResultado


select codigoOrden,nroOficio , eessEnvio.Establecimiento, o.fechaRegistro,o.fechaIngresoINS,totalVectores
from 
Entomologia.Orden o (nolock)
inner join establecimientoNominal eessEnvio on o.idestablecimientoOrigen = eessEnvio.idEstablecimiento



select * from establecimientoNominal
SP_HELPTEXT 'Entomologia.pNLS_DatoGeneral'
--deLETE Entomologia.Estado where idEstado IN (4,7,8)

exec Entomologia.pNLS_DatoGeneral   6

Alter Proc Entomologia.pNLS_DatoGeneral  
(  
@tipo int  
)  
As  
Begin  
If @tipo = 1  
Begin  
select * from Entomologia.TipoVector  
End  
If @tipo = 2  
Begin  
select * from Entomologia.TipoColeccion  
End  
If @tipo = 3  
Begin  
select * from Entomologia.EstadoVector  
End  
  
If @tipo = 4  
Begin  
select * from Entomologia.Especie  
End  
If @tipo = 5  
Begin  
select * from Entomologia.Estado  
End  
If @tipo = 6  
Begin  
select * from Entomologia.MotivoRechazo  
End  
End 
