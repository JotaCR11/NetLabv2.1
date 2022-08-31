--Servidro de produccion 
USE [Netlab_Nuevo]
GO
/****** Object:  StoredProcedure [dbo].[pPROC_PruebaMolecularCovid_Fecha]    Script Date: 14/06/2021 09:42:19 a.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*  
declare  
@Fecha_desde Datetime,  
@Fecha_hasta Datetime  
  
set @Fecha_desde = '20210101'  
set @Fecha_hasta = '20210121'  
  
    Declare @Fecha_desde_varchar Varchar(10),  
            @Fecha_hasta_varchar Varchar(10)  
    --  
 Select @Fecha_desde_varchar = Convert(Varchar,@Fecha_desde,112)  
 Select @Fecha_hasta_varchar = Convert(Varchar,@Fecha_hasta + 1,112)  
 --  
    Select @Fecha_hasta = Convert(Datetime, Convert(Varchar,@Fecha_hasta,112) + ' 23:59:59')  
  
select @Fecha_desde, @Fecha_hasta, @Fecha_desde_varchar, @Fecha_hasta_varchar  
-------------------------------------------------------------------------------------------
jmuga: Se agrega nuevo analito - '6CDFC111-0882-46E2-85E3-16F9A167688D' - 04/03/2021

declare  
@Fecha_desde Date,  
@Fecha_hasta Date  

select  @Fecha_desde = convert(date,getdate()-35),@Fecha_hasta = convert(date,getdate())
--
exec pPROC_PruebaMolecularCovid_Fecha @Fecha_desde,@Fecha_hasta

sp_helptext pPROC_PruebaMolecularCovid_Fecha
select distinct(convResultado) from PruebaMolecularCovid
select Convert(Datetime, Convert(Varchar,'2021-06-14',112) + ' 00:00:00') 
select convert(date,getdate()-35)
*/  
ALTER Proc [dbo].[pPROC_PruebaMolecularCovid_Fecha]  
@Fecha_desde Datetime,  
@Fecha_hasta Datetime  
As  
Begin  
 --  
 Select @Fecha_desde = Convert(Datetime, Convert(Varchar,@Fecha_desde,112) + ' 00:00:00')  
 Select @Fecha_hasta = Convert(Datetime, Convert(Varchar,@Fecha_hasta,112) + ' 23:59:59')  
 --  
 Set Dateformat ymd  
