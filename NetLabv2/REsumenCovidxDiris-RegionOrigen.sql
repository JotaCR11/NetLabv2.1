
PNLS_ObtieneMuestrasRecibidasINSCOVID 11,2022,2,''
Alter Proc PNLS_ObtieneMuestrasRecibidasINSCOVID(
@Mes int, @Anio int, @Tipo int, @Region varchar(100))
AS
/*
Drop table #tbl_Nominal
Drop table #tbl_NominalEESS
*/
--
--set @FechaIni = '01/11/2022'
--set @FechaHasta = '16/11/2022'
--set @Tipo = 2
--set @Region = ''
--
Create table #tbl_Nominal (id int identity(1,1), codigoOrden varchar(12), EESSDidaOrigen varchar(200), Region varchar(100) ,FechaRecepcionROM datetime,FechaValidado datetime,CriteriosRechazo varchar(max), convResultado varchar(max), EstatusResultado varchar(100))
--
Create table #tbl_NominalEESS(id int identity(1,1),Region varchar(100),Diris varchar(100), dia int,mes int,
ResPendFinalizar int,
ResObsVerificador int,
PendVerificacion int,
ResVerificado int,
RechLabRom int,
RechazoLab int,
RechazoRom int,
ResPendiente int,   
PendRecepRom int,
Total int)
--
--
if @Tipo = 1
Begin
Insert into #tbl_Nominal
select distinct                
o.codigoOrden,       
Case When UbigeoEstablecimientoOrigen.nombreDISA = 'DIRECCIÓN DE REDES INTEGRADAS DE SALUD LIMA CENTRO' Then 'DIRIS LIMA CENTRO' 
     When UbigeoEstablecimientoOrigen.nombreDISA = 'DIRECCIÓN DE REDES INTEGRADAS DE SALUD LIMA SUR'    Then 'DIRIS LIMA SUR' 
     When UbigeoEstablecimientoOrigen.nombreDISA = 'DIRECCIÓN DE REDES INTEGRADAS DE SALUD LIMA NORTE'  Then 'DIRIS LIMA NORTE' 
     When UbigeoEstablecimientoOrigen.nombreDISA = 'DIRECCIÓN DE REDES INTEGRADAS DE SALUD LIMA ESTE'   Then 'DIRIS LIMA ESTE' 
