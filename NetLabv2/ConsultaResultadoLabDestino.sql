/*sp_helptext pNLS_ConsultaResultadosLabDestino

SELECT * FROM ESTABLECIMIENTO where nombre like '%LRN%'
select * from usuario where login = 'vramos'
select uex.* from Examen ex
inner join UsuarioEnfermedadExamen uex on ex.idExamen = uex.idExamen
where idUsuario = 141
and uex.idExamen = 'ECAC281B-11CF-49D4-96AC-52B8EAF3E185'

insert into UsuarioEnfermedadExamen
select 141,141,1005634,'ECAC281B-11CF-49D4-96AC-52B8EAF3E185',1,getdate(),72,null,null,4

Panel de Susceptibilidad micobacteriana por el Método para micobacterias de crecimiento lento
PANEL DE SUSCEPTIBILIDAD MICOBACTERIANA POR EL METODO PARA MICOBACTERIAS DE CRECIMIENTO LENTO
CC6400F0-4EC0-44C8-A367-1D294D4595C9
ECAC281B-11CF-49D4-96AC-52B8EAF3E185
exec pNLS_ConsultaResultadosLabDestino 141,24020,4,'01/01/2023','31/01/2023','','','',1005634,'','','','',0   
exec pNLS_ConsultaResultadosLabDestino  72,24020,4,'01/01/2023','31/01/2023','','','',1005634,'','','','',0   
*/
ALTER PROCEDURE pNLS_ConsultaResultadosLabDestino      
--@tipoReporte int,      
@idUsuario int,      
@idEstablecimiento int,      
@tipoFecha int,      
@fechaDesde datetime,      
@fechaHasta datetime,      
@codigoOrden varchar(11),      
@codigoMuestra varchar(10),      
@nroDocumento varchar(15),      
@idEnfermedad int,      
@idExamen varchar(50),      
@nombrePaciente varchar(50),      
@apellidoPaterno varchar(50),      
@apellidoMaterno varchar(50),      
@datoClinico int      
As      
      
If @codigoOrden Is Null          
 Set @codigoOrden = ''         
Else      
 set @codigoOrden = LTRIM(RTRIM(@codigoOrden))      
      
If @codigoMuestra is null          
 Set @codigoMuestra=''          
Else        
 Set @codigoMuestra =  LTRIM(RTRIM(@codigoMuestra))          
      
If @nroDocumento is null          
 Set @nroDocumento=''       
Else        
 Set @nroDocumento =  LTRIM(RTRIM(@nroDocumento))          
            
If @idEnfermedad Is Null          
  Set @idEnfermedad = 0          
          
If @idExamen Is Null          
  Set @idExamen = '00000000-0000-0000-0000-000000000000'         
        
If @nombrePaciente is null          
 Set @nombrePaciente=''          
Else        
 Set @nombrePaciente =  LTRIM(RTRIM(@nombrePaciente))         
      
If @apellidoPaterno is null          
 Set @apellidoPaterno=''          
Else        
 Set @apellidoPaterno =  LTRIM(RTRIM(@apellidoPaterno))         
       
If @apellidoMaterno is null          
 Set @apellidoMaterno=''          
Else        
 Set @apellidoMaterno =  LTRIM(RTRIM(@apellidoMaterno))          
       
 ----------------------------------------------------------        
If @codigoOrden <> '' or @CodigoMuestra <> '' or @nroDocumento <> '' or @nombrePaciente <> '' or @apellidoPaterno <> '' or @apellidoMaterno <> ''       
Begin          
    Set @tipoFecha = -1        
End        
 ----------------------------------------------------------         
      
Set NOCOUNT ON        
Set DateFormat ymd        
 -------------------------------------------------------------------------------          
Create Table #tmp_orden   (         
  idOrden uniqueidentifier null        
 )       
Create Index ix_tmp_orden_000 on #tmp_orden(idOrden)        
  
------------------------------------Agrupacion de laboratorios destino---------------------------------------   
 select idEstablecimiento into #AgrupacionLaboratorio from [dbo].[fNLS_RetornaLaboratoriosAgrupados](@idEstablecimiento)  
-------------------------------------------------------------------------------------------------------------   

