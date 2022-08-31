
Declare @idOrden uniqueidentifier, @idOrdenExamen uniqueidentifier, @idExamen uniqueidentifier
declare cCursor CURSOR
FOR
    Select o.IdOrden, oe.idOrdenExamen, oe.idExamen
	from Orden o (nolock)
	inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden
	inner join OrdenMuestra om (nolock) on o.idOrden  = om.idOrden
	inner join muestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod
	where mc.codificacion in  
	('05576AAHBH','05518AAACK','05576AAHBG')
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @idOrden, @idOrdenExamen,@idExamen;
WHILE @@FETCH_STATUS = 0
    BEGIN try
	declare @idAnalito uniqueidentifier
	set @idAnalito = (select idAnalito from ExamenAnalito where idexamen = @idExamen and estado = 1)
		--
		Update Orden set estatus = 2 where idOrden = @idOrden
		Update OrdenMuestra set estatus = 2 where idOrden = @idOrden
		Update OrdenExamen set estatus = 2 where idOrden = @idOrden
		Update OrdenMaterial set estatus = 2 where idOrden = @idOrden
		Update OrdenExamenOrdenMuestra set estatus = 2 where idOrdenExamen in(Select idOrdenExamen from OrdenExamen where idOrden = @idOrden)
		Update OrdenMuestraRecepcion set idLaboratorioDestino = 994, idLaboratorioOrigen = 994, conformeR= 1,  estatusR=3, estatusP=4, estatus = 3 where idOrden = @idOrden
		--
		insert into OrdenResultadoAnalito
		select newid(),@idOrdenExamen,@idAnalito,1,1,NULL,NULL,NULL,1,getdate(),NULL,NULL,NULL,NULL,NULL
		--
        FETCH NEXT FROM cCursor INTO @idOrden, @idOrdenExamen,@idExamen;
   END TRY  
	BEGIN CATCH  
		print 'Error Panel'
		print @idOrdenExamen
		
		FETCH NEXT FROM cCursor INTO @idOrden, @idOrdenExamen,@idExamen;;
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;


uPDATE OrdenMuestraRecepcion SET estatusP = 6 where idOrdenMuestraRecepcion = 'F3400E6D-7FF0-4DAC-9F2A-53B516C35DB7'
select * from orden

SELECT * FROM MUESTRACODIFICACION WHERE codificacion in ('08658AAAUP','00001AADCP')
select * from ordenmuestra where idmuestracod = 'E5D1C79F-E233-4B4F-9CC8-630350F1FC73'
select * from orden where idOrden = 'CEBD60E9-FE73-4256-866E-DD64719F5637'
select * from Establecimiento where idEstablecimiento = 983
select * from ExamenAnalito where idexamen = '29691089-9FFF-44E0-884B-A59F10349025'

select * from usuario where  login = 'mdelgado'
Update usuario set contrasenia = PWDENCRYPT('123') where  login = 'mdelgado'






declare @idOrden uniqueidentifier, @idOrdenExamen uniqueidentifier
set @idOrden= 'DF286300-A5DE-422A-8748-A7E09035B6E1'
set @idOrdenExamen ='BA95597A-30C9-4357-93DD-C4BD81D53B56'
Update Orden set estatus = 2 where idOrden = @idOrden
Update OrdenMuestra set estatus = 2 where idOrden = @idOrden
Update OrdenExamen set estatus = 2 where idOrden = @idOrden
Update OrdenMaterial set estatus = 2 where idOrden = @idOrden
Update OrdenExamenOrdenMuestra set estatus = 2 where idOrdenExamen in(Select idOrdenExamen from OrdenExamen where idOrden = @idOrden)

insert into OrdenResultadoAnalito
select newid(),@idOrdenExamen,'C8EF896A-191E-46CD-A8EB-F75D928CD279',1,1,NULL,NULL,NULL,1,getdate(),NULL,NULL,NULL,NULL,NULL

[5:20 p. m., 12/9/2021] +51 929 614 164: 00755aaclz
[5:21 p. m., 12/9/2021] +51 929 614 164: 00755aacma
[5:21 p. m., 12/9/2021] +51 929 614 164: 00755aacmb
[5:21 p. m., 12/9/2021] +51 929 614 164: 00755aacmc
[5:21 p. m., 12/9/2021] +51 929 614 164: 00755aacmd
[5:21 p. m., 12/9/2021] +51 929 614 164: 00785aadlh
[5:21 p. m., 12/9/2021] +51 929 614 164: 00785aadli
[5:21 p. m., 12/9/2021] +51 929 614 164: 00785aadlj
[5:21 p. m., 12/9/2021] +51 929 614 164: 00785aadlk

