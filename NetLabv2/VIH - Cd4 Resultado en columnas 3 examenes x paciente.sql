/*
select * from examen where nombre like '%carga viral%'

select * from examenanalito where idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
select * from Ordenexamen where idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
select * from OrdenResultadoAnalito where idOrdenExamen in(select idOrdenExamen from Ordenexamen where idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2')
select * from AnalitoOpcionResultado  where idanalito = 'C8EF896A-191E-46CD-A8EB-F75D928CD279' and estado = 1

SELECT  codigo = Upper(IdOrdenExamen),
		Id     = IsNull((select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Resultado'),
		Value  = Case When tipo = 'inputtext' then Value 
					  When tipo = 'combo' then (select glosa from AnalitoOpcionResultado where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
FROM dbo.fNLS_ResultadosJson('[{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Value":"2464","IdOrdenExamen":"8979712e-fcdd-46c5-8d83-00025ff1c62c","IdOrdenResultadoAnalito":"e2d397b9-4908-4a9b-97dc-e7bc09326954","Tipo":"combo","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1616","Value":"35","IdOrdenExamen":"8979712e-fcdd-46c5-8d83-00025ff1c62c","IdOrdenResultadoAnalito":"e2d397b9-4908-4a9b-97dc-e7bc09326954","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1617","Value":"714","IdOrdenExamen":"8979712e-fcdd-46c5-8d83-00025ff1c62c","IdOrdenResultadoAnalito":"e2d397b9-4908-4a9b-97dc-e7bc09326954","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1618","Value":"755","IdOrdenExamen":"8979712e-fcdd-46c5-8d83-00025ff1c62c","IdOrdenResultadoAnalito":"e2d397b9-4908-4a9b-97dc-e7bc09326954","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1619","Value":"0.05","IdOrdenExamen":"8979712e-fcdd-46c5-8d83-00025ff1c62c","IdOrdenResultadoAnalito":"e2d397b9-4908-4a9b-97dc-e7bc09326954","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1620","Value":"0.05","IdOrdenExamen":"8979712e-fcdd-46c5-8d83-00025ff1c62c","IdOrdenResultadoAnalito":"e2d397b9-4908-4a9b-97dc-e7bc09326954","Tipo":"inputtext","visible":0},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1621","Value":"0.95","IdOrdenExamen":"8979712e-fcdd-46c5-8d83-00025ff1c62c","IdOrdenResultadoAnalito":"e2d397b9-4908-4a9b-97dc-e7bc09326954","Tipo":"inputtext","visible":0}]') 
where Tipo in ('combo','inputtext')
 Determinación de Concentración de Linfocitos -  CD4 celulas/ul. : 13 -  CD8 celulas/ul. : 1382 -  CD3 celulas/ul. : 1399 -  CD4/CD8 : 0.01 -  CD4/CD3 : 0.01 -  CD8/CD3 : 0.99 - 


 SELECT oe.*
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  --and oe.idEnfermedad = 1005680       
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'  and estatusE = 11)
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	and Year(o.fechaRegistro) = 2020
	and o.idpaciente = '2A59F586-6CD9-4EE6-B836-0033FFEBD989'
	and o.estado > 0 and oe.estado > 0
order by 1
69682
select count(1) from cd4

select count(1)--, o.idPaciente
from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden             
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' )
and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
and Year(o.fechaRegistro) = 2022
and o.estado > 0 and oe.estado > 0
and oe.estatusE= 11
and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' 
Group by o.idPaciente
order by 1


select distinct o.codigoOrden,
p.nombres + ' ' + p.apellidoPaterno + ' ' + p.apellidoMaterno,

--ora.convResultado,oe.fechavalidado,
--ora.*,
oe.* 
from Orden o (nolock)          
inner join paciente p (nolock) on o.idpaciente = p.idPAciente
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  --and oe.idEnfermedad = 1005680       
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen where idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2' )
and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
and Year(o.fechaRegistro) = 2021
and o.estado > 0 and oe.estado > 0
and oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
and oe.estatusE= 11 
and o.IdPaciente in ('BEAF7E0B-6EC0-4728-A325-A9EE4E80ADAB')
	

	,'CDAC57D8-BBE0-46EC-A0BB-3A3CF767635B')
*/



--declare  @fecini datetime = convert(date,getdate()-38)
--
create table #t2   (paciente uniqueidentifier, codigo varchar(100), Id varchar(100),valor varchar(100))
create table CD4  (codigo varchar(100), idPaciente uniqueidentifier , [Resultado] varchar(100),
																	   [CD4 celulas/ul.] varchar(100),
																	   [CD8 celulas/ul.] varchar(100),
																	   [CD3 celulas/ul.] varchar(100),
																	   [CD4/CD8] varchar(100),
																	   [CD4/CD3] varchar(100),
																	   [CD8/CD3] varchar(100)) 
create table CV   (codigo varchar(100), idPaciente uniqueidentifier , [Resultado] varchar(100),
																	   [Copias ARN (cp/mL)] varchar(100),
																	   [Copias ARN (log 10)] varchar(100), flag int) 
create table #paciente1  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200),
cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(8),eess varchar(200),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	  [CD4] varchar(100),
																	   [CD8] varchar(100),
																	   [CD3] varchar(100),
																	   [CD4_CD8] varchar(100),
																	   [CD4_CD3] varchar(100),
																	   [CD8_CD3] varchar(100)
																	   )
create table #paciente2  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(8),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [CD4] varchar(100),
																	   [CD8] varchar(100),
																	   [CD3] varchar(100),
																	   [CD4_CD8] varchar(100),
																	   [CD4_CD3] varchar(100),
																	   [CD8_CD3] varchar(100))
create table #paciente3  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(100),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [CD4] varchar(100),
																	   [CD8] varchar(100),
																	   [CD3] varchar(100),
																	   [CD4_CD8] varchar(100),
																	   [CD4_CD3] varchar(100),
																	   [CD8_CD3] varchar(100))

create table #paciente4  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(100),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [CD4] varchar(100),
																	   [CD8] varchar(100),
																	   [CD3] varchar(100),
																	   [CD4_CD8] varchar(100),
																	   [CD4_CD3] varchar(100),
																	   [CD8_CD3] varchar(100))
--	
--CV select * from #pacienteCV1
create table #pacienteCV1  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200),
cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(8),eess varchar(200),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	  [Copias_ARN] varchar(30),
																	   [Copias_ARN_Log] varchar(30))
create table #pacienteCV2  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(8),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [Copias_ARN] varchar(30),
																	   [Copias_ARN_Log] varchar(30))
create table #pacienteCV3  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(100),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [Copias_ARN] varchar(30),
																	   [Copias_ARN_Log] varchar(30))

create table #pacienteCV4  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(100),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [Copias_ARN] varchar(30),
																	   [Copias_ARN_Log] varchar(30))

																	   
create table #pacienteCV5  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(100),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [Copias_ARN] varchar(30),
																	   [Copias_ARN_Log] varchar(30))


