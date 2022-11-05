sp_helptext pNLI_ResultadoMasedCT
Select * from estadoreniec

/*******************************************************************************                          
Descripcion: Registra los resultados de la prueba ejecutada.                          
Creado por: Terceros                          
Fecha Creacion: 01/01/2017                          
Modificacion: Se agegaron comentarios                  
1. Se agregó el campo convResultado para conversion de json a varchar                   
2. Se agregó el campo interpretacion                  
3. SE AGREGA CAMPO PARA REGISTRO Y FINALIZACION  DE RESULTADOS. JMUGA                
4. JMUGA - Obtener Usuario Analista de ingreso de resultado para verificar que no sea 0 o NULL - 08/07/2021            
  --              
  06/01/2021 - marco cruz. se añaden nolock para evitar bloqueo              
  -- el sp se pone lento al usar una secuencia. eso no se puede evitar por ahora      
5. Jmuga - Cambio en el <Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,6))>, se agrega el 6 para analista y verificador.   
*******************************************************************************/                          
CREATE Procedure  [dbo].[pNLU_OrdenResultadoAnalitoResultado]    
@IdOrdenResultadoAnalito uniqueidentifier,                          
@Resultado varchar(max),                          
@IdUsuario int,                           
@idExamenMetodo int,                           
@Observacion varchar(1000),                          
@CodigoOpcion varchar(10),                  
@convResultado varchar(max),                  
@interpretacion varchar(max)=null,                
@RegistraryFinalizar int= null,              
@idPlataforma int = null,              
@fecharesultado datetime = null,  
@idLaboratorioLogueado int = null          
AS                          
BEGIN                         
 Declare @GETDATE DATETIME              
 Select @GETDATE = GETDATE()              
    
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,6))    
--Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,3))    
  PRINT @valor  
If @idPlataforma = -1              
   set @idPlataforma = 0      
    
