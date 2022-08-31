
create table #InfluenzaAB     (codigo varchar(100), region varchar(100),InfluA varchar(20),InfluB varchar(20), victoria varchar(20),yamagata varchar(20), A_H3N2 varchar(20), A_H1N1 varchar(20))
Create Table #Establecimiento (idEstablecimiento int, codigoUnico varchar(8), Departamento varchar(100))
create table #t2		      (codigo varchar(100), Id varchar(100),valor varchar(100), region varchar(100))


Insert into #Establecimiento
select distinct w.idEstablecimiento, w.codigoUnico, dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto)
from  dbo.vwDatosEstablecimimiento w

DECLARE @Resultado3 varchar(max),@idOrdenExamen3 uniqueidentifier,@Departamento3 varchar(100);
declare cCursor2 CURSOR
FOR
    SELECT Resultado,ora.idOrdenExamen,e.Departamento
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680       
	inner join #Establecimiento e on o.idestablecimiento=e.idestablecimiento
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where oe.idExamen in( 
	'44D0E47B-813D-4A9C-82EF-33BDE1CC5761','BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E'	)
	and oe.estatusE = 11
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	and om.fechaColeccion >= '01/01/2017'  and om.fechaColeccion <= '31/12/2021'
	and o.estado > 0 and oe.estado > 0
	
OPEN cCursor2;
FETCH NEXT FROM cCursor2 INTO @Resultado3, @idOrdenExamen3,@Departamento3;
WHILE @@FETCH_STATUS = 0
    BEGIN TRY
      insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id),
		@Departamento3
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado3)
		where tipo = 'combo'
		and value != '2649'

        FETCH NEXT FROM cCursor2 INTO @Resultado3, @idOrdenExamen3,@Departamento3;
     END TRY  
		BEGIN CATCH  
		print 'Error #InfluenzaAB'
			  print @idOrdenExamen3
			  FETCH NEXT FROM cCursor2 INTO @Resultado3, @idOrdenExamen3,@Departamento3;
		END CATCH ;
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor2;
DEALLOCATE cCursor2;
insert into #InfluenzaAB
SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor],[region]
    FROM [dbo].[#t2] where [Id] is not null
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( 
[Virus de Influenza A],
[Virus de Influenza B],
[Identificación del ARN del Virus de Influenza B (FLU B Linaje VICTORIA)],
[Identificación del ARN del Virus de Influenza B (FLU B Linaje YAMAGATA)],
[Identificación del ARN del Virus de Influenza A subtipos (A H3N2)],
[Identificación del ARN del Virus de Influenza A subtipos (A/H1N1)])) AS PivotTable;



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
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,     
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,p.ocupacion,    
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,    
ldtd2.glosa SexoPaciente,      
tm.nombre as TipoMuestra,     
'INFECCIONES RESPIRATORIOS' Enfermedad,     
ex.nombre nombreExamen,    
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
influ.*      
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and idEnfermedad = 1005680  and o.estado = 1 
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen         
inner join #InfluenzaAB influ on oe.idOrdenExamen = influ.codigo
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




drop table #InfluenzaAB
drop Table #Establecimiento 
drop table #t2		      