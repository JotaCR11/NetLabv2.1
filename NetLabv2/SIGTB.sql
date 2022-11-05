sp_helptext 'Interoperabilidad.InterfazSIGTB'
/*  
SELECT * FROM AnalitoCabeceraVariable where idanalito = 'D9424796-E01B-4743-ABB9-E671EDF4409A'  
select * from orden where idOrden = 'C2BEEC40-712F-43A7-838C-33F0271D11B9'  
select * from paciente where idPAciente = 'C7185CB8-8F98-4297-8757-CEDA75D36B20'  
select  top 100 * from OrdenExamen where  idEnfermedad = 1005634  
sp_help OrdenMuestraRecepcionRechazo  
select top 5 * from OrdenExamen where idEnfermedad = 1005634   
select * from enfermedad   
codigo_establecimiento  
nombre_establecimiento  
codigo_diagnostico  
codigo_tipo_muestra  
codigo_muestra  
fecha_muestra  
  
estado_muestra  
descripcion_rechazo_muestra  
fecha_rechazo_muestra  
  
codigo_metodo  
nombre_metodo  
  
codigo_tipo_examen  
estado_examen  
  
select * from TramaDatos  
where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA'  

select * from TipoMuestra where nombre = 'Adenopatía cervical' idTipoMuestra = 83  
Codigo Valor
1 Absceso
2 Adenopatía cervical
3 Aspirado traqueal
4 Hueso
5 Tejido de mama derecha
6 Tejido de mama izquierda
7 Tejido ganglionar
8 Tejido pleural
9 Esputo
10 Esputo inducido
11 Fluido gastrico
12 heces
13 Lavado broncoalveolar
14 lavado bronquial
15 Liquido articular
16 Liquido cefalorraquideo
17 Líquido peritoneal
18 Liquido pleural
19 Líquido sinovial
20 No especificada
21 Orina
22 Secreción de herida
23 Secreción de mama
24 Secreción vaginal
25 Tejido
26 Tejido cerebral
27 Suero
28 Plasma
29 Sangre  
Create schema Interoperabilidad  
exec Interoperabilidad.InterfazSIGTB 1,'10867295'  
   sp_helptext  Interoperabilidad.InterfazSIGTB
*/
Alter Procedure Interoperabilidad.InterfazSIGTB(@tipoDocumento int,@nroDocumento varchar(12))  
As  
--
Create table #OrdenResultado (idOrdenExamen uniqueidentifier, idOrdenResultadoAnalito uniqueidentifier, codigo varchar(200), descripcion varchar(200), resultado varchar(200))
--
select  distinct   
	    idOrden,   
	    idEstablecimiento,  
	    codigoOrden,  
	    estado  
into #OrdenPaciente   
from orden (nolock)   
where idPaciente in (Select idPaciente from paciente (nolock) where tipoDocumento = @tipoDocumento and nroDocumento = @nroDocumento )  
--
--Ordenar Resultados
--
DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier, @idOrdenResultadoAnalito uniqueidentifier
declare cCursor CURSOR
FOR
   Select Resultado,oe.idOrdenExamen,ora.idOrdenResultadoAnalito
   from #OrdenPaciente o (nolock)            
	inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
	inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                      
	inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
	and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito) 
	where oe.estatusE = 11 and oe.idEnfermedad = 1005634
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
WHILE @@FETCH_STATUS = 0
     BEGIN TRY
	    --
		Insert into #OrdenResultado
		SELECT 
		IdOrdenExamen,
		idOrdenResultadoAnalito,
		id,
		(select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = id),
		(select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = value and idOpcionParent = id) 
		FROM DBO.fNLS_ResultadosJson(@Resultado)
		where tipo = 'combo'
		--
        FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
    END TRY  
	BEGIN CATCH  
		print @Resultado
		print @idOrdenExamen
		print @idOrdenResultadoAnalito
		FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
	END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--
--select * from #OrdenResultado
--  
/*
Select distinct @idTipoMuestra = om.idTipoMuestra 
from #OrdenPaciente o (nolock)            
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden  
where om.IdTipoMuestra in(select distinct campo3 from TramaDatos where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA')
--
select @campo1 = mAX(convert(int,CAMPO1)) +1,@campo5= Max(Convert(int,campo5)) +1
from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA'

--
if  @idTipoMuestra = null
begin
--
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)  
Select distinct 'EQUIVALENCIA','TIPOMUESTRA',1,1,tm.nombre,tm.idTipoMuestra ,1,getdate()
from #OrdenPaciente o (nolock)            
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden 
inner join tipomuestra tm (nolock) on om.idTipoMuestra = tm.idtipoMuestra
--

87115 Baciloscopía: BK 
87116 Cultivo para micobacteria
87184 Prueba de sensibilidad


 */