iF @valor = 1    
Begin             
  --naval inicio              
  if @fecharesultado is null              
  begin              
  set @fecharesultado = @GETDATE              
  end              
  --naval fin              
              
  --              
  Declare @idOrdenExamen varchar(36)                          
  Declare @validado int                          
  Declare @estadoE int                          
   Declare @idExamen uniqueidentifier              
   Declare @cResultado varchar(max)          
  --                       
  Select @idOrdenExamen = idOrdenExamen               
   From OrdenResultadoAnalito With (Nolock)              
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                          
  --              
  Select @validado = validado,              
      @estadoE  = estatusE,          
   @idExamen = Upper(idExamen)          
  From OrdenExamen With (Nolock)              
  Where idOrdenExamen = @idOrdenExamen                 
  --              
                       
  -- select * from ordenexamen where idOrdenExamen = '0fc9235f-c278-4ae7-9bbc-3da16cee7f6d'           
  /*Inicio Juan Muga camabio*/          
  If @idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2' --cd4          
  Begin          
  --          
   --ALTER TABLE OrdenExamen DISABLE TRIGGER UsuarioCeroAnalista          
   --          
   Declare @String varchar(400)          
   Set @String =  (Select resultado.Id + ': ' + resultado.value  + ' - ' AS 'data()'                  
   from (        
  SELECT codigo = IdOrdenExamen,                  
  Id     = (select glosa from AnalitoOpcionResultado (nolock)  where idAnalitoOpcionResultado = id),                   
  Value  = Case When tipo = 'inputtext' then Value end FROM dbo.fNLS_ResultadosJson(@Resultado)  Where tipo != 'combo')       
  resultado FOR XML PATH('')                
  )           
        
   Set @cResultado = LEFT(@String, LEN(@String) - 1)     
   --          
  -- ALTER TABLE OrdenExamen ENABLE TRIGGER UsuarioCeroAnalista          
  --          
  End          
  else If @idExamen in('5A4A5684-6FF5-48BC-AD05-79C12B66490D','E1078698-F706-4EB7-9D29-C5F863FBCCBC') and @idPlataforma = 2        
  Begin          
  --          
   --ALTER TABLE OrdenExamen DISABLE TRIGGER UsuarioCeroAnalista          
   --         
   Declare @String2 varchar(400)          
   Set @String2 =  stuff((select Case When resultado.Id = '0' then ' ' else resultado.Id + ': ' end +  convert(varchar(100),resultado.value)  + ' - ' AS 'data()'                
     from (               
     SELECT                
     codigo = IdOrdenExamen,                
     Id     = isnull((select glosa from AnalitoOpcionResultado (nolock) where convert(varchar(40),idAnalitoOpcionResultado) = id),'0'),               
     Value  = Case When tipo = 'inputtext' then isNull(Value ,'')                    
    When tipo = 'combo'     then (select glosa from AnalitoOpcionResultado (nolock)       
       where  convert(int,idAnalitoOpcionResultado) =  Value and estado = 1)       
       else '0' end                
    FROM dbo.fNLS_ResultadosJson(@Resultado)                       
    ) resultado where value != '0'             
    FOR XML PATH('')), 1, 1, '')        
    --          
  if Len(@String2) > 0        
  Begin        
  set @cResultado = LEFT(Replace(@String2,'&lt;','<'), LEN(@String2) - 1)         
  End      
  --    
  set @estadoE = 7    
    --        
    --ALTER TABLE OrdenExamen ENABLE TRIGGER UsuarioCeroAnalista          
  --          
  End          
  Else          
  Begin          
   Set @cResultado = @convResultado          
  End          
  /*Fin Juan Muga camabio*/          
  --          
  If @estadoE=7                          
  Begin                          
   Update OrdenExamen               
   Set   estatusE         = 8,              
   ingresado        = 1,              
   fechaIngreso     = @GETDATE,              
   idUsuarioIngreso = @IdUsuario,              
   idExamenMetodo   = @idExamenMetodo,               
   idPlataforma     = @idPlataforma               
    Where idOrdenExamen=@idOrdenExamen                          
   --                  
   Update OrdenResultadoAnalito                           
      Set resultado = @Resultado,              
    observacion = @Observacion,              
    idUsuarioRegistro = @IdUsuario,              
    fechaRegistro = @GETDATE,               
    codigoOpcion = @CodigoOpcion,               
    convResultado = @cResultado,               
    interpretacion = @interpretacion                        
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                     
   --                
   If @RegistraryFinalizar = 1                
   Begin              
    Update OrdenExamen                   
       Set estatusE = 10,                
        fechaIngEdicion = @GETDATE,              
        idUsuarioIngEdicion = @IdUsuario,              
        idUsuarioEdicion = @IdUsuario,                
        fechaEdicion = @GETDATE,              
     idPlataforma = @idPlataforma                  
    Where idOrdenExamen = @idOrdenExamen                
   End                
   --                     
  End                          
  ----------------------------------------                      
  If @estadoE=8                          
  Begin                          
   Update OrdenExamen               
   Set          
   fechaIngEdicion=@GETDATE,              
   idUsuarioIngEdicion=@IdUsuario,              
   idExamenMetodo = @idExamenMetodo,               
   idPlataforma = @idPlataforma               
   Where idOrdenExamen = @idOrdenExamen                          
   --                  
   Update OrdenResultadoAnalito                           
      Set   resultado          = @Resultado,              
   observacion        = @Observacion,              
   idUsuarioEdicion   = @IdUsuario,              
   fechaEdicion       = @GETDATE,               
 codigoOpcion       = @CodigoOpcion,               
   convResultado      = @cResultado,               
   interpretacion     = @interpretacion                           
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                 
  End                          
  ------                       
   if @estadoE=9                          
   begin                          
    Update OrdenExamen               
    Set validado  = null,              
  fechaValidado   = null,              
     idUsuarioValidado  = null,              
     conforme    = null,          
  motivoNoConforme    = null,                          
  fechaIngEdicion     = @GETDATE,              
     idUsuarioIngEdicion = @IdUsuario,              
     idExamenMetodo      = @idExamenMetodo,               
     idPlataforma        = @idPlataforma                           
    Where idOrdenExamen        = @idOrdenExamen                          
    --              
    Update  OrdenResultadoAnalito                           
    Set  resultado        = @Resultado,              
   observacion      = @Observacion,              
   idUsuarioEdicion = @IdUsuario,              
   fechaEdicion     = @GETDATE,               
   codigoOpcion     = @CodigoOpcion,               
   convResultado    = @cResultado,               
   interpretacion   = @interpretacion                           
   Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                          
   End              
   --          
       
   --Declare @estadoE2 int    
 --Select           
 --  @estadoE2  = estatusE         
 --From OrdenExamen With (Nolock)              
 -- Where idOrdenExamen = @idOrdenExamen    
      
 If @estadoE = 11                        
   Begin     
   /* JMUGA - Obtener Usuario Analista de ingreso de resultado para verificar que no sea 0 */            
   Declare @idUsuarioIngreso int            
   Select @idUsuarioIngreso = Case When idUsuarioIngreso = 0 Then idUsuarioIngEdicion             
     When idUsuarioIngreso = null Then idUsuarioIngEdicion            
     Else idUsuarioIngreso end             
   from OrdenExamen with (nolock)            
   where idOrdenExamen = @idOrdenExamen;            
   --------         
    Update OrdenExamen               
    Set  fechaEdicion=@GETDATE,              
   idUsuarioEdicion=@IdUsuario,               
   estatusSol=0,               
   idPlataforma = @idPlataforma,                  
   idUsuarioIngreso = IsNull(@idUsuarioIngreso,idUsuarioIngEdicion)            
    Where idOrdenExamen = @idOrdenExamen                          
    --              
    -- Insertamos un nuevo registro a la tabla ordenresultadoanalito                        
    --                  
    Declare @idAnalito varchar(36)                           
    Declare @idSecuen int                 
    Declare @orden int                        
    Declare @nuevSecuen int                        
                         print 3  
    Select @idSecuen= MAX(idSecuen)               
    From OrdenResultadoAnalito With (Nolock) -- la PK es : idOrdenExamen, idAnalito, idSecuen              
    Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                        
    Group By idOrdenExamen, idAnalito              
    --              
    Select @idOrdenExamen = idOrdenExamen,              
  @idAnalito = idAnalito,               
  @orden = orden                         
    From OrdenResultadoAnalito With (Nolock)               
    Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito              
   And idSecuen = @idSecuen              
    --Group By idOrdenExamen, idAnalito, idSecuen, orden                        
    --              
    Set @nuevSecuen = @idSecuen + 1                        
    --         
    Insert Into OrdenResultadoAnalito               
    values (@IdOrdenResultadoAnalito, @idOrdenExamen,@idAnalito,@nuevSecuen,@orden,@CodigoOpcion,              
   --@Resultado,@Observacion,1,@GETDATE,@IdUsuario,@GETDATE,@IdUsuario,@convResultado,@interpretacion)        
   @Resultado,@Observacion,1,@fecharesultado,@IdUsuario,@getdate,@IdUsuario,@cResultado,@interpretacion)        
  
    --Update OrdenResultadoAnalito set estado = 0 Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito and idSecuen = @idSecuen                          
    update OrdenExamenLiberacionResultado    
  set Estado = 0, FechaCorreccion = getdate(), UsuarioCorreccion = @IdUsuario    
  where idOrdenExamen = @idOrdenExamen and IdMotivo = 2 and Estado = 2     
  End    