----------------------------------------------------------
-- BORRA EN TRAMOS DE 15 DIAS EN MUCHO MAS EFICIENTE
--
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid] 
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 90 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta  
 --
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid] 
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 75 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta  
 --
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid] 
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 60 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta  
 --  
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid] 
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 45 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta  
 --
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid] 
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 30 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta  
 --
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid] 
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 15 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta  
 --
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid] 
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta  
 --------------------------------------------------------------
 --------------------------------------------------------------

 Insert Into [Netlab_Consultas].[dbo].[PruebaMolecularCovid] --CovidCdCDiario  
 Select --top 100  
        -- omr.estatus,             
        Distinct   
   convert(varchar(10),o.fechaSolicitud,121) as FechaSolicitud,                    
   o.codigoOrden,mc.codificacion,mc.codigolineal,  
   REPLACE(REPLACE(nroOficio,CHAR(10),''),CHAR(13),'') Oficio,          
   EstablecimientoEnvio = (Select Nombre From Establecimiento Where idEstablecimiento = o.idEstablecimientoEnvio),  
   UbigeoEstablecimientoOrigen.codigoInstitucion Institucion,                
   UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,                
   UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,                
   UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,                
   UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,                
   UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,                
   UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,                 
   e.codigoUnico+' - '+ REPLACE(REPLACE(e.nombre,CHAR(10),''),CHAR(13),'') as EstablecimientoOrigen,                
   UbigeoEstablecimientoDestino.Departamento EESSDepDestino,                
   UbigeoEstablecimientoDestino.Provincia EESSProvDestino,                
   UbigeoEstablecimientoDestino.Distrito EESSDistDestino,                
   UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,                
   UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,                
   UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,                
   ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,                
   ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,            
   ldtd.glosa as tipodoc2,  
   p.nroDocumento as DocIdentidad2,-----texto  
   DepartamentoPacienteReniec = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoReniec,1,2) + '0000'),        
   ProvinciaPacienteReniec = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoReniec,1,4) + '00'),        
   DistritoPacienteReniec = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoReniec,1,6)),        
   REPLACE(p.direccionReniec,';','')direccionReniec,          
   p.idUbigeoReniec,      
   p.idUbigeoActual,       
   DepartamentoPacienteActual = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),        
   ProvinciaPacienteActual = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),        
   DistritoPacienteActual = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),        
   REPLACE(p.direccionActual,';','')direccionActual,        
   p.celular1,p.celular2,  p.celular3,   p.ocupacion,  
   tipoSeguroSalud = (Select  glosa From Listadetalle Where iddetallelista = p.tipoSeguroSalud and idLIsta = 8),          
   convert(varchar(10),p.fechaNacimiento,121) as fechaNacimiento,                 
   (isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as 'Nombre y Apellido Paciente',               
   isnull(p.apellidoPaterno,'')  as ApellidoPaternoPaciente ,  
   isnull(p.apellidoMaterno,'') as ApellidoMaternoPaciente ,  
   isnull(p.nombres,'') as nombrePaciente,                
   (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,                
   ldtd2.glosa SexoPaciente,                  
   mc.codificacion as CodigoMuestra,                
   tm.nombre as TipoMuestra,                 
   enf.nombre Enfermedad,                 
   ex.nombre nombreExamen,                
   a.nombre as Componente, convert(datetime,o.fechaRegistro,121) 'Fecha y Hora Registro Orden',   
   convert(varchar(10),o.fechaRegistro,121) fechaRegistroOrden,  
   DateName(Month,o.fecharegistro) MesFechaRegistroOrden,  
   convert(varchar(10),om.fechaColeccion,121)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,                    
   convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),121) as FechaRecepcionROM,                                
   convert(varchar(10),omr.fechaRecepcionP,121)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                       
   convert(varchar(10),oe.fechavalidado,121)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,       
   convert(varchar(10),oe.fechavalidado,121) fechavalidado,  
    convert(varchar(5),oe.fechavalidado,108) as HoraValidado,  
    DateName(Month,oe.fechavalidado) MesFechaValidado,  
   case omr.conformeP when '1' then 'Si' when '0' then 'No' end as MuestraConforme,                          
   (Case When (Select Count(1) From OrdenMuestraResultadoRechazo omr2                          
   Inner Join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                          
    Where omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                      
    Then                      
    (Select cr.Glosa +',' AS 'data()' From OrdenMuestraRecepcionRechazo omr2                          
   Inner Join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                          
    Where omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                      
    else                      
    (Select cr.Glosa +',' AS 'data()' From OrdenMuestraResultadoRechazo omr2                          
   Inner Join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                          
    Where omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                      
    end) as CriteriosRechazo  ,    
 --case when oe.estatusE = 11 then 
	--Replace(RTrim(LTrim(ora.convResultado)),'-','') 
	--else '' end as convResultado,
	Case  when ltrim(convResultado) like 'POSITIVO%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%POSITIVO%POSITIVO%CT%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'POSITIVO   POSITIVO : Fluoroforo%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%SARS-CoV-2 -  POSITIVO%' ThEN 'POSITIVO' 
		 when ltrim(convResultado) like '%SARS-CoV-2 -  NEGATIVO%' ThEN 'NEGATIVO' 
		 wHEN ltrim(convResultado) like '%SARSCoV2   NEGATIVO%' tHEN 'NEGATIVO' 		 
		 wHEN ltrim(convResultado) like '%SARSCoV2   POSITIVO%' tHEN 'POSITIVO' else ora.convResultado end 'convResultado',
    (Case   When (Select Count(1)                       
      From OrdenMuestraResultadoRechazo d                       
      Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                       
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                      
   When  (Select Count(1)                       
      From OrdenMuestraResultadoRechazo d                       
      Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                       
      oe.estatusE = 11 Then 'Resultado Verificado'                      
    When (Select Count(1)                       
    From OrdenMuestraResultadoRechazo d                       
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                      
     and                      
     (Select Count(1)                       
    From OrdenMuestraRecepcionRechazo d                       
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                      
    Then 'Rechazo Laboratorio/Rechazo Rom'                      
     When (Select Count(1)                       
    From OrdenMuestraResultadoRechazo d                       
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                      
    Then 'Rechazo Laboratorio'                      
     When (Select Count(1)                       
    From OrdenMuestraRecepcionRechazo d                       
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                      
     Then 'Rechazo Rom'                  
     When omr.conformeP is null Then 'Ingresado por Rom'                
     Else 'Resultado Pendiente'                     
   End) as EstatusResultado,                
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 527 ) as 'Fecha de Inicio de Sintomas',  
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 539 ) as 'Fallecimiento',  
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 540 ) as 'Fecha defunción',  
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 534 ) as 'Hospitalización',  
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 535 ) as 'Fecha de hospitalización',  
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 537 ) as 'Fecha de Ingreso en UCI'  
   --EpiWeek_FechaObtecion = (Select dbo.EPIWeek(om.fechaColeccion))  
   --EpiWeek_Orden = (Select dbo.EPIWeek(convert(varchar(10),o.fechaRegistro,103))),  
   --EpiWeek_Resultado = (Select dbo.EPIWeek(convert(varchar(10),oe.fechaValidado,103)))  
 From Orden o (NoLock)            
 Inner Join OrdenExamen oe (NoLock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680          
 Inner Join Examen ex (NoLock) on ex.idExamen = oe.idExamen             
 Inner Join Enfermedad enf (NoLock) on enf.idEnfermedad = oe.idEnfermedad             
 Left Join ExamenMetodo em (NoLock) on em.idExamenMetodo = oe.idExamenMetodo             
 Left Join OrdenResultadoAnalito ora (NoLock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1             
 and  ora.idSecuen = (Select MAX(x.idSecuen ) From OrdenResultadoAnalito x Where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
 Left Join Analito a (NoLock) on ora.idAnalito = a.idAnalito and a.estado = 1      
 Inner Join Establecimiento e (NoLock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1            
 Inner Join (Select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,      
    dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,        
    dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,        
    dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,         
    w.nombre        
    From dbo.vwDatosEstablecimimiento w        
    Inner Join Disa d (NoLock) on w.idDISA = d.idDISA        
    Inner Join Red r (NoLock) on w.idRed = r.idred and w.iddisa = r.idDISA        
    Inner Join MicroRed mr (NoLock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred        
    )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
 Inner Join OrdenMuestra om (NoLock) on om.idOrden = o.idOrden             
 Inner Join OrdenExamenOrdenMuestra oeom (NoLock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
 Inner Join MuestraCodificacion mc (NoLock) on mc.idMuestraCod = om.idMuestraCod             
 Inner Join OrdenMaterial oma (NoLock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden             
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen            
 Inner Join OrdenMuestraRecepcion omr (NoLock) on omr.idOrdenMaterial = oma.idOrdenMaterial              
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5  
 Inner Join TipoMuestra tm (NoLock) on tm.idTipoMuestra = om.idTipoMuestra            
 Inner Join Establecimiento ed (NoLock) on ed.idEstablecimiento = omr.idLaboratorioDestino            
 Inner Join (Select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,        
    dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,        
    dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,        
    dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,         
    w.nombre        
    From dbo.vwDatosEstablecimimiento w        
    Inner Join Disa d (NoLock) on w.idDISA = d.idDISA        
    Inner Join Red r (NoLock) on w.idRed = r.idred and w.iddisa = r.idDISA        
    Inner Join MicroRed mr (NoLock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred        
    )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento        
 Inner Join Paciente p (NoLock) on p.idPaciente = o.idPaciente            
 Left Join ListaDetalle ldtd (NoLock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7          
 Left Join ListaDetalle ldtd2 (NoLock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
 --Inner Join Proyecto pry on pry.idProyecto  = o.idPaciente and pry. =3  
 Where   
 --o.idProyecto = 3 and  
 a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4',
 '658DD06A-9D49-4539-A43B-5B72354041EA',
 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B',
 '6CDFC111-0882-46E2-85E3-16F9A167688D')  
 and o.estado > 0 and oe.estado > 0  
 and o.fechaRegistro >= @Fecha_desde And o.fechaRegistro <=  @Fecha_hasta  
End  








/*    
declare    
@Fecha_desde Datetime,    
@Fecha_hasta Datetime    
    
set @Fecha_desde = '20210101'    
set @Fecha_hasta = '20210121'    
    
    Declare @Fecha_desde_varchar Varchar(10),    
            @Fecha_hasta_varchar Varchar(10)    
    --    
 Select @Fecha_desde_varchar = Convert(Varchar,@Fecha_desde,112)    
 Select @Fecha_hasta_varchar = Convert(Varchar,@Fecha_hasta + 1,112)    
 --    
    Select @Fecha_hasta = Convert(Datetime, Convert(Varchar,@Fecha_hasta,112) + ' 23:59:59')    
    
select @Fecha_desde, @Fecha_hasta, @Fecha_desde_varchar, @Fecha_hasta_varchar    
-------------------------------------------------------------------------------------------  
jmuga: Se agrega nuevo analito - '6CDFC111-0882-46E2-85E3-16F9A167688D' - 04/03/2021  
*/    
CREATE Proc [dbo].[pPROC_PruebaMolecularCovid_Fecha]    
@Fecha_desde Datetime,    
@Fecha_hasta Datetime    
As    
Begin    
 --    
 Select @Fecha_desde = Convert(Datetime, Convert(Varchar,@Fecha_desde,112) + ' 00:00:00')    
 Select @Fecha_hasta = Convert(Datetime, Convert(Varchar,@Fecha_hasta,112) + ' 23:59:59')    
 --    
 Set Dateformat ymd    
----------------------------------------------------------  
-- BORRA EN TRAMOS DE 15 DIAS EN MUCHO MAS EFICIENTE  
--  
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid]   
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 90 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta    
 --  
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid]   
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 75 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta    
 --  
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid]   
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 60 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta    
 --    
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid]   
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 45 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta    
 --  
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid]   
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 30 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta    
 --  
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid]   
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde + 15 --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta    
 --  
 Delete [Netlab_Consultas].[dbo].[PruebaMolecularCovid]   
 Where Fecha_Hora_Registro_Orden >= @Fecha_desde --And Fecha_Hora_Registro_Orden <=  @Fecha_hasta    
 --------------------------------------------------------------  
 --------------------------------------------------------------  
  
 Insert Into [Netlab_Consultas].[dbo].[PruebaMolecularCovid] --CovidCdCDiario    
 Select --top 100    
        -- omr.estatus,               
        Distinct     
   convert(varchar(10),o.fechaSolicitud,121) as FechaSolicitud,                      
   o.codigoOrden,mc.codificacion,mc.codigolineal,    
   REPLACE(REPLACE(nroOficio,CHAR(10),''),CHAR(13),'') Oficio,            
   EstablecimientoEnvio = (Select Nombre From Establecimiento Where idEstablecimiento = o.idEstablecimientoEnvio),    
   UbigeoEstablecimientoOrigen.codigoInstitucion Institucion,                  
   UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,                  
   UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,                  
   UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,                  
   UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,                  
   UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,                  
   UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,                   
   e.codigoUnico+' - '+ REPLACE(REPLACE(e.nombre,CHAR(10),''),CHAR(13),'') as EstablecimientoOrigen,                  
   UbigeoEstablecimientoDestino.Departamento EESSDepDestino,                  
   UbigeoEstablecimientoDestino.Provincia EESSProvDestino,                  
   UbigeoEstablecimientoDestino.Distrito EESSDistDestino,                  
   UbigeoEstablecimientoDestino.nombreDISA EESSDisaDestino,                  
   UbigeoEstablecimientoDestino.nombreRed EESSRedDestino,                  
   UbigeoEstablecimientoDestino.nombreMicroRed EESSMicroRedDestino,                  
   ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,                  
   ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,              
   ldtd.glosa as tipodoc2,    
   p.nroDocumento as DocIdentidad2,-----texto    
   DepartamentoPacienteReniec = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoReniec,1,2) + '0000'),          
   ProvinciaPacienteReniec = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoReniec,1,4) + '00'),          
   DistritoPacienteReniec = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoReniec,1,6)),          
   REPLACE(p.direccionReniec,';','')direccionReniec,            
   p.idUbigeoReniec,        
   p.idUbigeoActual,         
   DepartamentoPacienteActual = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),          
   ProvinciaPacienteActual = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),          
   DistritoPacienteActual = (Select descripcion From UbigeoPaciente Where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),          
   REPLACE(p.direccionActual,';','')direccionActual,          
   p.celular1,p.celular2,  p.celular3,   p.ocupacion,    
   tipoSeguroSalud = (Select  glosa From Listadetalle Where iddetallelista = p.tipoSeguroSalud and idLIsta = 8),            
   convert(varchar(10),p.fechaNacimiento,121) as fechaNacimiento,                   
   (isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as 'Nombre y Apellido Paciente',                 
   isnull(p.apellidoPaterno,'')  as ApellidoPaternoPaciente ,    
   isnull(p.apellidoMaterno,'') as ApellidoMaternoPaciente ,    
   isnull(p.nombres,'') as nombrePaciente,                  
   (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,                  
   ldtd2.glosa SexoPaciente,                    
   mc.codificacion as CodigoMuestra,                  
   tm.nombre as TipoMuestra,                   
   enf.nombre Enfermedad,                   
   ex.nombre nombreExamen,                  
   a.nombre as Componente, convert(datetime,o.fechaRegistro,121) 'Fecha y Hora Registro Orden',     
   convert(varchar(10),o.fechaRegistro,121) fechaRegistroOrden,    
   DateName(Month,o.fecharegistro) MesFechaRegistroOrden,    
   convert(varchar(10),om.fechaColeccion,121)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,                      
   convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),121) as FechaRecepcionROM,                                  
   convert(varchar(10),omr.fechaRecepcionP,121)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                         
   convert(varchar(10),oe.fechavalidado,121)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,         
   convert(varchar(10),oe.fechavalidado,121) fechavalidado,    
    convert(varchar(5),oe.fechavalidado,108) as HoraValidado,    
    DateName(Month,oe.fechavalidado) MesFechaValidado,    
   case omr.conformeP when '1' then 'Si' when '0' then 'No' end as MuestraConforme,                            
   (Case When (Select Count(1) From OrdenMuestraResultadoRechazo omr2                            
   Inner Join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                            
    Where omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                        
    Then                        
    (Select cr.Glosa +',' AS 'data()' From OrdenMuestraRecepcionRechazo omr2                            
   Inner Join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                            
    Where omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))          
    else                        
    (Select cr.Glosa +',' AS 'data()' From OrdenMuestraResultadoRechazo omr2                            
   Inner Join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                            
    Where omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                        
    end) as CriteriosRechazo  ,      
 case when oe.estatusE = 11 then   
 Replace(RTrim(LTrim(ora.convResultado)),'-','')   
 else '' end as convResultado,  
    (Case   When (Select Count(1)                         
      From OrdenMuestraResultadoRechazo d                         
      Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                        
   When  (Select Count(1)                         
      From OrdenMuestraResultadoRechazo d                         
      Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                         
      oe.estatusE = 11 Then 'Resultado Verificado'                        
    When (Select Count(1)                         
    From OrdenMuestraResultadoRechazo d                         
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
     and                        
     (Select Count(1)                         
    From OrdenMuestraRecepcionRechazo d                         
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then 'Rechazo Laboratorio/Rechazo Rom'                        
     When (Select Count(1)                         
    From OrdenMuestraResultadoRechazo d                         
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
    Then 'Rechazo Laboratorio'                        
     When (Select Count(1)                         
    From OrdenMuestraRecepcionRechazo d                         
    Where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                        
     Then 'Rechazo Rom'                    
     When omr.conformeP is null Then 'Ingresado por Rom'                  
     Else 'Resultado Pendiente'                       
   End) as EstatusResultado,                  
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 527 ) as 'Fecha de Inicio de Sintomas',    
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 539 ) as 'Fallecimiento',    
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 540 ) as 'Fecha defunción',    
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 534 ) as 'Hospitalización',    
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 535 ) as 'Fecha de hospitalización',    
   (Select valorDatoClinico From OrdenDatoClinico Where idOrden = o.idOrden and iddato = 537 ) as 'Fecha de Ingreso en UCI'    
   --EpiWeek_FechaObtecion = (Select dbo.EPIWeek(om.fechaColeccion))    
   --EpiWeek_Orden = (Select dbo.EPIWeek(convert(varchar(10),o.fechaRegistro,103))),    
   --EpiWeek_Resultado = (Select dbo.EPIWeek(convert(varchar(10),oe.fechaValidado,103)))    
 From Orden o (NoLock)              
 Inner Join OrdenExamen oe (NoLock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680            
 Inner Join Examen ex (NoLock) on ex.idExamen = oe.idExamen               
 Inner Join Enfermedad enf (NoLock) on enf.idEnfermedad = oe.idEnfermedad               
 Left Join ExamenMetodo em (NoLock) on em.idExamenMetodo = oe.idExamenMetodo               
 Left Join OrdenResultadoAnalito ora (NoLock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1               
 and  ora.idSecuen = (Select MAX(x.idSecuen ) From OrdenResultadoAnalito x Where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)          
 Left Join Analito a (NoLock) on ora.idAnalito = a.idAnalito and a.estado = 1        
 Inner Join Establecimiento e (NoLock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1              
 Inner Join (Select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,        
    dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,          
    dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,          
    dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,           
    w.nombre          
    From dbo.vwDatosEstablecimimiento w          
    Inner Join Disa d (NoLock) on w.idDISA = d.idDISA          
    Inner Join Red r (NoLock) on w.idRed = r.idred and w.iddisa = r.idDISA          
    Inner Join MicroRed mr (NoLock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred          
    )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento          
 Inner Join OrdenMuestra om (NoLock) on om.idOrden = o.idOrden               
 Inner Join OrdenExamenOrdenMuestra oeom (NoLock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra          
 Inner Join MuestraCodificacion mc (NoLock) on mc.idMuestraCod = om.idMuestraCod               
 Inner Join OrdenMaterial oma (NoLock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden               
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen              
 Inner Join OrdenMuestraRecepcion omr (NoLock) on omr.idOrdenMaterial = oma.idOrdenMaterial                
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5    
 Inner Join TipoMuestra tm (NoLock) on tm.idTipoMuestra = om.idTipoMuestra              
 Inner Join Establecimiento ed (NoLock) on ed.idEstablecimiento = omr.idLaboratorioDestino              
 Inner Join (Select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,          
    dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,          
    dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,          
    dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,           
    w.nombre          
    From dbo.vwDatosEstablecimimiento w          
    Inner Join Disa d (NoLock) on w.idDISA = d.idDISA          
    Inner Join Red r (NoLock) on w.idRed = r.idred and w.iddisa = r.idDISA          
    Inner Join MicroRed mr (NoLock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred          
    )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento          
 Inner Join Paciente p (NoLock) on p.idPaciente = o.idPaciente              
 Left Join ListaDetalle ldtd (NoLock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7            
 Left Join ListaDetalle ldtd2 (NoLock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4              
 --Inner Join Proyecto pry on pry.idProyecto  = o.idPaciente and pry. =3    
 Where     
 --o.idProyecto = 3 and    
 a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4',  
 '658DD06A-9D49-4539-A43B-5B72354041EA',  
 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B',  
 '6CDFC111-0882-46E2-85E3-16F9A167688D')    
 and o.estado > 0 and oe.estado > 0    
 and o.fechaRegistro >= @Fecha_desde And o.fechaRegistro <=  @Fecha_hasta    
End 