create table #pacienteCV6  (codigo varchar(100), idPaciente uniqueidentifier , EstadoResultado varchar(50),CriterioRechazo varchar(200), cod_muestra varchar(20),dep_eess varchar(100),prov_eess varchar(100),dist_eess varchar(100),sec_eess varchar(100),subsec_eess varchar(100),
diresa_eess varchar(100),red_eess varchar(100),mred_eess varchar(100),ipress_eess varchar(100),eess varchar(100),
lat varchar(50),long varchar(50),dep_dest varchar(100),prov_dest varchar(100),dist_dest varchar(100),diresa_dest varchar(100),
red_dest varchar(100),mred_dest varchar(100),ant_sex varchar(100),con_esp varchar(100),id_gen varchar(100),mot_not varchar(100),
vias_trans varchar(100),tipo_mx varchar(100),fe_colec datetime,fe_rom datetime,fe_val datetime,[Resultado] varchar(100),
																	   [Copias_ARN] varchar(30),
																	   [Copias_ARN_Log] varchar(30))

/*
select * from ordenresultadoanalito WHERE resultado like '%null%'
--SELECT * FROM ORDENEXAMEN WHERE IDORDENEXAMEN = 'BA5EB4D4-8F63-41F7-B6EA-D0416DF8F338'
--select * from ordenresultadoanalito WHERE IDORDENEXAMEN = 'BA5EB4D4-8F63-41F7-B6EA-D0416DF8F338'
Update ordenresultadoanalito set resultado = replace(resultado,'null','') WHERE idOrdenResultadoAnalito in (
'76FE5065-4CEB-4624-93AF-811E3FE5F8A4',
'9902912C-C4A5-4343-919F-3093429F220A')

select * from ordenresultadoanalito WHERE idOrdenExamen in ('BA5EB4D4-8F63-41F7-B6EA-D0416DF8F338','BA5EB4D4-8F63-41F7-B6EA-D0416DF8F338','129D2CFB-7096-467B-B494-D589737F0785')

Update OrdenResultadoAnalito set resultado = 
'[{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"C8EF896A-191E-46CD-A8EB-F75D928CD279","Value":"2318","IdOrdenExamen":"ba5eb4d4-8f63-41f7-b6ea-d0416df8f338","IdOrdenResultadoAnalito":"76fe5065-4ceb-4624-93af-811e3fe5f8a4","Tipo":"combo","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2466","Value":"","IdOrdenExamen":"ba5eb4d4-8f63-41f7-b6ea-d0416df8f338","IdOrdenResultadoAnalito":"76fe5065-4ceb-4624-93af-811e3fe5f8a4","Tipo":"inputtext","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2467","Value":"","IdOrdenExamen":"ba5eb4d4-8f63-41f7-b6ea-d0416df8f338","IdOrdenResultadoAnalito":"76fe5065-4ceb-4624-93af-811e3fe5f8a4","Tipo":"inputtext","Visible":"1"}]' where idOrdenExamen = 'BA5EB4D4-8F63-41F7-B6EA-D0416DF8F338'

Update OrdenResultadoAnalito set resultado = 
'[{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"C8EF896A-191E-46CD-A8EB-F75D928CD279","Value":"2318","IdOrdenExamen":"129d2cfb-7096-467b-b494-d589737f0785","IdOrdenResultadoAnalito":"9902912c-c4a5-4343-919f-3093429f220a","Tipo":"combo","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2466","Value":"","IdOrdenExamen":"129d2cfb-7096-467b-b494-d589737f0785","IdOrdenResultadoAnalito":"9902912c-c4a5-4343-919f-3093429f220a","Tipo":"inputtext","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2467","Value":"","IdOrdenExamen":"129d2cfb-7096-467b-b494-d589737f0785","IdOrdenResultadoAnalito":"9902912c-c4a5-4343-919f-3093429f220a","Tipo":"inputtext","Visible":"1"}]' where idOrdenExamen = '129D2CFB-7096-467B-B494-D589737F0785'


[{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"C8EF896A-191E-46CD-A8EB-F75D928CD279","Value":"2318","IdOrdenExamen":"129d2cfb-7096-467b-b494-d589737f0785","IdOrdenResultadoAnalito":"9902912c-c4a5-4343-919f-3093429f220a","Tipo":"combo","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2466","Value":"","IdOrdenExamen":"129d2cfb-7096-467b-b494-d589737f0785","IdOrdenResultadoAnalito":"9902912c-c4a5-4343-919f-3093429f220a","Tipo":"inputtext","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2467","Value":"","IdOrdenExamen":"129d2cfb-7096-467b-b494-d589737f0785","IdOrdenResultadoAnalito":"9902912c-c4a5-4343-919f-3093429f220a","Tipo":"inputtext","Visible":"1"}]

[{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Value":"2464","IdOrdenExamen":"386cacc0-11b5-4b8b-9293-114aa9629de0","IdOrdenResultadoAnalito":"fa3de54c-6a91-475d-a639-148e6ec4ebb3","Tipo":"combo"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1616","Value":"435","IdOrdenExamen":"386cacc0-11b5-4b8b-9293-114aa9629de0","IdOrdenResultadoAnalito":"fa3de54c-6a91-475d-a639-148e6ec4ebb3","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1617","Value":"848","IdOrdenExamen":"386cacc0-11b5-4b8b-9293-114aa9629de0","IdOrdenResultadoAnalito":"fa3de54c-6a91-475d-a639-148e6ec4ebb3","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1618","Value":"1300","IdOrdenExamen":"386cacc0-11b5-4b8b-9293-114aa9629de0","IdOrdenResultadoAnalito":"fa3de54c-6a91-475d-a639-148e6ec4ebb3","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1619","Value":"0.51","IdOrdenExamen":"386cacc0-11b5-4b8b-9293-114aa9629de0","IdOrdenResultadoAnalito":"fa3de54c-6a91-475d-a639-148e6ec4ebb3","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1620","Value":"0.33","IdOrdenExamen":"386cacc0-11b5-4b8b-9293-114aa9629de0","IdOrdenResultadoAnalito":"fa3de54c-6a91-475d-a639-148e6ec4ebb3","Tipo":"inputtext"},{"AnalitoId":"f12bff4d-da43-429a-ba11-199ae69bd6a5","Id":"1621","Value":"0.65","IdOrdenExamen":"386cacc0-11b5-4b8b-9293-114aa9629de0","IdOrdenResultadoAnalito":"fa3de54c-6a91-475d-a639-148e6ec4ebb3","Tipo":"inputtext"}]



*/
--CD4
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier,@idPaciente uniqueidentifier;
declare cCursor CURSOR
FOR
    SELECT Resultado,oe.idOrdenExamen,o.idPaciente
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  --and oe.idEnfermedad = 1005680       
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen (nolock) where idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2' )
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	--and Year(o.fechaRegistro) = 2022
	and o.idpaciente = '6B791951-80D6-4404-BFCF-040EF242B3DA'
	and o.estado > 0 and oe.estado > 0
