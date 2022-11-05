Use Netlab_Nuevo

create table #InfluenzaAB (codigo varchar(100), InfluA varchar(20),InfluB varchar(20), victoria varchar(20),yamagata varchar(20), A_H3N2 varchar(20), A_H1N1 varchar(20))
create table #VSRMTP      (codigo varchar(100), VSR varchar(100),Meta varchar(100),Rino varchar(100))
create table #Adenovirus  (codigo varchar(100), Resultado varchar(100))


/*
--  
select * from Examen
where idExamen in(
'6C8FAA0F-0B4A-4ECB-8E07-5C45BD2B44B6',
'BE70AB1D-5E7D-4525-BF6E-7B535197A1A2',
'C134570E-31BC-4700-98A3-92D3809B8A3B',
'46C780E0-81E8-43D1-9219-9F33FCB4EB67',
'14156603-651B-45BF-B220-C47145EFACF5',
'44D0E47B-813D-4A9C-82EF-33BDE1CC5761',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8',
'9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4',
'EEF230B2-7BF7-4A62-B078-8A6CBC28207C',
'25E18DB1-11CA-4A3C-B93E-DAF60156846E',
'16979B20-6F1D-4649-8452-0D91D887FCC9',
'46C6BEDC-7602-4AA1-9DBC-2B09D04AB5F1',
'8CA97C20-09F5-46D9-897D-9B609626FE82',
'95E284CE-5469-4C6E-9C8A-D273EA16B305',
'46E4A9A9-ACFD-4033-AAC9-F269AC74D349')
--select * from OrdenResultadoAnalito where idOrdenExamen = '997012AD-4795-4305-A203-9305A3FE69F4'
--Update OrdenResultadoAnalito set Resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0Jccf271485a","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"checkbox"}]'
--where idOrdenExamen = '997012AD-4795-4305-A203-9305A3FE69F4'

select * from examen where idExamen in('44D0E47B-813D-4A9C-82EF-33BDE1CC5761','46C780E0-81E8-43D1-9219-9F33FCB4EB67','46E4A9A9-ACFD-4033-AAC9-F269AC74D349',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E')
select * from examen where descripcion like '%RT-PCR EN TIEMPO REAL PARA EL DIAGNOSTICO PARA ADENOVIRUS A PARTIR%'
RT-PCR en tiempo real para VSR, MPVH, RHV a partir de:
6C8FAA0F-0B4A-4ECB-8E07-5C45BD2B44B6
BE70AB1D-5E7D-4525-BF6E-7B535197A1A2
C134570E-31BC-4700-98A3-92D3809B8A3B
46C780E0-81E8-43D1-9219-9F33FCB4EB67
14156603-651B-45BF-B220-C47145EFACF5

RT-PCR EN TIEMPO REAL PARA LA DETECCION DE VIRUS DE INFLUENZA:
44D0E47B-813D-4A9C-82EF-33BDE1CC5761
BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8
9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4
EEF230B2-7BF7-4A62-B078-8A6CBC28207C
25E18DB1-11CA-4A3C-B93E-DAF60156846E

RT-PCR EN TIEMPO REAL PARA EL DIAGNOSTICO PARA ADENOVIRUS A PARTIR DE :
16979B20-6F1D-4649-8452-0D91D887FCC9
46C6BEDC-7602-4AA1-9DBC-2B09D04AB5F1
8CA97C20-09F5-46D9-897D-9B609626FE82
95E284CE-5469-4C6E-9C8A-D273EA16B305
46E4A9A9-ACFD-4033-AAC9-F269AC74D349


PANEL DE ARN VIRUS RESPIRATORIOS EN ASPIRADO BRONCO ALVEOLAR POR MULTIPLEXACIÓN EN TIEMPO REAL RT-PCR
PANEL DE ARN VIRUS RESPIRATORIOS EN ASPIRADO TRAQUEAL  POR RT-PCR MULTIPLEX EN TIEMPO REAL
*/
create table #t2 (codigo varchar(100), Id varchar(100),valor varchar(100))
--
--  
Insert into #Adenovirus
select distinct              
oe.idOrdenExamen,om.fechacoleccion,
Replace(RTrim(LTrim(ora.convResultado)),'-','') Resultado
from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680   
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where oe.idExamen in ('16979B20-6F1D-4649-8452-0D91D887FCC9','46C6BEDC-7602-4AA1-9DBC-2B09D04AB5F1','8CA97C20-09F5-46D9-897D-9B609626FE82','95E284CE-5469-4C6E-9C8A-D273EA16B305','46E4A9A9-ACFD-4033-AAC9-F269AC74D349')
	and oe.estatusE = 11
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and om.fechaColeccion >= @fecini  and om.fechaColeccion <= @fecfin
	and o.estado > 0 and oe.estado > 0
--declare @tres table(id varchar(max))
--insert into @tres
--SELECT Resultado
--	from OrdenResultadoAnalito ora
--	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen in('44D0E47B-813D-4A9C-82EF-33BDE1CC5761',
--'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E') and estatusE = 11)
-- and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)	

