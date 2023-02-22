 select  top 10 *  from CovidcdcDiario where fechaRegistroOrden >= '01/12/2020'  
--exec Ejecutar_Reporte_Coronavirus
Alter Proc Ejecutar_Reporte_Coronavirus
as
--Nominal a la fecha	--
	delete from CovidMinsaDiario where MesFechaRegistroOrden in('Diciembre','Enero'); --2021
    insert into CovidMinsaDiario
	select distinct 
	UbigeoEstablecimientoOrigen.codigoInstitucion Institucion,              
	UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
	UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
	UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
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
	--ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,          
	ldtd.glosa as tipodoc,
	p.nroDocumento as DocIdentidad,-----texto
	DepartamentoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,2) + '0000'),      
	ProvinciaPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,4) + '00'),      
	DistritoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,6)),      
	Replace(RTrim(LTrim(p.direccionReniec)),';',' ')  direccionReniec,
	p.idUbigeoReniec,    
	p.idUbigeoActual,     
	DepartamentoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),      
	ProvinciaPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),      
	DistritoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),      
	Replace(RTrim(LTrim(p.direccionActual)),';',' ')direccionActual,      
	p.celular1,p.celular2, p.ocupacion,
	tipoSeguroSalud = (select  glosa from Listadetalle where iddetallelista = p.tipoSeguroSalud and idLIsta = 8),        
	convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,               
	(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as 'Nombre_Apellido_Paciente',             
	isnull(p.apellidoPaterno,'')  as ApellidoPaternoPaciente ,
	isnull(p.apellidoMaterno,'') as ApellidoMaternoPaciente ,
	isnull(p.nombres,'') as nombrePaciente,              
	(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
	ldtd2.glosa SexoPaciente,                
	--mc.codificacion as CodigoMuestra,              
	tm.nombre as TipoMuestra,               
	enf.nombre Enfermedad,               
	ex.nombre nombreExamen,              
	--a.nombre as Componente, 
	o.fechaRegistro 'Fecha_Hora_Registro_Orden', 
	convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
	DateName(Month,o.fecharegistro) MesFechaRegistroOrden,
	convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,                  
	--convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,                              
	--convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                       
	convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,     
	--convert(varchar(10),oe.fechavalidado,103) fechavalidado,
	-- convert(varchar(5),oe.fechavalidado,108) as HoraValidado,
	-- DateName(Month,oe.fechavalidado) MesFechaValidado,
	--case omr.conformeP when '1' then 'Si' when '0' then 'No' end as MuestraConforme,                        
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
	 end) as CriteriosRechazo  ,  
	case when oe.estatusE = 11 then 
	Replace(RTrim(LTrim(ora.convResultado)),'-','') 
	else '' end as convResultado,
	 (Case   When (Select Count(1)                     
		  from OrdenMuestraResultadoRechazo d                     
		  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
		  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
	When  (Select Count(1)                     
		  from OrdenMuestraResultadoRechazo d                     
		  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
		  oe.estatusE = 11 Then 'Resultado Verificado'                    
	 When (Select Count(1)                     
		from OrdenMuestraResultadoRechazo d                     
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		 and                    
		 (Select Count(1)                     
		from OrdenMuestraRecepcionRechazo d                     
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		Then 'Rechazo Laboratorio/Rechazo Rom'                    
	  When (Select Count(1)                     
		from OrdenMuestraResultadoRechazo d                     
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		Then 'Rechazo Laboratorio'                    
	  When (Select Count(1)                     
		from OrdenMuestraRecepcionRechazo d                     
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
	  Then 'Rechazo Rom'                
	  When omr.conformeP is null Then 'Ingresado por Rom'              
	  Else 'Resultado Pendiente'                   
	End) as EstatusResultado,              
	--(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 527) as 'Fecha inicio Sintomas',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 557) as 'Tos',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 558) as 'Dolor_garganta',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 559) as 'Congestion_nasal',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 560) as 'Dificultad_respiratoria',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 561) as 'Fiebre_Escalofrío',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 562) as 'Malestar_general',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 563) as 'Diarrea',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 564) as 'Nauseas_Vomitos',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 565) as 'Cefalea',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 566) as 'Irritabilidad_Confusion',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 567) as 'Dolor_Muscular',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 568) as 'Dolor_Adbominal',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 569) as 'Dolor_Pecho',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 570) as 'Dolor_Articulaciones',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 571) as 'OtrosSintomas',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 578) as 'comorbilidad_Emabarzo',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 579) as 'comorbilidad_EnfCardiovascular',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 580) as 'comorbilidad_Diabetes',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 581) as 'comorbilidad_EnfHepatica',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 582) as 'comorbilidad_EnfCronicaNeurologica',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 583) as 'comorbilidad_PosParto',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 584) as 'comorbilidad_Inmunodeficiencia',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 585) as 'comorbilidad_EnfRenal',
	(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 586) as 'comorbilidad_DanioHepatico'
	--EpiWeek_FechaObtecion = (select dbo.EPIWeek(om.fechaColeccion)) 
	--EpiWeek_Orden = (select dbo.EPIWeek(convert(varchar(10),o.fechaRegistro,103))),
	--EpiWeek_Resultado = (select dbo.EPIWeek(convert(varchar(10),oe.fechaValidado,103)))
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
	inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
	inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
	inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
	inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
	and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
	inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
	inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,    
	   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
	   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
	   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
	   w.nombre      
	   from dbo.vwDatosEstablecimimiento w      
	   inner join Disa d (nolock) on w.idDISA = d.idDISA      
	   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
	   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
	   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
	inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
	and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
	inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
	INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
	inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,      
	   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
	   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
	   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
	   w.nombre      
	   from dbo.vwDatosEstablecimimiento w      
	   inner join Disa d (nolock) on w.idDISA = d.idDISA      
	   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
	   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
	   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
	inner join Paciente p (nolock) on p.idPaciente = o.idPaciente          
	inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
	inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4          
	--inner join Proyecto pry on pry.idProyecto  = o.idPaciente and pry. =3
	where 
	--o.idProyecto = 3 and
	a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D')
