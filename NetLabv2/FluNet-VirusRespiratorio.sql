Use Netlab_Nuevo
--
Declare @fecini date, @fecfin date
declare @tipo int = 1
--
set @fecini = '05/03/2023'
set @fecfin = '11/03/2023'
--
create table #Covid       (codigo varchar(100), Resultado varchar(100), Region varchar(100))
create table #PanelVirus  (codigo varchar(100), region varchar(100),InfluA varchar(100),InfluB varchar(100),VRS varchar(100),SARS varchar(100))
create table #VSRMTP      (codigo varchar(100), region varchar(100),VSR varchar(100),Meta varchar(100),Rino varchar(100))
create table #InfluenzaAB (codigo varchar(100), region varchar(100),InfluA varchar(20),InfluB varchar(20), victoria varchar(20),yamagata varchar(20), A_H3N2 varchar(20), A_H1N1 varchar(20))
create table #t2		      (codigo varchar(100), Id varchar(100),valor varchar(100), region varchar(100))
Create Table #Establecimiento (idEstablecimiento int, codigoUnico varchar(8), Departamento varchar(100))
--truncate table #Establecimiento
--select * from establecimiento where codigounico = '00004958'
if @tipo =1 
Begin
Insert into #Establecimiento
select w.idEstablecimiento, w.codigoUnico, dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto)
from  dbo.vwDatosEstablecimimiento w where 
w.codigoUnico not in ('00000001','00001516','00001896','00002091','00002289','00002316','00002864','00002888','00003265','00003299','00003543','00003853',
'00004317','00004318','00005534','00005947','00005987','00006104','00006206','00006207','00006212','00006215','00006220','00006615','00007633','00007638','00007686')
order by 3
End
if @tipo = 2
Begin
Insert into #Establecimiento
select distinct w.idEstablecimiento, w.codigoUnico, dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto)
from  dbo.vwDatosEstablecimimiento w where
w.codigoUnico in ('00000001','00001516','00001896','00002091','00002289','00002316','00002864','00002888','00003265','00003299','00003543','00003853',
'00004317','00004318','00005534','00005947','00005987','00006104','00006206','00006207','00006212','00006215','00006220','00006615','00007633','00007638','00007686')
order by 2
End
--
--BEGIN try
--select * from examen where idExamen in ('9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','C5F591F3-C858-42CA-8CC8-32B42972F13B','AC902142-398F-4FF3-8D29-B353329F73F4') 
/*
select * from examenanalito where idanalito = '658DD06A-9D49-4539-A43B-5B72354041EA'
select * from AnalitoOpcionResultado where idAnalitoOpcionResultado in ('2582','2641')
select *, Case When tipo = 'inputtext' then isNull(Value ,'')
		When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end
		FROM dbo.fNLS_ResultadosJson('[{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"658DD06A-9D49-4539-A43B-5B72354041EA","Value":"2582","IdOrdenExamen":"abfa5d01-3f76-4f95-906c-a04c2e128b43","IdOrdenResultadoAnalito":"47751f2b-c116-4976-9935-b287081c8408","Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"2656","IdOrdenExamen":"abfa5d01-3f76-4f95-906c-a04c2e128b43","IdOrdenResultadoAnalito":"47751f2b-c116-4976-9935-b287081c8408","Tipo":"combo","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2654","Value":"on","IdOrdenExamen":"abfa5d01-3f76-4f95-906c-a04c2e128b43","IdOrdenResultadoAnalito":"47751f2b-c116-4976-9935-b287081c8408","Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2655","Value":"on","IdOrdenExamen":"abfa5d01-3f76-4f95-906c-a04c2e128b43","IdOrdenResultadoAnalito":"47751f2b-c116-4976-9935-b287081c8408","Tipo":"checkbox","visible":0},{"AnalitoId":"658dd06a-9d49-4539-a43b-5b72354041ea","Id":"2672","Value":"30.0","IdOrdenExamen":"abfa5d01-3f76-4f95-906c-a04c2e128b43","IdOrdenResultadoAnalito":"47751f2b-c116-4976-9935-b287081c8408","Tipo":"inputtext","visible":0}]') where value not in ('on')


Declare @fecini date, @fecfin date

--
set @fecini = '31/10/2021'
set @fecfin = '06/11/2021'
*/
insert into #Covid
select distinct              
oe.idOrdenExamen,
--Case When oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F' Then
--		(SELECT  Case When tipo = 'inputtext' then isNull(Value ,'')
--			When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock) where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1) else '0' end 
--			FROM dbo.fNLS_ResultadosJson(ora.resultado) where id = '2641' and value not in ('on')) 
--	else 
	Case when ltrim(convResultado) like 'POSITIVO%' ThEN 'POSITIVO'
		 when ltrim(convResultado) like 'NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%POSITIVO   POSITIVO :' ThEN 'POSITIVO'
		 when ltrim(convResultado) like '%SARS-CoV-2 -  NEGATIVO%' ThEN 'NEGATIVO' 
		 when ltrim(convResultado) like '%SARS-CoV-2 -  POSITIVO%' ThEN 'POSITIVO' 
		 wHEN ltrim(convResultado) like '%SARSCoV2   NEGATIVO%' THEN 'NEGATIVO' 		 
		 wHEN ltrim(convResultado) like '%SARSCoV2   POSITIVO%' THEN 'POSITIVO' else convResultado end ,
 e.Departamento
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680  
inner join #Establecimiento e on o.idestablecimiento=e.idestablecimiento
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
where 
oe.estatusE = 11 
and
oe.idExamen in ('9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','C5F591F3-C858-42CA-8CC8-32B42972F13B','AC902142-398F-4FF3-8D29-B353329F73F4') 
and om.fechaColeccion >= @fecini  and om.fechaColeccion <= @fecfin
and o.estado > 0 and oe.estado > 0
----
--
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier,@Departamento varchar(100);
declare cCursor CURSOR
FOR
    SELECT Resultado,oe.idOrdenExamen,e.Departamento
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680       
	inner join #Establecimiento e on o.idestablecimiento=e.idestablecimiento
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	where oe.idExamen = '45AAEE5B-6719-402E-8C73-BC4F813A1F7F'  and estatusE = 11
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock)where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)	
	and om.fechaColeccion >= @fecini  and om.fechaColeccion <= @fecfin
	--and om.fechaColeccion >= '07/11/2021'  and om.fechaColeccion <= '13/11/2021'
	and o.estado > 0 and oe.estado > 0
	
	--and o.codigoOrden = '05735AAD016'
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@Departamento;
WHILE @@FETCH_STATUS = 0
    BEGIN try
	--truncate table #t2
		--select * from #t2
		--select * from ordenexamen where idOrdenExamen = '4E95EFB8-9766-4608-AC06-EC180983FE45'
		--select * from orden where idOrden = '4F6E185F-53FD-4E18-9B71-DD2F41690CB5'
		insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id),
		@Departamento
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado)
		where tipo = 'combo'
		and value != '2649'

        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@Departamento;
   END TRY  
	BEGIN CATCH  
		print 'Error Panel'
		print @idOrdenExamen
		select @Resultado, @idOrdenExamen,@Departamento;
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;