--

select distinct       
o.codigoOrden,  
ed.codigoUnico codigo_establecimiento,  
ed.Nombre Establecimiento,  
estOrigen.codigoUnico as codigo_establecimiento_origen,  
estOrigen.Nombre as nombre_establecimiento_origen,  
IsNull(tm.campo5,'238') as codigo_tipo_muestra_procesada,    
IsNull(tm.campo4,'OTROS') as nombre_tipo_muestra_procesada,    
[dbo].[fNLS_ObtieneMuestraPrimariaTbc](oe.idOrdenExamen) tipoMuestraSecundaria,
mc.codificacion as codigo_muestra,  
om.fechaColeccion as fecha_muestra,  
Case When  
(SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2  (nolock)                                             
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion  
) > 0 Then '03'  
When oe.estatusE = 11 then '02' else '01' end as estado_muestra,  
descripcion_rechazo_muestra =   
(SELECT distinct cr.Glosa FROM OrdenMuestraRecepcionRechazo omr2   (nolock)
 inner join CriterioRechazo cr (nolock) on omr2.idCriterioRechazo = cr.idCriterioRechazo                                           
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion),  
fecha_rechazo_muestra =   
(SELECT distinct fechaRecepcion FROM OrdenMuestraRecepcionRechazo omr2  (nolock)                                             
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion),  
ex.nombre + ' | ' + ex.descripcion as nombre_metodo,  
ex.cpt,
case when oe.estatusE = 11 then '03'   
when oe.estatusE = 11 then '02'  
else '01' end as estado_examen,  
fechaResultado = case When oe.estatusE = 11 then isnull(oe.fechaValEdicion,oe.fechaValidado) else '' end, 
jsonRes.codigo,
IsNull(jsonRes.descripcion,a.nombre) descripcion,
jsonRes.resultado
from #OrdenPaciente     o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden  = o.idOrden        
inner join Examen      ex (nolock) on ex.idExamen = oe.idExamen                      
left  join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)   
left  join #OrdenResultado jsonRes on jsonRes.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito and jsonRes.idOrdenExamen = ora.idOrdenExamen
inner join Analito       a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1          
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join MuestraCodificacion       mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
inner join OrdenMaterial            oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra          
inner join OrdenMuestraRecepcion    omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5          
left  join (select Convert(int,Campo3) idTipoMuestra,Campo4,Campo5 from TramaDatos (nolock) where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA') 
tm on tm.idTipoMuestra = om.idTipoMuestra          
inner JOIN establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino            
inner JOIN establecimiento estOrigen (nolock) on estOrigen.idEstablecimiento = o.idEstablecimiento
where  oe.idEnfermedad = 1005634 and o.estado > 0 and oe.estatusSol = 0    
--and o.idOrden in ('C2BEEC40-712F-43A7-838C-33F0271D11B9','B23C7244-02A7-42C2-AB36-E6F68C57D84F')  

select * from examen where descripcion like '%cultivo%'
select * from examen where cPT = '87115'
Update examen set CPT = '87116' where descripcion like '%lowen%'

select * from establecimientoNominal   

select * from enfermedad

select distinct b.idTipoMuestra, b.nombre 
from 
ExamenTipoMuestra a
inner join tipoMuestra b on a.idtipoMuestra = b.idTipoMuestra
where idExamen in (select distinct idExamen from enfermedadexamen where idEnfermedad = 1005634)
and b.idtipomuestra = 143

select * from  tipomuestra where idtipomuestra = 143
SELECT * FROM ENFERMEDAD where idEnfermedad = 1005634
select * from TramaDatos  
where idTabla = 'EQUIVALENCIA' and IdTablaHija = 'TIPOMUESTRA'  order by convert(int,campo5)
and campo4 like '%AISLADO%'

Delete from TramaDatos where idTabla = 'EQUIVALENCIA'  and idtablaHija = 'TIPOMUESTRA'




Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',1,1,'SANGRE',29,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',2,2,'SECRECIÓN CERVICAL',146,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',3,3,'SECRECIÓN RECTAL',178,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',4,4,'ORINA',21,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',5,5,'SEMEN',184,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',6,9,'SECRECIÓN ORAL',172,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',7,11,'LCR',109,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',8,16,'HISOPADO FARÍNGEO',105,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',9,21,'ASPIRADO ALVEOLAR',78,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',10,24,'ASPIRADO GANGLIONAR',82,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',11,25,'ASPIRADO BRONQUIAL',80,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',12,26,'ASPIRADO GASTRICO',83,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',13,27,'BIOPSIA',88,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',14,29,'AISLAMIENTO BACTERIANO',76,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',15,31,'HISOPADO NASAL',106,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',16,33,'HECES',12,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',17,42,'LIQUIDO ASCITICO',112,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',18,46,'ESPUTO',9,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',19,62,'MUESTRA NO ESPECIFICADA',130,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',20,72,'CULTIVO',93,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',21,73,'LÍQUIDOS CORPORALES',126,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',22,74,'LINFA',110,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',23,75,'CEPA',89,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',24,78,'TEJIDO',25,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',25,79,'TEJIDO PULMONAR',224,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',26,81,'CULTIVO LÍQUIDO',95,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',27,82,'CULTIVO',93,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',28,83,'ABSCESO  ',1,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',29,86,'ADENOPATÍA CERVICAL',2,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',30,87,'ASPIRADO TRAQUEAL',3,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',31,88,'HUESO',4,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',32,89,'TEJIDO DE MAMA DERECHA',5,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',33,90,'TEJIDO DE MAMA IZQUIERDA',6,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',34,91,'TEJIDO GANGLIONAR',7,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',35,92,'TEJIDO PLEURAL',8,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',36,93,'FLUIDO GÁSTRICO',11,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',37,94,'LAVADO BRONCO ALVEOLAR',13,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',38,95,'LAVADO BRONQUIAL',14,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',39,96,'LIQUIDO ARTICULAR',15,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',40,97,'LÍQUIDO PERITONEAL',17,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',41,98,'LIQUIDO PLEURAL',18,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',42,99,'LÍQUIDO SINOVIAL',19,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',43,100,'SECRECIÓN DE HERIDA',22,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',44,101,'SECRECIÓN DE MAMA',23,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',45,102,'SECRECIÓN VAGINAL',24,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',46,103,'TEJIDO DE CEREBRO',26,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',47,106,'MÉDULA OSEA',127,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',48,107,'SECRECIÓN OCULAR',171,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',49,116,'SECRECIÓN ENDOCERVICAL',161,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',50,117,'SECRECIÓN OROFARINGE',173,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',51,118,'SECRECIÓN URETRAL',182,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',52,134,'PESTE',133,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',53,142,'AISLADO DE CULTIVO LIQUIDO',75,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',54,144,'LIQUIDO LINFATICO',121,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',55,146,'DRENAJE ABSCESO PERITONEAL',97,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',56,148,'HERIDA',104,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',57,149,'LIQUIDO PERICARDICO',122,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',58,150,'LIQUIDO DE DRENAJE',114,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',59,151,'LIQUIDO SEROSO',123,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',60,152,'LIQUIDO FOLICULO DE OVARIO',118,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',61,153,'MUCOSA DE COLON',128,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',62,155,'PLEURA PARIETAL',135,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',63,157,'SECRECION DE FISTULA',150,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',64,158,'SECRECION ESCROTAL',163,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',65,159,'SECRECION DE CUELLO',148,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',66,160,'SECRECION GANGLIONAR',165,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',67,161,'SECRECION PURULENTA',177,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',68,162,'TEJIDO SENO PARANASAL',226,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',69,163,'TEJIDO MAMARIO',218,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',70,164,'TUMOR CERVICAL',233,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',71,165,'SECRECION ENDOTRAQUEAL',162,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',72,166,'BILIS',87,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',73,167,'QUISTE OVARICO',137,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',74,168,'SECRECION DIVERSO',160,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',75,169,'INTRABDOMINAL / PERITONEO',108,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',76,170,'SECRECION LUMBAR',169,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',77,171,'TEJIDO BRONQUIAL',185,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',78,172,'TEJIDO TRAQUEAL',227,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',79,173,'TEJIDO DE PIEL',202,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',80,174,'TEJIDO DE PERICARDIO',201,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',81,175,'ABSCESO DE RIÑON',48,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',82,176,'ABSCESO HIGADO',53,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',83,177,'ABSCESO DE PIERNA DERECHA',46,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',84,178,'ABSCESO DE PIERNA IZQUIERDA',47,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',85,179,'ABSCESO DE MAMA DERECHA',40,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',86,180,'ABSCESO DE MAMA IZQUIERDA',41,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',87,181,'ABSCESO PERINEAL',63,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',88,182,'ABSCESO LUMBAR',56,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',89,183,'ABSCESO CERVICAL',34,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',90,184,'ABSCESO RENAL',69,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',91,185,'ABSCESO PERIRENAL/RENAL',64,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',92,186,'ABSCESO DE AXILA DERECHA',36,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',93,187,'ABSCESO DE AXILA IZQUIERDA',37,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',94,188,'ABSCESO PERITONEAL',65,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',95,189,'LIQUIDO TORAXICO',125,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',96,190,'LIQUIDO GASTRICO',119,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',97,191,'ASPIRADO BRONCO ALVEOLAR',79,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',98,192,'GANGLIO CERVICAL',101,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',99,193,'TUMOR HOMBRO IZQUIERDO',236,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',100,194,'TUMOR HOMBRO DERECHO',235,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',101,195,'SECRECION ADENOPATIA INGUINAL',143,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',102,196,'SECRECION VESICULA BILIAR',183,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',103,197,'ABSCESO SUBFRENICO ABDOMINAL',71,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',104,198,'SECRECION RENAL',179,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',105,199,'SECRECION DE PIEL',155,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',106,200,'TEJIDO ENDOBRONQUIAL',209,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',107,201,'TEJIDO FIBRINOIDEO - OSEO',211,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',108,202,'ABSCESO GANGLIONAR',52,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',109,203,'TEJIDO VERTEBRAL',229,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',110,204,'EMPIEMA PLEURAL',98,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',111,205,'ABSCESO DE PARED TORAXICA',45,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',112,206,'ABSCESO DE MUSLO',44,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',113,207,'SECRECION BRONQUIAL',145,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',114,208,'ADN',74,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',115,209,'SECRECION PERIANAL',175,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',116,210,'ABSCESO PERIAURICULAR DERECHO',61,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',117,211,'ABSCESO PERIAURICULAR DERECHO',61,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',118,212,'TEJIDO DE LARINGE',195,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',119,213,'LIQUIDO ESCROTAL',117,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',120,214,'SECRECION HEPATICA',166,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',121,215,'SECRECION ILEOSTOMIA',167,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',122,216,'TEJIDO CERVICAL',186,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',123,218,'TEJIDO MEDULA OSEA',219,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',124,219,'SECRECION PRE-AURICULAR',176,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',125,220,'ABSCESO RETROAURICULAR',70,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',126,221,'ASPIRADO NASOFARINGEO',86,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',127,222,'TEJIDO DE COLON',191,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',128,223,'ABSCESO DE GANGLIO AXILAR',38,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',129,224,'TEJIDO ILEON',216,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',130,225,'SECRECION FARINGEA',164,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',131,226,'SECRECION INTESTINAL',168,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',132,227,'ABSCESO APENDICULAR',31,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',133,228,'LIQUIDO BRONQUIAL',113,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',134,229,'LIQUIDO AMNIOTICO',111,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',135,230,'TEJIDO GANGLIO CERVICAL',213,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',136,231,'LIQUIDO TESTICULAR',124,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',137,232,'TEJIDO ESOFAGICO',210,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',138,233,'ABSCESO PARAVERTEBRAL',60,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',139,234,'SECRECION MAXILAR',170,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',140,235,'TEJIDO OSTEOMIELITICO',222,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',141,236,'TEJIDO INTESTINAL',217,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',142,237,'TEJIDO DE TORAX',206,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',143,238,'HUMOR VITREO',107,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',144,239,'ASPIRADO MEDULA OSEA',85,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',145,240,'SECRECION DE OIDO',154,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',146,241,'SECRECION RETROPERITONEAL',180,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',147,242,'TEJIDO HEPATICO',215,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',148,243,'ABSCESO INGUINAL',54,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',149,244,'TEJIDO DE PLACENTA',203,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',150,245,'TEJIDO DE CORDON UMBILICAL',192,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',151,247,'DISCO VERTEBRAL N° 2',96,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',152,248,'PLATILLO N° 1 EN CUERPO VERTEBRAL',134,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',153,249,'SECRECION DE TORAX',157,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',154,250,'ABSCESO PANCREATICO',59,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',155,251,'ABSCESO DE TORAX',49,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',156,252,'MUCOSA DUODENAL',129,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',157,253,'POST ASPIRADO BRONQUIAL',136,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',158,254,'CUERPO VERTEBRAL CERVICAL',92,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',159,255,'MUSLO (EXTRACCIÓN ESCISIONAL)',131,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',160,256,'ANTEBRAZO (EXTRACCION ESCISIONAL)',77,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',161,257,'ABSCESO MUSCULO PSOAS',58,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',162,258,'TEJIDO DE DUODENO',193,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',163,259,'ABSCESO ABDOMINAL',30,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',164,260,'LIQUIDO INTRATUMORAL',120,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',165,261,'TEJIDO VERTEBRAL LUMBAR',232,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',166,262,'TEJIDO VERTEBRAL CERVICAL',230,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',167,263,'TEJIDO VERTEBRAL DORSAL',231,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',168,264,'ASPIRADO LARINGEO',84,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',169,265,'CEPILLADO BRONQUIAL',90,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',170,266,'TEJIDO OSEO',220,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',171,267,'TEJIDO DE PALADAR BLANDO',200,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',172,268,'ABSCESO CEREBRAL',33,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',173,269,'TEJIDO GANGLIO ABDOMINAL',212,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',174,270,'TEJIDO TUMORACION CARDIACA',228,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',175,272,'ABSCESO INTRAABDOMINAL',55,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',176,273,'SECRECION DE GLUTEO',152,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',177,275,'ABSCESO CARA',32,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',178,276,'LIQUIDO ENDOCERVICAL DE TUMOR',116,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',179,277,'LIQUIDO DE MAMA',115,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',180,278,'ABSCESO EPIDIDIMO/TESTICULO DERECHO',50,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',181,279,'TEJIDO DE ESTOMAGO',194,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',182,280,'TEJIDO DE ANO',188,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',183,282,'NODULO HEPATICO',132,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',184,283,'TEJIDO CUERPO VERTEBRAL',187,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',185,284,'SECRECION ADENITIS ASBCEDADA',142,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',186,285,'ABSCESO DE GLUTEO',39,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',187,286,'GANGLIO CERVICAL IZQUIERDO',102,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',188,287,'ABSCESO CUTANEO',35,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',189,288,'SECRECION DE TUMORACION',158,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',190,289,'SECRECCION MUSCULAR DE CADERA DERECHA',139,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',191,290,'SECRECCION MUSCULAR DE CADERA IZQUIERDA',140,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',192,291,'TEJIDO RECTAL',225,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',193,292,'ABSCESO MAMARIO',57,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',194,293,'ABSCESO SUBMAXILAR',72,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',195,294,'SECRECION TRAQUEAL',181,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',196,295,'TEJIDO DE MEDULA ESPINAL',197,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',197,297,'TEJIDO DE MUCOSA RECTAL',199,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',198,298,'TEJIDO DE MUCOSA DE ILEO',198,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',199,299,'TEJIDO PREVERTEBRAL',223,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',200,300,'TEJIDO DE TIBIA IZQUIERDA',205,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',201,301,'TEJIDO DE RECTO DISTAL',204,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',202,302,'GANGLIO LINFATICO',103,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',203,303,'ASPIRADO ENDOBRONQUIAL',81,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',204,304,'TEJIDO GASTRICO',214,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',205,305,'SECRECION PARAESPINAL DERECHO',174,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',206,306,'ABSCESO DE MANO DERECHA',42,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',207,307,'ABSCESO DE MANO IZQUIERDA',43,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',208,308,'TUMOR DE MAMA DERECHA',234,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',209,309,'TEJIDO DE TUMOR',207,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',210,310,'TEJIDO DE MANO DERECHA',196,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',211,311,'TEJIDO DE TUMOR DEDO INDICE MANO DERECHA',208,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',212,312,'SECRECION ABDOMINAL',141,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',213,314,'TEJIDO DE AXILA DERECHA',189,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',214,315,'TEJIDO DE AXILA IZQUIERDA',190,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',215,316,'SECRECCION ABSCESO CERVICAL',138,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',216,317,'ABSCESO VERTEBRAL',73,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',217,318,'ABSCESO PULMONAR',68,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',218,322,'ABSCESO EPIDURAL',51,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',219,323,'FISTULA PECTORAL IZQUIERDA',99,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',220,325,'TEJIDO OSTEOARTICULAR',221,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',221,326,'SECRECION DE COXIS',147,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',222,327,'SECRECION ARTICULAR DEL SEGUNDO DEDO DE MANO DERECHA',144,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',223,328,'SECRECION DE LIQUIDO PULMONAR',153,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',224,329,'FONDO DE SACO RECTOVESICAL',100,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',225,330,'SECRECIÓN DE REGIÓN SUBMENTONIANA',156,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',226,331,'ABSCESO PSOAS DERECHO',66,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',227,332,'ABSCESO PSOAS IZQUIERDO',67,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',228,333,'SECRECION DE ESCAPULA',149,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',229,334,'SECRECION DE FISURA',151,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',230,335,'COLECCION DE ABSCESO DE ANTEBRAZO IZQUIERDO',91,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',231,336,'SECRECION DE TUMORACION SUB MAXILAR',159,1,getdate())
Insert into TramaDatos(idTabla, IdTablaHija,Campo1,Campo3,Campo4,Campo5,McaInh,fechaRegistro)    values ('EQUIVALENCIA','TIPOMUESTRA',233,-1,'OTROS',238,1,getdate())


sp_helptext pNLS_ReportexOrden_DatosMuestra

  
/*******************************************************************************          
Descripcion: Obtiene informacion de ordeny de datos de la muestra.          
Creado por: Terceros          
Fecha Creacion: 01/01/2017          
Modificacion: Se agegaron comentarios          
exec pNLS_ReportexOrden_DatosMuestra '4CB9B0B8-6363-4F8C-BBB4-28A3D2334134',23927,'2C50FF5F-DF43-40E2-BE80-17DC9E48B6A5,159811CE-F79D-4BE8-9034-073BFB6DA34E'         
   Se visualiza la muestra primaria del examen - Marcos Mejia 04-11-2019           
*******************************************************************************/          
CREATE PROCEDURE [dbo].[pNLS_ReportexOrden_DatosMuestra]          
@idOrden uniqueidentifier,          
@idLaboratorioDestino int,          
@idOrdenExamen varchar(1000)          
AS          
BEGIN          
--  
Declare @idTipoMuestraPrimaria int  , @ExamenDiabetes int, @tipoExamen int, @TipoMuestraPrimaria varchar(50)    
PRINT 'inicia'  
Select @tipoExamen = COUNT(1) from OrdenExamen     
where idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))     
--and idExamen in (select idExamen from Examen where idExamenAgrupado in (5,6))       
and idEnfermedad = 1005634    
and idTipoMuestra in (75,142,143)   
--  
if @tipoExamen >  0    
Begin  
PRINT 1  
 select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre    
 --select tm.idTipoMuestra, tm.nombre    
 from OrdenExamen oe (nolock)    
 inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and conformeP = 1        
 inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra        
 where  idOrdenMuestraRecepcion in         
 (select isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)    
    from OrdenExamen oe     
    inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
    inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial        
    where oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ',')))    
