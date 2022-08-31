
--select max(Fecha_Hora_Registro_Orden) from PruebaMolecularCovid with (nolock)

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
	--inner join Proyecto pry on pry.idProyecto  = o.idPaciente and pry. =3
	where 
	--o.idProyecto = 3 and
	a.idAnalito in('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D')
AND rtrim(ltrim(convResultado)) not in ('INDETERMINADO','INVALIDO - ')
and o.codigoOrden not in ('RISLNAAT830','21725ACX866','10013AAN760','21725ADA870','21725ACP485','21725ACW892','21725ACG885','21725ACV742','21725ADD120')
and convResultado is not null
--and convert(date,om.fechaColeccion) >= '01-03-2020'
and convert(date,o.fecharegistro) >= '01-10-2021'
and oe.estatusE = 11
and o.estado > 0 and oe.estado > 0;


