--INFORMACION PARA EL DOCTOR DONAIRES, DESCARGA TOTALL DE PANEL DE COVID Y INFLUENZA A Y B

create table #t1 (codigo varchar(100), InfluA varchar(100),InfluB varchar(100),VRS varchar(100),SARS varchar(100))
--create table #InfluenzaAB (codigo varchar(100), InfluA varchar(100),InfluB varchar(100))
create table #t2 (codigo varchar(100), Id varchar(100),valor varchar(100))
--select * from examen where  idExamen in ('44D0E47B-813D-4A9C-82EF-33BDE1CC5761','BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E'	)
--select * from muestracodificacion where codificacion = 'ISLNOAGKOV'
--select * from ordenmuestra where idmuestracod= 'F1B17069-47B2-4D3A-8040-9E86E86BD29A'
/* 
select * from examen where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'
drop table #t1
   drop table #t2
   drop table #InfluenzaAB */
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier;
declare cCursor CURSOR
FOR
    SELECT Resultado,idOrdenExamen
	from OrdenResultadoAnalito ora
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and estatusE = 11
	and convert(date,fechaValidado) >= '17/09/2021' and convert(date,fechaValidado) <= '09/10/2021') 
	--and (convResultado like '%Influenza A -  POSITIVO%' OR convResultado like '%Influenza B -  POSITIVO%')
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	 
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
WHILE @@FETCH_STATUS = 0
    BEGIN
      Insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado)
		where tipo = 'combo'
		and value != '2649'

        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
    END;
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;

--
--select * from #t1
--
Insert Into #t1
SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor]
    FROM [dbo].[#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Influenza A],
                                            [Influenza B],
                                            [VSR],
                                            [SARS-CoV-2])) AS PivotTable;

--select * from #t1
--
truncate table #t2
--DECLARE @Resultado3 varchar(max),@idOrdenExamen3 uniqueidentifier;
--declare cCursor2 CURSOR
--FOR
--    SELECT Resultado,idOrdenExamen
--	from OrdenResultadoAnalito ora
--	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen in( 
--	'44D0E47B-813D-4A9C-82EF-33BDE1CC5761','BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E'	)
--	and estatusE = 11)
--	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
--OPEN cCursor2;
--FETCH NEXT FROM cCursor2 INTO @Resultado3, @idOrdenExamen3;
--WHILE @@FETCH_STATUS = 0
--    BEGIN TRY
--      insert into #t2
--		SELECT codigo = IdOrdenExamen,
--		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
--		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)
--		FROM 
--		DBO.fNLS_ResultadosJson(@Resultado3)
--		where tipo = 'combo'
--		and value != '2649'

--        FETCH NEXT FROM cCursor2 INTO @Resultado3, @idOrdenExamen3;
--     END TRY  
--		BEGIN CATCH  
--			  print @idOrdenExamen3
--		END CATCH ;
--IF @@FETCH_STATUS <> 0
    
--CLOSE cCursor2;
--DEALLOCATE cCursor2;

--insert into #InfluenzaAB
--SELECT *
--FROM
--(
--    SELECT [Codigo],
--           [Id],
--           [valor]
--    FROM [dbo].[#t2]
--) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Virus de Influenza A],
--                                            [Virus de Influenza B])) AS PivotTable;
--select * from #InfluenzaAB

--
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
Panel_Influenza_A = tmpRes.InfluA,
Panel_Influenza_B = tmpRes.InfluB,
Panel_sars = tmpRes.SARS,
Panel_vsr= tmpRes.VRS,
--influenza_A = influ.InfluA,
--influenza_b = influ.InfluB,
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
  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
  When oe.estatusE=9 Then 'Rechazado por Verificador'  
  Else 'Resultado Pendiente'                   
End) as EstatusResultado
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680        
inner join #t1 tmpRes on oe.idOrdenExamen = tmpRes.codigo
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
oe.idExamen in ('45AAEE5B-6719-402E-8C73-BC4F813A1F7F')
--,'44D0E47B-813D-4A9C-82EF-33BDE1CC5761','BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E')
--oe.idExamen in ('44D0E47B-813D-4A9C-82EF-33BDE1CC5761','BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E'	)
and estatusE = 11
--and om.fechaColeccion >= convert (date,getdate()-32)

--drop table #t1
--   drop table #t2
   
--89.9 en 6 meses 50% en plan + equipo
--89.9 en 12 meses 50% en plan + equipo + accesorio
--30gb ilimitado

--12 pro   - grafito  - 0 inicial - select 448*12 = 5376
--12       - grafito  - 0 inicial - select 395*12 = 4740
--12 mini  - grafito  - 0 inicial - select 225*12 = 2700
--SE       - grafito  - 0 inicial - select 395*12 = 4740
--971810311 Sabah