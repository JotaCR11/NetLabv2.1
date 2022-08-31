/*
select *
from 
OrdenExamen 
where 
idExamen in (
select distinct ex.idExamen
from examen ex
inner join EnfermedadExamen eex on ex.idExamen = eex.idExamen 
where eex.idEnfermedad = 1005680
and ex.nombre like '%INMUNOFL%')
and estatusE = 11
--
select * from ordenresultadoanalito
where idOrdenExamen in (
select idOrdenExamen
from 
OrdenExamen 
where 
idExamen in (
select ex.idExamen
from examen ex
inner join EnfermedadExamen eex on ex.idExamen = eex.idExamen 
where eex.idEnfermedad = 1005680
and ex.descripcion like '%RT-PCR PARA VIRUS INFLUENZA A Y B%')
and estatusE = 11)

select * from Examen where idExamen in (select idExamen from ExamenInacal )
*/ 
create table #Influenza (codigo varchar(100),
[Virus de Influenza A] varchar(100),
[Identificación del ARN del Virus de Influenza A subtipos (A/H1N1)] varchar(100) ,
[Identificación del ARN del Virus de Influenza A subtipos (A H3N2)] varchar(100),
[Virus de Influenza B] varchar(100),
[Identificación del ARN del Virus de Influenza B (FLU B Linaje VICTORIA)] varchar(100))

create table #Inmuno (codigo varchar(100), [Deteccion de Ag de Adenovirus] varchar(100),[Deteccion de Ag de Influenza A] varchar(100),[Deteccion de Ag de Influenza B] varchar(100),[Deteccion de Ag de Parinfluenza 1] varchar(100),
							[Deteccion de Ag de Parinfluenza 2] varchar(100), [Deteccion de Ag de Parinfluenza 3] varchar(100), [Deteccion de Ag de Virus Sincitial Respiratorio] varchar(100),[Deteccion de Ag de Metapneumovirus] varchar(100))
create table #t2 (codigo varchar(100), Id varchar(100),valor varchar(100))

 DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier;
declare cCursor CURSOR
FOR
    SELECT Resultado,oe.idOrdenExamen
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680       
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen in ('509A2636-69E9-4A01-861D-078B0E1A0863',
'EB47FAE5-8459-4DDE-967A-7115670B7727','6D7423F8-A52C-4372-974F-739B637FB55B','C1662945-7E68-46D3-BD1E-CC5BF7DAC46B','3370EE44-C75D-4661-8EBE-EE91C9AF9B1F')
	and estatusE = 11)
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and om.fechaColeccion >= @fecini  and om.fechaColeccion <= @fecfin
	and o.estado > 0 and oe.estado > 0
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
WHILE @@FETCH_STATUS = 0
    BEGIN try

      insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value =  Case When tipo = 'inputtext' then Value 
						 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 	
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado)
		where tipo = 'combo'

        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
   END TRY  
		BEGIN CATCH  
			  print @idOrdenExamen
		END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;

insert into #Inmuno
SELECT *
FROM
(
    SELECT  [Codigo],
           [Id],
           [valor]
    FROM  [#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN([Deteccion de Ag de Adenovirus] ,[Deteccion de Ag de Influenza A] ,[Deteccion de Ag de Influenza B] ,[Deteccion de Ag de Parinfluenza 1] ,
							[Deteccion de Ag de Parinfluenza 2] , [Deteccion de Ag de Parinfluenza 3] , [Deteccion de Ag de Virus Sincitial Respiratorio] ,[Deteccion de Ag de Metapneumovirus] 
)) AS PivotTable;
--

DECLARE @Resultado2 varchar(max),@idOrdenExamen2 uniqueidentifier;
declare cCursor2 CURSOR
FOR
    SELECT Resultado,oe.idOrdenExamen
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680       
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen in ('44D0E47B-813D-4A9C-82EF-33BDE1CC5761',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E')	and estatusE = 11)
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and om.fechaColeccion >= @fecini  and om.fechaColeccion <= @fecfin
	and o.estado > 0 and oe.estado > 0
OPEN cCursor2;
FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2;
WHILE @@FETCH_STATUS = 0
    BEGIN try

      insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value =  Case When tipo = 'inputtext' then Value 
						 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 	
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado2)
		where tipo = 'combo'

        FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2;
   END TRY  
		BEGIN CATCH  
			  print @idOrdenExamen2
		END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor2;
DEALLOCATE cCursor2;

insert into #Influenza
SELECT *
FROM
(
    SELECT  [Codigo],
           [Id],
           [valor]
    FROM  [#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Virus de Influenza A] ,
[Identificación del ARN del Virus de Influenza A subtipos (A/H1N1)]  ,
[Identificación del ARN del Virus de Influenza A subtipos (A H3N2)] ,
[Virus de Influenza B] ,
[Identificación del ARN del Virus de Influenza B (FLU B Linaje VICTORIA)]
)) AS PivotTable;
--


select distinct
mc.codificacion, RTRIM(ltrim(o.nroOficio)) Oficio,     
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
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,    
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,    
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,   
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,      
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,    
ldtd2.glosa SexoPaciente,      

o.fechaRegistro,      
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion,    
  
Case When omr.conformeR is not null and omr.estatusR > 2 Then  
convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103) else '' end as FechaRecepcionROM,          
  
Case When  omr.conformeR is not null and omr.estatusR > 2 Then  
convert(varchar(10),omr.fechaRecepcionP,103)+' - '+ convert(varchar(5),omr.horaRecepcionP,108)  
else '' end as FechaHoraRecepcionLAB,   
  
Case When oe.estatusE = 11 Then  
convert(varchar(10),oe.fechavalidado,103)+' - '+ convert(varchar(5),oe.fechavalidado,108)  
else '' end as FechaHoraValidado,  
influenza.*,
inmuno.*
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
left join #Inmuno inmuno on inmuno.codigo  = oe.idOrdenExamen
left join #Influenza influenza on influenza.codigo  = oe.idOrdenExamen  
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
where oe.estatusE = 11 and
oe.idExamen in ('44D0E47B-813D-4A9C-82EF-33BDE1CC5761',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E',
'509A2636-69E9-4A01-861D-078B0E1A0863',
'EB47FAE5-8459-4DDE-967A-7115670B7727','6D7423F8-A52C-4372-974F-739B637FB55B','C1662945-7E68-46D3-BD1E-CC5BF7DAC46B','3370EE44-C75D-4661-8EBE-EE91C9AF9B1F')
	and o.estado > 0 and oe.estado > 0




Drop table #Inmuno
Drop table #Influenza
drop table #t2