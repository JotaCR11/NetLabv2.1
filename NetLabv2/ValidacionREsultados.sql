
pNLS_OrdenesParaResultados
----

Declare
@idUsuario int,                                    
@FechaSolicitud int,                                    
@CodigoOrden varchar(20),                                    
@FechaDesde date,                                     
@FechaHasta date,                                    
@NroOficio varchar(20),                                    
@NroDocumento varchar(20),                                    
@IdLaboratorioUsuario int,                          
@Estado int,                        
@idEnfermedad int,                        
@idExamen uniqueidentifier  
--
set @idUsuario = 72                            
set @FechaSolicitud = -1                                 
set @CodigoOrden = null                              
--set @FechaDesde date,                                     
--set @FechaHasta date,                                    
set @NroOficio =                                     
set @NroDocumento = 
set @IdLaboratorioUsuario = 995
set @Estado = 0                         
set @idEnfermedad = 0                      
set @idExamen = null
--
--DECLARE @OrdenesParaResultado table  (idOrden uniqueidentifier,codigoOrden varchar(15),  
--nroOficio varchar(50),idEstablecimiento int,idPaciente uniqueidentifier,fechaSolicitud date,estatus int,estado int,  
--idOrdenMuestra uniqueidentifier,fechaColeccion date,codificacion varchar(15),codigoLineal varchar(12),fechaRegistro date, idMuestraCod uniqueidentifier, idOrdenMuestraRecepcion uniqueidentifier)  
--insert into @OrdenesParaResultado  
select o1.idOrden, o1.codigoOrden, o1.nroOficio, o1.idEstablecimiento,o1.idPaciente,o1.fechaSolicitud,o1.estatus,o1.estado,  
om1.idOrdenMuestra,  om1.fechaColeccion,mc1.codificacion,mc1.codigoLineal ,o1.fechaRegistro,mc1.idMuestraCod ,oe.fechaingreso
,omr1.idOrdenMuestraRecepcion,p1.idPaciente 
from orden o1 (nolock)
inner join OrdenExamen oe (nolock) on oe.idOrden = o1.idOrden and  oe.estado = 1  and oe.ingresado=1  and  o1.estado = 1 and oe.estatusE in (10,11)
inner join Paciente p1 (nolock) on o1.idPaciente = p1.idPaciente
inner join OrdenMuestra om1 (nolock) on om1.idOrden = o1.idOrden and om1.estado = 1                            
inner join MuestraCodificacion mc1 (nolock) on mc1.idMuestraCod = om1.idMuestraCod  and mc1.estado =1   
inner join OrdenMaterial oma (nolock) on oma.idOrden=o1.idOrden and oma.idOrden=om1.idOrden and  oma.idOrdenMuestra = om1.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen 
inner join OrdenExamenOrdenMuestra oeom (nolock) on oeom.idOrdenExamen = oe.idOrdenExamen and oeom.idOrdenMuestra = om1.idOrdenMuestra
inner join OrdenMuestraRecepcion omr1 (nolock) on omr1.idOrdenMaterial = oma.idOrdenMaterial and omr1.idOrden=o1.idOrden and om1.idOrden=omr1.idOrden and oma.idOrden=omr1.idOrden
and omr1.estatus = 3 and omr1.estado = 1
and omr1.estatusR = 3  and omr1.conformeR = 1 and omr1.idLaboratorioDestino = @IdLaboratorioUsuario
where (@NroOficio is null or @NroOficio =  or o1.nroOficio LIKE %+ LTRIM(RTRIM(@NroOficio)) + %)  
and   (@NroDocumento is null or @NroDocumento =  or p1.nroDocumento LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)    
and   (@CodigoOrden is null or @CodigoOrden =  or o1.codigoOrden   LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %
       or (mc1.codificacion LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + % or mc1.codigoLineal LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %))  
--order by oe.fechaIngreso desc

----
/*******************************************************************************                                  
Descripcion: Obtiene informacion de las ordenes listas para la validacion de resultados.                                  
Creado por: Terceros                                  
Fecha Creacion: 01/01/2017                                  
Modificacion: Se agegaron comentarios                                  
*******************************************************************************/                                  
CREATE PROCEDURE [dbo].[pNLS_Validaciones]                                    
@idUsuario int,                                    
@FechaSolicitud int,                                    
@CodigoOrden varchar(20),                                    
@FechaDesde date,                                     
@FechaHasta date,                                    
@NroOficio varchar(20),                                    
@NroDocumento varchar(20),                                    
@IdLaboratorioUsuario int,                          
@Estado int,                        
@idEnfermedad int,                        
@idExamen uniqueidentifier                        
AS                                    
if @NroDocumento is null                                    
 set @NroDocumento=                                    
                                    
if @NroOficio is null                                    
 set @NroOficio=                                    
                                    
