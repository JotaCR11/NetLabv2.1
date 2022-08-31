pNLS_MuestrasPendientesCOBAS
exec pNLS_MuestrasPendientesInmunochen
ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesInmunochen     
AS                    
BEGIN                    
    SET NOCOUNT ON    
    Declare @dt_fecha Datetime,  
         @bContinuar Bit  
    --  
 Declare @sp_dt_init datetime,  
            @sp_dt_end datetime,  
            @sp_delay_ss int,  
            @sp_delay_mm int,  
      @delay_ctl int  
 --  
 Select @sp_delay_mm = sp_delay_mm , @sp_dt_end = sp_dt_end  
 From dbo.tbl_spcontrol With (Nolock)  
 Where sp_name =  'pNLS_MuestrasPendientesInmunochen'  
 --  Update dbo.tbl_spcontrol set sp_delay_mm = 2 estaba en 2
 --select * from tbl_spcontrol
 Set @bContinuar = 0  
 Set @dt_fecha = Getdate()  
 --  
 Set @delay_ctl = datepart(mi,@dt_fecha - @sp_dt_end)  
 SELECT datepart(mi,Getdate() - sp_dt_end) from tbl_spcontrol
 Where sp_name =  'pNLS_MuestrasPendientesInmunochen' 
 --  
 if  @delay_ctl >= @sp_delay_mm  
 Begin  
     Set @bContinuar = 1  
 End  
 --------------------------  
 --Set @bContinuar = 1  
 If @bcontinuar = 1  
 Begin  
     If @delay_ctl > @sp_delay_mm + 1  
  Begin  
         Update dbo.tbl_spcontrol  
         Set sp_dt_end = @dt_fecha  
            Where sp_name =  'pNLS_MuestrasPendientesInmunochen'  
  End  
  --------------------------------------------  
   --Declare @dt_fecha Datetime
  Set @dt_fecha = Getdate() - 5   
  --    
  SELECT o.idOrden,     
      cCodMuestra = mc.codificacion,    
      oe.fecharegistro    
  --Into #Tmp_1    
  FROM Orden o With (nolock)    
  inner join OrdenExamen oe With (nolock) on o.idOrden = oe.idOrden    
  inner join OrdenMuestra om With (nolock) on oe.idorden = om.idOrden    
  inner join MuestraCodificacion mc With (nolock) on om.idMuestraCod = mc.idMuestraCod    
  WHERE o.estado >= 1     
    --and o.fechaRegistro >= @dt_fecha --getdate() - 2    
    and oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'    
    and oe.idTipoMuestra = 217    
    and oe.estado = 1    
    and oe.estatusE = 7          
    and oe.estado >= 1     
    and mc.estado = 1     
    and mc.codificacion = '05767AABTF'  
  --    
  Create Index ix_Tmp_1_001 On #Tmp_1(idOrden)    
  --------------------------------------------    
    /*    
    and Exists(Select '1'     
      From OrdenMuestraRecepcion With (Nolock)    
      where idorden = o.idOrden     
        and conformeR = 1     
        and conformeP= 1     
        and estatusR =3     
        and estatusP= 6     
        and estatus = 3     
        and idLaboratorioDestino = 995)    
    and not exists(Select '1'     
       From ordenmuestrarecepcion omr With (Nolock)    
       inner join ordenmuestrarecepcionrechazo omrr With (Nolock) on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion      
       where omr.idOrden = o.idOrden)      
    and not exists(Select '1'     
       From ordenmuestrarecepcion omr With (Nolock)    
       inner join OrdenMuestraResultadoRechazo omrr With (Nolock) on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion      
       Where omr.idOrden = o.idOrden)      
    */    
  --    
  SELECT cCodMuestra     
  FROM #Tmp_1 o    
  WHERE Exists(Select '1'     
      From OrdenMuestraRecepcion With (Nolock)    
      where idorden = o.idOrden     
        and conformeR = 1     
        and conformeP= 1     
        and estatusR =3     
        and estatusP= 6     
        and estatus = 3     
        and idLaboratorioDestino = 995)    
    and not exists(Select '1'     
       From ordenmuestrarecepcion omr With (Nolock)    
       inner join ordenmuestrarecepcionrechazo omrr With (Nolock) on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion      
       where omr.idOrden = o.idOrden)      
    and not exists(Select '1'     
       From ordenmuestrarecepcion omr With (Nolock)    
       inner join OrdenMuestraResultadoRechazo omrr With (Nolock) on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion      
       Where omr.idOrden = o.idOrden)      
  Order By fecharegistro Desc         
  --  
  --drop table #Tmp_1  
 End  
 Else  
 Begin  
      Select '' as cCodMuestra  
 End  