--truncate table #PanelVirus
--
--select * from #PanelVirus where VRS = 'POSITIVO'
insert into #PanelVirus
SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor],[region]
    FROM [dbo].[#t2] 
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Influenza A],
                                               [Influenza B],
                                               [VSR],
                                               [SARS-CoV-2])) AS PivotTable;
--
--
truncate table #t2
DECLARE @Resultado1 varchar(max),@idOrdenExamen1 uniqueidentifier,@Departamento1 varchar(100);
declare cCursor1 CURSOR
FOR
    SELECT Resultado,ora.idOrdenExamen,e.Departamento
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680       
	inner join #Establecimiento e on o.idestablecimiento=e.idestablecimiento
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen	
	where oe.idExamen in( 
	'6C8FAA0F-0B4A-4ECB-8E07-5C45BD2B44B6','BE70AB1D-5E7D-4525-BF6E-7B535197A1A2','C134570E-31BC-4700-98A3-92D3809B8A3B','14156603-651B-45BF-B220-C47145EFACF5','46C780E0-81E8-43D1-9219-9F33FCB4EB67')
	and oe.estatusE = 11
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	and om.fechaColeccion >= @fecini  
	and om.fechaColeccion <= @fecfin
	and o.estado > 0 and oe.estado > 0
	
OPEN cCursor1;
FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrdenExamen1,@Departamento1;
WHILE @@FETCH_STATUS = 0
    BEGIN try
      insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id),
		@Departamento1
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado1)
		where tipo = 'combo'
		and value != '2649'

        FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrdenExamen1,@Departamento1;
     END TRY  
		BEGIN CATCH  
		print 'Error #VSRMTP'
			  print @idOrdenExamen1
			  FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrdenExamen1,@Departamento1;
		END CATCH
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor1;
DEALLOCATE cCursor1;

