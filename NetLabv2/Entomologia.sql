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
Alter table Entomologia.OrdenResultado add idlocalidad int

Create table Entomologia.Localidad(
idLocalidad int identity (1,1),
idUbigeoEstablecimiento varchar(6) not null,
nombre varchar(1000) not null)

sp_help 'Entomologia.OrdenRecepcion'

Insert into Entomologia.MotivoRechazo
select 1, 'Empaque dañado',1
Insert into Entomologia.MotivoRechazo
select 2, 'Empaque vacio',1

Entomologia.ListarOrdenesEntomologia null,null,null,null

Alter Procedure Entomologia.ListarOrdenesEntomologia
(
@codigoOrden varchar(20),
@Estado int,
@fechaIni datetime,
@fechaFin datetime
)
As
Begin
Select o.codigoOrden,o.nroOficio , eessEnvio.Establecimiento, o.fechaRegistro,o.fechaIngresoINS,o.totalVectores,e.descripcion 'EstadoRecepcion',
l.nombre 'Localidad'
from Entomologia.Orden o (nolock)
left  join Entomologia.OrdenRecepcion orep  (nolock) on  o.idOrden = orep.idOrden
left  join Entomologia.OrdenResultado ores  (nolock) on  o.idOrden = ores.idOrden
left  join Entomologia.Localidad l          (nolock) on  ores.idLocalidad = l.idLocalidad
inner Join Entomologia.Estado e             (nolock) on  orep.estadoRecepcion = e.idEstado
inner join EstablecimientoNominal eessEnvio (nolock) on  o.idEstablecimientoEnvio = eessEnvio.idEstablecimiento
where  (@codigoOrden = '' or @codigoOrden is null or o.codigoOrden = @codigoOrden )
and    (@Estado = 0 or @Estado is null or estadoRecepcion = @Estado)
--and    (o.fechaRegistro >= @fechaIni and o.fechaRegistro <= @fechaFin)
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



Entomologia.ListarOrdenResultadoEntomologia null,null,null,null

Alter Procedure Entomologia.ListarOrdenResultadoEntomologia
(
@codigoOrden varchar(20),
@Estado int,
@fechaIni datetime,
@fechaFin datetime
)
As
Begin
Select o.codigoOrden,o.nroOficio , eessEnvio.Establecimiento, o.fechaRegistro,o.fechaIngresoINS,o.totalVectores,e.descripcion 'Estado',
l.nombre 'Localidad'
from Entomologia.Orden o (nolock)
inner  join Entomologia.OrdenRecepcion orep (nolock) on orep.idOrden = o.idOrden
left  join Entomologia.OrdenResultado ores (nolock) on ores.idOrden = o.idOrden
inner Join Entomologia.Estado e (nolock) on orep.estadoRecepcion = e.idEstado
inner join EstablecimientoNominal eessEnvio (nolock) on o.idEstablecimientoEnvio = eessEnvio.idEstablecimiento
left join Entomologia.Localidad l (nolock) on ores.idLocalidad = l.idLocalidad
where  (@codigoOrden = '' or @codigoOrden is null or o.codigoOrden = @codigoOrden )
and    (@Estado = 0 or @Estado is null or estadoRecepcion = @Estado)
--and    (o.fechaRegistro >= @fechaIni and o.fechaRegistro <= @fechaFin)
and     e.activo = 1
End


20221110

sp_helptext pNLI_OrdenPaciente

Create Procedure Entomologia.RegistroOrden(
@codigoOrden varchar(10),
@nroOficio varchar(100),
@idEstablecimientoOrigen int,
@idEstablecimientoEnvio int,
@totalVectores int ,
@fechaIngresoINS datetime,
@idUsuarioRegistro datetime
)

As
Begin

Declare @idOrden uniqueidentifier, @fecha datetime

set @idOrden = newid()
set @fecha = getdate()

Insert into Entomologia.Orden
(idOrden,
codigoOrden,
nroOficio,
idEstablecimientoOrigen,
idEstablecimientoEnvio,
totalVectores,
solicitante,
fechaIngresoINS,
idEstado,
fechaRegistro,
idUsuarioRegistro)
Values
(@idOrden,
@codigoOrden,
@nroOficio,
@idEstablecimientoOrigen,
@idEstablecimientoEnvio,
@totalVectores,
@fechaIngresoINS,
1,
@fecha,
@idUsuarioRegistro)


select @idOrden,@codigoOrden

End




Create Procedure Entomologia.RegistroOrdenRecepcion(
@idOrden	uniqueidentifier,
@fechaRecepcion	datetime,
@horaRecepcion	time,
@idUsuarioRecepcion	int,
@estadoRecepcion	int,
@tipoRecepcion	int,
@idUsuarioRegistro	int
)
AS
Begin

declare @idOrdenRecepcion uniqueidentifier

Insert into Entomologia.OrdenRecepcion(idOrdenRecepcion,
idOrden	,
fechaRecepcion	,
horaRecepcion	,
idUsuarioRecepcion	,
estadoRecepcion	,
tipoRecepcion	,
idUsuarioRegistro)
Values(@idOrdenRecepcion,
@idOrden	,
@fechaRecepcion	,
@horaRecepcion	,
@idUsuarioRecepcion	,
@estadoRecepcion	,
@tipoRecepcion	,
@idUsuarioRegistro	
)
end




























