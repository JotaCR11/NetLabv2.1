
drop table PruebasVIHINS
drop table Indicador01
drop table Indicador02
drop table Indicador03
drop table Indicador04
drop table Indicador05

create Table PruebasVIHINS (
  CodigoPaciente  varchar(50),
  EdadPaciente  int,
  SexoPaciente  varchar(1),
  Examen  int,
  FechaResultado  varchar(1),
  Resultado  varchar(50),
  MotivoExamen  int,
  Etnia  int,
  GradoInstruccion  int,
  Grupo_Poblacional  int,
  Sexo  int,
  AntecedentesRelacionesSexuales  int,
  ViasTransmision  int,
  FechaPrimerTamizaje  varchar(10),
  PruebaTamizaje1  int,
  FechaPrimerTamizaje2  varchar(10),
  PruebaTamizaje2  int,
  FechaPruebaConfirmatoria  varchar(10),
  PruebaConfirmatoria  int,
  FechaInicioTratamiento  varchar(10),
  Estadio  int,
  InfeccionTBC  varchar(1),
  FechaDefuncion  varchar(10),
  AsociadaSIDA  varchar(1),
  Esquema1erLinea_adulto  int,
  Esquema2erLinea_adulto  int,
  Esquema1erLinea_ninio  int,
  Esquema2erLinea_ninio  int,
  EsquemaEspecial_ninio  int,
  Coccideos  varchar(1),
  Diardia_Lamblia  varchar(1),
  Clostridium_Diffccile  varchar(1),
  EntamoebaHistolytica  varchar(1),
  Encephalitozoon_cuniculi  varchar(1),
  Encephalitozoon_hellem  varchar(1),
  Encephalitozoon_intestinalis  varchar(1),
  Encephalitozoon_bieneusi  varchar(1),
  Trachipleistophora_hominis  varchar(1),
  Trachipleistophora_anthropophthera  varchar(1),
  Pleistophora_sp  varchar(1),
  Pleistophora_ronneafiei  varchar(1),
  Vittaforma_corneae  varchar(1),
  Microsporidium_sp  varchar(1),
  Nosema_ocularum  varchar(1),
  Annicaliia_connori  varchar(1),
  Annicaliia_vesicularumy  varchar(1),
  Annicaliia_algerae  varchar(1),
  Cystoisospora_belli  varchar(1),
  Cryptosporidium_parvum  varchar(1),
  Candida_albicans  varchar(1),
  Pneumocystis_jirovecci  varchar(1),
  Mycobacterium_tuberculosis  varchar(1),
  Streptococcus_pneumoniae  varchar(1),
  Haemophilus_sp  varchar(1),
  Legionella_pneumophila  varchar(1),
  Mycoplasma_pneumoniae  varchar(1),
  Chlamydophila_sp  varchar(1),
  Toxoplasma_gondii  varchar(1),
  Criptococcus_neoformans  varchar(1),
  Neisseria_meningitidis  varchar(1),
  Virus_Herpes_Simple_VHS  varchar(1),
  Treponema_pallidum  varchar(1),
  Citomegalovirus  varchar(1),
  Virus_Varicela_Zoster   varchar(1),
  Virus_Herpes_Humano_tipo_8  varchar(1),
  Histoplasma  varchar(1),
  fechaRegistro datetime)

--select * from PacienteINS where codigoPAciente = '01PER'
select * from PacienteINS where SexoPaciente = 2
Update PacienteINS set SexoPaciente = 2 where codigoPaciente in (
select top 80000 codigoPaciente from pacienteINS)

Delete from PacienteINS where codigoPAciente = '01PER'
select count(1) from PacienteINS
Create Table PacienteINS(
codigoPaciente varchar(50),
EdadPaciente  int,
fechaNacimiento datetime,
SexoPaciente  varchar(1),
Etnia  int,
GradoInstruccion  int,
Grupo_Poblacional  int,
FechaDefuncion  varchar(10),
AsociadaSIDA  varchar(1),
fechaRegistro datetime
)
--
drop table PacienteINS_Examen
Alter table PacienteINS_Examen add renipress_origen varchar(8), ubigeo_origen varchar(6)
Create Table PacienteINS_Examen(
codigoPaciente varchar(50),
examen int,
fechaResultado datetime,
fechaMuestra datetime,
resultado varchar(200),
MotivoExamen int,
fechaRegistro datetime
)
Insert into PacienteINS_Examen (codigoPaciente) select codigoPaciente from PacienteINS
Update PacienteINS_Examen set fechaRegistro = getdate()
 'VIH-1 NO DETECTADO'
 'Target Not Detected'
 'Copias ARN (cp/mL) : <20 -  Copias ARN (log 10) : <1.30'
 'Copias ARN (cp/mL) : 23.7 -  Copias ARN (log 10) : 1.375'
 'CD4 celulas/ul.: 310 -  CD8 celulas/ul.: 922 -  CD3 celulas/ul.: 1256 -  CD4/CD8: 0.34 -  CD4/CD3: 0.25 -  CD8/CD3: 0.73'