If @tipoFecha = -1        
Begin          
     If @codigoOrden <> ''      
  Begin      
  Insert Into #tmp_orden (idOrden)            
  Select distinct o.idOrden           
  From Orden o  With (NoLock)        
  Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden        
  Where o.codigoOrden = @codigoOrden And o.estado = 1 and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @idEstablecimiento      
  End      
      
  If @codigoMuestra <> ''      
  Begin      
  Insert Into #tmp_orden (idOrden)      
  Select om.idOrden             
        From OrdenMuestra om With (NoLock)          
        Inner Join MuestraCodificacion mc With (NoLock) on om.idMuestraCod = mc.idMuestraCod and mc.estado = 1        
  Inner Join OrdenMuestraRecepcion omr With (NoLock) on om.idOrden = omr.idOrden       
        Where mc.codificacion = @CodigoMuestra and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @idEstablecimiento      
  End      
      
  If @nroDocumento <> ''      
  Begin      
  Insert Into #tmp_orden (idOrden)            
        Select o.idOrden           
        From Orden o With (NoLock)          
        Inner Join Paciente p With (NoLock) on o.idPaciente = p.idPaciente          
  Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden       
        Where p.nroDocumento = @NroDocumento And o.estado = 1 and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @idEstablecimiento      
  End      
      
  If @nombrePaciente <> '' or @apellidoPaterno <> '' or @apellidoMaterno <> ''      
  Begin      
  Insert Into #tmp_orden (idOrden)            
        Select o.idOrden           
        From Orden o With (NoLock)          
        Inner Join Paciente p With (NoLock) on o.idPaciente = p.idPaciente    
  Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden       
        Where p.apellidoPaterno like @apellidoPaterno + '%' and p.apellidoMaterno like @apellidoMaterno +'%'      
  and p.nombres like @nombrePaciente + '%' And o.estado = 1 and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @idEstablecimiento      
  End      
End         
Else        
Begin         
 If @tipoFecha = 1 --Fecha Solicitud      
 Begin       
  Insert Into #tmp_orden (idOrden)          
  Select distinct o.idOrden      
  From Orden o With (NoLock)          
        Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden      
  Where o.fechaSolicitud between @fechaDesde and @fechaHasta and o.estado = 1 and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @idEstablecimiento      
 End      
      
 If @tipoFecha = 2 --Fecha obtencion de mx      
 Begin       
  Insert Into #tmp_orden (idOrden)          
  Select distinct om.idOrden      
  From OrdenMuestra om With (NoLock)          
        Inner Join OrdenMuestraRecepcion omr With (NoLock) on om.idOrden = omr.idOrden      
  Where om.fechaColeccion between @fechaDesde and @fechaHasta and om.estado = 1 and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @idEstablecimiento      
 End      
      
 If @tipoFecha = 3 --Fecha recepcion de mx      
 Begin       
  Insert Into #tmp_orden (idOrden)          
  Select distinct omr.idOrden      
  From OrdenMuestraRecepcion omr With (NoLock)       
  Where omr.fechaRecepcion between @fechaDesde and @fechaHasta and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)-- @idEstablecimiento      
 End      
      
 If @tipoFecha = 4 --Fecha resultado verificado      
 Begin       
 print 4
  Insert Into #tmp_orden (idOrden)          
  Select DISTINCT oe.idOrden     
  From OrdenExamen oe With (NoLock)    
  Inner Join OrdenMuestraRecepcion omr With (NoLock) on oe.idOrden = omr.idOrden  
  Where oe.estatusE = 11 and oe.conforme = 1     
  and omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)
  -- @idEstablecimiento  --and oe.idExamen = @idExamen      
 End      
End          

