/*
CODIGOORDEN
EDAD
SEXO
CD4 POR COLUMNAS
CARGA VIRAL POR COLUMNAS

GESTANTES
> 18
< 18
carga viral = 
select ora.IdOrdenResultadoAnalito,ora.resultado 
from ordenexamen oe
inner join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)  
where oe.estatusE = 11
and   oe.idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D')
and convert(date,oe.fechaRegistro,108) >= '01/01/2021' and convert(date,oe.fechaRegistro,108) <= '31/12/2021'

select * from examen where idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1')

*/
Create table #TblCD4 (codigo int identity(1,1), IdOrdenResultadoAnalito uniqueidentifier,  resultado  varchar(max))

Create Index ix_TblCD4_001 On #TblCD4 (IdOrdenResultadoAnalito)   
Create Index ix_TblCD4_002 On #TblCD4 (codigo)     

Insert into #TblCD4
select ora.IdOrdenResultadoAnalito,ora.resultado
from ordenexamen oe
inner join OrdenResultadoAnalito ora on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)  
where oe.estatusE = 11
and   oe.idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1')
and convert(date,oe.fechaRegistro,108) >= '01/01/2021' and convert(date,oe.fechaRegistro,108) <= '31/01/2021'

--drop table #TblCD4Resultado
Create table #TblCD4Resultado (IdOrdenExamen uniqueidentifier, res varchar(40), CD4 varchar(50),CD8 varchar(50), CD3 varchar(50), CD4CD8 varchar(50),CD4CD3 varchar(50),CD8CD3 varchar(50))

Create Index ix_TblCD4Resultado_001 On #TblCD4Resultado (IdOrdenExamen)  
create table #tResultado  (codigo varchar(100), Id varchar(100),valor varchar(100))  

DECLARE @Resultado varchar(max),@IdOrdenResultadoAnalito uniqueidentifier
declare cCursor CURSOR
FOR
Select  x.resultado,x.IdOrdenResultadoAnalito
from #TblCD4 x
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @IdOrdenResultadoAnalito
WHILE @@FETCH_STATUS = 0
    BEGIN try
		insert into #tResultado
		SELECT codigo = IdOrdenExamen,
		Id = (IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res')),
		Value =  Case When tipo = 'inputtext' then Value 
							 When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado)
		
        FETCH NEXT FROM cCursor INTO @Resultado,@IdOrdenResultadoAnalito
   END TRY  
	BEGIN CATCH  
		print 'Error Panel'

		select @Resultado, @IdOrdenResultadoAnalito;
		FETCH NEXT FROM cCursor INTO @Resultado, @IdOrdenResultadoAnalito;
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--truncate table #tResultado
--select * from #tResultado