insert into #VSRMTP
SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor],[region]
    FROM [dbo].[#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Identificacion del ARN del Virus Sincitial Respiratorios],
                                            [Identificacion del ARN del Metapneumovirus],
                                            [Identificacion del ARN de Rinovirus])) AS PivotTable;
--select * from #VSRMTP
---

truncate table #t2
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
	and om.fechaColeccion >= @fecini  and om.fechaColeccion <= @fecfin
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
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Virus de Influenza A],[Virus de Influenza B],
[Identificación del ARN del Virus de Influenza B (FLU B Linaje VICTORIA)],
[Identificación del ARN del Virus de Influenza B (FLU B Linaje YAMAGATA)],
[Identificación del ARN del Virus de Influenza A subtipos (A H3N2)],
[Identificación del ARN del Virus de Influenza A subtipos (A/H1N1)])) AS PivotTable;
----

 /**/
 Select 
(Select

(SELECT (select count(1)  from #PanelVirus where InfluA = 'NEGATIVO')+
		(select count(1)  from #PanelVirus where InfluB = 'NEGATIVO')+
		(select count(1)  from #PanelVirus where SARS   = 'NEGATIVO')+
		(select count(1)  from #PanelVirus where VRS    = 'NEGATIVO')
)+
(Select (SELECT count(1) from #VSRMTP where VSR  = 'NEGATIVO')+
		(SELECT count(1) from #VSRMTP where Meta = 'NEGATIVO')+
		(SELECT count(1) from #VSRMTP where RINO = 'NEGATIVO')
)+
(Select 
		(SELECT count(1) from #InfluenzaAB where InfluA = 'NEGATIVO')+
		(SELECT count(1) from #InfluenzaAB where Influb = 'NEGATIVO')+
		(SELECT count(1) from #InfluenzaAB where victoria = 'NEGATIVO')+
		(SELECT count(1) from #InfluenzaAB where yamagata = 'NEGATIVO')+
		(SELECT count(1) from #InfluenzaAB where A_H3N2 = 'NEGATIVO')+
		(SELECT count(1) from #InfluenzaAB where A_H1N1 = 'NEGATIVO'))
) NegativoGeneral,
(select Count(1) from #PanelVirus where InfluA = 'POSITIVO')  PosInfluA,
(select Count(1) from #PanelVirus where InfluB = 'POSITIVO')  PosInfluB,
--
(SELECT count(1) from #InfluenzaAB where InfluA = 'POSITIVO') PosInfluA,
(SELECT count(1) from #InfluenzaAB where Influb = 'POSITIVO') POsInfluB,
(select Count(1) from #InfluenzaAB where victoria = 'POSITIVO')  PosVictoria,
(select Count(1) from #InfluenzaAB where yamagata = 'POSITIVO')  PosYamagata,
(select Count(1) from #InfluenzaAB where A_H3N2 = 'POSITIVO')  PosH3N2,
(select Count(1) from #InfluenzaAB where A_H1N1 = 'POSITIVO')  PosH1N1,
--
(select 
(select count(1)  from #PanelVirus where VRS = 'POSITIVO')+
(select count(1)  from #VSRMTP where VSR = 'POSITIVO')) PositivoVSR,
--
(select count(1)   from #VSRMTP where Meta = 'POSITIVO') PositivoMeta,
(select count(1)  from #VSRMTP where Rino = 'POSITIVO') PositivoRino ,
--
(Select 
(select count(1)  from #PanelVirus where SARS = 'NEGATIVO')+
(select count(1)  from #Covid where  Resultado= 'NEGATIVO')) SarsNegativo,

(Select 
(select count(1)  from #PanelVirus where SARS = 'POSITIVO')+
(select count(1)  from #Covid where  Resultado= 'POSITIVO')) SarsPositivo
--
SELECT ISNULL(AMAZONAS,0) AMAZONAS,ISNULL(ANCASH,0) ANCASH,ISNULL(APURIMAC,0) APURIMAC,ISNULL(AREQUIPA,0) AREQUIPA,ISNULL(AYACUCHO,0) AYACUCHO,ISNULL(CAJAMARCA,0) CAJAMARCA,ISNULL(CALLAO,0) CALLAO,
ISNULL(CUSCO,0) CUSCO,ISNULL(HUANCAVELICA,0) HUANCAVELICA,ISNULL(HUANUCO,0) HUANUCO,ISNULL(ICA,0) ICA,ISNULL(JUNIN,0) JUNIN,ISnULL([LA LIBERTAD],0) LIBERTAD,ISNULL(LAMBAYEQUE,0) LAMBAYEQUE,
ISNULL(LIMA,0) LIMA,ISNULL(LORETO,0) LORETO,ISNULL([MADRE DE DIOS],0) MadreDios,ISNULL(MOQUEGUA,0) MOQUEGUA,ISNULL(PASCO,0) PASCO,ISNULL(PIURA,0) PIURA,ISNULL(PUNO,0) PIURA,
ISNULL([SAN MARTIN],0) SANMARTIN,ISNULL(TACNA,0) TACNA,ISNULL(TUMBES,0) TUMBES,ISNULL(UCAYALI,0) UCAYALI
FROM
(
    select sum(total) a,Region 
	from (Select count(1) total ,Region from #InfluenzaAB where A_H3N2 = 'POSITIVO' Or A_H1N1 = 'POSITIVO' or victoria = 'POSITIVO' or yamagata = 'POSITIVO'
	group by region) o group by Region
) AS Region PIVOT(MAX(a) FOR Region IN(AMAZONAS,ANCASH,APURIMAC,AREQUIPA,AYACUCHO,CAJAMARCA,CALLAO,CUSCO,HUANCAVELICA,HUANUCO,ICA,JUNIN,[LA LIBERTAD],LAMBAYEQUE,LIMA,LORETO,[MADRE DE DIOS],MOQUEGUA,
PASCO,PIURA,PUNO,[SAN MARTIN],TACNA,TUMBES,UCAYALI)) AS PivotTable;

--
select
ISNULL(AMAZONAS,0) AMAZONAS,ISNULL(ANCASH,0) ANCASH,ISNULL(APURIMAC,0) APURIMAC,ISNULL(AREQUIPA,0) AREQUIPA,ISNULL(AYACUCHO,0) AYACUCHO,ISNULL(CAJAMARCA,0) CAJAMARCA,ISNULL(CALLAO,0) CALLAO,
ISNULL(CUSCO,0) CUSCO,ISNULL(HUANCAVELICA,0) HUANCAVELICA,ISNULL(HUANUCO,0) HUANUCO,ISNULL(ICA,0) ICA,ISNULL(JUNIN,0) JUNIN,ISnULL([LA LIBERTAD],0) LIBERTAD,ISNULL(LAMBAYEQUE,0) LAMBAYEQUE,
ISNULL(LIMA,0) LIMA,ISNULL(LORETO,0) LORETO,ISNULL([MADRE DE DIOS],0) MadreDios,ISNULL(MOQUEGUA,0) MOQUEGUA,ISNULL(PASCO,0) PASCO,ISNULL(PIURA,0) PIURA,ISNULL(PUNO,0) PIURA,
ISNULL([SAN MARTIN],0) SANMARTIN,ISNULL(TACNA,0) TACNA,ISNULL(TUMBES,0) TUMBES,ISNULL(UCAYALI,0) UCAYALI
FROM
(
    select sum(total) a,Region 
	from (
			select '1' as r,count(1) TOTAL,Region 
			from #PanelVirus
			where VRS = 'POSITIVO'
			Group by Region
			UNION
			select '2' as r, count(1)TOTAL,Region 
			from #VSRMTP
			where VSR = 'POSITIVO'
			Group by Region) o
	 group by region
) AS Region PIVOT(MAX(a) FOR Region IN(AMAZONAS,ANCASH,APURIMAC,AREQUIPA,AYACUCHO,CAJAMARCA,CALLAO,CUSCO,HUANCAVELICA,HUANUCO,ICA,JUNIN,
[LA LIBERTAD],LAMBAYEQUE,LIMA,LORETO,[MADRE DE DIOS],MOQUEGUA,PASCO,PIURA,PUNO,[SAN MARTIN],TACNA,TUMBES,UCAYALI)) AS PivotTable1;


SELECT ISNULL(AMAZONAS,0) AMAZONAS,ISNULL(ANCASH,0) ANCASH,ISNULL(APURIMAC,0) APURIMAC,ISNULL(AREQUIPA,0) AREQUIPA,ISNULL(AYACUCHO,0) AYACUCHO,ISNULL(CAJAMARCA,0) CAJAMARCA,ISNULL(CALLAO,0) CALLAO,
ISNULL(CUSCO,0) CUSCO,ISNULL(HUANCAVELICA,0) HUANCAVELICA,ISNULL(HUANUCO,0) HUANUCO,ISNULL(ICA,0) ICA,ISNULL(JUNIN,0) JUNIN,ISnULL([LA LIBERTAD],0) LIBERTAD,ISNULL(LAMBAYEQUE,0) LAMBAYEQUE,
ISNULL(LIMA,0) LIMA,ISNULL(LORETO,0) LORETO,ISNULL([MADRE DE DIOS],0) MadreDios,ISNULL(MOQUEGUA,0) MOQUEGUA,ISNULL(PASCO,0) PASCO,ISNULL(PIURA,0) PIURA,ISNULL(PUNO,0) PIURA,
ISNULL([SAN MARTIN],0) SANMARTIN,ISNULL(TACNA,0) TACNA,ISNULL(TUMBES,0) TUMBES,ISNULL(UCAYALI,0) UCAYALI
FROM
(
    select sum(total) a,Region 
	from (
	select '1' as r, count(1)total ,REGION  from #PanelVirus where SARS = 'POSITIVO' group by Region
	union
	select '2' as r, count(1) total,REGION  from #Covid where  Resultado= 'POSITIVO' group by Region
	) o group by region
) AS Region PIVOT(MAX(a) FOR Region IN(AMAZONAS,ANCASH,APURIMAC,AREQUIPA,AYACUCHO,CAJAMARCA,CALLAO,CUSCO,HUANCAVELICA,HUANUCO,ICA,JUNIN,[LA LIBERTAD],LAMBAYEQUE,LIMA,LORETO,[MADRE DE DIOS],MOQUEGUA,
PASCO,PIURA,PUNO,[SAN MARTIN],TACNA,TUMBES,UCAYALI)) AS PivotTable;

-- NEGATIVO POR REGION
--SELECT ISNULL(AMAZONAS,0) AMAZONAS,ISNULL(ANCASH,0) ANCASH,ISNULL(APURIMAC,0) APURIMAC,ISNULL(AREQUIPA,0) AREQUIPA,ISNULL(AYACUCHO,0) AYACUCHO,ISNULL(CAJAMARCA,0) CAJAMARCA,ISNULL(CALLAO,0) CALLAO,
--ISNULL(CUSCO,0) CUSCO,ISNULL(HUANCAVELICA,0) HUANCAVELICA,ISNULL(HUANUCO,0) HUANUCO,ISNULL(ICA,0) ICA,ISNULL(JUNIN,0) JUNIN,ISnULL([LA LIBERTAD],0) LIBERTAD,ISNULL(LAMBAYEQUE,0) LAMBAYEQUE,
--ISNULL(LIMA,0) LIMA,ISNULL(LORETO,0) LORETO,ISNULL([MADRE DE DIOS],0) MadreDios,ISNULL(MOQUEGUA,0) MOQUEGUA,ISNULL(PASCO,0) PASCO,ISNULL(PIURA,0) PIURA,ISNULL(PUNO,0) PIURA,
--ISNULL([SAN MARTIN],0) SANMARTIN,ISNULL(TACNA,0) TACNA,ISNULL(TUMBES,0) TUMBES,ISNULL(UCAYALI,0) UCAYALI
--FROM
--(
--    select sum(total) a,Region 
--	from (
--	select '1' as r, count(1)total ,REGION  from #PanelVirus where SARS = 'NEGATIVO' group by Region
--	union
--	select '2' as r, count(1) total,REGION  from #Covid where  Resultado= 'NEGATIVO' group by Region
--	) o group by region
--) AS Region PIVOT(MAX(a) FOR Region IN(AMAZONAS,ANCASH,APURIMAC,AREQUIPA,AYACUCHO,CAJAMARCA,CALLAO,CUSCO,HUANCAVELICA,HUANUCO,ICA,JUNIN,[LA LIBERTAD],LAMBAYEQUE,LIMA,LORETO,[MADRE DE DIOS],MOQUEGUA,
--PASCO,PIURA,PUNO,[SAN MARTIN],TACNA,TUMBES,UCAYALI)) AS PivotTable;

drop table #PanelVirus
drop table #VSRMTP
drop table #InfluenzaAB
drop table #Covid
drop table #t2
drop table #Establecimiento

/*
select * from #PanelVirus where InfluA = 'POSITIVO' or InfluB = 'POSITIVO'
SELECT * from OrdenExamen where idOrdenExamen in (
'90f5b678-5314-4cca-9aef-88fddc2990d9',
'92edde99-caf5-4fc5-9468-d4125ac53e40',
'93d04bc7-3696-412c-9426-c5b16e10d37b')

select * from Establecimiento where nombre like '%DIRIS LIMA%'
select * from orden where idorden = 'A92C6D5C-96D2-4D97-ACEE-CC7927B9AC1A'
--
select  count(1)total ,REGION  from #PanelVirus where SARS = 'POSITIVO' group by Region
select  count(1)total ,REGION  from #Covid where Resultado= 'POSITIVO' group by Region
select * from #PanelVirus order by 

select * from #PanelVirus where codigo= '941519D1-7B2A-4180-A529-ED269CDA740B'

    SELECT [Codigo],
           [Id],
           [valor],[region]
    FROM [dbo].[#t2]
	where codigo = '941519D1-7B2A-4180-A529-ED269CDA740B'

96647
SELECT 24684+
24684+
22890+
24389


*/

