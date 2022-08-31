--select convert(date,getdate()),convert(date,getdate()-1)
--exec pNLS_DescargaDatosCovid24HrsArnold
--exec pNLS_DescargaDatosCovid24HrsArnold
--pNLS_DescargaDatosCovidDiario

Declare @fechaInicio date, @fechafin    date
select @fechafin ='14/11/2021' ,@fechaInicio ='07/11/2021'
--
--  
print @fechaInicio  
print @fechafin  
--  
create table #t1 (codigo varchar(100), InfluA varchar(100),InfluB varchar(100),VRS varchar(100),SARS varchar(100),FLUOROFORO VARCHAR(100), VALCT VARCHAR(100))
create table #Covid       (codigo varchar(100), Resultado varchar(100),FLUOROFORO VARCHAR(100), 
VALCT VARCHAR(100))
create table #t2 (codigo varchar(100), Id varchar(100),valor varchar(100)) --Panel 

DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier;  

declare cCursor CURSOR  
FOR  
    SELECT Resultado,idOrdenExamen  
 from OrdenResultadoAnalito ora  
 where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and estatusE = 11 
 and convert(date,fechaValidado) >= @fechaInicio and convert(date,fechaValidado) < @fechafin)   
 and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)  
   
  
OPEN cCursor;  
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;  
WHILE @@FETCH_STATUS = 0  
    BEGIN  
      Insert into #t2   SELECT codigo = IdOrdenExamen,   Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),   Value = Case When tipo = 'inputtext' then isNull(Value ,'')         When tipo = 'combo' 
    then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end    FROM    DBO.fNLS_ResultadosJson(@Resultado)   where value != '2649'   and value not in ('on')  
        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;  
    END;  
IF @@FETCH_STATUS <> 0  
      
CLOSE cCursor;  
DEALLOCATE cCursor;  --
Insert Into #t1 SELECT *  
FROM  
(  
    SELECT [Codigo],  
           [Id],  
           [valor]  
    FROM [dbo].[#t2]  
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Influenza A],  
                                            [Influenza B],  
                                            [VSR],  
                                            [SARS-CoV-2],[Fluoroforo],[Valor CT])) AS PivotTable;    
truncate table #t2  
--Sars CoV2  
DECLARE @Resultado2 varchar(max),@idOrdenExamen2 uniqueidentifier,@idExamen uniqueidentifier;  
declare cCursor2 CURSOR  
FOR  
    SELECT Resultado,ora.idOrdenExamen,idexamen  
 from OrdenResultadoAnalito ora with(nolock)  
 inner join OrdenExamen oe with(nolock) on ora.idOrdenExamen = oe.idOrdenExamen  
 where idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','AC902142-398F-4FF3-8D29-B353329F73F4')    
    and estatusE = 11 and convert(date,fechaValidado) >= @fechaInicio and convert(date,fechaValidado) < @fechafin  
 and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)  
 --and oe.idOrdenExamen = '32c47500-436d-4303-b8cd-660e912bb9f7'  
  
OPEN cCursor2;  
FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2,@idExamen;  
WHILE @@FETCH_STATUS = 0  
    BEGIN  try
      Insert into #t2   
	  SELECT codigo = @idOrdenExamen2,   --
	  @idExamen,   Id = isnull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)= id),'SARS-CoV-2'),   Value = Case When tipo = 'inputtext' then isNull(Value ,'')       When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end    FROM    DBO.fNLS_ResultadosJson(@Resultado2)   where value not in ('on')  
        FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2,@idExamen;  
    END try
	begin catch
	 print  @Resultado2
	 print @idOrdenExamen2
	 print @idExamen;
	FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2,@idExamen;  
	end catch
IF @@FETCH_STATUS <> 0  
      