Else UbigeoEstablecimientoOrigen.nombreDISA End as EESSDisaOrigen,  
UbigeoEstablecimientoOrigen.Departamento Region,
Case When omr.conformeR is not null and omr.estatusR > 2 and ed.idLaboratorio = 1 Then      
convert(varchar(10),o.fechaRecepcionRomINS,103) else convert(varchar(10),omr.fechaRecepcion,103) end as FechaRecepcionROM,     
Case When oe.estatusE = 11 Then convert(varchar(10),oe.fechavalidado,103) else '' end as FechaValidado,            
(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
 ) = 0              
 Then              
 (SELECT convert(char(4),cr.idCriterioRechazo) +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion 
 FOR XML PATH(''))              
 else              
 (SELECT convert(char(4),cr.idCriterioRechazo) +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion 
 FOR XML PATH(''))              
 end) as CriteriosRechazo, 
 case when oe.estatusE = 11 then       
 Replace(RTrim(LTrim(ora.convResultado)),'-','')       
 else '' end as convResultado,         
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
End) as EstatusResultado       
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado > 0 and oe.estatusSol = 0   
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento       
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5                
inner join Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino   -- revisar   
inner join establecimientoNominal UbigeoEstablecimientoDestino on ed.idEstablecimiento = UbigeoEstablecimientoDestino.idestablecimiento       
where Month(convert(date,o.fechaRecepcionRomINS)) = @Mes and Year(convert(date,o.fechaRecepcionRomINS)) = @Anio and  
oe.idExamen in('C5F591F3-C858-42CA-8CC8-32B42972F13B','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','AC902142-398F-4FF3-8D29-B353329F73F4','45AAEE5B-6719-402E-8C73-BC4F813A1F7F')  
and omr.idLaboratorioDestino in (991,24023)  
--AND UbigeoEstablecimientoDestino.Departamento = 'LIMA'  
and UbigeoEstablecimientoOrigen.nombreDISA like 'DIRECCIÓN DE REDES INTEGRADAS DE SALUD%'
end
if @Tipo = 2
Begin
--select * from #tbl_Nominal
Insert into #tbl_Nominal
select distinct                
o.codigoOrden,       
UbigeoEstablecimientoOrigen.nombreDISA EESSDisaOrigen,  
UbigeoEstablecimientoOrigen.Departamento Region,
Case When omr.conformeR is not null and omr.estatusR > 2 and ed.idLaboratorio = 1 Then      
convert(varchar(10),o.fechaRecepcionRomINS,103) else convert(varchar(10),omr.fechaRecepcion,103) end as FechaRecepcionROM,     
Case When oe.estatusE = 11 Then convert(varchar(10),oe.fechavalidado,103) else '' end as FechaValidado,            
(Case When (SELECT Count(1) FROM OrdenMuestraResultadoRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion
 ) = 0              
 Then              
 (SELECT convert(char(4),cr.idCriterioRechazo) +',' AS 'data()' FROM OrdenMuestraRecepcionRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion 
 FOR XML PATH(''))              
 else              
 (SELECT convert(char(4),cr.idCriterioRechazo) +',' AS 'data()' FROM OrdenMuestraResultadoRechazo omr2                  
inner join CriterioRechazo cr on omr2.idCriterioRechazo= cr.idCriterioRechazo                  
 WHERE omr2.idOrdenMuestraRecepcion=omr.idOrdenMuestraRecepcion 
 FOR XML PATH(''))              
 end) as CriteriosRechazo, 
 case when oe.estatusE = 11 then       
 Replace(RTrim(LTrim(ora.convResultado)),'-','')       
 else '' end as convResultado,         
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
End) as EstatusResultado       
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado > 0 and oe.estatusSol = 0   
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
left join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento       
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5                
inner join Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino   -- revisar   
inner join establecimientoNominal UbigeoEstablecimientoDestino on ed.idEstablecimiento = UbigeoEstablecimientoDestino.idestablecimiento       
where Month(convert(date,o.fechaRecepcionRomINS)) = @Mes and Year(convert(date,o.fechaRecepcionRomINS)) = @Anio and  
oe.idExamen in('C5F591F3-C858-42CA-8CC8-32B42972F13B','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','AC902142-398F-4FF3-8D29-B353329F73F4','45AAEE5B-6719-402E-8C73-BC4F813A1F7F')  
and omr.idLaboratorioDestino in (991,24023)  
AND (@Region is null or @Region= '' or UbigeoEstablecimientoOrigen.Departamento = @Region)
--
End
--
Delete from #tbl_Nominal where  EstatusResultado in ('Rechazo Laboratorio','Rechazo Rom')
and Exists (select item from dbo.fNLS_SplitString(CriteriosRechazo,',') where item in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131))
--select * from #tbl_Nominal order by id
--
Insert into #tbl_NominalEESS
SELECT Region,EESSDidaOrigen,dia,mes,
isnull([Resultado pendiente finalizar],0),
isnull([Resultado rechazado en verificacion],0),
isnull([Pendiente Verificación de Resultados],0),
isnull([Resultado Verificado],0),
isnull([Rechazo Laboratorio/Rechazo Rom],0),
isnull([Rechazo Laboratorio],0),
isnull([Rechazo Rom],0),
isnull([Resultado Pendiente],0),
isnull([Pendiente Recepcion por Rom],0),