--select * from @tres
--select * from opcionResultadoanalito where idAnalito = '261AE6DF-A10D-4473-B8A1-A66D67C76BE6'
--select * from AnalitoOpcionResultado where idAnalito = '261AE6DF-A10D-4473-B8A1-A66D67C76BE6'
--select * 
--from 
--DBO.fNLS_ResultadosJson('[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"0712ca55-8ee7-488c-a314-8bec653c7dc5","IdOrdenResultadoAnalito":"ad88a802-0ec6-47b4-b9ac-9e526d2f6858","Tipo":"combo","visible":0},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2472","IdOrdenExamen":"0712ca55-8ee7-488c-a314-8bec653c7dc5","IdOrdenResultadoAnalito":"ad88a802-0ec6-47b4-b9ac-9e526d2f6858","Tipo":"combo","visible":0},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2474","Value":"2481","IdOrdenExamen":"0712ca55-8ee7-488c-a314-8bec653c7dc5","IdOrdenResultadoAnalito":"ad88a802-0ec6-47b4-b9ac-9e526d2f6858","Tipo":"combo","visible":0},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"0712ca55-8ee7-488c-a314-8bec653c7dc5","IdOrdenResultadoAnalito":"ad88a802-0ec6-47b4-b9ac-9e526d2f6858","Tipo":"combo","visible":0},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"0712ca55-8ee7-488c-a314-8bec653c7dc5","IdOrdenResultadoAnalito":"ad88a802-0ec6-47b4-b9ac-9e526d2f6858","Tipo":"checkbox","visible":0},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2474","Value":"on","IdOrdenExamen":"0712ca55-8ee7-488c-a314-8bec653c7dc5","IdOrdenResultadoAnalito":"ad88a802-0ec6-47b4-b9ac-9e526d2f6858","Tipo":"checkbox","visible":0},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"0712ca55-8ee7-488c-a314-8bec653c7dc5","IdOrdenResultadoAnalito":"ad88a802-0ec6-47b4-b9ac-9e526d2f6858","Tipo":"checkbox","visible":0}]')
--where tipo = 'combo'
--and value != '2649'
--select * from orden where codigoOrden = '00224AAA282'
--select * from ordenexamen where idorden = '11D711AD-7D12-4446-845A-18873E86D6E9'
 --Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  POSITIVO -  Identificación del ARN del Virus de Influenza A subtipos (A H3N2) -  POSITIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO - 