' Determinación de Concentración de Linfocitos -  CD4 celulas/ul. : 195 -  CD8 celulas/ul. : 646 -  CD3 celulas/ul. : 876 -  CD4/CD8 : 0.30 -  CD4/CD3 : 0.22 -  CD8/CD3 : 0.74 - '
'												  CD4 celulas/ul.: 881 -  CD8 celulas/ul.: 1200 -  CD3 celulas/ul.: 2186 -  CD4/CD8: 0.73 -  CD4/CD3: 0.40 -  CD8/CD3: 0.55 '

select cast(cast(RAND()*100000 as int)as datetime) 
Select  pex.* from PacienteINS p inner join PacienteINS_Examen pex on p.codigoPaciente = pex.codigoPaciente where pex.examen is null
Select  pex.* from PacienteINS p inner join PacienteINS_Examen pex on p.codigoPaciente = pex.codigoPaciente where pex.examen is not null
--
Create Table PacienteINS_DatosAdicionales(
codigoPaciente varchar(50),
FechaInicioTratamiento datetime,
Estadio int,
InfeccionTBC char(1),
Esquema1erLinea_adulto int,
Esquema2erLinea_adulto int,
Esquema1erLinea_ninios int,
Esquema2erLinea_ninios int,
AntecedentesRelacionesSexuales int,
ViasTransmision int,
fechaRegistro datetime
)
--
drop table Indicador01
Create Table Indicador01(
Anio int,
NRO_VIH_POSITIVO int,
NRO_VIH_NEGATIVO int,
cod_eess_origen varchar(8),
ubigeo_eess_origen varchar(6),
fechaRegistro datetime
)
Insert into Indicador01

Insert into #Estab
select distinct renipress_origen   from PacienteINS_Examen 

select year(fecharesultado),
300

select distinct renipress_origen, ubigeo_origen from PacienteINS_Examen
select * from Indicador01

drop table Indicador02
Create Table Indicador02(
CodigoPaciente varchar(50),
anio int,
Semestre int,
Anio_Nacimiento int,
fechaMuestra datetime,
PCR bit,
cod_eess_origen varchar(8),
ubigeo_eess_origen varchar(6),
fechaRegistro datetime
)

insert into Indicador02 select pex.codigoPaciente,2021,case when month(fechaNacimiento) between 1 and 6 then 1 when month(fechaNacimiento) between 7 and 12 then 2  end as Semestre,year(p.fechaNacimiento), pex.fechaMuestra,1, pex.renipress_origen,pex.ubigeo_origen ,getdate() from PacienteINS p inner join PacienteINS_Examen pex on p.codigoPaciente = pex.codigoPaciente where DATEDIFF(MONTH,fechaNacimiento,pex.fechaMuestra) between 0 and 2 and examen = 1


--Data VIH NetALbv1
Create Table Indicador03(
CodigoPaciente varchar(50),
fechaResultado datetime,
Examen varchar(30),
fechaMuestra datetime,
cod_eess_origen varchar(8),
ubigeo_eess_origen varchar(6),
fechaRegistro datetime
)
--data Hepatitis B	 
Create Table Indicador04(
CodigoPaciente varchar(50),
fechaResultado datetime,
CargaViral varchar(20),
fechaMuestra datetime,
tratamiento bit,
fechaRegistro datetime
)
--data Hepatitis C	
Create Table Indicador05(
CodigoPaciente varchar(50),
fechaResultado datetime,
CargaViral varchar(20),
fechaMuestra datetime,
tratamiento bit,
fechaFinTratamiento datetime,
cod_eess_origen varchar(8),
ubigeo_eess_origen varchar(6),
fechaRegistro datetime
)

Create Table Indicador06(
total int,
Anio varchar(4),
Mes  int,
cod_eess_origen varchar(8),
ubigeo_eess_origen varchar(6),
fechaRegistro datetime
)


select REPLACE(resultado,'-',''),
Convert(int,trim(SUBSTRING(REPLACE(resultado,'-',''),21,5))),
*
from PacienteINS_Examen 
where EXAMEN = 1

insert into Indicador06
select -- Convert(int,trim(SUBSTRING(REPLACE(resultado,'-',''),21,5))),
Count(codigoPaciente),
year(fechaResultado),
MONTH(fechaResultado),
renipress_origen,
ubigeo_origen,
getdate()
from PacienteINS_Examen 
where EXAMEN = 1
and Convert(int,trim(SUBSTRING(REPLACE(resultado,'-',''),21,5))) > 1000
--and MONTH(fechaResultado) = 1
and year(fechaResultado) = 2021
--order by 2,3
group by   year(fechaResultado),MONTH(fechaResultado), renipress_origen,ubigeo_origen
order by   renipress_origen,ubigeo_origen


select *  from PacienteINS_Examen where Examen is not null and resultado is not null and renipress_origen is not null