and oe.fechaValidado >= '02-12-2022'
and oe.estatusE = 11
and o.estado > 0 and oe.estado > 0;

--select * from CovidCdCDiario
delete from CovidCdCDiario where Fecha_Hora_Registro_Orden >= '01-12-2020'
--
insert into CovidCdCDiario
select distinct -- omr.estatus,           
convert(varchar(10),o.fechaSolicitud,121) as FechaSolicitud,                  
o.codigoOrden,mc.codificacion,mc.codigolineal,
REPLACE(REPLACE(nroOficio,CHAR(10),''),CHAR(13),'') Oficio,        
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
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
DepartamentoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,2) + '0000'),      
ProvinciaPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,4) + '00'),      
DistritoPacienteReniec = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoReniec,1,6)),      
REPLACE(p.direccionReniec,';','')direccionReniec,        
p.idUbigeoReniec,    
p.idUbigeoActual,     
DepartamentoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),      
ProvinciaPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),      
DistritoPacienteActual = (Select descripcion from UbigeoPaciente where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),      
REPLACE(p.direccionActual,';','')direccionActual,      
p.celular1,p.celular2,  p.celular3,   p.ocupacion,
tipoSeguroSalud = (select  glosa from Listadetalle where iddetallelista = p.tipoSeguroSalud and idLIsta = 8),        
convert(varchar(10),p.fechaNacimiento,121) as fechaNacimiento,               
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as 'Nombre_Apellido_Paciente',             
isnull(p.apellidoPaterno,'')  as ApellidoPaternoPaciente ,
isnull(p.apellidoMaterno,'') as ApellidoMaternoPaciente ,
isnull(p.nombres,'') as nombrePaciente,              
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
ldtd2.glosa SexoPaciente,                
mc.codificacion as CodigoMuestra,              
tm.nombre as TipoMuestra,               
enf.nombre Enfermedad,               
ex.nombre nombreExamen,              
a.nombre as Componente, convert(datetime,o.fechaRegistro,121) 'Fecha_Hora_Registro_Orden', 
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
 end) as CriteriosRechazo  ,  