END

ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesInmunochen 
AS                
BEGIN                
SET NOCOUNT ON                
                
SELECT  cCodMuestra = mc.codificacion
FROM Orden o (nolock)
inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden
inner join OrdenMuestra om (nolock) on oe.idorden = om.idOrden
inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
WHERE oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
AND mc.codificacion = '06219AAEZP'
and oe.idTipoMuestra = 217
and mc.estado = 1 and oe.estado = 1
and oe.estatusE = 7      
and o.estado >= 1 and oe.estado >= 1 
and Exists(Select '1' from OrdenMuestraRecepcion where idorden = o.idOrden and conformeR = 1 and conformeP= 1 and estatusR =3 and estatusP= 6 and estatus = 3 and idLaboratorioDestino = 995)
and not exists(select '1' from ordenmuestrarecepcion omr inner join ordenmuestrarecepcionrechazo omrr on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion  
where omr.idOrden = o.idOrden)  
and not exists(select '1' from ordenmuestrarecepcion omr inner join OrdenMuestraResultadoRechazo omrr on omr.idordenmuestrarecepcion = omrr.idOrdenmuestrarecepcion  
where omr.idOrden = o.idOrden)  
and o.fechaRegistro >= getdate() - 2
order by oe.fecharegistro desc      
END

CREATE PROCEDURE [dbo].pNLS_MuestrasPendientesCOBAS           
@Estado int          
AS          
BEGIN          
SET NOCOUNT ON          
          
SELECT        
  cCodMuestr = IdOrdenExamenCOBAS   ,   
FROM 
orden o(nolock)
inner join OrdenExamen oe (nolock)  on o.idOrden = oe.idOrden           
inner join OrdenMuestra om (nolock)  on o.idOrden = om.idOrden      
WHERE cobas.Estado = @Estado   
END

pNLI_OrdenExamenLineal


select * from OrdenExamenCOBAS