(isnull([Resultado pendiente finalizar],0)+
isnull([Resultado rechazado en verificacion],0)+
isnull([Pendiente Verificación de Resultados],0)+
isnull([Resultado Verificado],0)+
isnull([Rechazo Laboratorio/Rechazo Rom],0)+
isnull([Rechazo Laboratorio],0)+
isnull([Rechazo Rom],0)+
isnull([Resultado Pendiente],0)+
isnull([Pendiente Recepcion por Rom],0))
FROM
(
    select  count(codigoOrden) Total ,
            EESSDidaOrigen,
            Region, 
            day(FechaRecepcionROM) Dia,
            month(FechaRecepcionROM) Mes,
            EstatusResultado 
    from #tbl_Nominal 
    group by EESSDidaOrigen,FechaRecepcionROM,EstatusResultado,Region
) AS SourceTable PIVOT(MAX(Total) 
FOR [EstatusResultado] IN( 
[Rechazo Rom],
[Resultado rechazado en verificacion],
[Resultado Verificado],
[Rechazo Laboratorio],
[Pendiente Verificación de Resultados],
[Resultado Pendiente],
[Pendiente Recepcion por Rom],
[Rechazo Laboratorio/Rechazo Rom],
[Resultado pendiente finalizar])) AS PivotTable;
--
select * from #tbl_NominalEESS
--
if @Tipo = 1
Begin
SELECT Diris,
Mes,
Isnull([1],0) as '1',Isnull([2],0) as '2',Isnull([3],0) as '3',IsNull([4],0) as '4',IsNull([5],0) as '5',IsNull([6],0) as '6',
IsNull([7],0) as '7',IsNull([8],0) as '8',Isnull([9],0) as '9',IsNull([10],0) as '10',
Isnull([11],0) as '11',Isnull([12],0) as '12',Isnull([13],0) as '13',Isnull([14],0) as '14',Isnull([15],0) as '15',Isnull([16],0) as '16',Isnull([17],0) as '17',
Isnull([18],0) as '18',Isnull([19],0) as '19',Isnull([20],0) as '20',Isnull([21],0) as '21',Isnull([22],0) as '22',Isnull([23],0) as '23',Isnull([24],0) as '24',
Isnull([25],0) as '25',Isnull([26],0) as '26',Isnull([27],0) as '27',Isnull([28],0) as '28',Isnull([29],0) as '29',Isnull([30],0) as '30',Isnull([31],0) as '31'
, (
Isnull([1],0)+Isnull([2],0)+Isnull([3],0)+IsNull([4],0)+IsNull([5],0)+IsNull([6],0)+IsNull([7],0)+IsNull([8],0)+Isnull([9],0)+IsNull([10],0)+
              Isnull([11],0)+Isnull([12],0)+Isnull([13],0)+Isnull([14],0)+Isnull([15],0)+Isnull([16],0)+Isnull([17],0)+Isnull([18],0)+Isnull([19],0)+Isnull([20],0)+
              Isnull([21],0)+Isnull([22],0)+Isnull([23],0)+Isnull([24],0)+Isnull([25],0)+Isnull([26],0)+Isnull([27],0)+Isnull([28],0)+Isnull([29],0)+Isnull([30],0)+Isnull([31],0)
)Total
FROM
(
    select   Sum(Total) total ,
             Diris,
             Dia,
             Mes
    from #tbl_NominalEESS 
    group by Diris,dia,mes
) AS SourceTable PIVOT(MAX(Total) 
FOR [dia] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],
              [11],[12],[13],[14],[15],[16],[17],[18],[19],[20],
              [21],[22],[23],[24],[25],[26],[27],[28],[29],[30],[31])) AS PvtDiaMes;
End
if @Tipo = 2 
Begin
SELECT Region,
Mes,
Isnull([1],0) as '1',Isnull([2],0) as '2',Isnull([3],0) as '3',IsNull([4],0) as '4',IsNull([5],0) as '5',IsNull([6],0) as '6',
IsNull([7],0) as '7',IsNull([8],0) as '8',Isnull([9],0) as '9',IsNull([10],0) as '10',
Isnull([11],0) as '11',Isnull([12],0) as '12',Isnull([13],0) as '13',Isnull([14],0) as '14',Isnull([15],0) as '15',Isnull([16],0) as '16',Isnull([17],0) as '17',
Isnull([18],0) as '18',Isnull([19],0) as '19',Isnull([20],0) as '20',Isnull([21],0) as '21',Isnull([22],0) as '22',Isnull([23],0) as '23',Isnull([24],0) as '24',
Isnull([25],0) as '25',Isnull([26],0) as '26',Isnull([27],0) as '27',Isnull([28],0) as '28',Isnull([29],0) as '29',Isnull([30],0) as '30',Isnull([31],0) as '31'
, (
Isnull([1],0)+Isnull([2],0)+Isnull([3],0)+IsNull([4],0)+IsNull([5],0)+IsNull([6],0)+IsNull([7],0)+IsNull([8],0)+Isnull([9],0)+IsNull([10],0)+
              Isnull([11],0)+Isnull([12],0)+Isnull([13],0)+Isnull([14],0)+Isnull([15],0)+Isnull([16],0)+Isnull([17],0)+Isnull([18],0)+Isnull([19],0)+Isnull([20],0)+
              Isnull([21],0)+Isnull([22],0)+Isnull([23],0)+Isnull([24],0)+Isnull([25],0)+Isnull([26],0)+Isnull([27],0)+Isnull([28],0)+Isnull([29],0)+Isnull([30],0)+Isnull([31],0)
)Total
FROM
(
    select   Sum(Total) total ,
             Region,
             Dia,
             Mes
    from #tbl_NominalEESS     
    group by Region,dia,mes
) AS SourceTable PIVOT(MAX(Total) 
FOR [dia] IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],
              [11],[12],[13],[14],[15],[16],[17],[18],[19],[20],
              [21],[22],[23],[24],[25],[26],[27],[28],[29],[30],[31])) AS PvtDiaMes;