CLOSE cCursor2;  
DEALLOCATE cCursor2;  --select * from #t2 --
truncate table #t2 
Insert Into #covid SELECT *  
FROM  
(  
    SELECT [Codigo],  
           [Id],  
           [valor]  
    FROM [dbo].[#t2]  
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN([SARS-CoV-2],[Fluoroforo],[Valor CT])) AS PivotTable;  
  
  
--select * from #t1  
--select * from #covid  
truncate table #t2  
------  
--sp_configure 'show advanced options', 1;    
--RECONFIGURE;  
--GO   
--sp_configure 'Ad Hoc Distributed Queries', 0;    
--RECONFIGURE;    
--GO  
----  
--insert into OPENROWSET('Microsoft.Jet.OLEDB.4.0',   
--    'Excel 8.0;Database=D:\testing.xls;',   
--    'SELECT * FROM [SheetName$]')   
select distinct   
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
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DepartamentoPacienteReniec,        
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec) ProvinciaPacienteReniec,        
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DistritoPacienteReniec,        
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,        
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,        
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,      
p.direccionReniec,      
p.direccionActual,   
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,         
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,p.ocupacion,        
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,        
ldtd2.glosa SexoPaciente,          
tm.nombre as TipoMuestra,         
'INFECCIONES RESPIRATORIOS' Enfermedad,         
ex.nombre nombreExamen,        
a.nombre as Componente, o.fechaRegistro,     
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,        
      
Case When omr.conformeR is not null and omr.estatusR > 2 Then      
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) else '' end as FechaRecepcionROM,         
  
Case When  omr.conformeR is not null and omr.estatusR > 2 Then      
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) else '' end as FechaHoraRecepcionLAB,       
      
Case When oe.estatusE = 11 Then      
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108)      
else '' end as FechaHoraValidado,              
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
 end) as CriteriosRechazo,   
   
 Case When oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F' Then (SELECT Case When tipo = 'inputtext' then isNull(Value ,'')                       When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end   
                   FROM dbo.fNLS_ResultadosJson(ora.resultado) where id = '2641' and value not in ('on'))   
      When oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','AC902142-398F-4FF3-8D29-B353329F73F4')     Then (SELECT Case When tipo = 'combo'  then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) end    FROM DBO.fNLS_ResultadosJson(ora.resultado) where value in ('2581','2582','2583','2583','2584','2585') )  
   else Replace(RTrim(LTrim(ora.convResultado)),'-','') end ResultadoGeneral,  
 (Case         
  When (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 8  then 'Resultado pendiente finalizar'         
  When (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 9  then 'Resultado rechazado en verificacion'            
   When (Select Count(1)               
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
   When omr.conformeR is null and omr.estatusR = 2 Then 'Pendiente Recepcion por Rom'        
   Else 'Resultado Pendiente'             
End) as EstatusResultado,  
 Examen = 'SARS CoV2',  
 covid.Resultado 'SarsCoV2', covid.FLUOROFORO, covid.VALCT,  
 Examen = 'Panel Sars CoV2',  
 panel.InfluA, panel.InfluB, panel.VRS, panel.SARS, panel.FLUOROFORO,Panel.VALCT  ,
 
dbo.fNLS_DevuelveValorDatoClinico(idOrden,685,1005680,172) as TipoEESSTomaMuestra, 
dbo.fNLS_DevuelveValorDatoClinico(idOrden,686,1005680,172) as NombreEESSTipoMuestra 
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado > 0 and oe.estatusSol = 0     
left join #t1 panel on panel.codigo = oe.idOrdenExamen  
left join #covid covid on covid.codigo = oe.idOrdenExamen  
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                      
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1           
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1            
inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,        
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,        
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,        
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,         
   w.nombre        
   from dbo.vwDatosEstablecimimiento w        
   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion        
   inner join Disa d (nolock) on w.idDISA = d.idDISA        
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA        
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred        
   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5    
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
--inner join Usuario u (nolock) on oe.idUsuarioValidado = u.idUsuario             
where   
ex.idExamen in('C5F591F3-C858-42CA-8CC8-32B42972F13B',      '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',      'AC902142-398F-4FF3-8D29-B353329F73F4',      '45AAEE5B-6719-402E-8C73-BC4F813A1F7F')  
and convert(date,fechaValidado) >= @fechaInicio and convert(date,fechaValidado) < @fechafin and oe.estatusE = 11 and oe.conforme = 1 and omr.conformeP != 0    

drop table #t1   
drop table #Covid  
drop table #t2  








CREATE Procedure pNLS_DescargaDatosCovid24HrsArnold  
As  
--  
Declare @fechaInicio date, @fechafin    date  
select @fechafin = '01/12/2021',@fechaInicio = '01/08/2021'
--  
print @fechaInicio  
print @fechafin  
--  
create table #t1 (codigo varchar(100), InfluA varchar(100),InfluB varchar(100),VRS varchar(100),SARS varchar(100),FLUOROFORO VARCHAR(100), VALCT VARCHAR(100)) create table #Covid       (codigo varchar(100), Resultado varchar(100),FLUOROFORO VARCHAR(100), 
VALCT VARCHAR(100)) create table #t2 (codigo varchar(100), Id varchar(100),valor varchar(100)) --Panel 
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier;  
declare cCursor CURSOR  
FOR  
    SELECT Resultado,idOrdenExamen  
 from OrdenResultadoAnalito ora  
 where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and estatusE = 11 and convert(date,fechaValidado) >= @fechaInicio and convert(date,fechaValidado) < @fechafin)   
 and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)  
   
  