CREATE PROCEDURE pNLI_OrdenExamenLineal  
@idOrdenExamen uniqueidentifier,    
@idOrdenMuestra uniqueidentifier  
As   
Begin  
    declare @idExamen uniqueidentifier, @codigoExamen varchar(12)  
 if Exists(select 's' from ordenExamen where idexamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','725E6631-6AAD-4A6F-B221-1C5E0E839303','1414FB09-2E09-47F5-B8F2-826643A2348B') and idordenExamen = @idOrdenExamen)--cd4 y carga viral  
 Begin  
   select @codigoExamen = codigoLineal from muestraCodificacion where codificacion in (select distinct codificacion from muestracodificacion mc inner join ordenMuestra om on mc.idMuestraCod = om.idMuestraCod where idordenmuestra = @idOrdenMuestra)  
  
   select distinct @idExamen = idExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen  
  UPDATE OrdenExamen        
   SET codigoExamen  = @codigoExamen  
  WHERE idOrdenExamen   = @IdOrdenExamen    
        
   if @codigoExamen is not null  
   begin  
    if @idExamen IN ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','1414FB09-2E09-47F5-B8F2-826643A2348B')--'5A4A5684-6FF5-48BC-AD05-79C12B66490D'          
    Begin    
    Insert Into [OrdenExamenCOBAS]            
    (IdOrdenExamenCOBAS,            
    Estado,            
    fechaCreacion  
    )            
    Select       
    @codigoExamen,            
    0,            
    Getdate()       
    End    
   End    
 End  
End


pNLI_

select * from examen where idexamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','1414FB09-2E09-47F5-B8F2-826643A2348B')
select * from ResultadoMasedCT

CREATE PROCEDURE pNLI_OrdenExamenLineal    
@idOrdenExamen uniqueidentifier,      
@idOrdenMuestra uniqueidentifier    
As     
Begin    
 declare @idExamen uniqueidentifier, @codigoExamen varchar(12)    
 if Exists(select 's' from ordenExamen where idexamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','C5F591F3-C858-42CA-8CC8-32B42972F13B','952FAB63-2A4D-4561-AE80-0A9491E8C4C2') and idordenExamen = @idOrdenExamen)--cd4 y carga viral    
 Begin    
   select @codigoExamen = codigoLineal from muestraCodificacion where codificacion in (select distinct codificacion from muestracodificacion mc inner join ordenMuestra om on mc.idMuestraCod = om.idMuestraCod 
																					   where idordenmuestra = @idOrdenMuestra)    
    
   select distinct @idExamen = idExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen    
	UPDATE OrdenExamen          
	   SET codigoExamen  = @codigoExamen    
	  WHERE idOrdenExamen   = @IdOrdenExamen      
          
   If @codigoExamen is not null    
   begin    
    If @idExamen = '5A4A5684-6FF5-48BC-AD05-79C12B66490D' or @idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'--'5A4A5684-6FF5-48BC-AD05-79C12B66490D'            
    Begin      
		Insert Into [OrdenExamenCOBAS]              
		(IdOrdenExamenCOBAS,              
		Estado,              
		fechaCreacion    
		)              
		Select         
		@codigoExamen,              
		0,              
		Getdate()         
    End      
   End      
 End    
End  

select count(1) from OrdenExamenCOBAS

pNLS_MuestrasPendientesCOBAS


CREATE PROCEDURE [dbo].pNLS_MuestrasPendientesCOBAS                 
@Estado int                
AS                
BEGIN                
SET NOCOUNT ON                
                
SELECT Apellidos = p.apellidoMaterno + ' ' + p.apellidoPaterno, o.idorden,               
  sNombres = p.nombres,                 
  cCodMuestr = IdOrdenExamenCOBAS  ,        
  iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,           
  cCodPrueba = oe.idExamen ,            
  cCodpacien = p.idPaciente   ,cobas.fechaCreacion  ,oe.estatusE   
FROM OrdenExamen oe (nolock)               
inner join               
 OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS              
inner join orden o(nolock) on o.idOrden = oe.idOrden              
inner join Paciente p (nolock) on o.idPaciente = p.idPaciente              
WHERE cobas.Estado = @Estado and oe.estatusE = 7  
 --and cobas.IdOrdenExamenCOBAS in ('000000201418')  
 and oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B',--SARS  
      '8B5823DE-6DED-42A0-A0BA-44241DA4E40B',--COVID  
      '2499D3AC-49B2-466A-ADC3-482AEF35A069',--COVID  
      '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667',--COVID  
      '3DF3C0C8-3579-4F63-AB32-D8D24F92BA90',--COVID  
      '0F35E2E1-41D6-4423-8458-F20DCE9C62BD',--COVID  
      '5A4A5684-6FF5-48BC-AD05-79C12B66490D')--Carga Viral  
and cobas.fechaCreacion > getdate()-35   
--and Exists ()  
order by cobas.IdOrdenExamenCOBAS DESC    



select * from Plataforma
select * from ExamenPlataforma
SELECT * FROM AnalitoOpcionResultadoPlataforma WHERE idPlataforma = 9


Insert into Plataforma
select 'INMUNOCHEN',1,GETDATE(),72,NULL,NULL

INSERT INTO EXAMENPLATAFORMA 
SELECT 'C5F591F3-C858-42CA-8CC8-32B42972F13B',9,1,GETDATE(),72,NULL,NULL

insert into AnalitoOpcionResultadoPlataforma
select 2581,9,1,getdate(),72,null,null

insert into AnalitoOpcionResultadoPlataforma
select 2582,9,1,getdate(),72,null,null



pNLU_OrdenResultadoAnalitoResultadoInterfaz



  
/*******************************************************************************                  
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                  
Creado por: Juan Muga                  
Fecha Creacion: 02/09/2020    
*******************************************************************************/                  
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazInmunoc]                  
@IdOrdenResultadoAnalito uniqueidentifier,                  
@Resultado varchar(max),         
@idExamenMetodo int,                   
@Observacion varchar(1000),                  
@CodigoOpcion varchar(10),          
@convResultado varchar(max),      
@usuarioNombre varchar(100),
@usuarioApePat varchar(100)
AS                  
BEGIN                  
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 declare @idOrdenExamen varchar(36)     
 declare @estadoE int                  
 declare @IdUsuario int          
 --    select nombres +' '+ apellidoPaterno,* from usuario where login = 'plope' nombres +' '+ apellidoPaterno = 'PRISCILA LOPE'
 select @idOrdenExamen = idOrdenExamen from OrdenResultadoAnalito where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito            
 Select @IdUsuario = idUsuario from Usuario where nombres LIKE  @usuarioNombre + '%' and apellidoPaterno = @usuarioApePat
 select @estadoE = estatusE from OrdenExamen where idOrdenExamen = @idOrdenExamen                
 -- 
  if @estadoE=7                  
  begin                  
   update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=IsnUll(@IdUsuario,1957),idExamenMetodo = @idExamenMetodo     
   where idOrdenExamen=@idOrdenExamen            
   --                     
   Update OrdenResultadoAnalito                   
   set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = @GETDATE,     
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado            
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito             
   --        
   End    
