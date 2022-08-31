/*
--select * from examen where  nombre like '%nucleic%'
--select * from examenAnalito where idExamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'
select * from AnalitoOpcionResultado where idAnalito = '045254D5-DAFB-400F-AD18-79C4CC9E418E'

--select * from ExamenMetodo where idExamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'
--select * from ExamenPlataforma where idExamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'
--select * from Plataforma where idPlataforma in (2,12)
--select * from DatosAdionalesGexExpert where  desc_examen ='XPERTMTB' order by fechaRegistro
 select * from ordenexamen where idOrdenExamen = '02787765-413F-4ACE-BCF4-A7F048597559'
select * from Informe where idOrdenExamen = '02787765-413F-4ACE-BCF4-A7F048597559'
select * from orden where idOrden = 'A2A94554-9EA5-4C4F-B83B-383B874C4230'
--select * from OrdenREsultadoAnalito where idOrdenExamen = '0864BEFF-A2C1-4ACD-98E6-5D2D288E692E'
-- Mycobacterium Tuberculosis No Detectado - 
-- select * from TBC.GenExpert where codigo = '0864BEFF-A2C1-4ACD-98E6-5D2D288E692E'
-- select * from #t2 where codigo = '0864BEFF-A2C1-4ACD-98E6-5D2D288E692E'
*/
Create schema TBC
drop table #GenExpert
Create Table TBC.GenExpert (codigo varchar(37), MicoDetectado varchar(100),MicoNoDetectado varchar(100),MuyBajo varchar(100),Bajo varchar(100), Medio varchar(50),Alto varchar(50), ResistenciaDetectado varchar(100),ResistenciaNoDetectado varchar(100), ResistenciaIndeter varchar(100),Invalido varchar(100),Trazas varchar(50),Error varchar(100),SinRes varchar(100)  )
--
drop table #t2
create table #t2 (codigo varchar(100), Id varchar(100),valor varchar(100))
--
Create Table TBC.EstablecimientoGenExpert(idEstablecimiento int,nombre varchar(100), codigoUnico varchar(8), Departamento varchar(50), Provincia varchar(50), Distrito varchar(50), Disa varchar (100))
--
Create table TBC.GenExpertResumen(Departamento varchar(50), Disa varchar (100), Establecimiento varchar (100),fechaResultado datetime,Anio int, Mes varchar(20), iMes int, idOrdenExamen uniqueidentifier,MicoDetectado varchar(100),MicoNoDetectado varchar(100),MuyBajo varchar(100),Bajo varchar(100), Medio varchar(50),Alto varchar(50), ResistenciaDetectado varchar(100),ResistenciaNoDetectado varchar(100), ResistenciaIndeter varchar(100),Invalido varchar(100),Trazas varchar(50),Error varchar(100),SinRes varchar(100))
--
drop table TBC.GenExpertIndicadores2021
Create table TBC.GenExpertIndicadores2021(id int identity(1,1),Departamento varchar(50), Disa varchar (100), Establecimiento varchar (100),Mes varchar(20), iMes int, totalProcesado int,totalRifDetectada int, RifDetectada decimal(3,1), totalRifNoDet int,RifNoDetectada decimal(3,1),totalRifIndet int, RifIndeterminada decimal(3,1),totalMTBNoDetec int, MtbNoDetectado decimal(3,1), totalError int,Error decimal(3,1), totalInvalido int,Invalido decimal(3,1),totalSinRes int,SinResultado decimal(3,1),TasaPositividadMTB decimal(3,1),TasaResisRif decimal(3,1), TasaPruebaFalla decimal(3,1),eficiencia decimal(3,1))
--
drop table TBC.GenExpertIndicadores2022
Create table TBC.GenExpertIndicadores2022(id int identity(1,1),Departamento varchar(50), Disa varchar (100), Establecimiento varchar (100),Mes varchar(20), iMes int, totalProcesado int,totalRifDetectada int, RifDetectada decimal(3,1), totalRifNoDet int,RifNoDetectada decimal(3,1),totalRifIndet int, RifIndeterminada decimal(3,1),totalMTBNoDetec int, MtbNoDetectado decimal(3,1), totalError int,Error decimal(3,1), totalInvalido int,Invalido decimal(3,1),totalSinRes int,SinResultado decimal(3,1),TasaPositividadMTB decimal(3,1),TasaResisRif decimal(3,1), TasaPruebaFalla decimal(3,1),eficiencia decimal(3,1))
--
drop table TBC.GenExpertEficiencia
Create table TBC.GenExpertEficiencia (id int identity(1,1),disa  varchar(100),Establecimiento varchar (100), Anio int, ENERO  decimal(3,1),FEBRERO  decimal(3,1),MARZO  decimal(3,1),ABRIL  decimal(3,1),
MAYO  decimal(3,1),JUNIO  decimal(3,1),JULIO  decimal(3,1),AGOSTO  decimal(3,1),SEPTIEMBRE  decimal(3,1),OCTUBRE  decimal(3,1),NOVIEMBRE  decimal(3,1),DICIEMBRE  decimal(3,1))