Select Distinct o.idOrden, o.idEstablecimiento, o.fechaSolicitud, o.fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,          
oe.idexamen, oe.idOrdenExamen, oe.conforme, oe.estatusE, oe.idEnfermedad, o.fechaRecepcionRomINS, oe.fechavalidado, oe.OcultaResultado            
Into #tmp_1        
From Orden o With (NoLock)                
Inner Join #tmp_orden tto With (NoLock) On o.idOrden = tto.idOrden          
Inner Join OrdenExamen oe With (NoLock, index = ix_OrdenExamen_idorDen) on oe.idOrden = o.idOrden      
and oe.idEnfermedad = @idEnfermedad        
and Convert(date,oe.fechaValidado) between convert(date,@fechaDesde) and Convert(date,@fechaHasta)
  

 select distinct --o.idorden,      
 convert(varchar(10),o.fechaSolicitud,103) as FechaSolicitud,          
 o.codigoOrden,mc.codificacion,mc.codigoLineal, RTRIM(ltrim(o.nroOficio)) Oficio,       
 UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,      
 UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,      
 UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,      
 UbigeoEstablecimientoOrigen.nombreInstitucion EESSSubSector,      
 UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,      
 UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,      
 UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,       
 e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,      
 UbigeoEstablecimientoDestino.Departamento EESSDepDestino,      
 UbigeoEstablecimientoDestino.Provincia EESSProvDestino,      
 UbigeoEstablecimientoDestino.Distrito EESSDistDestino,      
 UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,      
 UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,      
 UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,      
 ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,      
 ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,          
 convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,       
 (isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,p.ocupacion,      
 (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,      
 ldtd2.glosa SexoPaciente,        
 tm.nombre as TipoMuestra,       
 enf.nombre Enfermedad,       
 ex.nombre nombreExamen,      
 a.nombre as Componente, o.fechaRegistro FechaRegistroOrden,      
 convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,        
 case When o.estatusE = 7 and omr.conformeR is null and omr.estatusR = 2  then '' else      
 convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) End as FechaRecepcionROM,               
 convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                
 convert(varchar(10),o.fechavalidado,103)+' - '+ convert(varchar(5),o.fechavalidado,108) as FechaHoraValidado,        
 case omr.conformeP when '1' then 'Si' when '0' then 'No' end as MuestraConforme,                
 (Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                
 inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                
  WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0            
  Then            
  (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                
 inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                
  WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))            
  else            
  (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                
 inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                
  WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))            
  end) as CriteriosRechazo  , omrr.observacion as ObservacionRechazo,      
  Replace(RTrim(LTrim(ora.convResultado)),'-','') as convResultado,      
  (Case         
    When o.estatusE = 7 and omr.conformeR is null and omr.estatusR = 2 and omr.estatusP is null and omr.estatus = 1  then 'Pendiente Recepcion por Rom'      
    When o.estatusE = 9 and o.conforme = 0  then 'Resultado Rechazado en Verificación'      
    When o.estatusE = 10  then 'Pendiente Verificación de Resultados'            
    When o.estatusE = 11 and o.conforme = 1  Then 'Resultado Verificado'            
    When omr.conformeP = 0 and omr.conformeR = 1 Then 'Rechazo Laboratorio'            
    When omr.conformeR = 0  Then 'Rechazo Rom'        
    Else 'Resultado Pendiente'           
   End) as EstatusResultado,  
    dbo.fNLS_DevuelveValorDatoClinico(o.idOrden,685,1005680,172) as TipoEESSTomaMuestra,     
 dbo.fNLS_DevuelveValorDatoClinico(o.idOrden,686,1005680,172) as NombreEESSTipoMuestra  ,  
 dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DepPacReniec,  
 dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec) ProvPacReniec,  
 dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DistPacReniec,  
 p.direccionReniec DireccionReniecPaciente,                    
 dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepPacActual,  
 dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvPacActual,  
 dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistPacActual,  
 p.direccionActual,  
 p.telefonoFijo,  
 p.celular2,  
 p.celular1,  
 p.celular3  
 from #tmp_1 o With (nolock)      
 inner join Examen ex With (nolock) on ex.idExamen = o.idExamen  and o.OcultaResultado is null  
 inner join UsuarioEnfermedadExamen uee with (noLock) on o.idExamen = uee.idExamen and uee.idUsuario = @idUsuario           
 inner join Enfermedad enf With (nolock) on enf.idEnfermedad = o.idEnfermedad              
 left join OrdenResultadoAnalito ora With (nolock) on o.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1      
 and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
 left join Analito a With (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1        
   --inner join OrdenDatoClinico odc (nolock) on o.idOrden = odc.idOrden        
 --inner join Dato d (nolock) on odc.idDato = d.idDato and d.estado = 1 and odc.estado = 1      
 inner join Establecimiento e With (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1          
 inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,      
    dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
    dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
    dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
    w.nombre      
    from dbo.vwDatosEstablecimimiento w      
    inner join Institucion i With (nolock) on w.codigoInstitucion = i.codigoInstitucion      
    inner join Disa d With (nolock) on w.idDISA = d.idDISA      
    inner join Red r With (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
    inner join MicroRed mr With (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
    )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
 inner join OrdenMuestra om With (nolock) on om.idOrden = o.idOrden           
 inner join OrdenExamenOrdenMuestra oeom With (nolock) on o.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
 inner join MuestraCodificacion mc With (nolock) on mc.idMuestraCod = om.idMuestraCod           
 inner join OrdenMaterial oma With (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
 and oma.idOrden=om.idOrden  and oma.idOrdenExamen=o.idOrdenExamen    --and oma.idOrden=o.idOrden      
 inner join OrdenMuestraRecepcion omr With (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.estado = 1 and omr.estatus != 5  -- omr.idOrden=o.idOrden      
 left join OrdenMuestraResultadoRechazo omrr With (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion       
 inner join TipoMuestra tm With (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
 INNER JOIN Establecimiento ed With (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
 inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,      
    dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
    dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
    dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
    w.nombre      
    from dbo.vwDatosEstablecimimiento w      
    inner join Disa d With (nolock) on w.idDISA = d.idDISA      
    inner join Red r With (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
    inner join MicroRed mr With (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
    )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
 inner join Paciente p With (nolock) on p.idPaciente = o.idPaciente           
 left join ListaDetalle ldtd With (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
 left join ListaDetalle ldtd2 With (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4 
 where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)