case when oe.estatusE = 11 then 
Replace(RTrim(LTrim(ora.convResultado)),'-','') 
else '' end as convResultado,
 (Case   When (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
When  (Select Count(1)                     
      from OrdenMuestraResultadoRechazo d                     
      where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
      oe.estatusE = 11 Then 'Resultado Verificado'                    
 When (Select Count(1)                     
    from OrdenMuestraResultadoRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
     and                    
     (Select Count(1)                     
    from OrdenMuestraRecepcionRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
    Then 'Rechazo Laboratorio/Rechazo Rom'                    
  When (Select Count(1)                     
    from OrdenMuestraResultadoRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
    Then 'Rechazo Laboratorio'                    
  When (Select Count(1)                     
    from OrdenMuestraRecepcionRechazo d                     
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
  Then 'Rechazo Rom'                
  When omr.conformeP is null Then 'Ingresado por Rom'              
  Else 'Resultado Pendiente'                   
End) as EstatusResultado,              
(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 527 ) as 'Fecha_Inicio_Sintomas',
(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 539 ) as 'Fallecimiento',
(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 540 ) as 'Fecha_defuncion',
(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 534 ) as 'Hospitalizacion',
(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 535 ) as 'Fecha_hospitalizacion',
(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 537 ) as 'FechaIngresoUCI'
--EpiWeek_FechaObtecion = (select dbo.EPIWeek(om.fechaColeccion))
--EpiWeek_Orden = (select dbo.EPIWeek(convert(varchar(10),o.fechaRegistro,103))),
--EpiWeek_Resultado = (select dbo.EPIWeek(convert(varchar(10),oe.fechaValidado,103)))
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,    
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,      
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente          
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4          
--inner join Proyecto pry on pry.idProyecto  = o.idPaciente and pry. =3
where --o.codigoOrden = '05991ABB320'
--o.idProyecto = 3 and
a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D')
and oe.fechavalidado >= '02-12-2022' 
and oe.estatusE =  11
and o.estado > 0 and oe.estado > 0
End
--
select * from examen where nombre like '%sars%'
select * from ExamenAnalito where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'
select Distinct(fechaRegistro)  from Orden where convert(date,fechaRegistro) >= '01/01/2021' 
and convert(date,fechaRegistro) <= '10/01/2021' order by 1
 --@w1f1ins
--------------------------------------------------
--Nominal Verificados 24 Hrs de 21:00 a 21:00 
--------------------------------------------------
declare @fechaDesde varchar(19),@fechaHasta VARCHAR(19)
--------------------------------------------
set @fechaDesde = '2022-12-17 20:00:00' 
set @fechaHasta = '2022-12-18 19:01:00'
--------------------------------------------
select 
UbigeoEstablecimientoOrigen.Departamento Region,
count(o.codigoOrden) Total
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680   
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
--inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,    
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra  
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5  
where a.idAnalito in ('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B')
and oe.estatusE = 11
--and omr.idLaboratorioDestino = 995
--and oe.fechaValidado > '11-06-2020'
and (convert(varchar,oe.fechavalidado,120) >= @fechaDesde
and convert(varchar,oe.fechavalidado,120) <= @fechaHasta)
and o.estado > 0 and oe.estado > 0  --and o.nroOficio not in ('PROTOCOLOOI03520V1PCRLAMP') 2561
group by UbigeoEstablecimientoOrigen.Departamento

select * from 

--------------------------------------------------
--Nominal Verificados ultimos 7 dias
------------------------------------------------
declare @fechaDesde1 varchar(10),@fechaHasta1 VARCHAR(10)
--------------------------------------------
set @fechaDesde1 = '2022-01-18' 
set @fechaHasta1 = '2022-07-07'
------------------------------------------
select distinct                              
o.codigoOrden,mc.codificacion,mc.codigolineal,   
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.codigoInstitucion Institucion, 
p.nroDocumento as DocIdentidad2,             
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen   

from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
left join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,  w.codigoInstitucion,    
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,      
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,      
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,      
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,       
   w.nombre      
   from dbo.vwDatosEstablecimimiento w      
   inner join Disa d (nolock) on w.idDISA = d.idDISA      
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA      
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred      
   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
left join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4            
where 
a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B')
and oe.estatusE = 11
and  convert(date,oe.fechavalidado,103) >= @fechaDesde1
--and convert(date,oe.fechavalidado,103) <= @fechaHasta1)
and o.estado > 0 and oe.estado > 0 --and o.nroOficio not in ('PROTOCOLOOI03520V1PCRLAMP')


Select codigoOrden + CONVERT(VARCHAR(10),Fecha_Hora_Registro_Orden,110) 'IdRegistro',
p.codificacion,
DepartamentoPacienteReniec 'Departamento',
ProvinciaPacienteReniec 'PROVINCIA',
DistritoPacienteReniec 'Distrito',
p.idUbigeoReniec 'Ubigeo',
FechaHoraColeccion 'FechaDePrueba',
Fecha_Inicio_Sintomas 'FECHAINICIOSINTOMAS',
convresultado 'RESULTADO',
edad,
sexopaciente 'SEXO',
establecimientoorigen 'IPRESS',
eessdeporigen,
fechasolicitud,
p.fechanacimiento,
tipomuestra,
nombreexamen,
CONVERT(VARCHAR(10),Fecha_Hora_Registro_Orden,110),
CONVERT(VARCHAR(10),fecharegistroorden,110),
CONVERT(VARCHAR(10),fecharecepcionrom,110),
CONVERT(VARCHAR(10),fechahorarecepcionlab,110),
CONVERT(VARCHAR(10),fechahoravalidado,110),
CONVERT(VARCHAR(10),fechavalidado,110),
CONVERT(VARCHAR(10),Fecha_defuncion,110),
CONVERT(VARCHAR(10),Fecha_hospitalizacion,110),
CONVERT(VARCHAR(10),FechaIngresoUCI,110)
from CovidCdCDiario cdc
inner join paciente p on   p.nroDocumento = cdc.DocIdentidad2
where cdc.fechaRegistroOrden >= '2020-12-01'  

/*
Nombre    : Corte Diario COVID
Ruta Corte: \\Lmj01z8h5\doris
*/

--CDC
--select max(fechaRegistroOrden) from PruebaMolecularCovid
--ESTE ES PARA EL ACRHIVO CDC
--BASE DE DATOS CONSULTAS
USE Netlab_Consultas
go
set dateformat ymd

declare @fecha date
set @fecha = getdate() - 16
--print convert(Date,getdate()-1 ) 
--print @fecha
select FechaSolicitud,
codigoOrden,
codificacion,
codigolineal,
Oficio,
EstablecimientoEnvio,
Institucion,
EESSDepOrigen,
EESSProvOrigen,
EESSDistOrigen,
EESSDisaOrigen,
EESSRedOrigen,
EESSMicroRedOrigen,
EstablecimientoOrigen,
EESSDepDestino,
EESSProvDestino,
EESSDistDestino,
EESSDisaDestino,
EESSRedDestino,
EESSMicroRedDestino,
EESS_LAB_Destino,
DocIdentidad,
tipodoc2,
DocIdentidad2,
DepartamentoPacienteReniec,
ProvinciaPacienteReniec,
DistritoPacienteReniec,
Replace(Replace(RTrim(LTrim(direccionReniec)),';',' '),'|','') direccionReniec,
idUbigeoReniec,
idUbigeoActual,
DepartamentoPacienteActual,
ProvinciaPacienteActual,
DistritoPacienteActual,
Replace(Replace(RTrim(LTrim(direccionActual)),';',' '),'|','') direccionActual,
celular1,
celular2,
celular3,
ocupacion,
tipoSeguroSalud,
fechaNacimiento,
Nombre_Apellido_Paciente,
ApellidoPaternoPaciente,
ApellidoMaternoPaciente,
nombrePaciente,
edad,
SexoPaciente,
CodigoMuestra,
TipoMuestra,
Enfermedad,
nombreExamen,
Componente,
Fecha_Hora_Registro_Orden,
fechaRegistroOrden,
MesFechaRegistroOrden,
FechaHoraColeccion,
FechaRecepcionROM,
FechaHoraRecepcionLAB,
FechaHoraValidado,
fechavalidado,
HoraValidado,
MesFechaValidado,
MuestraConforme,
CriteriosRechazo,
Case when ltrim(convResultado) like 'POSITIVO%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%SARS-CoV-2 -  NEGATIVO%' ThEN 'NEGATIVO' 
		 wHEN ltrim(convResultado) like '%SARSCoV2   NEGATIVO%' THEN 'NEGATIVO' 		 
		 wHEN ltrim(convResultado) like '%SARSCoV2   POSITIVO%' THEN 'POSITIVO' else convResultado end 'convResultado',
EstatusResultado,
Fecha_Inicio_Sintomas,
Fallecimiento,
Fecha_defuncion,
Hospitalizacion,
Fecha_hospitalizacion,
FechaIngresoUCI
from PruebaMolecularCovid with (nolock) 
where 
Convert(date,fechavalidado) >= @fecha 
--convert(date,fechavalidado) >= @fecha and convert(date,fechaValidado) <= convert(Date,getdate()-1 ) 
--and Fecha_Hora_Registro_Orden <= '2022-06-06'
and convResultado is not null
AND rtrim(ltrim(convResultado)) not in ('INDETERMINADO','INVALIDO - ')
and EstatusResultado = 'Resultado Verificado'
and codigoOrden Not in ('RISLNAAT830','21725ACX866','10013AAN760','21725ADA870','21725ACP485','21725ACW892','21725ACG885','21725ACV742','21725ADD120')
and fechavalidado is not null
and EDAD >= 0
--MINSA
Use Netlab_Nuevo
--select max(Fecha_Hora_Registro_Orden) from PruebaMolecularCovid with (nolock)
--select * from NetLab_Nuevo.. examen 
declare @fecha date
set @fecha = getdate() - 16
--select @fecha
select distinct 
	UbigeoEstablecimientoOrigen.Institucion Institucion,              
	UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
	UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
	UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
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
	--ldtd.glosa+' - '+p.nroDocumento as DocIdentidad,          
	ldtd.glosa as tipodoc,
	p.nroDocumento as DocIdentidad,-----texto
	DepartamentoPacienteReniec = (Select descripcion from UbigeoPaciente (nolock) where idubigeo = SUBSTRING(p.idUbigeoReniec,1,2) + '0000'),      
	ProvinciaPacienteReniec = (Select descripcion from UbigeoPaciente(nolock)  where  idubigeo = SUBSTRING(p.idUbigeoReniec,1,6)),      
	Replace(RTrim(LTrim(p.direccionReniec)),';',' ')  direccionReniec,
	p.idUbigeoReniec,    
	p.idUbigeoActual,     
	DepartamentoPacienteActual = (Select descripcion from UbigeoPaciente (nolock) where idubigeo = SUBSTRING(p.idUbigeoActual,1,2) + '0000'),      
	ProvinciaPacienteActual = (Select descripcion from UbigeoPaciente (nolock) where idubigeo = SUBSTRING(p.idUbigeoActual,1,4) + '00'),      
	DistritoPacienteActual = (Select descripcion from UbigeoPaciente (nolock) where idubigeo = SUBSTRING(p.idUbigeoActual,1,6)),      
	Replace(Replace(RTrim(LTrim(p.direccionActual)),';',' '),'|','')direccionActual,      
	p.celular1,p.celular2, p.ocupacion,
	tipoSeguroSalud = (select  glosa from Listadetalle (nolock) where iddetallelista = p.tipoSeguroSalud and idLIsta = 8),        
	convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,               
	(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as 'Nombre_Apellido_Paciente',             
	isnull(p.apellidoPaterno,'')  as ApellidoPaternoPaciente ,
	isnull(p.apellidoMaterno,'') as ApellidoMaternoPaciente ,
	isnull(p.nombres,'') as nombrePaciente,              
	(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
	ldtd2.glosa SexoPaciente,                
	--mc.codificacion as CodigoMuestra,              
	tm.nombre as TipoMuestra,               
	enf.nombre Enfermedad,               
	ex.nombre nombreExamen,              
	--a.nombre as Componente, 
	o.fechaRegistro 'Fecha_Hora_Registro_Orden', 
	convert(varchar(10),o.fechaRegistro,103) fechaRegistroOrden,
	DateName(Month,o.fecharegistro) MesFechaRegistroOrden,
	convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,                  
	--convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) as FechaRecepcionROM,                              
	--convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) as FechaHoraRecepcionLAB,                       
	convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108) as FechaHoraValidado,     
	--convert(varchar(10),oe.fechavalidado,103) fechavalidado,
	-- convert(varchar(5),oe.fechavalidado,108) as HoraValidado,
	-- DateName(Month,oe.fechavalidado) MesFechaValidado,
	--case omr.conformeP when '1' then 'Si' when '0' then 'No' end as MuestraConforme,                        
	(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2  (nolock)                      
	inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
	 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
	 Then                    
	 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2    (nolock)                    
	inner join CriterioRechazo cr(nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
	 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
	 else                    
	 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2  (nolock)                      
	inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
	 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
	 end) as CriteriosRechazo  ,  
	
		Case when ltrim(convResultado) like 'POSITIVO%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%SARS-CoV-2 -  NEGATIVO%' ThEN 'NEGATIVO' 
		 wHEN ltrim(convResultado) like '%SARSCoV2   NEGATIVO%' THEN 'NEGATIVO' 		 
		 wHEN ltrim(convResultado) like '%SARSCoV2   POSITIVO%' THEN 'POSITIVO' else convResultado end  'convResultado',

	 (Case   When (Select Count(1)                     
		  from OrdenMuestraResultadoRechazo d    (nolock)                 
		  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
		  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
	When  (Select Count(1)                     
		  from OrdenMuestraResultadoRechazo d     (nolock)                
		  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
		  oe.estatusE = 11 Then 'Resultado Verificado'                    
	 When (Select Count(1)                     
		from OrdenMuestraResultadoRechazo d      (nolock)               
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		 and                    
		 (Select Count(1)                     
		from OrdenMuestraRecepcionRechazo d    (nolock)                
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		Then 'Rechazo Laboratorio/Rechazo Rom'                    
	  When (Select Count(1)                     
		from OrdenMuestraResultadoRechazo d    (nolock)                 
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		Then 'Rechazo Laboratorio'                    
	  When (Select Count(1)                     
		from OrdenMuestraRecepcionRechazo d    (nolock)                 
		where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
	  Then 'Rechazo Rom'                
	  When omr.conformeP is null Then 'Ingresado por Rom'              
	  Else 'Resultado Pendiente'                   
	End) as EstatusResultado,              
	--(select valorDatoClinico from OrdenDatoClinico where idOrden = o.idOrden and iddato = 527) as 'Fecha inicio Sintomas',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 557) as 'Tos',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 558) as 'Dolor_garganta',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 559) as 'Congestion_nasal',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 560) as 'Dificultad_respiratoria',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 561) as 'Fiebre_Escalofrío',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 562) as 'Malestar_general',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 563) as 'Diarrea',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 564) as 'Nauseas_Vomitos',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 565) as 'Cefalea',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 566) as 'Irritabilidad_Confusion',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 567) as 'Dolor_Muscular',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 568) as 'Dolor_Adbominal',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 569) as 'Dolor_Pecho',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 570) as 'Dolor_Articulaciones',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 571) as 'OtrosSintomas',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 578) as 'comorbilidad_Emabarzo',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 579) as 'comorbilidad_EnfCardiovascular',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 580) as 'comorbilidad_Diabetes',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 581) as 'comorbilidad_EnfHepatica',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 582) as 'comorbilidad_EnfCronicaNeurologica',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 583) as 'comorbilidad_PosParto',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 584) as 'comorbilidad_Inmunodeficiencia',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 585) as 'comorbilidad_EnfRenal',
	(select valorDatoClinico from OrdenDatoClinico (nolock) where idOrden = o.idOrden and iddato = 586) as 'comorbilidad_DanioHepatico'
	--EpiWeek_FechaObtecion = (select dbo.EPIWeek(om.fechaColeccion)) 
	--EpiWeek_Orden = (select dbo.EPIWeek(convert(varchar(10),o.fechaRegistro,103))),
	--EpiWeek_Resultado = (select dbo.EPIWeek(convert(varchar(10),oe.fechaValidado,103)))
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
	inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
	inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
	inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
	inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
	and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)      
	inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1    
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
	inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
	inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
	and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
	inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra          
	INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
	inner join establecimientoNominal UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
	inner join Paciente p (nolock) on p.idPaciente = o.idPaciente          
	inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7        
	inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4          
	--inner join Proyecto pry on pry.idProyecto  = o.idPaciente and pry. =3
	where 
	--o.idProyecto = 3 and
	a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D')