if @CodigoOrden is null                                    
 set @CodigoOrden=                                    
                          
                                    
SET NOCOUNT ON                         
--
DECLARE @OrdenesParaResultado table  (idOrden uniqueidentifier,codigoOrden varchar(15),  
nroOficio varchar(50),idEstablecimiento int,idPaciente uniqueidentifier,fechaSolicitud date,estatus int,estado int,  
idOrdenMuestra uniqueidentifier,fechaColeccion date,codificacion varchar(15),codigoLineal varchar(12),fechaRegistro date, idMuestraCod uniqueidentifier, idOrdenMuestraRecepcion uniqueidentifier)  
insert into @OrdenesParaResultado  
select top 1000 o1.idOrden, o1.codigoOrden, o1.nroOficio, o1.idEstablecimiento,o1.idPaciente,o1.fechaSolicitud,o1.estatus,o1.estado,  
om1.idOrdenMuestra,  om1.fechaColeccion,mc1.codificacion,mc1.codigoLineal ,o1.fechaRegistro,mc1.idMuestraCod ,
omr1.idOrdenMuestraRecepcion --revisar
from orden o1 (nolock)  
inner join OrdenExamen oe (nolock) on oe.idOrden = o1.idOrden and  oe.estado = 1  and oe.ingresado=1  and oe.estatusE in (10,11)
inner join Paciente p1 (nolock) on o1.idPaciente = p1.idPaciente  
inner join OrdenMuestra om1 (nolock) on om1.idOrden = o1.idOrden   and om1.estado = 1                            
inner join MuestraCodificacion mc1 (nolock) on mc1.idMuestraCod = om1.idMuestraCod  and mc1.estado =1   
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om1.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen 
and oma.idOrden=o1.idOrden and oma.idOrden=om1.idOrden and oma.estado=1 
inner join OrdenMuestraRecepcion omr1 (nolock) on omr1.idOrdenMaterial = oma.idOrdenMaterial and  oma.idOrden=omr1.idOrden 
and o1.idorden = omr1.idOrden and omr1.idLaboratorioDestino = @IdEstablecimientoLogin
and omr1.estatus = 3 and omr1.estado = 1 and omr1.estatusR=3  and omr1.conformeR=1
where o1.estado = 1  and o1.estatus in (2,3) and (oe.validado is null or oe.validado=1)      
and (@NroOficio is null or @NroOficio =  or o1.nroOficio LIKE %+ LTRIM(RTRIM(@NroOficio)) + %)  
and (@NroDocumento is null or @NroDocumento =  or p1.nroDocumento LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)    
and (@CodigoMuestra is null or @CodigoMuestra =  or mc1.codificacion LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %     
	or mc1.codigoLineal LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %                             
	or o1.codigoOrden   LIKE %+ LTRIM(RTRIM(@CodigoMuestra)) + %)  



--
if @FechaSolicitud = -1                                    
 BEGIN                                    
  select distinct TOP 300 o.idOrden, o.idEstablecimiento, e.nombre AS NombEstab, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                                   
		o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                                    
		ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,omr.estatusP,P.genero,                                     
		p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                                
		/**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                
		oe.estatusSol, o.idProyecto,                               
		--estatusSol = case when oe.estatusSol = 0 then SOLICITA_INGRESO WHEN oe.estatusSol = 1 then SOLICITA_OK WHEN oe.estatusSol = 2 then SOLICITA_NO END,                        
		isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente,                     
		/***************************************************************************************/                                
		dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,oe.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                    
		dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,oe.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO,                    
		ex.nombre NombreExamen, oe.idexamen idExamen,oe.idordenExamen , ora.convResultado Resultado  ,                
		Conforme = CASE WHEN oe.conforme = 1 THEN RESULTADO CONFORMEELSE NO CONFORME END ,oe.motivoNoConforme        
		,mc.codificacion codigoMuestra, oe.codigoExamen, ex.descripcion                
		from Orden o (nolock)                                    
		inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                     
		inner join Examen ex (nolock) on oe.idexamen = ex.idexamen                    
		inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario                      
		inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen             
		inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                              
		inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                     
		inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                                     
		inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                                   
		inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                 
		inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                          
		INNER JOIN OrdenResultadoAnalito ora (nolock) on oe.idordenExamen = ora.idordenExamen                  
		inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                     
		inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                                      
		inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                                     
		INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino                                    
		where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                                    
		and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oe.estado = 1 and ex.estado in (1,2)          
		and oma.estado=1 and oe.ingresado=1 and (oe.validado is null or oe.validado=1)                                    
		and (oe.estatusE=10 or oe.estatusE=11)                                 
		and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)                        
		and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                           
		and (@NroOficio is null or @NroOficio =  or o.nroOficio LIKE %+ LTRIM(RTRIM(@NroOficio)) + %)                              
		and (@NroDocumento is null or @NroDocumento =  or p.nroDocumento LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)                            
		and (@CodigoOrden is null or @CodigoOrden =  or mc.codificacion LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %    
				or mc.codigoLineal LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %      
				or o.codigoOrden LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %)                             
		and omr.idLaboratorioDestino = @IdLaboratorioUsuario                                     
		and (@Estado is null or @Estado = 0 or oe.estatusE=@Estado)                          
             
		group by  o.idOrden, o.idEstablecimiento, e.nombre, e.codigoUnico, p.nroDocumento,                               
		fechaSolicitud, o.fechaRegistro, o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,                              
		omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,o.idProyecto    ,ex.nombre,OE.IDEXAMEN    ,oe.idordenExamen       , ora.convResultado  ,                
		oe.conforme,oe.motivoNoConforme   ,              
		p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,mc.codificacion, oe.codigoExamen, ex.descripcion        
		order by fechaRegistro desc                                     
 END               
      