--Laboratorio	N° Máximo de Pruebas que Realiza	N° Pruebas Procesadas en el Año 2021	Tasa de Eficiencia
-- 
Insert into TBC.EstablecimientoGenExpert
select idEstablecimiento,
nombre, codigoUnico,
dbo.fn_GetDepartamentoDescripcionByUbigeo(ubigeoDepartamaneto),
dbo.fn_GetProvinciaDescripcionByUbigeo(ubigeoProvincia),
dbo.fn_GetDistritoDescripcionByUbigeo(ubigeoDistrito),
d.nombreDISA
from dbo.vwDatosEstablecimimiento w
   inner join Disa d (nolock) on w.idDISA = d.idDISA  where idEstablecimiento in (
23658,1887,2003,22540,23947,1869,1845,1788,1784,22171,2134,2149,22408,2164,2139,2128,2020,2060,1442, 5773,1397,1613,6083,12240,14649,7547,10277,1004,8374,11088,
2402,3348,4184,6635)
--drop table #t2
--
SELECT Resultado,oe.idOrdenExamen into #Data
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden	
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	where oe.idExamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock)where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)	
	and o.estado > 0 and oe.estado > 0
	and oe.estatusE= 11
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier;
declare cCursor CURSOR
FOR
    select * from #Data
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
WHILE @@FETCH_STATUS = 0
    BEGIN try
		insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)		
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado)
		where tipo = 'combo'

        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
   END TRY  
	BEGIN CATCH  
		print 'Error Panel'
		print @idOrdenExamen
		select @Resultado, @idOrdenExamen;
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--
select * from #t2   
--DElete TBC.GenExpert
--
insert into TBC.GenExpert
SELECT *
FROM
(
    SELECT [Codigo],
           IsNull([Id],[valor]) Id,
           [valor]
    FROM [dbo].[#t2] 
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Mycobacterium Tuberculosis Detectado],[Mycobacterium Tuberculosis No Detectado],[Muy Bajo],[Bajo],[Medio],[Alto],[Resistencia a Rifampicina detectada],
[Resistencia a Rifampicina no detectada],[Resistencia a Rifampicina Indeterminado],[Inválido],[Trazas],[Error],[Sin Resultado])) AS PivotTable;
--
--select * from TBC.GenExpert
--
--Select * from EstadoReniec
--Update EstadoReniec set Activo = 1

--
select * from TBC.GenExpert where Bajo = 'Resistencia a Rifampicina no detectada' or MuyBajo = 'Resistencia a Rifampicina no detectada' or Medio = 'Resistencia a Rifampicina no detectada' or Alto = 'Resistencia a Rifampicina no detectada'
select * from TBC.GenExpert where Bajo = 'Resistencia a Rifampicina detectada' or MuyBajo = 'Resistencia a Rifampicina detectada' or Medio = 'Resistencia a Rifampicina detectada' or Alto = 'Resistencia a Rifampicina detectada'
select * from TBC.GenExpert where Bajo = 'Resistencia a Rifampicina Indeterminada' or MuyBajo = 'Resistencia a Rifampicina Indeterminada' or Medio = 'Resistencia a Rifampicina Indeterminada' or Alto = 'Resistencia a Rifampicina Indeterminada'
select * from TBC.GenExpert where MicoNoDetectado is not null
select * from TBC.GenExpert where Invalido is not null
select * from TBC.GenExpert where Error is not null
select * from TBC.GenExpert where SinRes is not null
--
select * from TBC.EstablecimientoGenExpert
/*
  Establecimientos pendientes:
- EP Huaral
- Hospital Santa Rosa Piura     
- CS San Lorenzo (DATEM Marañon)
*/
-- 
--Realizar una carga asincrona desde el aplicativo a la tabla TBC.GenExpertResumen
delete TBC.GenExpertResumen
Insert into TBC.GenExpertResumen
select distinct        
ed.Departamento,
ed.Disa,
ed.nombre as EstablecimientoDestino, 
oe.fechavalidado,
DateName(YEAR,oe.fechavalidado) Anio,
DateName(Month,oe.fechavalidado) Mes,
Month(oe.fechavalidado) iMes,
xpert.*
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  
inner join TBC.GenExpert xpert (nolock) on oe.idOrdenExamen = xpert.codigo  
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra  
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5
INNER JOIN TBC.EstablecimientoGenExpert ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino           
where 
oe.idExamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'
and oe.idPlataforma in (2,12)
--
Create Procedure pNLS_TBC.EstablecimientoGenExpertDisa
as
Begin
select distinct Disa from TBC.EstablecimientoGenExpert (nolock)
End

Create Procedure pNLS_TBC.EstablecimientoGenExpertDisa(
@Disa varchar(100)
)
As
Begin
select distinct nombre from TBC.EstablecimientoGenExpert (nolock) where Disa = @Disa
End


declare 
@FechaInicio date,
@FechFin date,
@Region varchar(100),
@Establecimiento varchar(100)
--
set @FechaInicio = Convert(date,getdate()-100)
set @FechFin = Convert(date,getdate())
set @Region = 'Todos'
set @Establecimiento = 'Todos'

select count(1) Total,Disa,Establecimiento,Anio,Mes,iMes ,'1'
from TBC.GenExpertResumen
where  Convert(date,fechaResultado) between @FechaInicio and @FechFin
and (@Region = 'Todos' or Disa = @Region)
and (@Establecimiento = 'Todos' or Establecimiento = @Establecimiento)
group by Disa,Establecimiento,Anio,Mes,iMes
union all 
select count(1),
		Disa,Establecimiento,Anio,Mes,iMes ,'2'