End  
--else  
--begin   
--PRINT 2  
--select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre    
----select tm.idTipoMuestra, tm.nombre    
--from OrdenExamen oe (nolock)    
--inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
--inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra        
--where  oe.idOrdenExamen  in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))      
--end  
  
print 'sigue'  
 print (@idTipoMuestraPrimaria)     
select @ExamenDiabetes = count(1)      
from orden  o(nolock)      
inner join OrdenExamen oe(nolock) on o.idOrden = oe.idOrden      
where idEnfermedad = 1005684  
and o.idOrden = @idOrden      
--    select * from enfermedad where idEnfermedad in (1005684,1005685)    
if @ExamenDiabetes >= 1      
Begin     
print 'diabtes'  
select distinct o.idOrden, o.idEstablecimiento,mc.codificacion as ID_Muestra, tm.nombre as TipoMuestraPrimaria,          
 ed.codigoUnico+' - '+ed.nombre as EESS_LAB_Destino,          
 --convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion        
  Case when (Select Count(1) from Informe inf (NOLOCK) where inf.idOrdenExamen = oe.idOrdenExamen and inf.idOrden = o.idOrden) >= 1 Then    
 convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108)    
 Else convert(varchar(10),om.fechaColeccion,103) end as FechaHoraColeccion      
 from Orden o (nolock)          
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden           
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
 left join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen     
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito          
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial           
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden          
 inner join TipoMuestra tm (nolock) on  tm.idTipoMuestra = om.idTipoMuestra--isnull(@idTipoMuestraPrimaria,om.idTipoMuestra)        
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
 JOIN dbo.Usuario u (NOLOCK) ON oe.idUsuarioIngreso = u.idUsuario          
 JOIN dbo.Usuario u2 (NOLOCK) ON oe.idUsuarioValidado = u2.idUsuario          
 left join Paciente p (nolock) on p.idPaciente = o.idPaciente           
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito          
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))          
 left join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7           
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1          
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6          
 and oe.validado = 1 and o.idOrden = @idOrden  and oe.estatusE = 11      
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))       
 order by TipoMuestraPrimaria        