End

--
/*
select 
(select 
count(codigoOrden) Total,
EESSDidaOrigen,
Region, 
day(FechaRecepcionROM) Dia,
month(FechaRecepcionROM) Mes,
EstatusResultado 
from #tbl_Nominal where EstatusResultado = 'Rechazo Rom'
)
select count(codigoOrden) Total ,EESSDidaOrigen,
day(FechaRecepcionROM),
month(FechaRecepcionROM)
from #tbl_Nominal 
where EstatusResultado = 'Resultado Verificado'
group by EESSDidaOrigen,day(FechaRecepcionROM),
month(FechaRecepcionROM)
order by day(FechaRecepcionROM),
month(FechaRecepcionROM)


Declare 
@codigoOrden varchar(12), @EESSDidaOrigen varchar(200), @Region varchar(100) ,@FechaRecepcionROM datetime,@FechaValidado datetime,@CriteriosRechazo varchar(max), @convResultado varchar(max), @EstatusResultado varchar(100)
--
Declare cCursorCv CURSOR
FOR
select codigoOrden , EESSDidaOrigen, Region ,FechaRecepcionROM ,FechaValidado,CriteriosRechazo, convResultado, EstatusResultado
 from #tbl_Nominal where EstatusResultado in ('Rechazo Laboratorio','Rechazo Rom')
--
OPEN cCursorCv 
FETCH NEXT FROM cCursorCv INTO  @codigoOrden , @EESSDidaOrigen, @Region ,@FechaRecepcionROM ,@FechaValidado,@CriteriosRechazo, @convResultado, @EstatusResultado

WHILE @@FETCH_STATUS = 0
BEGIN Try
     If Exists (select item from dbo.fNLS_SplitString(@CriteriosRechazo,',') where item in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131))
     Begin
      print @CriteriosRechazo
     End
    FETCH NEXT FROM cCursorCv INTO @codigoOrden , @EESSDidaOrigen, @Region ,@FechaRecepcionROM ,@FechaValidado,@CriteriosRechazo, @convResultado, @EstatusResultado
    END TRY  
BEGIN CATCH  
	FETCH NEXT FROM cCursorCv INTO @codigoOrden , @EESSDidaOrigen, @Region ,@FechaRecepcionROM ,@FechaValidado,@CriteriosRechazo, @convResultado, @EstatusResultado
END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursorCv;
DEALLOCATE cCursorCv;


Declare @i int, @x int, @CriteriosRechazo varchar(max)
select  @i = count(1) from #tbl_Nominal where  EstatusResultado in ('Rechazo Laboratorio','Rechazo Rom')
While @x <= @i
Begin
--
select @CriteriosRechazo = CriteriosRechazo from #tbl_Nominal where id = @i
--
print @CriteriosRechazo
If Exists (select item from dbo.fNLS_SplitString(@CriteriosRechazo,',') where item in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131))
     Begin
      --delete from #tbl_Nominal where id = @i
      print 1
      --select * from #tbl_Nominal where id = @i
     End
set @x = @x +1
End


where Not Exists (
select item from dbo.fNLS_SplitString(x.CriteriosRechazo,',') where item not in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131))

select item from dbo.fNLS_SplitString('75,',',') where item not in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131)
select item from dbo.fNLS_SplitString('21,',',') where item not in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131)
select item from dbo.fNLS_SplitString('53,',',') where item not in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131)

select item from dbo.fNLS_SplitString('75,',',') where item not in (1,25,34,52,68,75,76,79,101,102,103,104,105,106,107,108,109,112,113,126,127,131)

select * from dbo.fNLS_SplitString('1,2,21,24,110',',') where item in (3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,49,50,51,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,69,74,77,78,80,81,82,
83,84,85,86,87,88,90,91,92,93,94,95,96,97,98,99,100,110,111,114,115,116,117,118,119,120,121,122,123,124,125,128,129,130,132)

AND cr.idCriterioRechazo in (3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,49,50,51,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,69,74,77,78,80,81,82,
83,84,85,86,87,88,90,91,92,93,94,95,96,97,98,99,100,110,111,114,115,116,117,118,119,120,121,122,123,124,125,128,129,130,132) and cr.estado = 1


pNLS_DescargaDatosCovidRecepcionIns '01/11/2022','15/11/2022'

sp_helptext pNLS_DescargaDatosCovidRecepcionIns 


Por fecha de recepcion

DIRIS	ORGIEN	
REGIONES	DIRESA LIMA ES REGION	DE ORIGEN


--exec pNLS_DescargaDatosCovidRecepcionIns '01-11-2022','05-11-2022'  
CREATE procedure [dbo].[pNLS_DescargaDatosCovidRecepcionIns]  
@fechaInicio date,  
@fechaFin date  
as 
SELECT idCriterioREchazo,Glosa 
FROM CRITERIORECHAZO WHERE IdCriterioRechazo in (3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,49,50,51,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,69,74,77,78,80,81,82,
83,84,85,86,87,88,90,91,92,93,94,95,96,97,98,99,100,110,111,114,115,116,117,118,119,120,121,122,123,124,125,128,129,130,132) and estado = 1

  select * from criterioRechazo where estado = 1 idCriterioRechazo in (7,8,13,14,16,17,19,20,21,25,33,53,60,65,66,67,78,84,88,96,99,100)

  select * from establecimientoNominal
AUSENCIA DE MATERIAL GENETICO,
NO LLEGÓ MUESTRA,
MUESTRA DUPLICADAS (MENOR A 6 MESES),
ENVASE SIN ROTULACION,
MUESTRA SIN FICHA,
SIN RÓTULO DE IDENTIFICACIÓN,
ROTULO NO COINCIDE CON FICHA 

3,4,
6,


*/