from TBC.GenExpertResumen
where Convert(date,fechaResultado) between @FechaInicio and @FechFin
and (@Region = 'Todos' or Disa = @Region)
and (@Establecimiento = 'Todos' or Establecimiento = @Establecimiento)
and Bajo = 'Resistencia a Rifampicina no detectada' or MuyBajo = 'Resistencia a Rifampicina no detectada' or Medio = 'Resistencia a Rifampicina no detectada' or Alto = 'Resistencia a Rifampicina no detectada'
group by  Disa,Establecimiento,Anio,Mes,iMes



select count(1) ,
		Disa,Establecimiento,Anio,Mes,iMes ,'2'
from TBC.GenExpertResumen
where Convert(date,fechaResultado) between @FechaInicio and @FechFin
and (@Region = 'Todos' or Disa = @Region)
and (@Establecimiento = 'Todos' or Establecimiento = @Establecimiento)
and Bajo = 'Resistencia a Rifampicina no detectada' or MuyBajo = 'Resistencia a Rifampicina no detectada' or Medio = 'Resistencia a Rifampicina no detectada' or Alto = 'Resistencia a Rifampicina no detectada'
group by  Disa,Establecimiento,Anio,Mes,iMes


select * from tbc.GenExpertResumen where disa = 'AMAZONAS'





select count(1) Total ,Establecimiento,Anio,Mes,iMes 
from TBC.GenExpertResumen
where Convert(date,fechaResultado) between @FechaInicio and @FechFin
group by  Establecimiento,Anio,Mes,iMes
order by  Establecimiento,Anio,iMes

select count(1) Total, Anio,Mes,iMes 
from TBC.GenExpertResumen
where Convert(date,fechaResultado) between @FechaInicio and @FechFin
group by Anio,Mes,iMes
order by Anio,iMes

select count(1) Total,Disa,Anio 
from TBC.GenExpertResumen
where Convert(date,fechaResultado) between @FechaInicio and @FechFin
group by Disa,Anio
order by Disa,Anio
---
declare @totalProcesados int, @totalRifNoDetec int, @totalRifDetec int,  @totalMTBNoDetec int, @totalIndet int, @totalError int,@totalInvalido int, @totalSinRes int
--
select count(1) ,
		Disa,Establecimiento,Anio,Mes
from TBC.GenExpertResumen
where Convert(date,fechaResultado) between @FechaInicio and @FechFin
and (@Region = 'Todos' or Disa = @Region)
and (@Establecimiento = 'Todos' or Establecimiento = @Establecimiento)
and Bajo = 'Resistencia a Rifampicina no detectada' or MuyBajo = 'Resistencia a Rifampicina no detectada' or Medio = 'Resistencia a Rifampicina no detectada' or Alto = 'Resistencia a Rifampicina no detectada'
group by  Disa,Establecimiento,Anio,Mes,iMes

select count(1) Total,Disa,Establecimiento,Anio,Mes
from TBC.GenExpertResumen
where Convert(date,fechaResultado) between @FechaInicio and @FechFin
and (@Region = 'Todos' or Disa = @Region)
and (@Establecimiento = 'Todos' or Establecimiento = @Establecimiento)
select * from TBC.GenExpert where Bajo = 'Resistencia a Rifampicina detectada' or MuyBajo = 'Resistencia a Rifampicina detectada' or Medio = 'Resistencia a Rifampicina detectada' or Alto = 'Resistencia a Rifampicina detectada'
select * from TBC.GenExpert where Bajo = 'Resistencia a Rifampicina detectada' or MuyBajo = 'Resistencia a Rifampicina detectada' or Medio = 'Resistencia a Rifampicina detectada' or Alto = 'Resistencia a Rifampicina detectada'
select * from TBC.GenExpert where MicoNoDetectado is not null
select * from TBC.GenExpert where Bajo = 'Resistencia a Rifampicina Indeterminada' or MuyBajo = 'Resistencia a Rifampicina Indeterminada' or Medio = 'Resistencia a Rifampicina Indeterminada' or Alto = 'Resistencia a Rifampicina Indeterminada'
select * from TBC.GenExpert where Error is not null
select * from TBC.GenExpert where Invalido is not null
select * from TBC.GenExpert where SinRes is not null


--Total Procesados
select count(1) ,Establecimiento,Anio,Mes
from TBC.GenExpertResumen
where Establecimiento = 'HOSPITAL CARLOS LANFRANCO LA HOZ'
group by  Establecimiento,Anio,Mes,iMes
--Total Rifa No Detec
select count(1) ,Establecimiento,Anio,Mes
from TBC.GenExpertResumen
where  (Bajo = 'Resistencia a Rifampicina no detectada' or MuyBajo = 'Resistencia a Rifampicina no detectada' or Medio = 'Resistencia a Rifampicina no detectada' or Alto = 'Resistencia a Rifampicina no detectada')
and Establecimiento = 'HOSPITAL CARLOS LANFRANCO LA HOZ'
group by  Establecimiento,Anio,Mes,iMes



Create table #t1(id int identity(1,1), nombre varchar(100))
insert into #t1
select nombre from TBC.EstablecimientoGenExpert
select * from TBC.GenExpertResumen
drop table #t1