End      
--Else if @valor2 = 1    
--begin    
     
     
--end    
else    
Begin    
 insert into SinAccesoLog values(@IdUsuario,getdate(),CONVERT(varchar(10),GETDATE(),112),'Intento de acceso - pNLU_OrdenResultadoAnalitoResultado')    
End                             
END





select * from paciente where nrodocumento = '48584627'
select * from orden where idPaciente = '5CA8A214-0497-4CF3-8AE5-33EAE4D0C416'
select * from ordenExamen where idOrden = '337B7E0D-C6B1-4DC1-A5EC-FFC7E069554A'
select * from examen where idExamen = 'CEC4005D-0E2B-41F0-A3B8-476B11386B66'
select * from examenanalito






sp_helptext pNLU_OrdenResultadoAnalitoResultadoLifotronic
SELECT getdate() + 157
select dateadd(day,180,getdate()-23)
select * from ResultadoMasedCT
-- =============================================    
-- Author:      Juan Muga    
-- Create Date: 21-10-2020    
-- Description: Registro de CT     
-- =============================================    
CREATE Procedure pNLI_ResultadoMasedCT    
(    
@codigo varchar(12),    
@FAM varchar(10),    
@Cy5 varchar(10),    
@Quasar_705 varchar(10),    
@Cal_Red_610 varchar(10),    
@HEX varchar(10),    
@Texas_Red varchar(10),    
@SYBR varchar(10),    
@TET varchar(10),    
@CALORANGE_560 varchar(10),    
@CALGOLD_540 varchar(10),    
@VIC varchar(10),    
@ROX varchar(10),    
@TEX615 varchar(10),    
@QUASAR_670 varchar(10),    
@Cy5_5 varchar(10) ,  
@Kit varchar(100) = Null  
)    
AS    
Begin    
--    
SET NOCOUNT ON    
--    
--Alter table ResultadoMasedCT  add kit varchar(100)  
if Not Exists(select '1' from ResultadoMasedCT where codigo = @codigo)    
Begin    
 Insert into ResultadoMasedCT    
 (codigo,FAM,Cy5,Quasar_705,Cal_Red_610,HEX,Texas_Red,SYBR,TET,CALORANGE_560,CALGOLD_540,VIC,ROX,TEX615,QUASAR_670,Cy5_5,kit)    
 values( @codigo,@FAM,@Cy5,    
   @Quasar_705,    
   @Cal_Red_610,    
   @HEX,    
   @Texas_Red,    
   @SYBR,    
   @TET,    
   @CALORANGE_560,    
   @CALGOLD_540,    
   @VIC,    
   @ROX,    
   @TEX615,    
   @QUASAR_670,    
   @Cy5_5,  
   @Kit)    