end      
else      
Begin      
   PRINT @TipoMuestraPrimaria  
    
 select   
 distinct o.idOrden, o.idEstablecimiento,mc.codificacion as ID_Muestra,     
 case when @tipoExamen > 0 and @idTipoMuestraPrimaria in (75,142,143) and oe.idEnfermedad = 1005634 then [dbo].[fNLS_DevuelveValorDatoClinico](@idOrden,500,1005634,159)   
      when @TipoMuestraPrimaria = '' or @TipoMuestraPrimaria is null then tm.nombre  
   else @TipoMuestraPrimaria end as TipoMuestraPrimaria,      
 tm.nombre as TipoMuestraProcesada,    
 ed.codigoUnico+' - '+ed.nombre as EESS_LAB_DestinoD,           
convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108) as FechaHoraColeccion      
 --Case when (Select Count(1) from Informe inf (NOLOCK) where inf.idOrdenExamen = oe.idOrdenExamen and inf.idOrden = o.idOrden) >= 1   
 --Then convert(varchar(10),om.fechaColeccion,103)+' - '+ convert(varchar(5),om.horaColeccion,108)    
 --Else convert(varchar(10),om.fechaColeccion,103) end as FechaHoraColeccion      
 from Orden o (nolock)          
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden           
 inner join Examen ex (nolock) on ex.idExamen = oe.idExamen           
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad           
 inner join ExamenMetodo em (nolock) on em.idExamenMetodo = oe.idExamenMetodo           
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen          
 INNER JOIN dbo.Analito a (NOLOCK) ON a.idAnalito = ora.idAnalito          
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento and e.tipo = 1          
 inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden           
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=o.idOrden           
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial           
 and omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden          
 inner join TipoMuestra tm (nolock) on  tm.idTipoMuestra = om.idTipoMuestra--isnull(@idTipoMuestra,om.idTipoMuestra)        
 INNER JOIN Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino          
 JOIN dbo.Usuario u (NOLOCK) ON oe.idUsuarioIngreso = u.idUsuario          
 JOIN dbo.Usuario u2 (NOLOCK) ON oe.idUsuarioValidado = u2.idUsuario          
 inner join Paciente p (nolock) on p.idPaciente = o.idPaciente           
 LEFT JOIN dbo.AnalitoValorNormal avn (NOLOCK) ON avn.idAnalito = a.idAnalito          
 and ((a.tipo = 1 and avn.grupoGenero =p.genero) or (a.tipo = 3))          
 INNER join ListaDetalle ldtd (nolock) on p.tipoDocumento = ldtd.idDetalleLista and ldtd.idLista = 7           
 where o.estado = 1 and ora.estado = 1 and omr.estado = 1 and oe.estado = 1 and om.estado = 1          
 and omr.conformeR = 1 and omr.conformeP=1 and omr.estatusP=6          
 and oe.validado = 1 and o.idOrden = @idOrden   and oe.estatusE = 11      
 and ((@idLaboratorioDestino = 991 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento where idLaboratorio = 1)) or (omr.idLaboratorioDestino=@idLaboratorioDestino))         
 and oe.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))          
 order by TipoMuestraPrimaria           