select *  from PacienteINS_Examen where Examen is not null and resultado is not null and renipress_origen is not null and examen = 1
select *  from PacienteINS_Examen where   examen = 1 and resultado is not null and renipress_origen is null

select * from [Netlab_Nuevo].[dbo].[Establecimiento] where nombre like '%santa rosa%' and estado = 1


1887


select distinct e.idEstablecimiento,e.codigounico, e.nombre,e.ubigeo from orden o inner join ordenexamen oe on o.idorden = oe.idorden inner join Establecimiento e on o.idEstablecimiento = e.idEstablecimiento where idexamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D'

select * from examen where nombre like '%carga viral%'
-----------------------------329778
select count(*) from [dbo].[PacienteINS] order by fechaRegistro 
select codigoPaciente from [dbo].[PacienteINS] where Convert(date,fechaRegistro) = '2022-07-29' order by fechaRegistro desc
select * from [dbo].[PacienteINS_Examen] where codigoPAciente = '01PER41295646'
select * from [dbo].[PacienteINS_DatosAdicionales]
-----------------------------
select * from EstablecimientoINS where codigoUnico = '00000235'

Create  Proc insertPacienteINS
@codigoPaciente varchar(13),
@Edad int,
@fecNacimiento date,
@Sexo int
as
if not Exists (select '1' from PacienteINS where codigoPaciente = @codigoPaciente)
Begin
Insert into PacienteINS(codigoPaciente,EdadPaciente,fechaNacimiento,SexoPaciente,fechaRegistro)
Values (@codigoPaciente,@Edad,@fecNacimiento,@Sexo,getdate())
End

sp_help PacienteINS_Examen

Alter  Proc insertPacienteINSExamen
@codigoPaciente varchar(13),
@FechaResultado varchar(10),
@FechaMuestra varchar(10),
@Resultado varchar(200),
@CodigoRenipress varchar(8),
@Ubigeo varchar(6)
as
Begin
Insert into PacienteINS_Examen(codigoPaciente,examen,fechaResultado,fechamuestra,resultado,MotivoExamen,fechaRegistro,renipress_origen,ubigeo_origen,descripcionExamen)
Values (@codigoPaciente,4,@FechaResultado ,@FechaMuestra,@Resultado,8,getdate(),@CodigoRenipress,@Ubigeo,'CV HEP C')
End

-------------------------
select * from Indicador04
select Convert(Decimal(15),'1470000000')
--SELECT REPLACE('4,160'983,200','''','')
--90,5

INSERT INTO  Indicador04
select codigoPaciente,fechaResultado
,Convert(decimal(15),TRIM(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(replace(replace(replace(UPPER(resultado),'<',''),'UI/ML',''),'IU/ML',''),'>',''),',',''),'''',''),' ',''),'.','.'))),
FECHAmUESTRA,null,getdate()
from PacienteINS_Examen 
where Examen = 3 
and len(resultado) > 0 
and resultado != 'NO DETECTADO'
and resultado != 'No Detectable'
and resultado != 'NO DETETCABLE'
--and substring(resultado,1,1) = '<'
and Convert(decimal(15),TRIM(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(replace(replace(replace(UPPER(resultado),'<',''),'UI/ML',''),'IU/ML',''),'>',''),',',''),'''',''),' ',''),'.','.'))) < 2000



INSERT INTO  Indicador04
select codigoPaciente,fechaResultado
,resultado,
FECHAmUESTRA,null,getdate()
from PacienteINS_Examen 
where Examen = 3 
and len(resultado) > 0 
and resultado in('NO DETECTADO','No Detectable','NO DETETCABLE')


DELETE Indicador04 
select distinct resultado
from PacienteINS_Examen 
where Examen = 3 
and len(resultado) > 0 
and resultado != 'NO DETECTADO'
and resultado != 'No Detectable'

select * from PacienteINS_Examen where Examen = 3 and len(resultado) > 0 and resultado != 'NO DETECTADO' order by codigoPaciente
Create  Proc insertIndicador4
@codigoPaciente varchar(13),
@FechaResultado varchar(10),
@Resultado varchar(200),
@FechaMuestra varchar(10)
as
Begin
Insert into Indicador04(codigoPaciente,fechaResultado,CargaViral,fechamuestra,fechaRegistro)
Values (@codigoPaciente,@FechaResultado,@Resultado ,@FechaMuestra, getdate() )
End




select * from Indicador05
select distinct resultado from PacienteINS_Examen where Examen = 4 
select * from PacienteINS_Examen where Examen = 4 and resultado = 'NO DETECTADO'


INSERT INTO  Indicador05
select codigoPaciente,fechaResultado
,resultado,
FECHAmUESTRA,null,NULL,renipress_origen,ubigeo_origen,getdate()
from PacienteINS_Examen 
where Examen = 4 
and len(resultado) > 0 
and resultado in('NO DETECTADO','No Detectable','NO DETETCABLE')