'00755aaclz',
'00755aacma',
'00755aacmb',
'00755aacmc',
'00755aacmd',
'00785aadlh',
'00785aadli',
'00785aadlj',
'00785aadlk',
'00787AACAT',
'00787AACAU',
'00787AACAV',





SELECT * FROM ORDEN WHERE nroOficio= '0132022DGDEIDADTLABCLINCN'


Update ORDEN set nroOficio = '0152022DGDEIDADTLABCLINCN' WHERE nroOficio= '0132022DGDEIDADTLABCLINCN'




pNLS_MuestrasPendientesRecepcionLAB


/*******************************************************************************        
Descripcion: Obtener informacion de muestras pendientes de ingreso de resultados.        
Creado por: Terceros        
Fecha Creacion: 01/01/2017        
Modificacion: Se agegaron comentarios        
*******************************************************************************/        
ALTER PROCEDURE [dbo].[pNLS_MuestrasPendientesRecepcionLAB]         
@IdUsuario int,         
@IdOrden uniqueidentifier,        
@IdEstablecimientoLogin int        
AS        
BEGIN       
      
/*AGREGADO POR SOTERO BUSTAMANTE PARA OBTENER ORDEN DE SECUENCIA DE LLEGAD DE LA MUESTRA EN RECEPCION 28/10/2017*/       
DECLARE @SECUENoBTENCION INT      
SET @SECUENoBTENCION =(select MAX(secuenObtencion) From OrdenMuestraRecepcion WHERE idLaboratorioDestino = @IdEstablecimientoLogin )      
/******************FIN********************/      
 select distinct o.idOrden, o.idEstablecimiento, e.nombre nombreEstablecimiento, e.codigoUnico, ldtd.glosa tipoDocumento, p.nroDocumento, p.codificacion, p.nombres nombrePaciente, p.apellidoPaterno, p.apellidoMaterno, p.fechaNacimiento,         
 o.fechaRegistro fechaRegistroOrden, o.idPaciente, o.idAnimal, o.idCepaBancoSangre, o.codigoOrden, o.nroOficio, oma.idOrdenMaterial, om.idOrdenMuestra, mc.codificacion codigoMuestra, tm.idTipoMuestra, tm.nombre nombreTipoMuestra,         
 m.idMaterial, m.volumen, pre.idPresentacion, pre.glosa nombrePresentacion, r.idReactivo, r.glosa  nombreReactivo, pro.nombre nombreProyecto, omr.idOrdenMuestraRecepcion, om.fechaColeccion,         
 pre.glosa+' '+r.glosa+' '+cast(m.volumen as varchar(20)) as Material,convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,        
 dbo.FUN_CALCULAR_EDAD_MESES(p.fechaNacimiento,o.fechasolicitud)as Edad,ld.glosa Sexo,      
       
 /*AGREGADO POR SOTERO BUSTAMANTE PARA OBTENER ORDEN DE SECUENCIA DE LLEGAD DE LA MUESTRA EN RECEPCION 28/10/2017*/       
 secuenObtencion =(SELECT CASE isnull(@SECUENoBTENCION,0) WHEN  0 THEN 1 ELSE @SECUENoBTENCION  END) ,    
 ExamenNombre = (Select nombre from Examen where idExamen = oe.idExamen), ExamenComun = (Select descripcion from Examen where idExamen = oe.idExamen),  
 oe.idExamen idExamen, case when (Select LOINC from Examen where idExamen = oe.idExamen)='94500-6' then 1 else 0 end as mostrarDsc  
 from Orden o (nolock)        
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
  inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @IdUsuario  
 inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen    
 inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @IdUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento         
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen         
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento        
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra         
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod         
 inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden        
 and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden        
 and omr.idOrdenMaterial = oma.idOrdenMaterial        
 inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra and tm.idTipoMuestra=oe.idTipoMuestra        
 inner join Material m (nolock) on m.idMaterial = oma.idMaterial         
 inner join Presentacion pre (nolock) on pre.idPresentacion = m.idPresentacion         
inner join Reactivo r (nolock) on r.idReactivo = m.idReactivo        
 inner join Proyecto pro (nolock) on pro.idProyecto = o.idProyecto          
 left join Paciente p (nolock) on p.idPaciente = o.idPaciente         
 left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7         
 left join ListaDetalle ld (nolock) on p.genero = ld.idDetalleLista and ld.idLista = 4        
 INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino           
 where omr.estado = 1 and omr.estatusP=4 and o.estado = 1 and ora.estado = 1 and conformeR = 1         
 and o.idOrden = @IdOrden and omr.idLaboratorioDestino =@IdEstablecimientoLogin          
END