else if @FechaSolicitud = 1                                    
 BEGIN                                    
  select distinct TOP 300 o.idOrden, o.idEstablecimiento, e.nombre AS NombEstab, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                                    
	o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                                    
	ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,omr.estatusP,P.genero,                                     
	p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,                   
	/**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                
	oe.estatusSol, o.idProyecto,                               
	--estatusSol = case when oe.estatusSol = 0 then SOLICITA_INGRESO WHEN oe.estatusSol = 1 then SOLICITA_OK WHEN oe.estatusSol = 2 then SOLICITA_NO END,                        
	isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente,                     
	/***************************************************************************************/                                
	dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,oe.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                    
	dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,oe.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO,                    
	ex.nombre NombreExamen, oe.idexamen idExamen,oe.idordenExamen , ora.convResultado Resultado  ,                
	Conforme = CASE WHEN oe.conforme = 1 THEN RESULTADO CONFORMEELSE NO CONFORME END ,oe.motivoNoConforme                 
	,mc.codificacion codigoMuestra, oe.codigoExamen, ex.descripcion                
	from Orden o (nolock)                                    
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                     
	inner join Examen ex (nolock) on oe.idexamen = ex.idexamen                    
	inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario                      
	inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen                                      
	inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                                     
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                     
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                                     
	inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                                     
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                 
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                          
	INNER JOIN OrdenResultadoAnalito ora (nolock) on oe.idordenExamen = ora.idordenExamen                  
	inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                     
	inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                                      
	inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                                     
	INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino                                    
	where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                                    
	and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oe.estado = 1 and ex.estado in (1,2)                                   
	and oma.estado=1 and oe.ingresado=1 and (oe.validado is null or oe.validado=1)                                    
	and (oe.estatusE=10 or oe.estatusE=11)                                 
	and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)                        
	and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                           
	and (@NroOficio is null or @NroOficio =  or o.nroOficio LIKE %+ LTRIM(RTRIM(@NroOficio)) + %)                              
	and (@NroDocumento is null or @NroDocumento =  or p.nroDocumento LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)                            
	and (@CodigoOrden is null or @CodigoOrden =  or mc.codificacion LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %    
			or mc.codigoLineal LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %      
			or o.codigoOrden LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %)                                 
	and omr.idLaboratorioDestino = @IdLaboratorioUsuario                                     
	and (@Estado is null or @Estado = 0 or oe.estatusE=@Estado)                          
	and(            
	(o.fechaSolicitud between @FechaDesde AND convert(varchar(10),convert(datetime,@FechaHasta)+1,112) )               
	and (@NroOficio =  and @NroDocumento =  and @CodigoOrden = )
	or (o.fechaSolicitud between @FechaDesde AND convert(varchar(10),convert(datetime,@FechaHasta)+1,112)  or @NroOficio <>  or @NroDocumento <>  or @CodigoOrden <>  ))            
	group by  o.idOrden, o.idEstablecimiento, e.nombre, e.codigoUnico, p.nroDocumento,                               
	fechaSolicitud, o.fechaRegistro, o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,                              
	omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,o.idProyecto    ,ex.nombre,OE.IDEXAMEN    ,oe.idordenExamen       , ora.convResultado  ,                
	oe.conforme,oe.motivoNoConforme   ,              
	p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,mc.codificacion, oe.codigoExamen, ex.descripcion               
	order by fechaRegistro desc                          
 END                                 