END      
End    



Create Function fNLS_ObtieneMuestraPrimariaTbc(@idOrdenExamen uniqueidentifier)   
RETURNS varchar(100)   
AS   
BEGIN   
--
declare @tipoExamen int, @idTipoMuestraPrimaria int, @TipoMuestraPrimaria varchar(100), @dato varchar(100)
--
Select @tipoExamen = COUNT(1)      
from OrdenExamen oe (nolock) 
where oe.idOrdenExamen = @idOrdenExamen and idEnfermedad = 1005634 and idTipoMuestra in (75,142,143) 
--
if @tipoExamen >  0    
Begin  
 select top 1 @idTipoMuestraPrimaria = tm.idTipoMuestra, @TipoMuestraPrimaria = tm.nombre 
 from OrdenExamen oe (nolock)    
 inner join OrdenMaterial om (nolock) on oe.idOrdenExamen = om.idOrdenExamen        
 inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial and conformeP = 1        
 inner join TipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra        
 where  idOrdenMuestraRecepcion in         
 (select isnull(omr.idOrdenMuestraRecepcionAnterior,omr.idOrdenMuestraRecepcion)    
    from OrdenExamen oe1 (nolock)
    inner join OrdenMaterial om (nolock) on oe1.idOrdenExamen = om.idOrdenExamen        
    inner join OrdenMuestraRecepcion omr (nolock) on om.idOrdenMaterial = omr.idOrdenMaterial        
    where oe1.idOrdenExamen  = @idOrdenExamen)