END   
  
  select * from [dbo].[fNLS_SplitString]('PRISCILA LOPE',' ')
  select * from usuario where Nombres = (select top 1 * from [dbo].[fNLS_SplitString]('PRISCILA LOPE',' '))
  and apellidoPaterno = ((select top 1 * from [dbo].[fNLS_SplitString]('PRISCILA LOPE',' ')))
  pNLS_TramaOrdenAnalitoResultadobyCodigoExamen

  declare         
@usuarioNombre varchar(100) = 'ROBERTO',
@usuarioApePat varchar(100) = 'MENDOZA'
 Select idUsuario from Usuario where nombres LIKE + @usuarioNombre + '%' and apellidoPaterno = @usuarioApePat

  /*******************************************************************************                          
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                  
Creado por: Juan Muga.                
Fecha Creacion: 28/06/2019                    
*******************************************************************************/                
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamen         '000000000003','D4FB24CD-8A2E-4BB5-BEA3-6DE8A30E22EE'      
Create Procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodificacion]                
@codigoExamen VARCHAR(100)    ,      
@idExamen varchar(100)        
AS                          
BEGIN                  
--               
declare @idOrdenExamen uniqueidentifier
Select @idOrdenExamen = idOrdenExamen
from OrdenExamen oe (nolock) 
inner join OrdenMuestra om (nolock) on oe.idorden = om.idOrden
inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod
where  mc.codificacion = @codigoExamen  
and oe.idExamen = @idExamen        ;  
--
select oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado         
from ordenexamen (nolock) oe              
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen                
inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden    
where oe.idOrdenExamen =  @idOrdenExamen
and ora.estado = 1           
and ora.resultado is null    
and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)    
--and (omr.idUsuarioValidarMuestra in (111,1299,1300))    
and ora.fechaRegistro = (select max(ora2.fechaRegistro) from ordenexamen (nolock) oe2              
      inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen             
      inner join OrdenExamenOrdenMuestra (nolock) oexom2 on oe2.idOrdenExamen = oexom2.idOrdenExamen                  
      where oe2.idOrdenExamen =  @idOrdenExamen );
End

--SELECT * FROM tbl_spcontrol  
-- Update dbo.tbl_spcontrol  
--         Set sp_DELAY_MM = 0
--            Where sp_name =  'pNLS_MuestrasPendientesCOBAS_estado1'  
/*******************************************************************************                
Descripcion: Obtener informacion de las muestras pendientes de ejecución.                
Creado por: SOtero                
Fecha Creacion: 26/08/2019                
Modificacion: Se agegaron comentarios     
exec pNLS_MuestrasPendientesCOBAS 1
*******************************************************************************/                
ALTER PROCEDURE [dbo].pNLS_MuestrasPendientesCOBAS                 
@Estado int                
AS                
BEGIN                
SET NOCOUNT ON                
  
Declare @dt_fecha Datetime,  
     @bContinuar Bit  
--  
Declare @sp_dt_init datetime,  
        @sp_dt_end datetime,  
        @sp_delay_ss int,  
        @sp_delay_mm int,  
  @delay_ctl int  
--  
If @Estado = 1  
Begin  
    Select @sp_delay_mm = sp_delay_mm , @sp_dt_end = sp_dt_end  
    From dbo.tbl_spcontrol With (Nolock)  
    Where sp_name =  'pNLS_MuestrasPendientesCOBAS_estado1'  
End  
Else  
Begin  
    Select @sp_delay_mm = sp_delay_mm , @sp_dt_end = sp_dt_end  
    From dbo.tbl_spcontrol With (Nolock)  
    Where sp_name =  'pNLS_MuestrasPendientesCOBAS_estado0'  
End  
--  
Set @bContinuar = 0  
Set @dt_fecha = Getdate()  
Set @delay_ctl = datepart(mi,@dt_fecha - @sp_dt_end)  
--  
if @delay_ctl >= @sp_delay_mm  
Begin  
 Set @bContinuar = 1  