ELSE                                    
 BEGIN                                    
  select distinct TOP 300 o.idOrden, o.idEstablecimiento, e.nombre AS NombEstab, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                                    
 o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden AS CodOrden, o.nroOficio,                                    
 ldtd.glosa TipoDocumento, ld.glosa NombreGenero, o.estatus,omr.estatusP,P.genero,                                     
 p.fechaNacimiento as fechaNacimiento,OM.fechaColeccion,
 /**SOTERO MODIFICACION STORE SOLICTA VERIFICADOR INGRESO NUEVO RESULTADO---24-10-2017*/                                
 oe.estatusSol,o.idProyecto,                                
 --estatusSol = case when oe.estatusSol = 0 then SOLICITA_INGRESO WHEN oe.estatusSol = 1 then SOLICITA_OK WHEN oe.estatusSol = 2 then SOLICITA_NO END,                                    
 /***************************************************************************************/                                
 isnull(p.apellidoPaterno,) +  + isnull(p.apellidoMaterno,) + ,  + isnull(p.nombres,) Paciente,                                      
 dbo.fNLS_MostrarVentanaVerificacion(1,o.idOrden,oe.idordenexamen,@IdLaboratorioUsuario)EXISTE_PENDIENTE,                                    
 dbo.fNLS_MostrarVentanaVerificacion(0,o.idOrden,oe.idordenexamen,@IdLaboratorioUsuario)EXISTE_VALIDADO   ,                    
 ex.nombre NombreExamen, oe.idexamen idExamen          ,oe.idordenExamen     , ora.convResultado Resultado  ,                
 Conforme = CASE WHEN oe.conforme = 1 THEN RESULTADO CONFORMEELSE NO CONFORME END ,oe.motivoNoConforme                                  
 ,mc.codificacion codigoMuestra, oe.codigoExamen, ex.descripcion              
 from Orden o (nolock)                                    
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                             
 inner join Examen ex (nolock) on oe.idexamen = ex.idexamen                            
 inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario                      
 inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen                                      
 inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento                                     
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento                                     
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden                                     
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod                                     
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrden=o.idOrden and oma.idOrden=om.idOrden                 
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden                              
 INNER JOIN OrdenResultadoAnalito ora (nolock) on oe.idordenExamen = ora.idordenExamen                              
 inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                                     
 inner join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4                                      
 inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7                                     
 INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino                                    
 where o.estatus in (2,3) and o.estado = 1 and omr.estatus = 3 and omr.estado = 1 and omr.estatusR=3                                    
 and o.estado = 1 and oe.estado = 1 and om.estado = 1 and omr.conformeR=1 and omr.estado = 1 and oe.estado = 1  and ex.estado in (1,2)                                   
 and oma.estado=1 and oe.ingresado=1 and (oe.validado is null or oe.validado=1)                                    
 and (oe.estatusE=10 or oe.estatusE=11)                                    
 and (@idEnfermedad is null or @idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)                        
 and (@idExamen is null or @idExamen = 00000000-0000-0000-0000-000000000000 or oe.idExamen = @idExamen)                        
 and (@NroOficio is null or @NroOficio =  or o.nroOficio LIKE %+ LTRIM(RTRIM(@NroOficio)) + %)                              
and (@NroDocumento is null or @NroDocumento =  or p.nroDocumento LIKE %+ LTRIM(RTRIM(@NroDocumento)) + %)                            
and (@CodigoOrden is null or @CodigoOrden =  or mc.codificacion LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %    
        or mc.codigoLineal LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %      
        or o.codigoOrden LIKE %+ LTRIM(RTRIM(@CodigoOrden)) + %)                                    
 and omr.idLaboratorioDestino = @IdLaboratorioUsuario                                   
 and (@Estado is null or @Estado = 0 or oe.estatusE=@Estado)                          
 --AND om.fechaColeccion between @FechaDesde AND convert(varchar(10),convert(datetime,@FechaHasta)+1,112)                
 and((om.fechaColeccion between @FechaDesde AND convert(varchar(10),convert(datetime,@FechaHasta)+1,112)   and (@NroOficio =  and @NroDocumento =  and @CodigoOrden =              
 ))              
 or (om.fechaColeccion between @FechaDesde AND convert(varchar(10),convert(datetime,@FechaHasta)+1,112)   or @NroOficio <>  or @NroDocumento <>  or @CodigoOrden <>              
 ))                                    
 group by  o.idOrden, o.idEstablecimiento, e.nombre, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro, o.idPaciente,                               
 o.codigoOrden, o.nroOficio, ldtd.glosa, ld.glosa, o.estatus,omr.estatusP,P.genero,fechaNacimiento,OM.fechaColeccion,estatusSol,o.idProyecto                     
 ,ex.nombre,OE.IDEXAMEN  ,oe.idordenExamen             , ora.convResultado  ,                
 oe.conforme,oe.motivoNoConforme   ,              
 p.apellidoPaterno,p.apellidoMaterno,p.nombres      ,mc.codificacion, oe.codigoExamen, ex.descripcion         
 order by fechaRegistro desc                                   
 END 