End
--
select @dato = 
(case  when @tipoExamen > 0 and @idTipoMuestraPrimaria in (75,142,143) and oe.idEnfermedad = 1005634 then [dbo].[fNLS_DevuelveValorDatoClinico](o.idOrden,500,1005634,159)   
       when @TipoMuestraPrimaria = '' or @TipoMuestraPrimaria is null then tm.nombre  
       else @TipoMuestraPrimaria end)
from Orden o (nolock)          
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden 
inner join tipoMuestra tm (nolock) on oe.idTipoMuestra = tm.idTipoMuestra
where idOrdenExamen = @idOrdenExamen
and oe.idEnfermedad = 1005634
--
return @dato
--
End


exec Interoperabilidad.InterfazSIGTB 1,'10867295'  
select * from OrdenResultadoAnalitoDetalle where idAnalito = '10996AB3-96F1-4F7A-B696-3BD45F20C5BD'
select  * from AnalitoCabeceraVariable where idAnalito = '10996AB3-96F1-4F7A-B696-3BD45F20C5BD'
select  * from AnalitoCabeceraVariable where idAnalito = '328F9B6E-8150-4354-9EF2-4C82BF623798'

select * from analito where idanalito = '10996AB3-96F1-4F7A-B696-3BD45F20C5BD'
select * from analito where idanalito = '328F9B6E-8150-4354-9EF2-4C82BF623798'
select * from AnalitoOpcionResultado where idanalito = '328F9B6E-8150-4354-9EF2-4C82BF623798' and estado = 1