TRUNCATE TABLE #t2
--Influenza A y B
DECLARE @Resultado2 varchar(max),@idOrdenExamen2 uniqueidentifier;
declare cCursor2 CURSOR
FOR
    SELECT Resultado,idOrdenExamen--, convresultado
	from OrdenResultadoAnalito ora with (nolock)
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen  with (nolock) where idExamen in('44D0E47B-813D-4A9C-82EF-33BDE1CC5761',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8','9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4','EEF230B2-7BF7-4A62-B078-8A6CBC28207C','25E18DB1-11CA-4A3C-B93E-DAF60156846E')	and estatusE = 11)
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and ora.idOrdenExamen = '0712CA55-8EE7-488C-A314-8BEC653C7DC5'
OPEN cCursor2;
FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2;
WHILE @@FETCH_STATUS = 0
    BEGIN
		BEGIN TRY
			insert into #t2
			SELECT codigo = IdOrdenExamen,
			Id = (select glosa from AnalitoOpcionResultado with (nolock) where convert(varchar(100),idAnalitoOpcionResultado)  = id),
			Value = (select glosa from AnalitoOpcionResultado with (nolock) where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)
			FROM 
			DBO.fNLS_ResultadosJson(@Resultado2)
			where tipo = 'combo'
			and value != '2649'
		END TRY  
		BEGIN CATCH  
			  print @idOrdenExamen2
        FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2;
		END CATCH  
        FETCH NEXT FROM cCursor2 INTO @Resultado2, @idOrdenExamen2;
    END;
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor2;
DEALLOCATE cCursor2;

insert into #InfluenzaAB

SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor]
    FROM [dbo].[#t2] where [Id] is not null
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( 
[Virus de Influenza A],
[Virus de Influenza B],
[Identificación del ARN del Virus de Influenza B (FLU B Linaje VICTORIA)],
[Identificación del ARN del Virus de Influenza B (FLU B Linaje YAMAGATA)],
[Identificación del ARN del Virus de Influenza A subtipos (A H3N2)],
[Identificación del ARN del Virus de Influenza A subtipos (A/H1N1)])) AS PivotTable;
TRUNCATE TABLE #t2
---
--VSR
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier;
declare cCursor CURSOR
FOR
    SELECT Resultado,idOrdenExamen
	from OrdenResultadoAnalito ora
	where ora.idOrdenExamen in 
    (select idOrdenExamen from OrdenExamen with (nolock) where idExamen in('6C8FAA0F-0B4A-4ECB-8E07-5C45BD2B44B6','BE70AB1D-5E7D-4525-BF6E-7B535197A1A2','C134570E-31BC-4700-98A3-92D3809B8A3B','46C780E0-81E8-43D1-9219-9F33FCB4EB67','14156603-651B-45BF-B220-C47145EFACF5')
	and estatusE = 11)
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen;
WHILE @@FETCH_STATUS = 0
    BEGIN
      insert into #t2
		SELECT codigo = IdOrdenExamen,
		Id = (select glosa from AnalitoOpcionResultado with (nolock) where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		Value = (select glosa from AnalitoOpcionResultado with (nolock) where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)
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
--
insert into #VSRMTP
SELECT *
FROM
(
    SELECT [Codigo],
           [Id],
           [valor]
    FROM [dbo].[#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Identificacion del ARN del Virus Sincitial Respiratorios],[Identificacion del ARN del Metapneumovirus],[Identificacion del ARN de Rinovirus])) AS PivotTable;

/*
Datos?idCategoria=165&idEnfermedad=1005680
select * from datocategoriadato  where idCategoriaDato = 165
select * from dato where idDAto in (select idDato from datocategoriadato  where idCategoriaDato = 165)
@idOrden uniqueidentifier,
	@idDato  int,
	@idEnfermedad int,
	@idCategoriaDato int
*/




--Declare @fecini date, @fecfin date

--set @fecini = '01/01/2019'
--set @fecfin = '31/12/2022'
--
select distinct    
dbo.FUN_CALCULAR_EDAD_MESES(p.fechaNacimiento,om.fechaColeccion) edad,
(cast(datediff(dd,p.fechaNacimiento,om.fechaColeccion) / 365.25 as int)) edad2,  
p.fechaNacimiento ,
Case When p.genero = 1 Then 'MASCULINO' else 'FEMENINO' end Sexo,
mc.codificacion,
dbo.fNLS_DevuelveValorDatoClinico(o.idOrden,527,oe.idEnfermedad,165) FechaInicioSintomas,
convert(varchar(10),om.fechaColeccion,103) fechacoleccion,
convert(varchar(10),oe.fechavalidado,103) FechaResultado,
UbigeoEstablecimientoOrigen.nombre EstablecimientoSalud,
UbigeoEstablecimientoOrigen.Departamento Departamento,           
UbigeoEstablecimientoOrigen.Provincia    Provincia,           
UbigeoEstablecimientoOrigen.Distrito     Distrito,
ex.nombre Examen,
Adeno = pnlVirus.Resultado,
vsr.Meta,
vsr.Rino,
vsr.VSR,
influAB.InfluA,
influAB.InfluB,
influAB.victoria,
influAB.yamagata,
influAB.A_H3N2,
influAB.A_H1N1
from Orden o (nolock)          
inner join paciente p (nolock) on o.idPaciente = p.idPaciente
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  
inner join examen ex (nolock) on oe.idExamen = ex.idExamen
left join #Adenovirus pnlVirus (nolock) on oe.idOrdenExamen =   pnlVirus.codigo
left join #VSRMTP vsr (nolock) on oe.idOrdenExamen =   vsr.codigo
left join #InfluenzaAB influAB (nolock) on oe.idOrdenExamen = influAB.codigo 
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
inner join MuestraCodificacion mc (nolock) on om.idmuestracod = mc.idMuestraCod
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra      
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial            
and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus != 5 
where 
oe.estatusE = 11  
and oe.idEnfermedad = 1005680 
AND oe.idExamen in (
'6C8FAA0F-0B4A-4ECB-8E07-5C45BD2B44B6',
'BE70AB1D-5E7D-4525-BF6E-7B535197A1A2',
'C134570E-31BC-4700-98A3-92D3809B8A3B',
'46C780E0-81E8-43D1-9219-9F33FCB4EB67',
'14156603-651B-45BF-B220-C47145EFACF5',
'44D0E47B-813D-4A9C-82EF-33BDE1CC5761',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8',
'9A0F4824-BFC5-4A7D-98A6-7C5C018B8DA4',
'EEF230B2-7BF7-4A62-B078-8A6CBC28207C',
'25E18DB1-11CA-4A3C-B93E-DAF60156846E',
'16979B20-6F1D-4649-8452-0D91D887FCC9',
'46C6BEDC-7602-4AA1-9DBC-2B09D04AB5F1',
'8CA97C20-09F5-46D9-897D-9B609626FE82',
'95E284CE-5469-4C6E-9C8A-D273EA16B305',
'46E4A9A9-ACFD-4033-AAC9-F269AC74D349')
and om.fechaColeccion >= @fecini -- and om.fechaColeccion <= @fecfin 
and o.estado > 0 and oe.estado > 0	
order by ex.nombre
--
drop table #InfluenzaAB
drop table #t2
drop table #Adenovirus
drop table #VSRMTP
---
select * from #InfluenzaAB
select * from #Adenovirus
select * from #VSRMTP