order by o.idpaciente
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen, @idPaciente;
WHILE @@FETCH_STATUS = 0
    BEGIN Try
	--
	if @Resultado is not null
	Begin
		Insert Into #t2
		SELECT  paciente = @idPaciente,
				codigo = Upper(IdOrdenExamen),
				Id = IsNull((select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res'),
				Value = Case When tipo = 'inputtext' then Value 
							 When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado  (nolock) where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
		FROM dbo.fNLS_ResultadosJson(@resultado) 
		Where Tipo in ('combo','inputtext')
	End
	--
	FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen, @idPaciente;
END TRY  
BEGIN CATCH  
		print @idOrdenExamen
		SELECT  
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_SEVERITY() AS ErrorSeverity  
        ,ERROR_STATE() AS ErrorState  
        ,ERROR_PROCEDURE() AS ErrorProcedure  
        ,ERROR_LINE() AS ErrorLine  
        ,ERROR_MESSAGE() AS ErrorMessage;  
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen, @idPaciente;
END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--3
--SELECT * FROM CD4
insert into CD4
SELECT *
FROM
(
    SELECT [Codigo],
		   [paciente],
           [Id],
           [valor]
    FROM  [#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Resultado],
											   [CD4 celulas/ul.],
											   [CD8 celulas/ul.],
											   [CD3 celulas/ul.],
											   [CD4/CD8],
											   [CD4/CD3],
											   [CD8/CD3])) AS PivotTable;
--SELECT * FROM #t2 where codigo= 'BA5EB4D4-8F63-41F7-B6EA-D0416DF8F338'
--Carga Viral
truncate table #t2
--
-- select * from #pacienteCV1 where 
--
DECLARE @Resultado1 varchar(max),@idOrdenExamen1 uniqueidentifier,@idPacientex uniqueidentifier;
declare cCursor1 CURSOR
FOR
    SELECT Resultado,oe.idOrdenExamen,o.idPaciente
	from Orden o (nolock)          
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  --and oe.idEnfermedad = 1005680       
	inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
	inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
	inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen
	and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito) 
	where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen (nolock) where idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' )
	and idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
	and Year(o.fechaRegistro) = 2022
	and o.idpaciente = '6B791951-80D6-4404-BFCF-040EF242B3DA'
	and o.estado > 0 and oe.estado > 0
	and oe.idUsuarioValidado in (select distinct idUsuario from UsuarioEstablecimiento(NOLOCK) where idEstablecimiento not in (24021,996))

order by o.idpaciente
OPEN cCursor1;
FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrdenExamen1, @idPacientex;
WHILE @@FETCH_STATUS = 0
    BEGIN Try
	--
	if @Resultado1 is not null
	Begin
		Insert Into #t2
		SELECT  paciente = @idPacientex,
				codigo = Upper(IdOrdenExamen),
				Id = IsNull((select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(100),idAnalitoOpcionResultado)  = id),'Res'),
				Value = Case When tipo = 'inputtext' then Value 
							 When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado  (nolock) where  convert(int,idAnalitoOpcionResultado) =  value and estado = 1) else '' end 
		FROM dbo.fNLS_ResultadosJson(@resultado1) 
		Where Tipo in ('combo','inputtext')
	End
	--
	FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrdenExamen1, @idPacientex;
END TRY  
BEGIN CATCH  
		SELECT  @idOrdenExamen1,
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_SEVERITY() AS ErrorSeverity  
        ,ERROR_STATE() AS ErrorState  
        ,ERROR_PROCEDURE() AS ErrorProcedure  
        ,ERROR_LINE() AS ErrorLine  
        ,ERROR_MESSAGE() AS ErrorMessage;  
		FETCH NEXT FROM cCursor1 INTO @Resultado1, @idOrdenExamen1, @idPacientex;