SELECT id as codigo,idOrdenExamen,idOrdenResultadoAnalito,
		            descripcion = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = id),
		            resultado   = (select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado)  = value and idOpcionParent = id)
from DBO.fNLS_ResultadosJson('[{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"10996AB3-96F1-4F7A-B696-3BD45F20C5BD","Value":"1491","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"combo"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1492","Value":"1496","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"combo"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1497","Value":"1505","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"combo"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1498","Value":"1508","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"combo"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1499","Value":"1513","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"combo"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1492","Value":"on","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"checkbox"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1497","Value":"on","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"checkbox"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1498","Value":"on","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"checkbox"},{"AnalitoId":"10996ab3-96f1-4f7a-b696-3bd45f20c5bd","Id":"1499","Value":"on","IdOrdenExamen":"de0f0966-8d07-4060-8038-2305e88fdc82","IdOrdenResultadoAnalito":"5e73d9a5-a113-4023-a57b-508da05cd692","Tipo":"checkbox"}]')
		where tipo = 'combo'
		and ISNUMERIC(id) = 1



SELECT *
from DBO.fNLS_ResultadosJson('[{"AnalitoId":"328f9b6e-8150-4354-9ef2-4c82bf623798","Id":"328F9B6E-8150-4354-9EF2-4C82BF623798","Value":"1175","IdOrdenExamen":"273d0877-a705-4874-b81e-2780bbb05500","IdOrdenResultadoAnalito":"68a42606-67dd-4c19-a54c-98270d5d8ba6","Tipo":"combo"}]')
		where tipo = 'combo'
		and ISNUMERIC(id) <> 1

        1496
1492
        select * from AnalitoOpcionResultado where idAnalitoOpcionResultado = '1175'
        select * from AnalitoOpcionResultado where idAnalito = '328F9B6E-8150-4354-9EF2-4C82BF623798'