DECLARE @Rows INT, @id1 INT, @anio int
set @Rows =  (select count(1) from #t1)
set @anio = 2022
set @id1 = 1
WHILE @id1 <= @Rows
BEGIN  
DECLARE @Esta varchar(100) = (select nombre from #t1 where id = @id1)  
declare @Month int = 1
	While @Month <= 12
	Begin
		--Total Procesados
		declare @totalProc int, @totalRifNoDet int, @totalRifDet int, @totalRifIndet int, @totalMTBNoDet int, @totalError int, @totalInvalido int, @totalSinRes int
		--
		declare @dtotalProc decimal(5,2), @dtotalRifNoDet decimal(5,2), @dtotalRifDet decimal(5,2), @dtotalRifIndet decimal(5,2), @dtotalMTBNoDet decimal(5,2), @dtotalError decimal(5,2), @dtotalInvalido decimal(5,2), @dtotalSinRes decimal(5,2)
		--select @totalProc = 0, @totalRifNoDet = 0, @totalRifDet = 0, @totalRifIndet = 0, @totalMTBNoDet = 0, @totalError = 0, @totalInvalido = 0, @totalSinRes = 0
		--select * from TBC.GenExpertResumen
		declare @Depart varchar(50) ,@Disa varchar(100), @nroPruebasEquipo int
		--select * from TBC.EstablecimientoGenExpert
		select @Depart = Departamento, @Disa =  Disa, @nroPruebasEquipo = isnull(nroPruebasEquipo,0) from TBC.EstablecimientoGenExpert where nombre = @Esta
		--
		select @totalProc = isnull(count(1),0) --,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes 

		--Total Rifa No Detec
		select @totalRifNoDet =  isnull(count(1),0) --,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where  (Bajo = 'Resistencia a Rifampicina no detectada' or MuyBajo = 'Resistencia a Rifampicina no detectada' or Medio = 'Resistencia a Rifampicina no detectada' or Alto = 'Resistencia a Rifampicina no detectada')
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes
		--
		--Total Rifa Detec
		select @totalRifDet =  isnull(count(1),0) --,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where (Bajo = 'Resistencia a Rifampicina detectada' or MuyBajo = 'Resistencia a Rifampicina detectada' or Medio = 'Resistencia a Rifampicina detectada' or Alto = 'Resistencia a Rifampicina detectada')
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes
		--		
		--Total Rifa Detec
		select @totalRifIndet =  isnull(count(1),0) --,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where (Bajo = 'Resistencia a Rifampicina Indeterminada' or MuyBajo = 'Resistencia a Rifampicina Indeterminada' or Medio = 'Resistencia a Rifampicina Indeterminada' or Alto = 'Resistencia a Rifampicina Indeterminada')
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes			
		--Total MTB No detec
		select @totalMTBNoDet =  isnull(count(1),0)--,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where MicoNoDetectado is not null
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes
		--Total MTB No detec
		select @totalMTBNoDet =  isnull(count(1),0) --,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where MicoNoDetectado is not null
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes
		--Total MTB No detec
		select @totalError =  isnull(count(1),0) --,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where Error is not null
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes
		----Total MTB No detec
		select @totalInvalido =  isnull(count(1),0)--,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where Invalido is not null
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes
		----Total MTB No detec
		select @totalSinRes =  isnull(count(1),0) --,Establecimiento,Anio,Mes,iMes 
		from TBC.GenExpertResumen
		where SinRes is not null
		and Establecimiento = @Esta
		and anio = @anio
		and imes = @Month
		group by  Establecimiento,Anio,Mes,iMes
		--
		BEGIN TRY 
		--
		set @dtotalProc      = isnull(@totalProc,0)     * 1.00
		set @dtotalRifNoDet  = isnull(@totalRifNoDet,0) * 1.00
		set @dtotalRifDet    = isnull(@totalRifDet,0)   * 1.00
		set @dtotalRifIndet  = isnull(@totalRifIndet,0) * 1.00
		set @dtotalMTBNoDet  = isnull(@totalMTBNoDet,0) * 1.00
		set @dtotalError     = isnull(@totalError,0)    * 1.00
		set @dtotalInvalido  = isnull(@totalInvalido,0) * 1.00
		set @dtotalSinRes    = isnull(@totalSinRes,0)   * 1.00
		--
		if @anio = 2021 and Not Exists (select '1' from TBC.GenExpertIndicadores2021 where Establecimiento =  @Esta and iMes = @Month)
		Begin
		print 2021 -- select * from TBC.GenExpertIndicadores2021
			Insert into TBC.GenExpertIndicadores2021
			select @Depart,@Disa,@Esta,
			datename(mm,concat('2021-',@Month,'-12')),
			@Month, @dtotalProc,
			@dtotalRifDet,(@dtotalRifDet/@dtotalProc)*100,
			@dtotalRifNoDet,(@dtotalRifNoDet/@dtotalProc)*100.0,
			@dtotalRifIndet,(@dtotalRifIndet/@dtotalProc)*100.0,
			@dtotalMTBNoDet,(@dtotalMTBNoDet/@dtotalProc)*100.0,
			@dtotalError,(@dtotalError/@dtotalProc)*100.0,
			@dtotalInvalido,(@dtotalInvalido/@dtotalProc)*100.0,
			@dtotalSinRes,(@dtotalSinRes/@dtotalProc)*100.0,
			((@dtotalRifDet+@dtotalMTBNoDet)/@dtotalProc)*100.0,
			(@dtotalRifDet/(@dtotalRifDet + @dtotalMTBNoDet))*100.0,
			((@dtotalError + @dtotalInvalido + @dtotalSinRes) /@totalProc) * 100.0,
			(@dtotalProc/@nroPruebasEquipo)*100.0
		End
		if @anio = 2022 and Exists (select '1' from TBC.GenExpertResumen where Establecimiento = @Esta and anio = @anio	and imes = @Month)
		and Not Exists (select '1' from TBC.GenExpertIndicadores2022 where Establecimiento = @Esta and iMes = @Month)
		Begin
			print 2022 -- select * from TBC.GenExpertIndicadores2022 
			print @Esta
			print @Month
			print @nroPruebasEquipo
			print @totalProc
			print (@totalProc/@nroPruebasEquipo)*100
				Insert into TBC.GenExpertIndicadores2022
				select @Depart,@Disa,@Esta,
				datename(mm,concat('2022-',@Month,'-12')),
				@Month, @dtotalProc,
				@dtotalRifDet,(@dtotalRifDet/@dtotalProc)*100,
				@dtotalRifNoDet,(@dtotalRifNoDet/@dtotalProc)*100.0,
				@dtotalRifIndet,(@dtotalRifIndet/@dtotalProc)*100.0,
				@dtotalMTBNoDet,(@dtotalMTBNoDet/@dtotalProc)*100.0,
				@dtotalError,(@dtotalError/@dtotalProc)*100.0,
				@dtotalInvalido,(@dtotalInvalido/@dtotalProc)*100.0,
				@dtotalSinRes,(@dtotalSinRes/@dtotalProc)*100.0,
				((@dtotalRifDet+@dtotalMTBNoDet)/@dtotalProc)*100.0,
				(@dtotalRifDet/(@dtotalRifDet + @dtotalMTBNoDet))*100.0,
				((@dtotalError + @dtotalInvalido + @dtotalSinRes) /@totalProc) * 100.0,
				(@dtotalProc/@nroPruebasEquipo)*100.0
				set @dtotalProc = null
		End
		END TRY  
		BEGIN CATCH 
			print 'error'
			print @Esta
			print @Month
			print '-------'
		END CATCH;
		--
		/*
		if @anio = 2021 and Not Exists (select '1' from TBC.GenExpertIndicadores2021 where Establecimiento =  @Esta and iMes = @Month)
			Begin
			print 2021 -- select * from TBC.GenExpertIndicadores2021
			delete TBC.GenExpertIndicadores2021
				Insert into TBC.GenExpertIndicadores2021
				select @Depart,@Disa,@Esta,
				datename(mm,concat('2021-',@Month,'-12')),
				@Month, @totalProc, @totalRifDet,(Convert(decimal(3,1),@totalRifDet)/Convert(decimal(3,1),@totalProc))*100, 
				@totalRifNoDet,(Convert(decimal(3,1),@totalRifNoDet)/Convert(decimal(3,1),@totalProc))*100,
				@totalRifIndet,(Convert(decimal(3,1),@totalRifIndet)/Convert(decimal(3,1),@totalProc))*100,
				@totalMTBNoDet,(Convert(decimal(3,1),@totalMTBNoDet)/Convert(decimal(3,1),@totalProc))*100,
				@totalError,(Convert(decimal(3,1),@totalError)/Convert(decimal(3,1),@totalProc))*100,
				@totalInvalido,(Convert(decimal(3,1),@totalInvalido)/Convert(decimal(3,1),@totalProc))*100,
				@totalSinRes,(Convert(decimal(3,1),@totalSinRes)/Convert(decimal(3,1),@totalProc))*100,
				((Convert(decimal(3,1),@totalRifDet) + Convert(decimal(3,1),@totalMTBNoDet))/Convert(decimal(3,1),@totalProc))*100,
				(Convert(decimal(3,1),@totalRifDet)/(Convert(decimal(3,1),@totalRifDet) + Convert(decimal(3,1),@totalMTBNoDet)))*100,
				((Convert(decimal(3,1),@totalError) + Convert(decimal(3,1),@totalInvalido) + Convert(decimal(3,1),@totalSinRes)) / Convert(decimal(3,1),@totalProc)) * 100,
				(Convert(decimal(3,1),@totalProc)/@nroPruebasEquipo)*100
			End
		if @anio = 2022 and Not Exists (select '1' from TBC.GenExpertIndicadores2022 where Establecimiento = @Esta and iMes = @Month)
		Begin
			print 2022 -- select * from TBC.GenExpertIndicadores2022
			delete TBC.GenExpertIndicadores2022
				Insert into TBC.GenExpertIndicadores2022
				select @Depart,@Disa,@Esta,
				datename(mm,concat('2022-',@Month,'-12')),
				@Month, @totalProc, @totalRifDet,(Convert(decimal(3,1),@totalRifDet)/Convert(decimal(3,1),@totalProc))*100, 
				@totalRifNoDet,(Convert(decimal(3,1),@totalRifNoDet)/Convert(decimal(3,1),@totalProc))*100,
				@totalRifIndet,(Convert(decimal(3,1),@totalRifIndet)/Convert(decimal(3,1),@totalProc))*100,
				@totalMTBNoDet,(Convert(decimal(3,1),@totalMTBNoDet)/Convert(decimal(3,1),@totalProc))*100,
				@totalError,(Convert(decimal(3,1),@totalError)/Convert(decimal(3,1),@totalProc))*100,
				@totalInvalido,(Convert(decimal(3,1),@totalInvalido)/Convert(decimal(3,1),@totalProc))*100,
				@totalSinRes,(Convert(decimal(3,1),@totalSinRes)/Convert(decimal(3,1),@totalProc))*100,
				((Convert(decimal(3,1),@totalRifDet) + Convert(decimal(3,1),@totalMTBNoDet))/Convert(decimal(3,1),@totalProc))*100,
				(Convert(decimal(3,1),@totalRifDet)/(Convert(decimal(3,1),@totalRifDet) + Convert(decimal(3,1),@totalMTBNoDet)))*100,
				((Convert(decimal(3,1),@totalError) + Convert(decimal(3,1),@totalInvalido) + Convert(decimal(3,1),@totalSinRes)) / Convert(decimal(3,1),@totalProc)) * 100,
				(Convert(decimal(3,1),@totalProc)/@nroPruebasEquipo)*100
			End
	*/
	SET @Month += 1
	End
SET @id1 += 1
  
END;  

delete TBC.GenExpertIndicadores2021
delete TBC.GenExpertIndicadores2022
select * from TBC.GenExpertIndicadores2022
select distinct Establecimiento from TBC.GenExpertIndicadores2021

select * from TBC.EstablecimientoGenExpert

exec pNLS_TBCGenExpertIndicadorGeneral '2022',1,12,'',''
--
select * from usuario where login = 'zpuyen'
--
select * from dbo.fnls_SplitString('1,2,3',',')
select * from [dbo].[fnSplitString]('1,2,3',',')
--
exec pNLS_TBCGenExpertIndicadorGeneral
'2022','6','9','DIRECCIÓN DE REDES INTEGRADAS DE SALUD LIMA NORTE,','HOSPITAL NACIONAL SERGIO E. BERNALES, CENTRO DE SALUD TAHUANTINSUYO BAJO'
--
Alter Procedure pNLS_TBCGenExpertIndicadorGeneral(
@Anio varchar(4),
@MesInicio varchar(2),
@MesFin varchar(2),
@Region varchar(Max),
@Establecimiento varchar(Max))
As
Begin
--
Select * into #Region          from dbo.fnls_SplitString(@Region,',')
--
Select * into #Establecimiento from dbo.fnls_SplitString(@Establecimiento,',')
--
	if @Anio  = '2021'
	Begin
	--
		if (select Count(1) from #Establecimiento) >= 1
		Begin
			select a.*,b.nroPruebasEquipo  
			from TBC.GenExpertIndicadores2021 a with(nolock)
			inner join TBC.EstablecimientoGenExpert b with(nolock) on a.Establecimiento = b.nombre
			where iMes between @MesInicio and @MesFin 
			and a.Establecimiento in (select * from #Establecimiento)
			--
			select sum(totalProcesado) total,Disa,Mes,iMes 
			from TBC.GenExpertIndicadores2021 	
			where iMes between @MesInicio and @MesFin 
			and Establecimiento in (select * from #Establecimiento)
			group by Disa,Mes,iMes
			order by Disa,iMes
			--
			select sum(totalProcesado)total,Establecimiento,Mes,iMes 
			from TBC.GenExpertIndicadores2021 
			where iMes between @MesInicio and @MesFin 
			and Establecimiento in (select * from #Establecimiento)
			group by Establecimiento,Mes,iMes
			order by Establecimiento,iMes
			--
			select * from TBC.GenExpertEficiencia
			where 
			Establecimiento in (select * from #Establecimiento)
			and anio = @Anio
			order by disa
		End
		else if (select Count(1) from #Region) >= 1
		Begin
			select a.*,b.nroPruebasEquipo  
			from TBC.GenExpertIndicadores2021 a with(nolock)
			inner join TBC.EstablecimientoGenExpert b with(nolock) on a.Establecimiento = b.nombre
			where iMes between @MesInicio and @MesFin 
			and a.Disa in (select * from #Region)
			--
			select sum(totalProcesado) total,Disa,Mes,iMes 
			from TBC.GenExpertIndicadores2021 
			-- Disa = 'SAN MARTIN'
			where iMes between @MesInicio and @MesFin 
			and Disa in (select * from #Region)
			group by Disa,Mes,iMes
			order by Disa,iMes
			--
			select sum(totalProcesado)total,Establecimiento,Mes,iMes 
			from TBC.GenExpertIndicadores2021 
			where iMes between @MesInicio and @MesFin
			and Disa in (select * from #Region)
			group by Establecimiento,Mes,iMes
			order by Establecimiento,iMes
			--
			select * from TBC.GenExpertEficiencia 
			where Disa in (select * from #Region)
			and anio = @Anio
			order by disa
		End
		else
		Begin
			select a.*,b.nroPruebasEquipo  
			from TBC.GenExpertIndicadores2021 a with(nolock)
			inner join TBC.EstablecimientoGenExpert b with(nolock) on a.Establecimiento = b.nombre
			where iMes between @MesInicio and @MesFin 
		
			select sum(totalProcesado) total,Disa,Mes,iMes 
			from TBC.GenExpertIndicadores2021 
			-- Disa = 'SAN MARTIN'
			where iMes between @MesInicio and @MesFin 
			group by Disa,Mes,iMes
			order by Disa,iMes

			select sum(totalProcesado)total,Establecimiento,Mes,iMes 
			from TBC.GenExpertIndicadores2021 
			where iMes between @MesInicio and @MesFin
			group by Establecimiento,Mes,iMes
			order by Establecimiento,iMes
			--
			select * from TBC.GenExpertEficiencia where anio = @Anio order by disa
		End
	--
	End
	if @Anio  = '2022'
	Begin
		if (select Count(1) from #Establecimiento) >= 1
		Begin
		--
			select a.*,b.nroPruebasEquipo  
			from TBC.GenExpertIndicadores2022 a with(nolock)
			inner join TBC.EstablecimientoGenExpert b with(nolock) on a.Establecimiento = b.nombre
			where  iMes between @MesInicio and @MesFin
			and a.Establecimiento in (select * from #Establecimiento)
			--
			select sum(totalProcesado)Total,Disa,Mes,iMes 
			from TBC.GenExpertIndicadores2022 
			where iMes between @MesInicio and @MesFin 
			and Establecimiento in (select * from #Establecimiento)
			group by Disa,Mes,iMes
			order by Disa,iMes
			--
			select sum(totalProcesado)Total,Establecimiento,Mes,iMes 
			from TBC.GenExpertIndicadores2022
			where iMes between @MesInicio and @MesFin
			and Establecimiento in (select * from #Establecimiento)
			group by Establecimiento,Mes,iMes
			order by Establecimiento,iMes
			--
			select * from TBC.GenExpertEficiencia 
			where Establecimiento in (select * from #Establecimiento)
			and anio = @Anio
			order by disa
		--
		End
		else if (select Count(1) from #Region) >= 1
		Begin
		select a.*,b.nroPruebasEquipo  
		from TBC.GenExpertIndicadores2022 a with(nolock)
		inner join TBC.EstablecimientoGenExpert b with(nolock) on a.Establecimiento = b.nombre
		where  iMes between @MesInicio and @MesFin
		and a.Disa in (select  * from #Region)
		--
		select sum(totalProcesado)Total,Disa,Mes,iMes 
		from TBC.GenExpertIndicadores2022 
		-- Disa = 'SAN MARTIN'
		where iMes between @MesInicio and @MesFin 
		and Disa in (select * from #Region)
		group by Disa,Mes,iMes
		order by Disa,iMes
		--
		select sum(totalProcesado)Total,Establecimiento,Mes,iMes 
		from TBC.GenExpertIndicadores2022
		where iMes between @MesInicio and @MesFin
		and Disa in (select * from #Region)
		group by Establecimiento,Mes,iMes
		order by Establecimiento,iMes
		--
		select * from TBC.GenExpertEficiencia where anio = @Anio
		and Disa in (select * from #Region)
		order by Disa
	--
	End
		else
		Begin
		--
			select a.*,b.nroPruebasEquipo  
			from TBC.GenExpertIndicadores2022 a with(nolock)
			inner join TBC.EstablecimientoGenExpert b with(nolock) on a.Establecimiento = b.nombre
			where  iMes between @MesInicio and @MesFin
			--
			select sum(totalProcesado)Total,Disa,Mes,iMes 
			from TBC.GenExpertIndicadores2022 
			where iMes between @MesInicio and @MesFin 
			group by Disa,Mes,iMes
			order by Disa,iMes
			--
			select sum(totalProcesado)Total,Establecimiento,Mes,iMes 
			from TBC.GenExpertIndicadores2022
			where iMes between @MesInicio and @MesFin
			group by Establecimiento,Mes,iMes
			order by Establecimiento,iMes
			--
			select * from TBC.GenExpertEficiencia where anio = @Anio order by disa
		--
		End
	--
	End
End
	

select * from TBC.GenExpertEficiencia where anio = 2022
Select distinct disa from tbc.EstablecimientoGenExpert
alter table tbc.EstablecimientoGenExpert add nroPruebasEquipo int

select * from examen where nombre like '%carga viral%'
select * from ordenexamen where idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' and idExamenMetodo = 556 and convert(date,fechaValidado) <= '30/01/2021' order by fechaValidado desc
select * from ExamenMetodo where  idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'

select * from orden where nroOficio like '%07-12022-GRJ%'
select * from orden where nroOficio like '%JUNIN%'
select * from establecimiento where idEstablecimiento = 1784

select * from TBC.GenExpertIndicadores2022
select * from TBC.GenExpertEficiencia order by disa
Delete TBC.GenExpertEficiencia
Insert into TBC.GenExpertEficiencia
SELECT disa,Establecimiento,2022,ISNULL(ENERO,0) ENERO,ISNULL(FEBRERO,0) FEBRERO,ISNULL(MARZO,0) MARZO,ISNULL(ABRIL,0) ABRIL,ISNULL(MAYO,0) MAYO,ISNULL(JUNIO,0) JUNIO,ISNULL(JULIO,0) JULIO,
ISNULL(AGOSTO,0) AGOSTO,ISNULL(SEPTIEMBRE,0) SEPTIEMBRE,ISNULL(OCTUBRE,0) OCTUBRE,ISNULL(NOVIEMBRE,0) NOVIEMBRE,ISNULL(DICIEMBRE,0) DICIEMBRE
FROM
( Select sum(eficiencia) a, Disa,Establecimiento,Mes from TBC.GenExpertIndicadores2022 group by Disa,Establecimiento,Mes
) AS Region PIVOT(MAX(a) FOR Mes IN(ENERO, FEBRERO, MARZO, ABRIL, MAYO, JUNIO, JULIO, AGOSTO, SEPTIEMBRE, OCTUBRE, NOVIEMBRE, DICIEMBRE)) AS PivotTable

Insert into TBC.GenExpertEficiencia
SELECT disa,Establecimiento,2021,ISNULL(ENERO,0) ENERO,ISNULL(FEBRERO,0) FEBRERO,ISNULL(MARZO,0) MARZO,ISNULL(ABRIL,0) ABRIL,ISNULL(MAYO,0) MAYO,ISNULL(JUNIO,0) JUNIO,ISNULL(JULIO,0) JULIO,
ISNULL(AGOSTO,0) AGOSTO,ISNULL(SEPTIEMBRE,0) SEPTIEMBRE,ISNULL(OCTUBRE,0) OCTUBRE,ISNULL(NOVIEMBRE,0) NOVIEMBRE,ISNULL(DICIEMBRE,0) DICIEMBRE
FROM
( Select sum(eficiencia) a, Disa,Establecimiento,Mes from TBC.GenExpertIndicadores2021 group by Disa,Establecimiento,Mes
) AS Region PIVOT(MAX(a) FOR Mes IN(ENERO, FEBRERO, MARZO, ABRIL, MAYO, JUNIO, JULIO, AGOSTO, SEPTIEMBRE, OCTUBRE, NOVIEMBRE, DICIEMBRE)) AS PivotTable



select * from DatosAdionalesGexExpert
where desc_Examen LIKE '%XPERTMTB%'
and valor1 = 'ERROR'

select * from TBC.GenExpertIndicadores2021

select * from TBC.GenExpertResumen

select * from TBC.GenExpertIndicadores2022  where establecimiento = 'LABORATORIO REFERENCIAL REGIONAL DE SALUD PUBLICA DE SAN MARTIN'
select Departamento,Disa,Establecimiento,
sum(totalProcesado) MuestrasVerificado
from TBC.GenExpertIndicadores2022 
where establecimiento = 'LABORATORIO REFERENCIAL REGIONAL DE SALUD PUBLICA DE SAN MARTIN'
--and iMes = 1
group by Departamento,Disa,Establecimiento
--
SELECT DISTINCT VALOR FROM [dbo].[#t2] 
  --SELECT DISTINCT ID FROM [dbo].[#t2] 
  
--
SELECT *
FROM
(
select Establecimiento,
totalProcesado, totalRifDetectada
from TBC.GenExpertIndicadores2022 
where establecimiento = 'LABORATORIO REFERENCIAL REGIONAL DE SALUD PUBLICA DE SAN MARTIN'
--and iMes = 1
--group by id,Departamento,Disa,Establecimiento
) AS SourceTable 
PIVOT(Sum(totalProcesado)
FOR 
[Establecimiento] IN( [LABORATORIO REFERENCIAL REGIONAL DE SALUD PUBLICA DE SAN MARTIN])) as p

SELECT UnPivID,UnPivYear,REPLACE(col,'M','') UnPivMonth,
dbo.c1bs_DateFromParts(UnPivYear,REPLACE(col,'M',''),1) UnPivDate,
DateFromParts(UnPivYear,REPLACE(col,'M',''),1) UnPivDateFrom2012,
val
FROM @UnPiv
UNPIVOT (Val FOR col IN (M1,M2,M3,M4,M5,M6,M7,M8,M9,M10,M11,M12)) unpiv

select disa,Establecimiento,
totalProcesado
from TBC.GenExpertIndicadores2022 
pivot (totalProcesado for Establecimiento in ([LABORATORIO REFERENCIAL REGIONAL DE SALUD PUBLICA DE SAN MARTIN])) d

select * from TBC.GenExpertIndicadores2021
select * from TBC.GenExpert
select * from TBC.GenExpertResumen
select distinct [Codigo],IsNull([Id],[valor]) Id from #t2 order by codigo
--
select * from menu where idmenu  = 149

select * from usuario where idUsuario = 2480

Insert into Menu 
select 149,'Lab. Tuberculosis',null,null,5,43,1,getdate(),72,null,null,null

insert menu
select 150,'GenExpert',null,'/dashboardGenExpert/Index',149,44,1,getdate(),72,null,null,null




Select eficiencia, Disa,Establecimiento,Mes from TBC.GenExpertIndicadores2022 


select * from menu where nombre like '%Indicador%'

insert into menu
Select 156,'Reporte GenExpert TBC','Reporte GenExpert TBC',null,null,100,1,getdate(),72,null,null,null


insert into menu
Select 157,'GenExpert TBC','GenExpert TBC','/DashboardGenExpert/Index/',156,1,1,getdate(),72,null,null,null

select * from tbc.EstablecimientoGenExpert
select * from TBC.GenExpertResumen where Establecimiento like  '%Arequipa%'



Update Menu set url = '/AdministrarFichas/Index' where IdMenu =155