--
Insert Into #TblCD4Resultado (IdOrdenExamen,res,CD4,CD8,CD3,CD4CD8,CD4CD3,CD8CD3)
SELECT *
FROM
(SELECT [Codigo], [Id],[valor] FROM [dbo].[#tResultado] where id is not null and valor is not null) 
AS SourceTable PIVOT(MAX(valor) FOR [Id] IN([Res],[CD4 celulas/ul.],[CD8 celulas/ul.],[CD3 celulas/ul.],[CD4/CD8],[CD4/CD3],[CD8/CD3])) AS PivotTable;


select distinct   
o.codigoOrden,
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,              
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
ex.nombre,
ex.idexamen,
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,        
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
ldtd2.glosa SexoPaciente,
(select valorDatoClinico from OrdenDatoClinico odc where valorDatoClinico = 'GESTANTE' AND o.idorden=odc.idOrden ) AS 'GESTANTE',
(select valorDatoClinico from OrdenDatoClinico odc2 where valorDatoClinico = 'GESTANTE CON VIH' AND o.idorden=odc2.idOrden) AS 'GESTANTE CON VIH',
r.cd4,r.cd3,r.cd8,r.cd4cd8,r.cd4cd3,r.CD8CD3,
ora.resultado
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  
inner join #TblCD4Resultado r on r.IdOrdenExamen = oe.IdOrdenExamen
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                             
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)     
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
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                 
left join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4         
where 
oe.estatusE = 11
and oe.idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1')
and omr.idLaboratorioDestino in (996)
and convert(date,o.fechaRegistro) >= '01/01/2021' and convert(date,o.fechaRegistro) <= '31/01/2021'
and o.estado > 0 and oe.estado > 0 


drop table #TblCD4
drop table #TblCD4Resultado
/*


select * from Examen where nombre like '%cd4%'

SELECT * FROM #TblCD4Resultado
select * from OrdenResultadoAnalito where idOrdenResultadoAnalito = 'FD7EBAF7-CC0B-4907-AFD7-DAEE7AB38C0C'
select  *from AnalitoOpcionResultado where idAnalito = 'f12bff4d-da43-429a-ba11-199ae69bd6a5'

[{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Value":"2464","IdOrdenExamen":"9c810f25-6f59-4375-95a7-00452c9b3595","IdOrdenResultadoAnalito":"fd7ebaf7-cc0b-4907-afd7-daee7ab38c0c","Tipo":"combo"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1616","Value":"624","IdOrdenExamen":"9c810f25-6f59-4375-95a7-00452c9b3595","IdOrdenResultadoAnalito":"fd7ebaf7-cc0b-4907-afd7-daee7ab38c0c","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1617","Value":"760","IdOrdenExamen":"9c810f25-6f59-4375-95a7-00452c9b3595","IdOrdenResultadoAnalito":"fd7ebaf7-cc0b-4907-afd7-daee7ab38c0c","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1618","Value":"1401","IdOrdenExamen":"9c810f25-6f59-4375-95a7-00452c9b3595","IdOrdenResultadoAnalito":"fd7ebaf7-cc0b-4907-afd7-daee7ab38c0c","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1619","Value":"0.82","IdOrdenExamen":"9c810f25-6f59-4375-95a7-00452c9b3595","IdOrdenResultadoAnalito":"fd7ebaf7-cc0b-4907-afd7-daee7ab38c0c","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1620","Value":"0.45","IdOrdenExamen":"9c810f25-6f59-4375-95a7-00452c9b3595","IdOrdenResultadoAnalito":"fd7ebaf7-cc0b-4907-afd7-daee7ab38c0c","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1621","Value":"0.54","IdOrdenExamen":"9c810f25-6f59-4375-95a7-00452c9b3595","IdOrdenResultadoAnalito":"fd7ebaf7-cc0b-4907-afd7-daee7ab38c0c","Tipo":"inputtext"}]


carga virall = 14420
genotype 1er y 2 da linea = 8877
covid = 914979 
1 Linea  = 6403
2 Linea  = 2358

select distinct   
o.codigoOrden,
EstablecimientoEnvio = (Select Nombre from Establecimiento where idEstablecimiento = o.idEstablecimientoEnvio),
UbigeoEstablecimientoOrigen.Departamento EESSDepOrigen,              
UbigeoEstablecimientoOrigen.Provincia EESSProvOrigen,              
UbigeoEstablecimientoOrigen.Distrito EESSDistOrigen,              
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,              
UbigeoEstablecimientoOrigen.nombreRed EESSRedOrigen,              
UbigeoEstablecimientoOrigen.nombreMicroRed EESSMicroRedOrigen,               
ex.nombre,
ex.idexamen,
e.codigoUnico+' - '+ Replace(RTrim(LTrim(e.nombre)),char(9),' ') as EstablecimientoOrigen,        
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad,              
ldtd2.glosa SexoPaciente,
--(select valorDatoClinico from OrdenDatoClinico odc where valorDatoClinico = 'GESTANTE' AND o.idorden=odc.idOrden ) AS 'GESTANTE',
--(select valorDatoClinico from OrdenDatoClinico odc2 where valorDatoClinico = 'GESTANTE CON VIH' AND o.idorden=odc2.idOrden) AS 'GESTANTE CON VIH',
ora.resultado
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden      
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                             
inner join OrdenResultadoAnalito ora (nolock)  on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1           
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)     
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
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente                 
left join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4         
where 
oe.estatusE = 11
and ex.idExamenAgrupado in  (5,6)
and omr.idLaboratorioDestino in (983)
and convert(date,o.fechaRegistro,108) >= '01/01/2021' and convert(date,o.fechaRegistro,108) <= '31/12/2021'
and o.estado > 0 and oe.estado > 0 



select * from examen where nombre like '%fluoro%'
select * from ExamenAgrupado
select * from establecimiento where nombre like '%micoba%'

*/