End  
--------------------------  
--Set @bContinuar = 1  
If @bcontinuar = 1  
Begin  
    If @Estado = 1   
 Begin  
     If @delay_ctl > @sp_delay_mm + 1  
  Begin  
         Update dbo.tbl_spcontrol  
          Set sp_dt_end = @dt_fecha  
            Where sp_name =  'pNLS_MuestrasPendientesCOBAS_estado1'  
  End  
 End  
 Else  
 Begin  
     If @delay_ctl >= @sp_delay_mm + 1  
  Begin  
         Update dbo.tbl_spcontrol  
         Set sp_dt_end = @dt_fecha  
            Where sp_name =  'pNLS_MuestrasPendientesCOBAS_estado0'  
  End  
 End  
 --------------------------------------------  
 Declare @Fecha Datetime  
 Set @Fecha = Getdate() - 35  
 --  
 ---------------------------------------  
 Create Table #Tmp_Examen (  
  idExamen UniqueIdentifier  
 )  
 ----  
 Set NoCount On  
 --  
 Insert Into #Tmp_Examen (idExamen)  
 Values ('C5F591F3-C858-42CA-8CC8-32B42972F13B'),--SARS  
     ('8B5823DE-6DED-42A0-A0BA-44241DA4E40B'),--COVID  
     ('2499D3AC-49B2-466A-ADC3-482AEF35A069'),--COVID  
     ('1B2BEC28-772C-49DF-BCC2-85E0C5CCA667'),--COVID  
     ('3DF3C0C8-3579-4F63-AB32-D8D24F92BA90'),--COVID  
     ('0F35E2E1-41D6-4423-8458-F20DCE9C62BD'),--COVID  
     ('5A4A5684-6FF5-48BC-AD05-79C12B66490D')  
 --  
 Create Index ix_tmp_001 On #Tmp_Examen (idExamen)  
 ---  
 SELECT Apellidos = p.apellidoMaterno + ' ' + p.apellidoPaterno,   
     o.idorden,               
     sNombres = p.nombres,                 
     cCodMuestr = IdOrdenExamenCOBAS  ,        
     iCodEnferm = (Select distinct top 1 idEnfermedad from EnfermedadExamen where idExamen = oe.idExamen)    ,           
     cCodPrueba = oe.idExamen ,            
     cCodpacien = p.idPaciente   ,cobas.fechaCreacion  ,oe.estatusE   
 FROM OrdenExamen            oe    (nolock)     
 --Inner Join #Tmp_Examen      TT    (nolock) On oe.idExamen = TT.idExamen  
 inner join OrdenExamenCOBAS cobas (nolock) on oe.codigoExamen = cobas.IdOrdenExamenCOBAS              
 inner join orden            o     (nolock) on o.idOrden = oe.idOrden              
 inner join Paciente         p     (nolock) on o.idPaciente = p.idPaciente              
 WHERE cobas.Estado = 1   
   and oe.estatusE = 7  
  and oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B',--SARS  
       '8B5823DE-6DED-42A0-A0BA-44241DA4E40B',--COVID  
       '2499D3AC-49B2-466A-ADC3-482AEF35A069',--COVID  
       '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667',--COVID  
       '3DF3C0C8-3579-4F63-AB32-D8D24F92BA90',--COVID  
       '0F35E2E1-41D6-4423-8458-F20DCE9C62BD',--COVID  
       '5A4A5684-6FF5-48BC-AD05-79C12B66490D')
  --and cobas.IdOrdenExamenCOBAS in ('000000201418')  
  /*  
  and oe.idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B',--SARS  
       '8B5823DE-6DED-42A0-A0BA-44241DA4E40B',--COVID  
       '2499D3AC-49B2-466A-ADC3-482AEF35A069',--COVID  
       '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667',--COVID  
       '3DF3C0C8-3579-4F63-AB32-D8D24F92BA90',--COVID  
       '0F35E2E1-41D6-4423-8458-F20DCE9C62BD',--COVID  
       '5A4A5684-6FF5-48BC-AD05-79C12B66490D')--Carga Viral  
       */  
 --and cobas.fechaCreacion > @Fecha  
 and cobas.IdOrdenExamenCOBAS in ('000000774804')
 --and Exists ()  
 order by cobas.IdOrdenExamenCOBAS DESC    
End  
Else  
Begin  
    Select ''   as Apellidos,  
     null as idorden,               
     ''   as sNombres,  
     null as cCodMuestr,  
     null asiCodEnferm,  
     null as cCodPrueba,  
     null as cCodpacien  
End  
END 