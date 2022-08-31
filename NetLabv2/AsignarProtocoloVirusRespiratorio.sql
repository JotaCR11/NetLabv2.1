exec pNLS_ValidaCodigoLinealProtocolo '000000301176,'

select Item from fNLS_SplitString('000000299388,000000299389,000000299390,000000299391,000000299392,000000299393,000000299394,000000299395,000000299880,000000299397,000000299398,000000299399,000000299400,000000299401,000000299402,000000299403,000000299404,000000299405,000000299406,000000299407,000000299408,000000299409,000000299410,000000299411,000000299412,000000299413,000000299414,000000299415,000000299416,000000299417,000000299418,000000299419,000000299420,000000299421,000000299422,000000299423,000000299424,000000299425,000000299426,000000299427,000000299428,000000299429,000000299430,000000299431,000000299432,000000299433,000000299434,000000299435,000000299436,000000299437,000000299438,000000299439,000000299440,000000299441,000000299442,000000299443,000000299496,000000299497,000000299498,000000299499,000000299500,000000299524,000000299525,000000299526,000000299527,000000299528,000000299538,000000299539,000000299540,000000299541,000000299542,000000299543,000000299544,000000299545,000000299546,000000299547,000000299548,000000299549,000000299550,000000299551,000000300954,000000299553,000000299554,000000299555,000000299556,000000299557,000000299558,000000299559,000000299560,000000299561,ce,',',')
     
--verifica si esta recepcionado y verificado
Alter Procedure pNLS_ValidaCodigoLinealProtocolo
@codigoLineal varchar(max)
as
select ROW_NUMBER() OVER(ORDER BY oe.codigoExamen ASC) AS nroSecuencia,
CodigoLineal = oe.codigoExamen,
muestra_sin_recepcionar = Case When omr.conformeP is null and omr.conformeR  is null and omr.estatus > 6 then 'SI' else 'NO' end,
muestra_con_resultado = Case When oe.estatusE in (10,11) then 'SI' else 'NO' end
,oe.idexamen
from orden o inner join
OrdenExamen oe on o.idorden = oe.idOrden
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oe.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1
where 
oe.codigoExamen in (select convert(int,Item) from fNLS_SplitString(@codigoLineal,','))
and omr.idLaboratorioDestino = 995
and oe.idExamen in (select idExamen from examen where nombre like '%sars%')
--order by  nroSecuencia , oe.codigoExamen asc
--

select * from examen where nombre like '%sars%'
select * from protocolo
drop table protocolo
Create Table protocolo(
codigoLineal varchar(12) not null,
idmetodoKit int not null,
nroProtocolo varchar(50) null,
observacion varchar(5000) null,
equipo varchar(200) null,
idusuarioRegistro int null,
fechaRegistro datetime null,
Primary key (codigoLineal))
--
Create Table OrdenExamenSIMED(
codigoLineal varchar(12) not null,
tipoMetodo int ,
estado int null,
idusuarioRegistro int null,
fechaEdicion datetime null,
Primary key (codigoLineal, tipoMetodo))
--
select * from OrdenExamenMASED
select * from OrdenExamenSIMED
--REvisrar procesimiento para agregar el registro a cada tabla
regitro en Protocolo 


Alter Procedure pNLI_CodigoLinealProtocoloMASED
@tipoMetodo int,
@codigoLineal varchar(12),
@idUsuarioRegistro int,
@observacion varchar(200),
@nroProtocolo varchar(5)
AS
--
IF @observacion = '' or @observacion is null
Begin
	if Exists(select '1' from OrdenExamenMASED where codigoLineal = @codigoLineal)
	Begin 
		Update OrdenExamenMASED set tipoMetodo = @tipoMetodo  where  codigoLineal = @codigoLineal
	End
	else
	Begin
		Insert into OrdenExamenMASED
		select @codigoLineal,@tipoMetodo,@idUsuarioRegistro,getdate(),1,null
	End
	--
	if Exists(select '1' from protocolo where nroProtocolo = @nroProtocolo and codigoLineal = @codigoLineal)
	Begin 
		 Update protocolo set idmetodoKit = @tipoMetodo  where nroProtocolo = @nroProtocolo and codigoLineal = @codigoLineal
	End
	Else
	Begin
		Insert into protocolo
		select @codigoLineal,@tipoMetodo,@nroProtocolo,@observacion,'MASED',@idUsuarioRegistro,getdate()
	End
	--
End
registro ORdenExamenMAsed o OrdenExamenSIMED


select * from protocolo where
codigoLineal in('000000303304')
select * from ORdenexamenMASED where codigoLineal in(
'000000303304')
select * from ORdenexamenMASED where tipoMetodo = 6