END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor1;
DEALLOCATE cCursor1;
--
--
insert into CV
SELECT *
FROM
(
    SELECT [Codigo],
		   [paciente],
           [Id],
           [valor]
    FROM  [#t2]
) AS SourceTable PIVOT(MAX(valor) FOR [Id] IN( [Resultado],
											   [Copias ARN (cp/mL)],
											   [Copias ARN (log 10)],[0])) AS PivotTable;
--
--select * from CV where codigo= '276FB411-211E-4737-813C-7B5667FECF72'
-- select * from #paciente2 where codigo= '276FB411-211E-4737-813C-7B5667FECF72'
--276FB411-211E-4737-813C-7B5667FECF72
/*Alter table CD4 add flag int
Update CD4 set flag = 0
SELECT COUNT(1) FROM CD4 where flag =1
select distinct count(1),Year(fechaValidado) from CV c inner join ordenexamen oex on c.codigo = oex.idOrdenExamen 
group by Year(fechaValidado)
where idOrdenExamen = '8DC92B4E-77DB-424B-AB83-814B774E5396'

5C9F805F-6056-419F-9BC1-AE309F9F5C14
7A0D68B8-D522-4614-9055-977CE22AF22F
truncate table #Paciente1
truncate table #Paciente2
truncate table #Paciente3
truncate table #Paciente4
select * from #Paciente1
select * from #Paciente2
select * from #Paciente3
select * from #Paciente4
select  * from CD4 where flag = 1
*/
--CD4
DECLARE @codigo varchar(100), @Resultado2 varchar(100), @idPacient2 uniqueidentifier ,@CD4 varchar(30),@CD8 varchar(30),@CD3 varchar(30),@CD4_CD8 varchar(30),@CD4_CD3 varchar(30),@CD8_CD3 varchar(30)
declare cCursor2 CURSOR
FOR
--
select codigo,Resultado,idPaciente,[CD4 celulas/ul.],[CD8 celulas/ul.],[CD3 celulas/ul.],[CD4/CD8],[CD4/CD3],[CD8/CD3] from CD4 where flag = 0  order by idpaciente 
-- idPaciente = 'DFDE7468-0576-4A84-9569-000B22D216AE' where codigo= 'DFDE7468-0576-4A84-9569-000B22D216AE'
-- '5C9F805F-6056-419F-9BC1-AE309F9F5C14'
OPEN cCursor2
--
FETCH NEXT FROM cCursor2 INTO  @codigo ,@Resultado2, @idPacient2 ,@CD4 ,@CD8 ,@CD3 ,@CD4_CD8 ,@CD4_CD3 ,@CD8_CD3 
--
WHILE @@FETCH_STATUS = 0
BEGIN 
	Try
		--	select * from #Paciente1 where idPaciente = 'DFDE7468-0576-4A84-9569-000B22D216AE'
		/*
			If Not Exists (Select 1 from #Paciente1 where idPaciente = 'DFDE7468-0576-4A84-9569-000B22D216AE')
			print 1
			else 
			print 2
		*/
		--select @codigo ,@Resultado2, @idPacient2,@CD4 ,@CD8 ,@CD3 ,@CD4_CD8 ,@CD4_CD3 ,@CD8_CD3 
		If      Not Exists (Select 1 from #Paciente1 where idPaciente = @idPacient2)
		Begin
		print 1
			Update CD4 set flag= 1 where codigo = @codigo and idPaciente = @idPacient2
			Insert into #Paciente1
				select oe.idOrdenExamen,o.idPaciente,	
				(Case   When (Select Count(1)                     
					  from OrdenMuestraResultadoRechazo d     (nolock)                
					  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
					  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
				When  (Select Count(1)                     
					  from OrdenMuestraResultadoRechazo d      (nolock)               
					  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
					  oe.estatusE = 11 Then 'Resultado Verificado'                    
				 When (Select Count(1)                     
					from OrdenMuestraResultadoRechazo d      (nolock)               
					where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
					 and                    
					 (Select Count(1)                     
					from OrdenMuestraRecepcionRechazo d   (nolock)                  
					where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
					Then 'Rechazo Laboratorio/Rechazo Rom'                    
				  When (Select Count(1)                     
					from OrdenMuestraResultadoRechazo d       (nolock)              
					where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
					Then 'Rechazo Laboratorio'                    
				  When (Select Count(1)                     
					from OrdenMuestraRecepcionRechazo d        (nolock)             
					where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				  Then 'Rechazo Rom'                
				  When omr.conformeP is null Then 'Ingresado por Rom'
				  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
				  When oe.estatusE=9 Then 'Rechazado por Verificador'  
				  Else 'Resultado Pendiente'                   
				End) as EstatusResultado, 

				(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
				inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
				 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
				 Then                    
				 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
				inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
				 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
				 else                    
				 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
				inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
				 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
				 end) as CriteriosRechazo  ,   
				mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,
				UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
				UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
				UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
				UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
				UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
				ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
				con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
				id_gen =(select ValorDatoClinico from OrdenDatoClinico odc(nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
				mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
				vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
				tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
				'Paciente1',cd4.[CD4 celulas/ul.],cd4.[CD8 celulas/ul.],cd4.[CD3 celulas/ul.],
				cd4.[CD4/CD8],cd4.[CD4/CD3],cd4.[CD8/CD3]		
				from Orden o (nolock) 		
				inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
				inner Join CD4 cd4 on oe.idOrdenexamen = cd4.codigo
				inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
				inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
				inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
				inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
							   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
							   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
							   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
							   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
							   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
							   from dbo.vwDatosEstablecimimiento w    
							   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
							   inner join Disa d (nolock) on w.idDISA = d.idDISA    
							   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
							   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
							)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
				inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
				inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
				inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
				inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
				INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
				inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
				   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
				   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
				   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
				   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
				   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
				   from dbo.vwDatosEstablecimimiento w    
				   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
				   inner join Disa d (nolock) on w.idDISA = d.idDISA    
				   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
				   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
				   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
				where 
					cd4.codigo =  @codigo--'C9DDB781-2235-4AFE-91E9-BF6E35F8F9C5'
				and oe.idOrdenExamen = @codigo--  'C9DDB781-2235-4AFE-91E9-BF6E35F8F9C5'
				and o.idPaciente = @idPacient2----'DFDE7468-0576-4A84-9569-000B22D216AE'  --
			--
		End
		else if Not Exists (Select 1 from #Paciente2 where idPaciente = @idPacient2)
		Begin
		print 2
			Update CD4 set flag= 1 where codigo = @codigo and idPaciente = @idPacient2
			Insert into #Paciente2
			select oe.idOrdenExamen,o.idPaciente,
			(Case   When (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d     (nolock)                
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
			When  (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d      (nolock)               
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 11 Then 'Resultado Verificado'                    
			 When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d      (nolock)               
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				 and                    
				 (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d   (nolock)                  
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio/Rechazo Rom'                    
			  When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d       (nolock)              
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio'                    
			  When (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d        (nolock)             
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			  Then 'Rechazo Rom'                
			  When omr.conformeP is null Then 'Ingresado por Rom'
			  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
			  When oe.estatusE=9 Then 'Rechazado por Verificador'  
			  Else 'Resultado Pendiente'                   
			End) as EstatusResultado, 

			(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
			 Then                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 else                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 end) as CriteriosRechazo  , 
			mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,
			UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
			UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
			UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
			UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
			UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
			ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
			con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
			id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
			mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
			vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
			tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
			'Paciente2',cd4.[CD4 celulas/ul.],cd4.[CD8 celulas/ul.],cd4.[CD3 celulas/ul.],
			cd4.[CD4/CD8],cd4.[CD4/CD3],cd4.[CD8/CD3]		
			from Orden o (nolock) 		
			inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
			inner Join CD4 cd4 on oe.idOrdenexamen = cd4.codigo
			inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
			inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
			inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
			inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
						   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
						   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
						   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
						   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   from dbo.vwDatosEstablecimimiento w    
						   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
						   inner join Disa d (nolock) on w.idDISA = d.idDISA    
						   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
						   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
						)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
		inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
		inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
		inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
		inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
		INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
		inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
		   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
		   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
		   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
		   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
		   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
		   from dbo.vwDatosEstablecimimiento w    
		   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
		   inner join Disa d (nolock) on w.idDISA = d.idDISA    
		   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
		   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
		   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
		where cd4.codigo = @codigo
		and oe.idOrdenExamen = @codigo
		and o.idPaciente = @idPacient2
			--
		End
		else if Not Exists (Select 1 from #Paciente3 where idPaciente = @idPacient2)
		Begin
		print 3
			Update CD4 set flag= 1 where codigo = @codigo and idPaciente = @idPacient2
			Insert into #Paciente3
			select oe.idOrdenExamen,o.idPaciente,
			(Case   When (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d     (nolock)                
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
			When  (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d      (nolock)               
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 11 Then 'Resultado Verificado'                    
			 When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d      (nolock)               
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				 and                    
				 (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d   (nolock)                  
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio/Rechazo Rom'                    
			  When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d       (nolock)              
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio'                    
			  When (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d        (nolock)             
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			  Then 'Rechazo Rom'                
			  When omr.conformeP is null Then 'Ingresado por Rom'
			  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
			  When oe.estatusE=9 Then 'Rechazado por Verificador'  
			  Else 'Resultado Pendiente'                   
			End) as EstatusResultado, 

			(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
			 Then                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 else                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 end) as CriteriosRechazo  , 
			mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,
			UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
			UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
			UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
			UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
			UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
			ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
			con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
			id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
			mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
			vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
			tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
			'Paciente3',cd4.[CD4 celulas/ul.],cd4.[CD8 celulas/ul.],cd4.[CD3 celulas/ul.],
			cd4.[CD4/CD8],cd4.[CD4/CD3],cd4.[CD8/CD3]		
			from Orden o (nolock) 		
			inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
			inner Join CD4 cd4 on oe.idOrdenexamen = cd4.codigo
			inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
			inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
			inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
			inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
						   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
						   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
						   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
						   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   from dbo.vwDatosEstablecimimiento w    
						   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
						   inner join Disa d (nolock) on w.idDISA = d.idDISA    
						   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
						   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
						)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
		inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
		inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
		inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
		inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
		INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
		inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
		   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
		   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
		   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
		   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
		   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
		   from dbo.vwDatosEstablecimimiento w    
		   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
		   inner join Disa d (nolock) on w.idDISA = d.idDISA    
		   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
		   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
		   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
		where cd4.codigo = @codigo
		and oe.idOrdenExamen = @codigo
		and o.idPaciente = @idPacient2
			--
		End
		else if Not Exists (Select 1 from #Paciente4 where idPaciente = @idPacient2)
		Begin
		print 4
			Update CD4 set flag= 1 where codigo = @codigo and idPaciente = @idPacient2
			Insert into #Paciente4
			select oe.idOrdenExamen,o.idPaciente,
			(Case   When (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d     (nolock)                
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
			When  (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d      (nolock)               
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 11 Then 'Resultado Verificado'                    
			 When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d      (nolock)               
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				 and                    
				 (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d   (nolock)                  
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio/Rechazo Rom'                    
			  When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d       (nolock)              
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio'                    
			  When (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d        (nolock)             
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			  Then 'Rechazo Rom'                
			  When omr.conformeP is null Then 'Ingresado por Rom'
			  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
			  When oe.estatusE=9 Then 'Rechazado por Verificador'  
			  Else 'Resultado Pendiente'                   
			End) as EstatusResultado, 

			(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
			 Then                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 else                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 end) as CriteriosRechazo  , 
			mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,		           UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
			UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
			UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
			UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
			UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
			ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
			con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
			id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
			mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
			vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
			tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
			'Paciente4',cd4.[CD4 celulas/ul.],cd4.[CD8 celulas/ul.],cd4.[CD3 celulas/ul.],
			cd4.[CD4/CD8],cd4.[CD4/CD3],cd4.[CD8/CD3]		
			from Orden o (nolock) 		
			inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
			inner Join CD4 cd4 on oe.idOrdenexamen = cd4.codigo
			inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
			inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
			inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
			inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
						   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
						   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
						   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
						   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   from dbo.vwDatosEstablecimimiento w    
						   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
						   inner join Disa d (nolock) on w.idDISA = d.idDISA    
						   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
						   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
						)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
		inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
		inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
		inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
		inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
		INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
		inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
		   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
		   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
		   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
		   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
		   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
		   from dbo.vwDatosEstablecimimiento w    
		   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
		   inner join Disa d (nolock) on w.idDISA = d.idDISA    
		   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
		   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
		   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
		where cd4.codigo = @codigo
		and oe.idOrdenExamen = @codigo
		and o.idPaciente = @idPacient2
			--
		End
		--
	--
	FETCH NEXT FROM cCursor2 INTO @codigo,@Resultado2 , @idPacient2 , @CD4 , @CD8 , @CD3 , @CD4_CD8 , @CD4_CD3 , @CD8_CD3 
	END TRY  
	BEGIN CATCH 
		SELECT  @codigo,
			ERROR_NUMBER() AS ErrorNumber  
			,ERROR_SEVERITY() AS ErrorSeverity  
			,ERROR_STATE() AS ErrorState  
			,ERROR_PROCEDURE() AS ErrorProcedure  
			,ERROR_LINE() AS ErrorLine  
			,ERROR_MESSAGE() AS ErrorMessage;  
		FETCH NEXT FROM cCursor2 INTO  @codigo,@Resultado2 , @idPacient2 , @CD4 , @CD8 , @CD3 , @CD4_CD8 , @CD4_CD3 , @CD8_CD3 
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor2;
DEALLOCATE cCursor2;
--
----
--ALter table CV add flag int
--Update CV set flag = 0
/*
Update CV set flag = 0 where flag is null
select c.* 
from CV c 
inner join ordenexamen oex on c.codigo = oex.idOrdenExamen 
where codigo = '9DC4AAC0-C04C-4A4A-986D-0E22684769FE'
Year(fecharegistro) = 2022
Update CV set flag = 0 where codigo in (
select codigo 
from CV c 
inner join ordenexamen oex on c.codigo = oex.idOrdenExamen 
where Year(fecharegistro) = 2022)

select * from #PacienteCV1 where copias_arn is null and copias_arn_log is null
*/
--Cursor CV


DECLARE @codigoCV varchar(100), @idPacientCV2 uniqueidentifier , @ResultadoCV2 varchar(100),@CargaViral varchar(30),@Log varchar(30), @i int = 0
															
Declare cCursorCv CURSOR
FOR
select codigo,idPaciente,Resultado ,[Copias ARN (cp/mL)],[Copias ARN (log 10)] from CV where flag =0 order by idpaciente --wherecodigo= 'C7965405-E5A4-410C-BE08-009107985411
OPEN cCursorCv 
FETCH NEXT FROM cCursorCv INTO  @codigoCV , @idPacientCV2, @ResultadoCV2 ,@CargaViral ,@Log

WHILE @@FETCH_STATUS = 0
BEGIN 
	Try
	--	
	set @i = @i + 1;
	if      Not Exists (Select 1 from #PacienteCV1 where idPaciente = @idPacientCV2)
	Begin
		Insert into #PacienteCV1
			select oe.idOrdenExamen,o.idPaciente,	
			(Case   When (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d     (nolock)                
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
			When  (Select Count(1)                     
				  from OrdenMuestraResultadoRechazo d      (nolock)               
				  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
				  oe.estatusE = 11 Then 'Resultado Verificado'                    
			 When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d      (nolock)               
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				 and                    
				 (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d   (nolock)                  
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio/Rechazo Rom'                    
			  When (Select Count(1)                     
				from OrdenMuestraResultadoRechazo d       (nolock)              
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
				Then 'Rechazo Laboratorio'                    
			  When (Select Count(1)                     
				from OrdenMuestraRecepcionRechazo d        (nolock)             
				where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			  Then 'Rechazo Rom'                
			  When omr.conformeP is null Then 'Ingresado por Rom'
			  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
			  When oe.estatusE=9 Then 'Rechazado por Verificador'  
			  Else 'Resultado Pendiente'                   
			End) as EstatusResultado, 

			(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
			 Then                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 else                    
			 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
			inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
			 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
			 end) as CriteriosRechazo  ,   
			mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,
			UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
			UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
			UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
			UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
			UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
			ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
			con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
			id_gen =(select ValorDatoClinico from OrdenDatoClinico odc(nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
			mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
			vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
			tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
			'Paciente1',cv.[Copias ARN (cp/mL)],cv.[Copias ARN (log 10)]
			from Orden o (nolock) 		
			inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
			inner Join CV cv on oe.idOrdenexamen = cv.codigo
			inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
			inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
			inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
			inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
						   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
						   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
						   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
						   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
						   from dbo.vwDatosEstablecimimiento w    
						   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
						   inner join Disa d (nolock) on w.idDISA = d.idDISA    
						   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
						   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
						)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
			inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
			inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
			inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
			inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
			INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
			inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
			   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
			   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
			   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
			   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
			   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
			   from dbo.vwDatosEstablecimimiento w    
			   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
			   inner join Disa d (nolock) on w.idDISA = d.idDISA    
			   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
			   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
			   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
			where cv.codigo = @codigoCV
			and oe.idOrdenExamen = @codigoCV
			and o.idPaciente = @idPacientCV2
	End
	else if Not Exists (Select 1 from #PacienteCV2 where idPaciente = @idPacientCV2)
	Begin
		Insert into #PacienteCV2
		select oe.idOrdenExamen,o.idPaciente,
		(Case   When (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d     (nolock)                
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
		When  (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d      (nolock)               
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 11 Then 'Resultado Verificado'                    
		 When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d      (nolock)               
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			 and                    
			 (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d   (nolock)                  
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio/Rechazo Rom'                    
		  When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d       (nolock)              
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio'                    
		  When (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d        (nolock)             
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		  Then 'Rechazo Rom'                
		  When omr.conformeP is null Then 'Ingresado por Rom'
		  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
		  When oe.estatusE=9 Then 'Rechazado por Verificador'  
		  Else 'Resultado Pendiente'                   
		End) as EstatusResultado, 

		(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
		 Then                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 else                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 end) as CriteriosRechazo  , 
		mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,
		UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
		UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
		UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
		UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
		UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
		ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
		con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
		id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
		mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
		vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
		tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
		'Paciente2',cv.[Copias ARN (cp/mL)],cv.[Copias ARN (log 10)]	
		from Orden o (nolock) 		
		inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
		inner Join CV cv on oe.idOrdenexamen = cv.codigo
		inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
		inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
		inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
		inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
					   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
					   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
					   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
					   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   from dbo.vwDatosEstablecimimiento w    
					   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
					   inner join Disa d (nolock) on w.idDISA = d.idDISA    
					   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
					   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
					)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
	inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
	inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
	INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
	inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
	   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
	   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
	   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
	   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
	   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
	   from dbo.vwDatosEstablecimimiento w    
	   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
	   inner join Disa d (nolock) on w.idDISA = d.idDISA    
	   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
	   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
	   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
	where cv.codigo = @codigoCV
	and oe.idOrdenExamen = @codigoCV
	and o.idPaciente = @idPacientCV2
	End
	else if Not Exists (Select 1 from #PacienteCV3 where idPaciente = @idPacientCV2)
	Begin
		Insert into #PacienteCV3
		select oe.idOrdenExamen,o.idPaciente,
		(Case   When (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d     (nolock)                
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
		When  (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d      (nolock)               
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 11 Then 'Resultado Verificado'                    
		 When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d      (nolock)               
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			 and                    
			 (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d   (nolock)                  
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio/Rechazo Rom'                    
		  When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d       (nolock)              
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio'                    
		  When (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d        (nolock)             
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		  Then 'Rechazo Rom'                
		  When omr.conformeP is null Then 'Ingresado por Rom'
		  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
		  When oe.estatusE=9 Then 'Rechazado por Verificador'  
		  Else 'Resultado Pendiente'                   
		End) as EstatusResultado, 

		(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
		 Then                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 else                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 end) as CriteriosRechazo  , 
		mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,
		UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
		UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
		UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
		UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
		UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
		ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
		con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
		id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
		mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
		vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
		tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
		'Paciente3',cv.[Copias ARN (cp/mL)],cv.[Copias ARN (log 10)]		
		from Orden o (nolock) 		
		inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
		inner Join CV cv on oe.idOrdenexamen = cv.codigo
		inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
		inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
		inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
		inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
					   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
					   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
					   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
					   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   from dbo.vwDatosEstablecimimiento w    
					   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
					   inner join Disa d (nolock) on w.idDISA = d.idDISA    
					   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
					   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
					)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
	inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
	inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
	INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
	inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
	   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
	   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
	   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
	   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
	   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
	   from dbo.vwDatosEstablecimimiento w    
	   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
	   inner join Disa d (nolock) on w.idDISA = d.idDISA    
	   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
	   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
	   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
	where cv.codigo = @codigoCV
	and oe.idOrdenExamen = @codigoCV
	and o.idPaciente = @idPacientCV2
	End
	else if Not Exists (Select 1 from #PacienteCV4 where idPaciente = @idPacientCV2)
	Begin
		Insert into #PacienteCV4
		select oe.idOrdenExamen,o.idPaciente,
		(Case   When (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d     (nolock)                
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
		When  (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d      (nolock)               
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 11 Then 'Resultado Verificado'                    
		 When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d      (nolock)               
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			 and                    
			 (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d   (nolock)                  
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio/Rechazo Rom'                    
		  When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d       (nolock)              
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio'                    
		  When (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d        (nolock)             
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		  Then 'Rechazo Rom'                
		  When omr.conformeP is null Then 'Ingresado por Rom'
		  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
		  When oe.estatusE=9 Then 'Rechazado por Verificador'  
		  Else 'Resultado Pendiente'                   
		End) as EstatusResultado, 

		(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
		 Then                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 else                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 end) as CriteriosRechazo  , 
		mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,		           UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
		UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
		UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
		UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
		UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
		ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
		con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
		id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
		mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
		vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
		tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
		'Paciente4',cv.[Copias ARN (cp/mL)],cv.[Copias ARN (log 10)]		
		from Orden o (nolock) 		
		inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
		inner Join CV cv on oe.idOrdenexamen = cv.codigo
		inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
		inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
		inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
		inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
					   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
					   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
					   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
					   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   from dbo.vwDatosEstablecimimiento w    
					   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
					   inner join Disa d (nolock) on w.idDISA = d.idDISA    
					   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
					   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
					)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
	inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
	inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
	INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
	inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
	   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
	   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
	   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
	   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
	   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
	   from dbo.vwDatosEstablecimimiento w    
	   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
	   inner join Disa d (nolock) on w.idDISA = d.idDISA    
	   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
	   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
	   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
	where cv.codigo = @codigoCV
	and oe.idOrdenExamen = @codigoCV
	and o.idPaciente = @idPacientCV2
	End
	else if Not Exists (Select 1 from #PacienteCV5 where idPaciente = @idPacientCV2)
	Begin
		Insert into #PacienteCV5
		select oe.idOrdenExamen,o.idPaciente,
		(Case   When (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d     (nolock)                
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
		When  (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d      (nolock)               
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 11 Then 'Resultado Verificado'                    
		 When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d      (nolock)               
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			 and                    
			 (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d   (nolock)                  
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio/Rechazo Rom'                    
		  When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d       (nolock)              
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio'                    
		  When (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d        (nolock)             
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		  Then 'Rechazo Rom'                
		  When omr.conformeP is null Then 'Ingresado por Rom'
		  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
		  When oe.estatusE=9 Then 'Rechazado por Verificador'  
		  Else 'Resultado Pendiente'                   
		End) as EstatusResultado, 

		(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
		 Then                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 else                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 end) as CriteriosRechazo  , 
		mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,		           UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
		UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
		UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
		UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
		UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
		ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
		con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
		id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
		mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
		vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
		tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
		'Paciente5',cv.[Copias ARN (cp/mL)],cv.[Copias ARN (log 10)]		
		from Orden o (nolock) 		
		inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
		inner Join CV cv on oe.idOrdenexamen = cv.codigo
		inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
		inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
		inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
		inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
					   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
					   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
					   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
					   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   from dbo.vwDatosEstablecimimiento w    
					   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
					   inner join Disa d (nolock) on w.idDISA = d.idDISA    
					   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
					   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
					)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
	inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
	inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
	INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
	inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
	   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
	   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
	   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
	   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
	   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
	   from dbo.vwDatosEstablecimimiento w    
	   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
	   inner join Disa d (nolock) on w.idDISA = d.idDISA    
	   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
	   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
	   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
	where cv.codigo = @codigoCV
	and oe.idOrdenExamen = @codigoCV
	and o.idPaciente = @idPacientCV2
	End
	else if Not Exists (Select 1 from #PacienteCV6 where idPaciente = @idPacientCV2)
	Begin
		Insert into #PacienteCV6
		select oe.idOrdenExamen,o.idPaciente,
		(Case   When (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d     (nolock)                
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 10  then 'Pendiente Verificación de Resultados'                    
		When  (Select Count(1)                     
			  from OrdenMuestraResultadoRechazo d      (nolock)               
			  where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) = 0 and                     
			  oe.estatusE = 11 Then 'Resultado Verificado'                    
		 When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d      (nolock)               
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			 and                    
			 (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d   (nolock)                  
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio/Rechazo Rom'                    
		  When (Select Count(1)                     
			from OrdenMuestraResultadoRechazo d       (nolock)              
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
			Then 'Rechazo Laboratorio'                    
		  When (Select Count(1)                     
			from OrdenMuestraRecepcionRechazo d        (nolock)             
			where d.idOrdenMuestraRecepcion = omr.idOrdenMuestraRecepcion ) > 0                    
		  Then 'Rechazo Rom'                
		  When omr.conformeP is null Then 'Ingresado por Rom'
		  When omr.estatusP = 4 and omr.conformeR=1 Then 'Ingresado por Rom'  
		  When oe.estatusE=9 Then 'Rechazado por Verificador'  
		  Else 'Resultado Pendiente'                   
		End) as EstatusResultado, 

		(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion) = 0                    
		 Then                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                      
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 else                    
		 (SELECT cr.Glosa +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2     (nolock)                   
		inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo= cr.idCriterioRechazo                        
		 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion FOR XML PATH(''))                    
		 end) as CriteriosRechazo  , 
		mc.codificacion,UbigeoEstablecimientoOrigen.departamento,UbigeoEstablecimientoOrigen.provincia,		           UbigeoEstablecimientoOrigen.distrito,'',UbigeoEstablecimientoOrigen.nombreInstitucion,UbigeoEstablecimientoOrigen.nombreDISA,UbigeoEstablecimientoOrigen.nombreRed,
		UbigeoEstablecimientoOrigen.nombreMicroRed,UbigeoEstablecimientoOrigen.codigoUnico,UbigeoEstablecimientoOrigen.nombre,
		UbigeoEstablecimientoOrigen.latitud, UbigeoEstablecimientoOrigen.longitud, 
		UbigeoEstablecimientoDestino.nombreInstitucion,UbigeoEstablecimientoDestino.nombreDISA,UbigeoEstablecimientoDestino.nombreRed,
		UbigeoEstablecimientoDestino.nombreMicroRed,UbigeoEstablecimientoDestino.codigoUnico,UbigeoEstablecimientoDestino.nombre,
		ant_sex =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 190 and odc.idOrden = o.idOrden),
		con_esp =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)  where odc.idEnfermedad = 1005635 and odc.idDato = 187 and odc.idOrden = o.idOrden),
		id_gen =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 189 and odc.idOrden = o.idOrden),
		mot_not =(select ValorDatoClinico from OrdenDatoClinico odc (nolock) where odc.idEnfermedad = 1005635 and odc.idDato = 184 and odc.idOrden = o.idOrden),
		vias_trans =(select ValorDatoClinico from OrdenDatoClinico odc(nolock)where odc.idEnfermedad = 1005635 and odc.idDato = 191 and odc.idOrden = o.idOrden),
		tm.nombre,om.fechacoleccion,o.fechaRecepcionRomINS,oe.fechaValidado,
		'Paciente6',cv.[Copias ARN (cp/mL)],cv.[Copias ARN (log 10)]		
		from Orden o (nolock) 		
		inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden and oe.idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'
		inner Join CV cv on oe.idOrdenexamen = cv.codigo
		inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden
		inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
		inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento --and e.tipo = 1
		inner join (select distinct idEstablecimiento,i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,    
					   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
					   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
					   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
					   w.nombre,w.codigoUnico,latitud = (select latitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   ,longitud = (select longitud from establecimiento (nolock)  where idEstablecimiento = w.idEstablecimiento)
					   from dbo.vwDatosEstablecimimiento w    
					   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion    
					   inner join Disa d (nolock) on w.idDISA = d.idDISA    
					   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
					   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
					)UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
	inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
	inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra
	INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino
	inner join (select distinct idEstablecimiento,d.nombreDISA,r.nombreRed,mr.nombreMicroRed,i.nombreInstitucion,   
	   dbo.fn_GetDepartamentoDescripcionByUbigeo(w.ubigeoDepartamaneto) Departamento,    
	   dbo.fn_GetProvinciaDescripcionByUbigeo(w.ubigeoProvincia)Provincia,    
	   dbo.fn_GetDistritoDescripcionByUbigeo(w.ubigeoDistrito)Distrito,     
	   w.nombre,w.codigoUnico,latitud = (select x.latitud from establecimiento x (nolock)  where x.idEstablecimiento = w.idEstablecimiento),
	   longitud = (select b.longitud from establecimiento b (nolock)  where b.idEstablecimiento = w.idEstablecimiento)    
	   from dbo.vwDatosEstablecimimiento w    
	   inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion  
	   inner join Disa d (nolock) on w.idDISA = d.idDISA    
	   inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA    
	   inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred    
	   )UbigeoEstablecimientoDestino on ed.idestablecimiento = UbigeoEstablecimientoDestino.idestablecimiento      
	where cv.codigo = @codigoCV
	and oe.idOrdenExamen = @codigoCV
	and o.idPaciente = @idPacientCV2
	End
	--
	Update CV set flag = 1 where codigo = @codigoCV
	--
	print @i
	FETCH NEXT FROM cCursorCv INTO @codigoCV , @idPacientCV2, @ResultadoCV2 ,@CargaViral ,@Log
END TRY  
BEGIN CATCH  
	SELECT  @codigoCV,
		ERROR_NUMBER() AS ErrorNumber  
		,ERROR_SEVERITY() AS ErrorSeverity  
		,ERROR_STATE() AS ErrorState  
		,ERROR_PROCEDURE() AS ErrorProcedure  
		,ERROR_LINE() AS ErrorLine  
		,ERROR_MESSAGE() AS ErrorMessage;  
	FETCH NEXT FROM cCursorCv INTO @codigoCV , @idPacientCV2, @ResultadoCV2 ,@CargaViral ,@Log
END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursorCv;
DEALLOCATE cCursorCv;


--
----
/*
truncate table #Paciente1
truncate table #Paciente2
truncate table #Paciente3


select * from #PacienteCV1
select * from #PacienteCV2
select * from #PacienteCV3
select * from #PacienteCV4
select * from CD4 where idpaciente = '7229E47B-DAAF-42AE-AB9C-04508239A5C2'

= '2A59F586-6CD9-4EE6-B836-0033FFEBD989'

select * from #Paciente1 where idpaciente = 'C7965405-E5A4-410C-BE08-009107985411'
select * from #Paciente2 where idpaciente = '2A59F586-6CD9-4EE6-B836-0033FFEBD989'
select * from #Paciente3 where idpaciente = '2A59F586-6CD9-4EE6-B836-0033FFEBD989'

create nonclustered index idx1 on #Paciente1 (idPaciente)

create nonclustered index idx2 on #Paciente2 (idPaciente)

create nonclustered index idx3 on #Paciente3 (idPaciente)

select distinct 
'Paciente 1',
p1.CD3,P1.CD4,P1.CD8,p1.CD4_CD8,p1.CD4_CD3,p1.CD8_CD3,
'Paciente 2',
p2.CD3,P2.CD4,P2.CD8,p2.CD4_CD8,p2.CD4_CD3,p2.CD8_CD3,
'Paciente 3',
p3.CD3,P3.CD4,P3.CD8,p3.CD4_CD8,p3.CD4_CD3,p3.CD8_CD3
from Orden o (nolock)        
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden
left join #Paciente1  p1 on  o.idPaciente = p1.idPaciente
left join #Paciente2  p2 on  o.idPaciente = p2.idPaciente
left join #Paciente3  p3 on  o.idPaciente = p3.idPaciente
where o.idPaciente = 'C7965405-E5A4-410C-BE08-009107985411'
*/
/**/
--sp_help OrdenMuestra
select distinct    
(isnull(p.apellidoPaterno,'') + ' ' + isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')) as nombrePaciente,    
ldtd.glosa as TipoDocumento,
p.nroDocumento as DocIdentidad,  
dbo.fn_GetDepartamentoPacienteDescripcionByUbigeo(p.idUbigeoActual) DepartamentoPacienteActual,    
dbo.fn_GetProvinciaPacienteDescripcionByUbigeo(p.idUbigeoActual) ProvinciaPacienteActual,    
dbo.fn_GetDistritoPacienteDescripcionByUbigeo(p.idUbigeoActual) DistritoPacienteActual,   
convert(varchar(10),p.fechaNacimiento,103) as fechaNacimiento,  
(cast(datediff(dd,p.fechaNacimiento,pCV1.fe_colec) / 365.25 as int)) edad,    
ldtd2.glosa SexoPaciente, 
--pCD41.*,
--pCD42.*,
--pCD43.*,
--pCD44.*,
pCV1.*,
pCV2.*,
pCV3.*,
pCV4.*,
pCV5.*,
pCV6.*
from Orden o  with (INDEX(Orden_idPaciente)) 
inner Join Ordenexamen (nolock) oe on o.idOrden = oe.idOrden 
--left join #Paciente1  pCD41 on  o.idPaciente = pCD41.idPaciente  --and oe.idOrdenExamen = pCD41.codigo
--left join #Paciente2  pCD42 on  o.idPaciente = pCD42.idPaciente  --and oe.idOrdenExamen = pCD42.codigo
--left join #Paciente3  pCD43 on  o.idPaciente = pCD43.idPaciente  --and oe.idOrdenExamen = pCD43.codigo
--left join #Paciente4  pCD44 on  o.idPaciente = pCD44.idPaciente  --and oe.idOrdenExamen = pCD44.codigo
inner join #PacienteCV1  pCV1 on  o.idPaciente = pCV1.idPaciente -- and oe.idOrdenExamen = pCV1.codigo
left join #PacienteCV2  pCV2 on  o.idPaciente = pCV2.idPaciente  --and oe.idOrdenExamen = pCV2.codigo
left join #PacienteCV3  pCV3 on  o.idPaciente = pCV3.idPaciente  --and oe.idOrdenExamen = pCV3.codigo
left join #PacienteCV4  pCV4 on  o.idPaciente = pCV4.idPaciente  -- oe.idOrdenExamen = pCV4.codigo
left join #PacienteCV5  pCV5 on  o.idPaciente = pCV5.idPaciente  --and oe.idOrdenExamen = pCV3.codigo
left join #PacienteCV6  pCV6 on  o.idPaciente = pCV6.idPaciente  -- oe.idOrdenExamen = pCV4.codigo
inner join Paciente p (nolock) on p.idPaciente = o.idPaciente         -- WHERE o.idpaciente = 'D8D875C9-7E42-4238-9A40-5B5ACDF00213'  
inner join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7      
inner join ListaDetalle ldtd2 (nolock) on p.genero = ldtd2.idDetalleLista and ldtd2.idLista = 4
where  Year(o.fechaRegistro) = 2022 
and oe.idExamen in('5A4A5684-6FF5-48BC-AD05-79C12B66490D')
and o.estado > 0 and oe.estado > 0
order by p.nroDocumento
--and p.nroDocumento = '48163365'
	--and o.idpaciente = 'D8D875C9-7E42-4238-9A40-5B5ACDF00213'
	--and oe.idexamen  = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'
	--and o.idPaciente = '7229E47B-DAAF-42AE-AB9C-04508239A5C2'
--drop table #Sars
--select * from examen where idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2'

select * from #Paciente1
select * from #Paciente2



drop table #Paciente1
drop table #Paciente2
drop table #Paciente3
drop table #Paciente4
drop table #PacienteCV1
drop table #PacienteCV2
select * from #PacienteCV3
select * from #PacienteCV4



drop table CD4
drop table CV
drop table #t2
drop table #Paciente1
drop table #Paciente2
drop table #Paciente3
drop table #Paciente4
drop table #PacienteCV1
drop table #PacienteCV2
drop table #PacienteCV3
drop table #PacienteCV4
drop table #PacienteCV5
drop table #PacienteCV6


sp_help Paciente
--Solo data nominal
27096D8A-94A2-49A5-8D83-BFE9F366E34A
7F650E55-3BD6-4C01-B9B5-F9A2AE1F0498
select * from OrdendatoClinico where valorDatoClinico in('GESTANTE','GESTANTE CON VIH') and aniomes = 202201
select * from dato where prefijo = 'Motivo de Notificación' and estado = 1
select * from dato where prefijo = 'Condición Especial' and estado = 1

select * from listadato where idListaDato = 25
select * from listadato where idListaDato = 28
select * from OpcionDato where idListaDato = 25
select * from OpcionDato where idListaDato = 28


SELECT --count(Resultado) Total, 
o.codigoOrden, case when p.genero = 1 then 'Masculino' else 'Femenino' end Genero, 
(cast(datediff(dd,p.fechaNacimiento,om.fechacoleccion) / 365.25 as int)) edad,
UbigeoEstablecimientoOrigen.Establecimiento EstablecimientoOrigen,
UbigeoEstablecimientoOrigen.Departamento DepartamentoOrigen,
UbigeoEstablecimientoOrigen.Provincia ProvinciaOrigen,
UbigeoEstablecimientoOrigen.Distrito DistritoOrigen,
UbigeoEstablecimientoDestino.Establecimiento EstablecimientoDestino,
UbigeoEstablecimientoDestino.Departamento DepartamentoDestino,
UbigeoEstablecimientoDestino.Provincia ProvinciaDestino,
UbigeoEstablecimientoDestino.Distrito DistritoDestino,
OMR.FechaRecepcion,
oe.FechaValidado
from Orden o (nolock)          
inner join Paciente p (nolock) on o.idpaciente = p.idPaciente
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
inner join establecimientoNominal UbigeoEstablecimientoOrigen (nolock) on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen and ora.idSecuen = (SELECT Max(idSecuen) from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito)
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra      
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden = o.idOrden and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5  
inner join establecimientoNominal UbigeoEstablecimientoDestino (nolock) on omr.idLaboratorioDestino = UbigeoEstablecimientoOrigen.idestablecimiento      

where ora.idOrdenExamen in (select idOrdenExamen from OrdenExamen (nolock) where idExamen in ('952FAB63-2A4D-4561-AE80-0A9491E8C4C2','F64F0E4F-AE9A-4450-A756-9894D45A9AE1') )
and Year(o.fechaRegistro) = 2022
and oe.estatusE = 11
and o.estado > 0 and oe.estado > 0