AND rtrim(ltrim(convResultado)) not in ('INDETERMINADO','INVALIDO - ')
and o.codigoOrden not in ('RISLNAAT830','21725ACX866','10013AAN760','21725ADA870','21725ACP485','21725ACW892','21725ACG885','21725ACV742','21725ADD120')
and convResultado is not null
--and convert(date,om.fechaColeccion) >= '01-03-2020'
and Convert(date,oe.fechavalidado) >= @fecha 
--and convert(date,oe.fechaValidado) >= @fecha and convert(date,oe.fechaValidado) <= convert(Date,getdate()-1 )
and oe.estatusE = 11
and o.estado > 0 and oe.estado > 0;

--Datos Abiertos
Use Netlab_Consultas
go
select 
FECHA_CORTE = Convert(varchar,getdate(),112),
UUID = p.id_persona,
Replace(convert(varchar(10),FechaHoraColeccion),'-','') as FECHA_MUESTRA,
Edad,
Sexo = Upper(SexoPaciente),
i.nombreInstitucion Institucion,
UBIGEO_PACIENTE = cdc.idUbigeoActual,
DEPARTAMENTO_PACIENTE = cdc.DepartamentoPacienteActual,
PROVINCIA_PACIENTE = cdc.ProvinciaPacienteActual,
DISTRITO_PACIENTE = cdc.DistritoPacienteActual,
EESSDepOrigen  DEPARTAMENTO_MUESTRA,
EESSProvOrigen PROVINCIA_MUESTRA,
EESSDistOrigen DISTRITO_MUESTRA,
TIPO_MUESTRA = tipomuestra ,
	Case when ltrim(convResultado) like 'POSITIVO%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%SARS-CoV-2 -  NEGATIVO%' ThEN 'NEGATIVO' 
		 wHEN ltrim(convResultado) like '%SARSCoV2   NEGATIVO%' THEN 'NEGATIVO' 		 
		 wHEN ltrim(convResultado) like '%SARSCoV2   POSITIVO%' THEN 'POSITIVO' else convResultado end  RESULTADO