End    
--    
End





/*******************************************************************************                      
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                      
Creado por: Juan Muga                      
Fecha Creacion: 02/09/2022        
*******************************************************************************/                      
CREATE PROCEDURE  [dbo].[pNLS_ApiOrdenResultadoAnalitoResultado]                      
@IdOrdenResultadoAnalito uniqueidentifier,                      
@Resultado varchar(max),                     
@CodigoOpcion varchar(10),              
@convResultado varchar(max),          
@usuario varchar(8)
  
AS                      
BEGIN                      
 DECLARE @GETDATE DATETIME      
 SELECT @GETDATE = GETDATE()      
 --  
 declare @idOrdenExamen varchar(36)         
 declare @estadoE int                      
 declare @IdUsuario int              
 --           
 Select @IdUsuario = idUsuario from Usuario (nolock) where login = @usuario;  
 --   
 If [dbo].[fn_UsuarioActivo] (@IdUsuario,3) = 1  
 Begin  
 select @idOrdenExamen = idOrdenExamen from OrdenResultadoAnalito (nolock) where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito   
 select @estadoE = estatusE from OrdenExamen (nolock) where idOrdenExamen = @idOrdenExamen                        
  if @estadoE=7                      
  Begin 
   update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso= @IdUsuario,idExamenMetodo = 600,
   idPlataforma = 21   where idOrdenExamen=@idOrdenExamen                
   --                         
   Update OrdenResultadoAnalito                       
   set resultado = @Resultado, idUsuarioRegistro = @IdUsuario,fechaRegistro = @GETDATE,         
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado                
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                 
   --            
  End   
 End  
END


select * from examenmetodo where idexamenmetodo = 600
select * from usuario where login = 'jmuga'
Update  usuario set fechaCaducidad = getdate()+1000, estatus = 1 where login = 'jmuga'
3152
3153
select * from examen where descripcion like '%SARS%'
select * from examenmetodo where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
select * from examenAnalito where idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
select * from AnalitoOpcionresultado where idAnalito = '658DD06A-9D49-4539-A43B-5B72354041EA'
select * from AnalitoOpcionresultadoPlataforma where idAnalitoOpcionResultado = 2657
select * from plataforma
Insert into AnalitoOpcionresultadoPlataforma
select 2663,21,1,getdate(),72,null,null
Insert into plataforma 
select 'VAZYME',1,getdate(),72,null,null
sp_helptext pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert

/*******************************************************************************                                      
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                              
Creado por: Juan Muga.                            
Fecha Creacion: 28/06/2019                                
select * from examen where descripcion like '%xpert%'            
select * from ordenexamen where idexamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'             
*******************************************************************************/                            
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert        '06219AAPDL','5A4A5684-6FF5-48BC-AD05-79C12B66490D'                 
CREATE Procedure [dbo].[pNLS_ApiOrdenAnalitoResultadobyCodigoExamen]                            
@codigoExamen VARCHAR(100),                  
@idExamen varchar(100)                    
AS                                      
BEGIN                              
--      
select oe2.idOrden,idOrdenExamen,codigoExamen,estatusE,idExamen 
into #tmp_OrdenExamen  
from ordenexamen oe2 (nolock)                 
inner join OrdenMuestra (nolock) om2 on om2.idOrden = oe2.idOrden  
inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod               
where oe2.idexamen = @idExamen and (oe2.codigoExamen = @codigoExamen or mc2.codificacion = @codigoExamen )and oe2.estatusE = 7  
                   
declare @maxfec datetime = (select max(ora2.fechaRegistro) from #tmp_OrdenExamen (nolock) oe2 inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen)             
          
select DISTINCT oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado                     
from #tmp_OrdenExamen (nolock) oe                          
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen                            
inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden               
inner join OrdenExamenOrdenMuestra (nolock) oexom on oe.idOrdenExamen = oexom.idOrdenExamen            
inner join OrdenMuestra (nolock) om on om.idOrdenMuestra = oexom.idOrdenMuestra                      
inner join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod              
where ora.estado = 1                       
--and ora.resultado is null                
and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)                
--and (omr.idUsuarioValidarMuestra in (111,1299,1300))         
and ora.fechaRegistro = @maxfec              
End


Create Table ApiSimedParametroHis( id int Identity(1,1), valor varchar(max), fechaRegistro datetime default CURRENT_TIMESTAMP)


Create Proc pNLS_ApiRegistroParametro
@valor varchar(max)
As
Begin
insert into ApiSimedParametroHis(valor) values(@valor)
End

select * from ApiSimedParametroHis order by fechaRegistro
------------------------------
--15-09-22
------------------------------
select * from paciente where nrodocumento = '46768002'
select * from orden where idPaciente = '59F1E050-D7E8-4D61-A0E0-37740523FE75'
SELECT * FROM establecimiento where codigoUnico = '00003764'
SELECT * FROM establecimiento where codigoUnico = '00003754'
SELECT * FROM establecimiento where codigoUnico = '00003766'
select * from muestracodificacion where codificacion = '01766AAABL'
4992022GRAGGGRDSDIRESADEISDLRR
--Update Orden set nroOficio = '5992022GRAGGGRDSDIRESADEISDLRR' where idOrden = 'D1BD6F9C-2242-4F7C-8E2F-EED34A3402D1'
select * from OpcionDato

select * from muestracodificacion where idMuestraCod in (
select idMuestraCod from ordenmuestra where idOrden in (select idOrden from orden where codigoOrden in ('00R16AAB005' , '00R16AAB006' ,'00R16AAB007' ,'00R16AAB008')))
----------------------
--16/09/2022
-----------------------
Select idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)  
select  --ex.idExamenAgrupado,                      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                      
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= 30 Then 1 else 0 end Oportuno                      
 from OrdenExamen oe (nolock)                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                      
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                          
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario 
 where ex.idExamenAgrupado = 11                      
 --and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991,983,24020))  
 --oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)             

 select * from examenagrupado
select* from examen where descripcion like '%MGIT%'
select * from examen where idExamenAgrupado = 11
Update Examen set idExamenAgrupado = 11 where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'
select * from ordenExamen where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'
select * from usuario where apellidoPaterno = 'MONASTERIO'
SOLANGE MIJAHNOU MONASTERIO RUIZ
SOLANGE MIJAHNOU MONASTERIO	RUIZ