OPEN cCursor;  
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;  
WHILE @@FETCH_STATUS = 0  
    BEGIN  
      Insert into #t2   SELECT codigo = IdOrdenExamen,   Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),   Value = Case When tipo = 'inputtext' then isNull(Value ,'')         When tipo = 'combo' 
    then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end    FROM    DBO.fNLS_ResultadosJson(@Resultado)   where value != '2649'   and value not in ('on')  
        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;  
    END;  
IF @@FETCH_STATUS <> 0  
      
CLOSE cCursor;  
DEALLOCATE cCursor;  -- 
Insert Into #t1 SELECT *  
FROM  
(  
    SELECT [Codigo],  
           [Id],  
           [valor]  
    FROM [dbo].[#t2]  
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Influenza A],  
                                            [Influenza B],  
                                            [VSR],  
                                            [SARS-CoV-2],[Fluoroforo],[Valor CT])) AS PivotTable;    
truncate table #t2  
--Sars CoV2  
DECLARE @Resultado2 varchar(max),@idOrdenExamen2 uniqueidentifier,@idExamen uniqueidentifier;  
declare cCursor2 CURSOR  
FOR  
    SELECT Resultado,ora.idOrdenExamen,idexamen  
 from OrdenResultadoAnalito ora with(nolock)  
 inner join OrdenExamen oe with(nolock) on ora.idOrdenExamen = oe.idOrdenExamen  
 where idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','AC902142-398F-4FF3-8D29-B353329F73F4')    
    and estatusE = 11 and convert(date,fechaValidado) >= @fechaInicio and convert(date,fechaValidado) < @fechafin  
 and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)  
 --and oe.idOrdenExamen = '32c47500-436d-4303-b8cd-660e912bb9f7'  
  
OPEN cCursor2;  
FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2,@idExamen;  
WHILE @@FETCH_STATUS = 0  
    BEGIN  
      Insert into #t2   
	  SELECT codigo = @idOrdenExamen2,   -- @idExamen, 
	   
	  Id = isnull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)= id),'SARS-CoV-2'),   Value = Case When tipo = 'inputtext' then isNull(Value ,'')       When tipo = 'combo'     
then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end    FROM    DBO.fNLS_ResultadosJson(@Resultado2)   where value not in ('on')  
        FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2,@idExamen;  
    END;  
IF @@FETCH_STATUS <> 0  
      
CLOSE cCursor2;  
DEALLOCATE cCursor2;  
--select * from #t2 --
truncate table #t2
Insert Into #covid SELECT *  
FROM  
(  
    SELECT [Codigo],  
           [Id],  
           [valor]  
    FROM [dbo].[#t2]  
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN([SARS-CoV-2],[Fluoroforo],[Valor CT])) AS PivotTable;  
  
  
--select * from #t1  
--select * from #covid  
truncate table #t2  
------  
--sp_configure 'show advanced options', 1;    
--RECONFIGURE;  
--GO   
--sp_configure 'Ad Hoc Distributed Queries', 0;    
--RECONFIGURE;    
--GO  
----  
--insert into OPENROWSET('Microsoft.Jet.OLEDB.4.0',   
--    'Excel 8.0;Database=D:\testing.xls;',   
--    'SELECT * FROM [SheetName$]')   
select distinct   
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
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DepartamentoPacienteReniec,        
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoReniec) ProvinciaPacienteReniec,        
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoReniec) DistritoPacienteReniec,        
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,        
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,        
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,      
p.direccionReniec,      
p.direccionActual,   
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,         
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,p.ocupacion,        
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,        
ldtd2.glosa SexoPaciente,          
tm.nombre as TipoMuestra,         
'INFECCIONES RESPIRATORIOS' Enfermedad,         
ex.nombre nombreExamen,        
a.nombre as Componente, o.fechaRegistro,     
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,        
      