from PruebaMolecularCovid cdc with (nolock)
inner join [INSSQL2_3A\S2K8R204].[NetLab_Nuevo].[dbo].[Institucion] i with (nolock) on i.codigoInstitucion = cdc.Institucion 
inner join [INSSQL2_3A\S2K8R204].[NetLab_Nuevo].[dbo].[PacienteOpenData] p with (nolock) on p.idPaciente = cdc.idPaciente
where convResultado is not null
AND rtrim(ltrim(convResultado)) not in ('INDETERMINADO','INVALIDO - ')
and EstatusResultado = 'Resultado Verificado'
and codigoOrden not in ('RISLNAAT830','21725ACX866','10013AAN760','21725ADA870','21725ACP485','21725ACW892','21725ACG885','21725ACV742','21725ADD120')
and fechavalidado is not null
and EDAD >= 0
and (substring(fechaRegistroOrden,1,4) = '2020' or substring(fechaRegistroOrden,1,4) = '2021' or substring(fechaRegistroOrden,1,4) = '2022')

--
use Netlab_Nuevo
go
--
--
select distinct     
FECHA_CORTE = Convert(varchar,getdate(),112),
p2.id_persona as UUID ,
Replace(convert(varchar(10),om.fechaColeccion),'-','') as FECHA_MUESTRA,
Edad = (cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)),
Sexo = Upper(ldtd2.glosa),
i.nombreInstitucion Institucion,
UBIGEO_PACIENTE = p.idUbigeoActual,
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DEPARTAMENTO_PACIENTE,    
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) PROVINCIA_PACIENTE,    
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DISTRITO_PACIENTE,
UbigeoEstablecimientoOrigen.Departamento  DEPARTAMENTO_MUESTRA,
UbigeoEstablecimientoOrigen.Provincia PROVINCIA_MUESTRA,
UbigeoEstablecimientoOrigen.Distrito DISTRITO_MUESTRA,
TIPO_MUESTRA =   tm.nombre ,     
Replace(RTrim(LTrim(ora.convResultado)),'-','')  as  RESULTADO    
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and idEnfermedad = 1005680  and o.estado = 1 and estatusSol = 0  
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen         
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1    
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)    
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1      
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1        
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden         
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra    
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod         
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5       
inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra        
INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino        
inner join establecimientoNominal UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento    
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente         
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7      
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4  
inner join Institucion i (nolock) on e.codigoInstitucion = i.codigoInstitucion
left join PACIENTEopendata p2 with (nolock) on p.idPaciente = p2.idPaciente
where omr.idLaboratorioDestino in(24023,995) and  oe.estatusE = 11
and oe.idExamen = 'B0CDFEB3-C764-4E2B-ABED-02E103098376'