--Total Covid INS

select Count(o.codigoOrden)
from Orden o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden  and oe.idEnfermedad = 1005680 and o.estado > 0 and oe.estatusSol = 0   
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen ) FROM OrdenResultadoAnalito x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)        
inner join Analito a (nolock) on ora.idAnalito = a.idAnalito and a.estado = 1          
inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento       
inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden             
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen and oeom.idOrdenMuestra = om.idOrdenMuestra        
inner join OrdenMaterial oma (nolock) on o.idOrden = oma.idOrden and oe.idOrdenExamen = oma.idOrdenExamen and om.idOrdenMuestra = oma.idOrdenMuestra          
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 and omr.estatus != 5                
inner join Establecimiento ed (nolock) on ed.idEstablecimiento = omr.idLaboratorioDestino   -- revisar   
inner join establecimientoNominal UbigeoEstablecimientoDestino on ed.idEstablecimiento = UbigeoEstablecimientoDestino.idestablecimiento       
where
Year(convert(date,o.fechaRegistro)) = 2021 and  
oe.estatusE = 11 and
a.idAnalito in ('E8CADD3E-2D8B-4F52-A883-C0C3196DF2A4','658DD06A-9D49-4539-A43B-5B72354041EA','F2A69469-D3A1-4F06-9E89-7060B1CFDD2B','6CDFC111-0882-46E2-85E3-16F9A167688D')
and omr.idLaboratorioDestino in (991,24023,995)
/*
select * from examen where nombre like '%arn%'
select * from examenanalito where idExamen =  '45AAEE5B-6719-402E-8C73-BC4F813A1F7F' --panel
select * from examenanalito where idExamen =  'C5F591F3-C858-42CA-8CC8-32B42972F13B' --convencional
*/