Case When omr.conformeR is not null and omr.estatusR > 2 Then      
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) else '' end as FechaRecepcionROM,         
  
Case When  omr.conformeR is not null and omr.estatusR > 2 Then      
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108) else '' end as FechaHoraRecepcionLAB,       
      
Case When oe.estatusE = 11 Then      
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108)      
else '' end as FechaHoraValidado,              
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
 end) as CriteriosRechazo,   
   
 Case When oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F' Then (SELECT Case When tipo = 'inputtext' then isNull(Value ,'')                       When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end   
                   FROM dbo.fNLS_ResultadosJson(ora.resultado) where id = '2641' and value not in ('on'))   
      When oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','AC902142-398F-4FF3-8D29-B353329F73F4')     Then (SELECT Case When tipo = 'combo'  then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) end    
	  FROM DBO.fNLS_ResultadosJson(ora.resultado) where value in ('2581','2582','2583','2583','2584','2585') )  
   else Replace(RTrim(LTrim(ora.convResultado)),'-','') end ResultadoGeneral,  
 (Case         
  When (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 8  then 'Resultado pendiente finalizar'         
  When (Select Count(1)               
    from OrdenMuestraResultadoRechazo d               
    where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and               
    oe.estatusE = 9  then 'Resultado rechazado en verificacion'            
   When (Select Count(1)               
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
   When omr.conformeR is null and omr.estatusR = 2 Then 'Pendiente Recepcion por Rom'        
   Else 'Resultado Pendiente'             
End) as EstatusResultado,  
 Examen = 'SARS CoV2',  
 covid.Resultado 'SarsCoV2', covid.FLUOROFORO, covid.VALCT,  
 Examen = 'Panel Sars CoV2',  
 panel.InfluA, panel.InfluB, panel.VRS, panel.SARS, panel.FLUOROFORO,Panel.VALCT               
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado > 0 and oe.estatusSol = 0     
left join #t1 panel on panel.codigo = oe.idOrdenExamen  
left join #covid covid on covid.codigo = oe.idOrdenExamen  
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                      
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1           
inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1            
inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,        
   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,        
   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,        
   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,         
   w.nombre        
   from dbo.vwDatosEstablecimimiento w        
   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion        
   inner join Disa d (nolock) on w.idDISA = d.idDISA        
   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA        
   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred        
   )UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5    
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
--inner join Usuario u (nolock) on oe.idUsuarioValidado = u.idUsuario             
where   
ex.idExamen in('C5F591F3-C858-42CA-8CC8-32B42972F13B',      '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',      'AC902142-398F-4FF3-8D29-B353329F73F4',      '45AAEE5B-6719-402E-8C73-BC4F813A1F7F')  
and convert(date,fechaValidado) >= @fechaInicio and convert(date,fechaValidado) < @fechafin and oe.estatusE = 11 and oe.conforme = 1 and omr.conformeP != 0
and Replace(RTrim(LTrim(ora.convResultado)),'-','')= 'POSITIVO'
order by nombreExamen  
  
drop table #t1   
drop table #Covid  
drop table #t2  
  
/*  
  
select  *from ExamenAnalito where idexamen in(          
'C5F591F3-C858-42CA-8CC8-32B42972F13B',        
'9D454F39-ED5F-4C4A-8A1A-BD4E298534FE',        
'AC902142-398F-4FF3-8D29-B353329F73F4')   
  
  
select * from AnalitoOpcionResultado where idAnalito in ('F2A69469-D3A1-4F06-9E89-7060B1CFDD2B')  
  
  
2582 = POsitivo  
2581 = Negativo  
2993 = Invalido  
  
2583 = NEGATIVO  
2584 = POSITIVO  
2585 = INVALIDO  
  
*/