sp_helptext pNLS_IdUsuario
select * from examen where nombre = 'COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RIFAMPICINA [SUSCEPTIBILIDAD] POR METODO DE AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN SIMULTÁNEA DE LA TUBERCULOSIS'
/*******************************************************************************                                      
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                              
Creado por: Juan Muga.                            
Fecha Creacion: 28/06/2019                                
select * from examen where descripcion like '%xpert%'            
select * from ordenexamen where idexamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'             
*******************************************************************************/                            
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert        '06170AAGFP','E1078698-F706-4EB7-9D29-C5F863FBCCBC'                 
CREATE Procedure [dbo].[pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert]                            
@codigoExamen VARCHAR(100),                  
@idExamen varchar(100)                    
AS                                      
BEGIN                              
--      
select oe2.idOrden,idOrdenExamen,codigoExamen,estatusE,idExamen into #tmp_OrdenExamen  
from ordenexamen oe2 (nolock)                 
inner join OrdenMuestra (nolock) om2 on om2.idOrden = oe2.idOrden  
inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod               
where oe2.idexamen = @idExamen and (oe2.codigoExamen = @codigoExamen or mc2.codificacion = @codigoExamen )and oe2.estatusE = 7  
  
  
  
--select idOrdenExamen,codigoExamen,estatusE,idExamen   
--from ordenexamen oe2 (nolock)                 
--inner join OrdenMuestra (nolock) om2 on om2.idOrden = oe2.idOrden  
--inner join MuestraCodificacion (nolock) mc2 on om2.idMuestraCod = mc2.idMuestraCod               
--where oe2.idexamen = '' and oe2.codigoExamen = '' and oe2.estatusE = 7 or mc2.codificacion = ''  
  
  
--                 
declare @maxfec datetime = (select max(ora2.fechaRegistro)   
      from #tmp_OrdenExamen (nolock) oe2                      
      inner join OrdenResultadoAnalito (nolock) ora2 on oe2.idOrdenExamen = ora2.idOrdenExamen)             
        
  
select DISTINCT oe.idOrdenExamen,ora.idOrdenResultadoAnalito,ora.idAnalito   ,oe.estatusE  , ora.resultado                     
from #tmp_OrdenExamen (nolock) oe                          
inner join OrdenResultadoAnalito (nolock) ora on oe.idOrdenExamen = ora.idOrdenExamen                            
inner join OrdenMuestraRecepcion (nolock) omr on oe.idOrden = omr.idOrden               
inner join OrdenExamenOrdenMuestra (nolock) oexom on oe.idOrdenExamen = oexom.idOrdenExamen            
inner join OrdenMuestra (nolock) om on om.idOrdenMuestra = oexom.idOrdenMuestra                      
inner join MuestraCodificacion (nolock) mc on om.idMuestraCod = mc.idMuestraCod              
where (oe.codigoExamen =  @codigoExamen            
   or mc.codificacion =  @codigoExamen)                
and oe.idExamen = @idExamen                 
and ora.estado = 1                       
--and ora.resultado is null                
and (omr.conformeP is not null and omr.conformeR is not null and omr.fechaValidarMuestra is not null)                
--and (omr.idUsuarioValidarMuestra in (111,1299,1300))         
and ora.fechaRegistro = @maxfec              
End

select * from DatosAdionalesGexExpert  order by fecharegistro


select  --ex.idExamenAgrupado,                      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                      
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                      
 from OrdenExamen oe (nolock)                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                      
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                          
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario 
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991,983,24020))                      
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                      
 union all                      
 select  --ex.idExamenAgrupado,                      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                 
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                      
 from OrdenExamen oe (nolock)                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                      
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden            
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                 
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                         
 where oe.estatusE = 11 
 --and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                      
 and ex.idExamenAgrupado = 11                                    
 and oe.idusuarioAgregaExamen  in (Select distinct idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991,983,24020))                      
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                      
 union all                      
 select  --ex.idExamenAgrupado,                      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,   
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno            
 from OrdenExamen oe (nolock)                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                      
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                          
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                 
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                         
 where oe.estatusE = 11 
 --and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                      
 and ex.idExamenAgrupado = 11            
 and oe.idusuarioAgregaExamen is null                      
 and oe.fechaAgregaExamen is null              
 and oe.estado > 0          
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)     




 select * from usuario where login = 'dmoreno'
 select * from usuario where apellidoPaterno = 'ureña'
 Update usuario set contrasenia = PWDENCRYPT('123') where login = 'kurenat'

 
Update estadoreniec set activo = 0


select * from OpcionResultadoAnalito where glosa like '%BACTERIA GRAM-POSITIVA CON ALTO CONTENIDO EN G+C%'


---
select count(1) from paciente

exec pNLS_DescargaDatosArbovirosisArnold

