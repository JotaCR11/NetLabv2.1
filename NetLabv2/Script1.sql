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


select * from opcionDato order by idOpcionDato desc
select * from listaDato order by fecharegistro desc

select * from establecimiento where nombre like '%LRN%'
select * from usuario where login = 'jfuertes'
1. David Custodio Zegarra
Usuario: dcustodio
Perfil: rom, analista y verificación verificación 
id : 2965

2. Maryam Paredes Ayllón
Usuario: mparedes
Perfil: rom, analista y verificación verificación 
id: 264

3. Jefferson Fuertes Hilario
Usuario: jfuertes
Perfil: registro de ordenes

4. Olinda Vasquez Inga
Usuario: ovasquez
Perfil: registro de ordenes




sp_helptext pNLS_AreaProcesamientoUsuarioOrden

/*******************************************************************************      
Descripcion: Obtener informacion del area de procesamiento a la que pertence una orden.      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
exec pNLS_AreaProcesamientoUsuarioOrden 72, 'ED7152EB-BC7A-4126-9450-12CD97C906AF'  
*******************************************************************************/      
CREATE PROCEDURE [dbo].[pNLS_AreaProcesamientoUsuarioOrden]       
@IdUsuario int,       
@IdOrdenExamen uniqueidentifier      
AS      
BEGIN      
SET NOCOUNT ON      
 select distinct o.idOrden, ap.idAreaProcesamiento, ap.descripcion, ap.nombre nombreAP,       
 o.fechaRegistro fechaRegistroOrden, o.codigoOrden, o.nroOficio, oe.idExamen , oe.idOrdenExamen    
 from Orden o  (nolock)      
 inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
 inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen        
 inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = 5575 and apu.idAreaProcesamiento = ape.idAreaProcesamiento       
 inner join AreaProcesamiento ap (nolock) on ap.idAreaProcesamiento = apu.idAreaProcesamiento       
 inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen      
 inner join Establecimiento e (nolock) on e.idEstablecimiento = o.idEstablecimiento      
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oeom.idOrdenExamen = oe.idOrdenExamen and oeom.idOrdenExamen=ora.idOrdenExamen      
 inner join OrdenMuestra om (nolock) on om.idOrden=o.idOrden and om.idOrden=oe.idOrden and om.idOrdenMuestra = oeom.idOrdenMuestra        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=om.idOrden and oma.idOrden=o.idOrden      
 and oma.idOrden=oe.idOrden and oma.idOrdenMuestra=oeom.idOrdenMuestra and oma.idOrdenExamen=oeom.idOrdenExamen      
 and oma.idOrdenExamen=oe.idOrdenExamen and oma.idOrdenExamen=ora.idOrdenExamen      
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=o.idOrden       
 and omr.idOrden=oe.idOrden and omr.idOrden=om.idOrden and omr.idOrden=oma.idOrden      
 where o.estatus in (2,3) and o.estado = 1 and ora.estado = 1 and omr.estatus = 3 and omr.estado = 1 and ap.estado = 1  and ape.estado = 1      
 and oe.idOrdenExamen = 'ED7152EB-BC7A-4126-9450-12CD97C906AF'  -- @IdOrdenExamen       
 and o.estado = 1 and omr.conformeP = 1;      
END 
 
 <button type="button" class="btn btn-success" onclick="IngresarResultadoClick('5083d772-6cee-4427-88a4-f5be8039b9a6', '9ba491fe-09f0-4aee-b5bf-f35f53c1be81','1')" data-toggle="modal" data-target="#IngresarResultado">
                            Seleccionar
                        </button>
 select * from usuario where login = 'nruizg'
 select * from areaprocesamiento
 SELECT * FROM AREAPROCESAMIENTOEXAMEN WHERE IDEXAMEN = '251C748B-FE7A-466C-B7CD-C92BEEB79FB5'
 select * from examen WHERE IDEXAMEN = '9BA491FE-09F0-4AEE-B5BF-F35F53C1BE81'

 sp_helptext pNLS_OrdenIngresoResultadosAPUsuario
 
/*******************************************************************************    
Descripcion: Obtener informacion de los resultados de las pruebas para validar el mismo.    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Modificacion: Se agegaron comentarios   
exec pNLS_OrdenIngresoResultadosAPUsuario 5575,1,0,1,'5083D772-6CEE-4427-88A4-F5BE8039B9A6','9BA491FE-09F0-4AEE-B5BF-F35F53C1BE81',24023   
*******************************************************************************/    
ALTER PROCEDURE [dbo].[pNLS_OrdenIngresoResultadosAPUsuario]     
@IdUsuario int,     
@IdAreaProcesamiento int,    
@EdadPaciente int,     
@GeneroPaciente int,    
@IdOrden uniqueidentifier,    
@IdOrdenExamen uniqueidentifier,   
@IdLaboratorioUsuario int    
AS    
BEGIN    
SET NOCOUNT ON    
 select distinct oe.idOrdenExamen, oe.estatusE, ora.idOrdenResultadoAnalito, ora.resultado, oe.ingresado, oe.validado, --oe.liberado,     
 oe.idExamenMetodo, ora.observacion, e.idExamen,a.idAnalito, omr.idOrdenMaterial,     
 om.fechaColeccion, om.horaColeccion, isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion) fechaRecepcion, isnull(o.horaRecepcionINS ,omr.horaRecepcion) horaRecepcion, omr.fechaRecepcionP, omr.horaRecepcionP,     
 e.nombre as Examen,a.nombre as Analito, a.tipo TipoAnalito, uni.glosa unidad,     
 av.glosa ValorNormal,av.valorInferior, av.valorSuperior,     
 enf.nombre as nombreEnfermedad,    
 tm.idTipoMuestra, tm.nombre nombreTipoMuestra, m.idMaterial, m.volumen, pre.idPresentacion,     
 pre.glosa nombrePresentacion,r.idReactivo, r.glosa  nombreReactivo, mc.idMuestraCod, mc.codificacion, oe.motivoNoConforme,ea.ordenAnalito, oe.codigoExamen CodigoBarra,e.descripcion     
 from Examen e (nolock)    
 inner join ExamenAnalito ea (nolock) on e.idExamen=ea.idExamen    
 inner join Analito a (nolock) on a.idAnalito=ea.idAnalito     
 inner join OrdenExamen oe (nolock) on oe.idExamen = e.idExamen and oe.idExamen=ea.idExamen    
 inner join Orden o (nolock) on o.idOrden = oe.idOrden  
 inner join Enfermedad enf (nolock) on enf.idEnfermedad = oe.idEnfermedad     
 inner join OrdenResultadoAnalito ora (nolock) on ora.idAnalito = a.idAnalito and ora.idAnalito=ea.idAnalito and ora.idOrdenExamen = oe.idOrdenExamen     
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oeom.idOrdenExamen = oe.idOrdenExamen and oeom.idOrdenExamen=ora.idOrdenExamen    
 inner join OrdenMuestra om (nolock) on om.idOrdenMuestra = oeom.idOrdenMuestra and om.idOrden=oe.idOrden     
 inner join OrdenMaterial oma (nolock) on oma.idOrden=oe.idOrden and oma.idOrden=om.idOrden and oma.idOrdenMuestra = om.idOrdenMuestra     
 and oe.idOrdenExamen = oma.idOrdenExamen and oma.idOrdenExamen=oeom.idOrdenExamen and oma.idOrdenExamen=ora.idOrdenExamen and oeom.idOrdenMuestra=oma.idOrdenMuestra    
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial and omr.idOrden=oma.idOrden and omr.idOrden=om.idOrden    
 and omr.idOrden=oe.idOrden      
 inner join ListaDetalle uni (nolock) on uni.idLista=2 and uni.idDetalleLista=a.idListaUnidad    
 left join AnalitoValorNormal av (nolock) on av.idAnalito=a.idAnalito and     
 ((a.tipo = 1 and av.grupoGenero = @GeneroPaciente) or (a.tipo = 3))    
-- ((a.tipo = 1 and av.grupoGenero = @GeneroPaciente and @EdadPaciente <= edadSuperior and @EdadPaciente >= edadInferior) or (a.tipo = 3))    
 inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen      
 inner join AreaProcesamiento ap (nolock) on ap.idAreaProcesamiento = ape.idAreaProcesamiento     
 inner join TipoMuestra tm (nolock) on tm.idTipoMuestra = om.idTipoMuestra    
 inner join Material m (nolock) on m.idMaterial = oma.idMaterial     
 inner join Presentacion pre (nolock) on pre.idPresentacion = m.idPresentacion     
 inner join Reactivo r (nolock) on r.idReactivo = m.idReactivo    
 inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod    
 INNER JOIN Establecimiento l (nolock) on l.idEstablecimiento = omr.idLaboratorioDestino    
 where a.estado=1 and enf.estado=1 and ora.estado = 1 and omr.estatus = 3 and omr.estado = 1 and ea.estado in (1,2) and om.estado=1 and oma.estado=1     
 and omr.conformeP = 1   
 AND ((@IdLaboratorioUsuario=991 
 and omr.idLaboratorioDestino in (select idEstablecimiento from Establecimiento (NOLOCK) where idLaboratorio = 1) 
 or (OMR.idLaboratorioDestino = @IdLaboratorioUsuario or OMR.idLaboratorioDestino in (select distinct idEstablecimientoAgrupado from EstablecimientoAgrupado (NOLOCK) where idEstablecimiento = @IdLaboratorioUsuario))))   
 and oe.idOrden = @IdOrden   
 and oe.idordenExamen = @IdOrdenExamen and ape.idAreaProcesamiento = @IdAreaProcesamiento and oe.estado = 1 and om.estado = 1     
 order by ea.ordenAnalito    
END  
  
  select * from EstablecimientoAgrupado (NOLOCK) where idEstablecimiento = 24023

  sp_helptext fNLS_RetornaLaboratoriosAgrupados
  select *  from [dbo].[fNLS_RetornaLaboratoriosAgrupados](983)

CREATE FUNCTION [dbo].[fNLS_RetornaLaboratoriosAgrupados](@idEstablecimiento int)   
RETURNS @tmp_AgrupacionLaboratorio Table(idEstablecimiento int)  
AS  
Begin  
 insert into @tmp_AgrupacionLaboratorio  
 
 select idEstablecimientoAgrupado 
 from EstablecimientoAgrupado   
 where idEstablecimiento = @idEstablecimiento and estado = 1   
  
 If (select count(1) from @tmp_AgrupacionLaboratorio) = 0   
  insert into @tmp_AgrupacionLaboratorio values(@idEstablecimiento)  
   
 RETURN  
End


sp_helptext pNLS_RechazoIngresoDatos
Exec pNLS_RechazoCodificacion '01/01/2021','01/02/2021' ,19  
Alter Procedure pNLS_RechazoCodificacion  
@fechaini datetime,              
@fechafin datetime,  
@idExamenAgrupado int  
As              
Begin  
  
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)    
Declare @Rechazos Table(Anio int,NroMes int,MesNombre varchar(50), Rechazo varchar(100),EstablecimientoOrigen varchar(200), fecha datetime, Usuario varchar(200))  
--Declare @fechaini datetime, @fechafin datetime,@idExamenAgrupado int  
Declare @AgrupacionLaboratorio Table (idEstablecimiento int)  
  
if @idExamenAgrupado in (5,6)  
Begin  
--  
Insert into @AgrupacionLaboratorio
select idEstablecimiento from [dbo].[fNLS_RetornaLaboratoriosAgrupados](24020)
--  
End  
if @idExamenAgrupado in (17,18,19)  
Begin  
--   
Insert into @AgrupacionLaboratorio
select idEstablecimiento from [dbo].[fNLS_RetornaLaboratoriosAgrupados](24023)
--  
End  
if @idExamenAgrupado in (13,14)  
Begin  
--   
Insert into @AgrupacionLaboratorio
select idEstablecimiento from [dbo].[fNLS_RetornaLaboratoriosAgrupados](24021)
--  
End   
--set @fechaini = '01/01/2020'  
--set @fechafin = '01/07/2021'      
--set @idExamenAgrupado = 18  
print '1'  
Insert into @Rechazos  
select  --usuariollegada  
 Year(omrr.fechaRegistro) Anio,              
 Month(omrr.fechaRegistro) Mes,              
 DateName(Month,(omrr.fechaRegistro)) Mes2,  
 Rechazo = cr.Glosa,  
 EstablecimientoOrigen = (select nombre from Establecimiento (nolock) where idestablecimiento = o.idestablecimiento  and estado = 1),  
 omr.fechaRecepcion,  
 Usuario = (select nombres + ', ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario u (nolock) where u.idUsuario = o.idUsuarioRegistro )  
 from Orden o (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0  
 inner join OrdenMuestraResultadoRechazo omrr  (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
 inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo and cr.estado  = 1  
where   
 omr.fechaRecepcion between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado   
 and omrr.idcriteriorechazo in (67,109,127)  
 and omr.idLaboratorioDestino in (select * from @AgrupacionLaboratorio)
 and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367))   
 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
--  
print '2'  
Insert into @Indicador        
 select               
 (select count(1)  
 from Orden o1 (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 1  
 where   
   omr.fechaRecepcion between @fechaini AND dateadd(dd,1,@fechafin)           
  and o.Anio = Year(omr.fechaRecepcion)              
  and o.NroMes  = Month(omr.fechaRecepcion)  
  and ex.idExamenAgrupado = @idExamenAgrupado   
  and omr.idLaboratorioDestino in (select * from @AgrupacionLaboratorio)
  and o1.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367))   
  and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0 ),              
 o.MesNombre,  
 o.Anio,  
 o.NroMes,  
 --sum(o.NroRechazo)              
 --case when count(o.Rechazo) >= 1 then 1 else 0 end  
 count(o.Rechazo)  
 from  @Rechazos O              
 --where NroRechazo is not null and NroRechazo > 0              
 Group by o.NroMes,o.Anio, o.MesNombre          
 order by o.Anio,o.NroMes              
--        
--  
print '3'  
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 /Total))) porcRechazos             
from @Indicador  
order by anio,NroMes     
-- Total Rechazos Agrupados  
--  
select * from @Rechazos order by anio,NroMes ,EstablecimientoOrigen,usuario  
print '4'  
  
Select Anio, NroMes,MesNombre,  
Count(Rechazo) TotalRechazos,  
EstablecimientoOrigen   
from @Rechazos   
group by Anio, NroMes,  
EstablecimientoOrigen,MesNombre  
-- ranking del mas animal  
  
SELECT  
 Anio,   
 NroMes,  
 MesNombre,  
 Count(rechazo) r,  
 Usuario,  
 RANK () OVER (   
  --PARTITION BY Usuario  
  --BY Count(Rechazo)  
  ORDER BY Count(1) desc  
  --group by Usuario  
 ) usuario_rank  
from @Rechazos   
group by Usuario,  
    Anio,   
 NroMes,MesNombre  
 --  
--SELECT  
--Anio,   
--NroMes,  
--MesNombre,  
--Count(Rechazo) r,  
--Usuario ,'' as usuario_rank  
--from @Rechazos   
--group by Usuario,  
--    Anio,   
-- NroMes,  
-- MesNombre  
--order by Count(Rechazo) asc  
End  



--Exec pNLS_RechazoIngresoDatos '01/01/2021','01/02/2021' ,6  
--select * from CriterioRechazo  
--(1,3,64,68,69,75,76,101,102,103,104,105,106,107,108,109,113,116,126)  
  
Alter Procedure pNLS_RechazoIngresoDatos  
@fechaini datetime,              
@fechafin datetime,  
@idExamenAgrupado int  
As              
Begin  
  
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)    
Declare @Rechazos Table(Anio int,NroMes int,MesNombre varchar(50), Rechazo varchar(100),EstablecimientoOrigen varchar(200), fecha datetime, Usuario varchar(200))  
--Declare @fechaini datetime, @fechafin datetime,@idExamenAgrupado int  
--select * from establecimiento where nombre like '%vih%'  
--set @fechaini = '01/01/2020'  
--set @fechafin = '01/07/2021'      
--set @idExamenAgrupado = 18  
Declare @AgrupacionLaboratorio table(idEstablecimiento int  )
  
if @idExamenAgrupado in (5,6)  
Begin  
--  
Insert into @AgrupacionLaboratorio
select idEstablecimiento from [dbo].[fNLS_RetornaLaboratoriosAgrupados](24020)
--  
End  
if @idExamenAgrupado in (17,18,19)  
Begin  
--   
Insert into @AgrupacionLaboratorio
select idEstablecimiento from [dbo].[fNLS_RetornaLaboratoriosAgrupados](24023)
--  
End  
if @idExamenAgrupado in (13,14)  
Begin  
--   
Insert into @AgrupacionLaboratorio
select idEstablecimiento from [dbo].[fNLS_RetornaLaboratoriosAgrupados](24021)
--  
End   
print '1'  
Insert into @Rechazos  
select  --usuariollegada  
 Year(o.fechaRegistro) Anio,              
 Month(o.fechaRegistro) Mes,              
 DateName(Month,(o.fechaRegistro)) Mes2,  
 Rechazo = cr.Glosa,  
 EstablecimientoOrigen = (select nombre from Establecimiento  (nolock) where idestablecimiento = o.idestablecimiento  and estado = 1),  
 o.fechaRegistro,  
 Usuario = (select nombres + ', ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario u (nolock) where u.idUsuario = o.idUsuarioRegistro )  
 from Orden o (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 0  
 inner join OrdenMuestraResultadoRechazo omrr  (nolock) on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1  
 inner join CriterioRechazo cr (nolock) on omrr.idCriterioRechazo = cr.idCriterioRechazo and cr.estado  = 1  
where   
 omr.fechaRecepcion between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado   
 and omr.idLaboratorioDestino in (select * from @AgrupacionLaboratorio)
 and omrr.idcriteriorechazo in (1,3,64,68,69,75,76,101,102,103,104,105,106,107,108,109,113,116,126)  
 and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367))   
 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
--Ediciones  
Insert into @Rechazos  
select  --usuariollegada  
 Year(o.fechaRegistro) Anio,              
 Month(o.fechaRegistro) Mes,              
 DateName(Month,(o.fechaRegistro)) Mes2,  
 Rechazo = 'Cambio de Datos',  
 EstablecimientoOrigen = (select nombre from Establecimiento  (nolock) where idestablecimiento = ho.idestablecimiento  and estado = 1),  
 o.fechaRegistro,  
 Usuario = (select nombres + ', ' + apellidoPaterno + ' ' + apellidoMaterno from Usuario u (nolock) where u.idUsuario = o.idUsuarioRegistro )  
 from Orden o (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
 inner join HisOrden ho (nolock) on o.idOrden = ho.idOrden  
 --inner join HisOrdenDatoClinico hodc (nolock) on o.idOrden = ho.idOrden              
 inner join HisOrdenMuestra hom (nolock) on o.idOrden = hom.idOrden  
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1  
where   
 o.fechaRegistro between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado   
 and omr.idLaboratorioDestino in (select * from @AgrupacionLaboratorio)  
 and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367))   
 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0  
--  
print '2'  
Insert into @Indicador        
 select               
 (select count(1)  
 from Orden o1 (nolock)   
 inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden   
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                           
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeP = 1  
 where   
   omr.fechaRecepcion between @fechaini AND dateadd(dd,1,@fechafin)              
  and o.Anio = Year(omr.fechaRecepcion)              
  and o.NroMes  = Month(omr.fechaRecepcion)  
  and ex.idExamenAgrupado = @idExamenAgrupado   
  and omr.idLaboratorioDestino in (select * from @AgrupacionLaboratorio) 
  and o1.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367))   
  and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0 ),              
 o.MesNombre,  
 o.Anio,  
 o.NroMes,  
 --sum(o.NroRechazo)              
 --case when count(o.Rechazo) >= 1 then 1 else 0 end  
 count(o.Rechazo)  
 from  @Rechazos O              
 --where NroRechazo is not null and NroRechazo > 0              
 Group by o.NroMes,o.Anio, o.MesNombre          
 order by o.Anio,o.NroMes              
--        
--  
print '3'  
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 /Total))) porcRechazos             
from @Indicador  
order by anio,NroMes     
-- Total Rechazos Agrupados  
--  
select * from @Rechazos order by anio,NroMes ,EstablecimientoOrigen,usuario  
print '4'  
  
Select Anio, NroMes,MesNombre,  
Count(Rechazo) TotalRechazos,  
EstablecimientoOrigen   
from @Rechazos   
group by Anio, NroMes,  
EstablecimientoOrigen,MesNombre  
-- ranking del mas animal  
  
--SELECT  
-- Anio,   
-- NroMes,  
-- MesNombre,  
-- Count(rechazo) r,  
-- Usuario,  
-- RANK () OVER (   
--  --PARTITION BY Usuario  
--  --BY Count(Rechazo)  
--  ORDER BY Count(1) desc  
--  --group by Usuario  
-- ) usuario_rank  
--from @Rechazos   
--group by Usuario,  
--    Anio,   
-- NroMes,MesNombre  
 --  
SELECT  
Anio,   
NroMes,  
MesNombre,  
Count(Rechazo) r,  
Usuario   
from @Rechazos   
group by Usuario,  
    Anio,   
 NroMes,  
 MesNombre  
order by Count(Rechazo) desc  
End




sp_helptext pNLU_ValidarSolicitudExamenMasivo

--exec pNLU_ValidarSolicitudExamenMasivo '1|7a2f8913-154d-4f0f-9125-e64783fed729|1,2|7a2f8913-154d-4f0f-9125-e64783fed729|2'  
CREATE procedure pNLU_ValidarSolicitudExamenMasivo  
@Lista varchar(max)  
as  
declare @contador int = 1  
--declare @Lista varchar(max) = '1|7a2f8913-154d-4f0f-9125-e64783fed729|1,2|7a2f8913-154d-4f0f-9125-e64783fed729|2'  
declare @correo varchar(max)  
create table ##tb001(id int identity(1,1),datos varchar(max))  
insert into ##tb001  
Select * From fnSplitString(@Lista,',')  
declare @total int = (select count(*) from ##tb001)  
  
while @total > 0  
Begin  
 declare @Lista2 varchar(max)  
 select @Lista2 = datos from ##tb001 where id = @contador  
 create table ##tb002(id int identity(1,1),datos varchar(max))  
 insert into ##tb002  
 Select * From fnSplitString(@Lista2,'|')  
    
  Declare @numeroSolicitud int = (select convert(int,datos) from ##tb002 where id = 1)  
  Declare @idPaciente uniqueidentifier = (select convert(uniqueidentifier,datos) from ##tb002 where id = 2)  
  Declare @estado int = (select convert(int,datos) from ##tb002 where id = 3)  
  
  update SolicitudExamenVIH   
  set estado = @estado  
  where numeroSolicitud = @numeroSolicitud and  
  idPaciente = @idPaciente  
  
  If @estado = 2  
  Begin  
   set @correo = (select top 1 correo from Usuario where idUsuario in   
            (select idUsuario from SolicitudExamenVIH where numeroSolicitud = @numeroSolicitud   
            and idPaciente = @idPaciente and estado = 2))  
  End  
 set @contador = @contador + 1  
 set @total = @total - 1  
 drop table ##tb002  
End  
drop table ##tb001  
select @correo result


select * from usuario where login = 'ovasquez'

1. David Custodio Zegarra
Usuario: dcustodio
Perfil: rom, analista y verificación verificación 
id: 2965

2. Maryam Paredes Ayllón
Usuario: mparedesa
Perfil: rom, analista y verificación verificación 
id: 2792

3. Jefferson Fuertes Hilario
Usuario: jfuertes
Perfil: registro de ordenes
ID: 4436


4. Olinda Vasquez Inga
Usuario: ovasquez
Perfil: registro de ordenes
ID: 4437

select * from paciente where apellidoPaterno = 'ROJAS' and apellidoMaterno = 'BARRIENTOS' ORDER BY 5
select * from criterioRechazo order by tipoRechazoAlta
select * from usuario where idUsuario in (709,432,2396,2363,2369,2365,2739)


select * from paciente where apellidoPaterno = 'hernandez' and apellidoMaterno = 'espino' ORDER BY 5
select * from paciente where nombres = 'angel enrique' ORDER BY 3

--------------------------------------------------------------------------------------------------------------------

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
where convert(date,o.fechaRecepcionRomINS) >= '01/11/2022'  and convert(date,o.fechaRecepcionRomINS) <= '16/11/2022' and  
oe.idExamen in('C5F591F3-C858-42CA-8CC8-32B42972F13B','9D454F39-ED5F-4C4A-8A1A-BD4E298534FE','AC902142-398F-4FF3-8D29-B353329F73F4','45AAEE5B-6719-402E-8C73-BC4F813A1F7F')  
and omr.idLaboratorioDestino in (991,24023)  
and UbigeoEstablecimientoOrigen.Departamento = 'Lima'
--AND (@Region is null or @Region= '' or UbigeoEstablecimientoDestino.Departamento = 'Lima')








sp_helptext pNLS_OrdenesParaResultados


--exec pNLS_OrdenesParaResultados 1,23921,4285,'','21-07-2022','21-07-2022','','','',6,0,'00000000-0000-0000-0000-000000000000'  
CREATE PROCEDURE [dbo].[pNLS_OrdenesParaResultados]        
@Tipo int,                                            
@IdEstablecimientoLogin int,                                            
@IdUsuario int,                                             
@NroDocumento varchar(50),                                             
@FechaDesde date,                                             
@FechaHasta date,                                            
@NroOficio varchar(50),                                            
@CodigoOrden varchar(50),                                            
@CodigoMuestra varchar(50),                                            
@Estatus int,                                    
@idEnfermedad int,                                    
@idExamen uniqueidentifier                                          
AS                                            
Begin        
        
If @NroDocumento is null        
  Set @NroDocumento=''        
        
If @NroOficio is null        
  Set @NroOficio=''        
        
If @CodigoMuestra is null        
  Set @CodigoMuestra=''        
Else      
  Set @CodigoMuestra =  LTRIM(RTRIM(@CodigoMuestra))        
 -----------------------------------------------------------        
If @Estatus Is Null        
  Set @Estatus = 0        
        
If @idEnfermedad Is Null        
  Set @idEnfermedad = 0        
        
If @idExamen Is Null        
  Set @idExamen = '00000000-0000-0000-0000-000000000000'        
 --      
 --Set @FechaHasta = getdate()        
 --Set @FechaDesde = DATEADD(MONTH, -1, @FechaHasta)        
 ----------------------------------------------------------      
If @NroDocumento <> '' or @NroOficio <> '' or @CodigoMuestra <> ''        
Begin        
    Set @Tipo = -1      
    Set @Estatus = 0      
End      
  
If [dbo].[fn_UsuarioActivo](@idUsuario,3) >= 1  
Begin  
------------------------------------Agrupacion de laboratorios destino---------------------------------------   
 select idEstablecimiento into #AgrupacionLaboratorio from [dbo].[fNLS_RetornaLaboratoriosAgrupados](@IdEstablecimientoLogin)  
-------------------------------------------------------------------------------------------------------------        
 -- FORZAR A QUE MAXIMO SE BUSQUE INFORMACION DE UN MES  - SE CAMBIO A 15 DIAS       
If @Tipo = -1 -- SIN CONSIDERAR RANGO DE FECHA -> BUSCAR ENTRE DIA ACTUAL Y UN MES ANTES - SE CAMBIO A 15 DIAS       
Begin        
  Set @FechaHasta = Getdate()        
  Set @FechaDesde = DATEADD(DD, -30, @FechaHasta)        
End        
Else      
Begin       
  If (@Tipo <> -1 And DATEDIFF(day, @FechaDesde, @FechaHasta) > 30) -- SI RANGO SELECCIONADO ES MAYOR A 30 DIAS   - SE CAMBIO A 15 DIAS      
  Begin        
    Set @FechaDesde = DATEADD(DD, -30, @FechaHasta)        
End      
End        
--Select  DATEADD(DD, -15, getdate())      
Declare @vFecha_Hasta Varchar(10)        
Select @vFecha_Hasta = convert(varchar(10),convert(datetime,@FechaHasta)+1,112)        
        
Set NOCOUNT ON      
Set DateFormat ymd      
 -------------------------------------------------------------------------------        
Create Table #tmp_orden   (       
     Id Int Identity(1,1),      
  idOrden uniqueidentifier null      
 )        
 Create Table #tmp_orden_2 (       
     Id Int Identity(1,1),      
     idOrden uniqueidentifier null      
 )        
 --       
If @NroDocumento <> '' or @NroOficio <> '' or @CodigoMuestra <> ''        
Begin        
  If @CodigoMuestra <> ''         
  Begin        
    If exists (Select 1 From Orden o With (NoLock) Where o.codigoOrden LIKE '%' + @CodigoMuestra + '%' )          
    Begin          
      Insert Into #tmp_orden_2 (idOrden)          
      Select idOrden         
      From Orden o  With (NoLock)        
      Where o.codigoOrden LIKE '%' + @CodigoMuestra + '%'         
        And o.estatus in (2,3)               
        And o.estado = 1         
    End          
    Else          
    Begin          
      If exists (Select 1 From MuestraCodificacion mc With (NoLock)        
                 Where mc.codificacion LIKE '%'+ @CodigoMuestra + '%'                      
                    Or mc.codigoLineal LIKE '%'+ @CodigoMuestra + '%'  )          
      Begin        
        Insert Into #tmp_orden_2 (idOrden)          
        Select om.idOrden           
        From OrdenMuestra om With (NoLock)    
        Inner Join MuestraCodificacion mc With (NoLock) on om.idMuestraCod = mc.idMuestraCod          
        Where mc.codificacion LIKE '%'+ @CodigoMuestra + '%'                      
           Or mc.codigoLineal LIKE '%'+ @CodigoMuestra + '%'          
      End      
    End          
  End  -- fin @CodigoMuestra      
  --------------------------      
  If @NroOficio <> ''        
  Begin        
    -- Inicio Busqueda por solicitudes - 25/02/2021 - Jmuga    
 If Exists (select 1 from SolicitudSalidaMuestra With (NoLock) where codigoFormato = @NroOficio)    
 Begin    
  Insert Into #tmp_orden_2 (idOrden)          
        Select om.idOrden           
        From OrdenMuestra om With (NoLock)        
        Inner Join SolicitudSalidaMuestra ssm With (NoLock) on om.idOrdenMuestra = ssm.idOrdenMuestra    
        Where codigoFormato = @NroOficio    
 End    
 -- Fin    
 If Exists (Select 1 From Orden o With (NoLock)        
      Where o.nroOficio LIKE '%' + @NroOficio + '%'          
      And o.estatus in (2,3)               
      And o.estado = 1)    
 Begin    
  Insert Into #tmp_orden_2 (idOrden)          
  Select idOrden         
  From Orden o With (NoLock)        
  Where o.nroOficio LIKE '%' + @NroOficio + '%'          
    And o.estatus in (2,3)               
    And o.estado = 1    
 End    
 ----    
  End     
        
  ------------------------------------------------------------------      
  If @NroDocumento <> ''        
  Begin        
    If exists (Select 1 From Paciente p With (NoLock) Where p.nroDocumento = @NroDocumento)          
    Begin          
      Insert Into #tmp_orden_2 (idOrden)          
      Select idOrden         
      From Orden o With (NoLock)        
      Inner Join Paciente p With (NoLock) on o.idPaciente = p.idPaciente        
      Where p.nroDocumento = @NroDocumento      
        And o.estatus in (2,3)               
        And o.estado = 1         
    End        
  End        
  -----------------------------------------------------        
  --filtrar laboratorio        
  --puede ser redundante pero es necesario que estos datos pertenezcan al laboratorio que hace la consulta        
  --        
  Create Index ix_tmp_orden_2_001 on #tmp_orden_2(idOrden)        
  -- insertar ordenes sin repeticion        
  Insert Into #tmp_orden (idOrden)        
  Select Distinct o.idOrden  -- aqui si va el distinct       
  From #tmp_orden_2 o        
  Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden              
  Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdEstablecimientoLogin        
    And omr.conformeR = 1 --conforme rom        
    And omr.estatusR  = 3        
    --And omr.estatusP  is not null        
    And omr.estatus   = 3        
    And omr.estado    = 1        
End      
Else    --         
Begin        
  -- aqui se analiza el filtro @FechaSolicitud        
  -- @FechaSolicitud = -1 usar los filtros pero pueden venir todos nulos. en este caso se considera todo el laboratorio        
  --           para este caso se sugiera que se deberian usar fechas por defecto pues nunca son nulas.        
  If @Tipo = -1        
  Begin        
   -- se trae todo la data de un laboratio. Al dia 18/10/2020 traera maximo 393,000 reg        
   Insert Into #tmp_orden (idOrden)        
   Select o.idOrden        
   From Orden o With (NoLock)        
   Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden              
   Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdEstablecimientoLogin        
    And o.fechaRegistro between @FechaDesde And @vFecha_Hasta        
    And o.estatus in (2,3)               
    And o.estado = 1        
    And omr.conformeR = 1 --conforme rom        
    And omr.estatusR  = 3        
    --And omr.estatusP  is not null        
    And omr.estatus   = 3        
    And omr.estado    = 1        
   Order By o.fechaRegistro  desc      
  End        
  --        
  If @Tipo = 0 -- filtrar por fechas de coleccion y por laboratorio        
  Begin        
  print 'entróooooo'    
  print @vFecha_Hasta    
  print convert(date,@vFecha_Hasta    )    
  print @FechaDesde    
  print @FechaHasta    
   Insert Into #tmp_orden (idOrden)        
   Select o.idOrden         
  From Orden o  With (NoLock)      
   Inner Join OrdenMuestra om With (NoLock) on o.idOrden = om.idOrden        
   Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden              
   Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdEstablecimientoLogin         
    And om.fechaColeccion between @FechaDesde And @FechaHasta    
    --        
    And o.estatus in (2,3)               
    And o.estado = 1        
    And omr.conformeR = 1 --conforme rom        
    And omr.estatusR  = 3        
    --And omr.estatusP  is not null        
    And omr.estatus   = 3        
    And omr.estado    = 1       
 Order By o.fechaRegistro   desc      
  End        
  --        
  If @Tipo = 1 -- filtrar por fecha de solicitud y por laboratorio        
  Begin        
   -- Al dia 18/10/2020 solo traera por dia maximo 3,500 reg,         
   -- siendo el promedio maximo 1900        
   -- con una media mensual de 57000 en el peor de los casos        
   -- la media actual de toda la tabla en estos filtros es 60        
   Insert Into #tmp_orden (idOrden)        
   Select o.idOrden         
   From Orden o  With (NoLock)      
   Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden              
   Where o.fechaSolicitud between @FechaDesde And @vFecha_Hasta        
     And omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdEstablecimientoLogin         
     --        
     And o.estatus in (2,3)               
     And o.estado = 1        
     And omr.conformeR = 1 --conforme rom        
     And omr.estatusR  = 3        
     --And omr.estatusP  = 4        
     And omr.estatus   = 3        
     And omr.estado    = 1        
  Order By o.fechaRegistro  desc      
  End        
  --        
  If @Tipo = 2 -- filtrar por fechas de recepcion y por laboratorio        
  Begin        
   Insert Into #tmp_orden (idOrden)        
   Select  o.idOrden         
   From Orden o  With (NoLock)      
   Inner Join OrdenMuestraRecepcion omr With (NoLock) on o.idOrden = omr.idOrden              
   Where omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdEstablecimientoLogin         
     And omr.fechaRecepcion between @FechaDesde And @vFecha_Hasta        
     --        
     And o.estatus in (2,3)               
     And o.estado = 1        
     And omr.conformeR = 1 --conforme rom        
     And omr.estatusR  = 3        
     --And omr.estatusP  = 4        
     And omr.estatus   = 3        
     And omr.estado    = 1        
  Order By o.fechaRegistro  desc      
  End        
End        
-----------------------------------------------------------------      
Create Index ix_tmp_orden_000 on #tmp_orden(Id)        
--      
Declare @Control Int      
Select @Control = Count(1) From #tmp_orden      
If @Control > 5000      
Begin      
  Delete #tmp_orden Where Id > 5000      
End         
--      
Create Index ix_tmp_orden_001 on #tmp_orden(idOrden)        
        
Select Distinct            
    o.idOrden, o.idEstablecimiento,        
    o.fechaSolicitud, o.fechaRegistro,        
    o.idPaciente,o.codigoOrden,        
    o.nroOficio, o.estatus,        
    o.idProyecto, o.estado,        
    --        
    oe.idexamen, oe.idOrdenExamen,        
    oe.estatusSol,     
    oe.conforme, oe.motivoNoConforme,        
    oe.codigoExamen,        
    oe.estatusE,        
    oe.idEnfermedad,        
    oe.ingresado, oe.validado,        
    omr.estatusP --       
  Into #tmp_1          
  From Orden o With (NoLock)              
  Inner Join #tmp_orden tto On o.idOrden = tto.idOrden        
  Inner Join OrdenExamen oe With (NoLock, index = ix_OrdenExamen_idorDen) on oe.idOrden = o.idOrden   -- EL MEJOR PLAN DE EJECUCION ES CUANDO SE FUERZA EL INDICE (POR AHORA)           
  Inner Join OrdenMuestraRecepcion omr With (NoLock) on omr.idOrden = tto.idOrden              
  Where oe.estado  = 1              
  --And oe.ingresado = 1 --          
         
  And ( @Estatus = 0     
or (        
      @Estatus = 4 And omr.estatusP = 4 And oe.estatusE = 7 And oe.ingresado is null And omr.conformeP is null        
     )        
    or (        
      @Estatus = 5 And omr.estatusP = 5 And oe.estatusE = 7 And oe.ingresado is null And omr.conformeP is null        
     )        
    or (        
      @Estatus = 6 And omr.estatusP = 6 And oe.estatusE in (7,8,10,11) And omr.conformeP = 1        
     )        
    or (        
      @Estatus = 7 And omr.estatusP = 6 And oe.estatusE = 9 And oe.ingresado = 1 And omr.conformeP = 1        
     )        
    or (       
      @Estatus = 8 And omr.estatusP = 6 And oe.estatusE = 7 And oe.ingresado is null And omr.conformeP = 1        
     )        
   )        
  --And o.codigoOrden = '08265AAF121'        
  And (@idEnfermedad = 0 or oe.idEnfermedad = @idEnfermedad)        
  And (@idExamen = '00000000-0000-0000-0000-000000000000' or oe.idExamen = @idExamen)        
--          
Create Index ix_tmp_0011 on #tmp_1(idOrden)             
Create Index ix_tmp_0021 on #tmp_1(idexamen)              
Create Index ix_tmp_0031 on #tmp_1(idOrdenExamen)         
                   
Select        
  o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,oe.idOrdenExamen) nombre, oe.codigoExamen, e.codigoUnico, p.nroDocumento,o.fechaSolicitud as fechaSolicitud,                      
  o.fechaRegistro as fechaRegistro, o.idPaciente,o.codigoOrden, o.nroOficio,ldtd.glosa TipoDocumento,                                 
  '' NombreGenero, om.fechaColeccion,                                
  o.estatus,omr.estatusP, oe.validado,                                           
  p.fechaNacimiento as fechaNacimiento,count(omr.conformeP) validadas, count(omr.idOrdenMuestraRecepcion) muestras,                            
  dbo.fNLS_MostrarVentanaResultados(o.idOrden,omr.idLaboratorioDestino)FlagResultado,                                  
  ex.Nombre as Examen, ea.tipoExamen, oe.idExamen , oe.estatusE, omr.conformeP  ,                                
  isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'') Paciente  ,                             
  oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion, (u.nombres + ' ' + u.apellidoPaterno + ' ' + u.apellidoMaterno) Usuario, ssm.codigoFormato, sev.numeroSolicitud                              
From #tmp_1 o                
    Inner Join OrdenExamen oe With (NoLock) on oe.idOrden = o.idOrden And oe.estado = 1                                    
    Inner Join vwExamenPorEstado ex With (NoLock) on oe.idexamen = ex.idexamen        
    Inner Join UsuarioEnfermedadExamen eu With (NoLock) on oe.idexamen = eu.idexamen And eu.estado = 1 And eu.idUsuario = @IdUsuario And eu.idTipo in (1,3)                                  
    Inner Join AreaProcesamientoExamen ape With (NoLock) on ape.idExamen = oe.idExamen   And ape.estado = 1                                           
    Inner Join UsuarioAreaProcesamiento apu With (NoLock) on apu.idUsuario = @IdUsuario And apu.idAreaProcesamiento = ape.idAreaProcesamiento   And apu.estado = 1                                  
    Inner Join Establecimiento e With (NoLock) on e.idEstablecimiento = o.idEstablecimiento      --And e.estado = 1        
        
 Inner Join OrdenMuestra om With (NoLock) on om.idOrden = o.idOrden        
    Inner Join MuestraCodificacion mc With (NoLock) on mc.idMuestraCod = om.idMuestraCod        
    Inner Join OrdenMaterial oma With (NoLock) on    oma.idOrden  = o.idOrden--om.idOrden        
                                          And oma.idOrdenMuestra = om.idOrdenMuestra        
                                          And oma.idOrdenExamen  = oe.idOrdenExamen        
    Inner Join OrdenMuestraRecepcion omr With (NoLock) on    omr.idOrdenMaterial = oma.idOrdenMaterial        
              --                                    And oma.idOrden = omr.idOrden        
              --And om.idOrden  = omr.idOrden        
         
 Left Join SolicitudSalidaMuestra ssm With (NoLock) on ssm.idOrdenMuestra = om.idOrdenMuestra        
    Inner Join Paciente p With (NoLock) on p.idPaciente = o.idPaciente                                             
    Inner Join ListaDetalle ld With (NoLock) on p.genero = ld.idDetalleLista And ld.idLista = 4                                              
    Inner Join ListaDetalle ldtd With (NoLock) on p.tipoDocumento = ldtd.idDetalleLista And ldtd.idLista = 7                                             
    Inner Join Establecimiento l With (NoLock) on l.idEstablecimiento = omr.idLaboratorioDestino                              
    Left Join ExamenAgrupado ea With (NoLock) on ex.idExamenAgrupado = ea.idExamenAgrupado And ea.estado = 1     
 left join SolicitudExamenVih sev With (NoLock) on oe.idOrdenExamen = sev.idOrdenExamen and ex.idExamen = sev.idExamen and sev.estado = 1                           
    Left Join Usuario u With (NoLock) on u.idUsuario = isnull(oe.idUsuarioIngreso,oe.idUsuarioIngEdicion)                                           
 Where        
  om.estado = 1        
  --And ex.estado in (1,2)        
  And oma.estado = 1        
  And omr.conformeR = 1        
  And omr.idLaboratorioDestino in (select idEstablecimiento from #AgrupacionLaboratorio)--= @IdEstablecimientoLogin         
  And ( @Estatus = 0        
    or (        
      @Estatus = 4 And omr.estatusP = 4 And oe.estatusE = 7 And oe.ingresado is null And omr.conformeP is null        
     )        
    or (        
      @Estatus = 5 And omr.estatusP = 5 And oe.estatusE = 7 And oe.ingresado is null And omr.conformeP is null        
     )        
    or (        
      @Estatus = 6 And omr.estatusP = 6 And oe.estatusE in (7,8,10,11) And omr.conformeP = 1        
     )        
    or (        
      @Estatus = 7 And omr.estatusP = 6 And oe.estatusE = 9 And oe.ingresado = 1 And omr.conformeP = 1        
     )        
    or (        
      @Estatus = 8 And omr.estatusP = 6 And oe.estatusE = 7 And oe.ingresado is null And omr.conformeP = 1        
     )        
   )        
 group by        
  o.idOrden, o.idEstablecimiento, dbo.fn_DevuelveNombreEESS(e.idestablecimiento,oe.idOrdenExamen), oe.codigoExamen, e.codigoUnico, p.nroDocumento, fechaSolicitud, o.fechaRegistro,        
  o.idPaciente, o.codigoOrden, o.nroOficio, ldtd.glosa,        
  ld.glosa,om.fechaColeccion, o.estatus,omr.estatusP,fechaNacimiento ,oe.validado,ex.Nombre, ea.tipoExamen, oe.idExamen, oe.estatusE   , omr.conformeP,        
  isnull(p.apellidoPaterno,'') + ' '+ isnull(p.apellidoMaterno,'') + ', ' + isnull(p.nombres,'')  , oe.idOrdenExamen, FechaSiembraCultivo, mc.codificacion,     
  (u.nombres + ' ' + u.apellidoPaterno + ' ' + u.apellidoMaterno), ssm.codigoFormato, sev.numeroSolicitud, omr.idLaboratorioDestino        
End  
ELSE  
BEGIN  
 Select  '00000000-0000-0000-0000-000000000000' idOrden, -99 idEstablecimiento, null nombre, null codigoExamen, null codigoUnico, null nroDocumento, null fechaSolicitud,  
  null as fechaRegistro, '00000000-0000-0000-0000-000000000000' idPaciente, null codigoOrden, null nroOficio, null TipoDocumento, null NombreGenero, null fechaColeccion, null estatus, null estatusP, null validado,  
  null as fechaNacimiento, -99 validadas, -99 muestras, -99 FlagResultado, null Examen, -99 tipoExamen, -99 idExamen , -99 estatusE, -99 conformeP, null Paciente,  
  '00000000-0000-0000-0000-000000000000' idOrdenExamen, null FechaSiembraCultivo, null codificacion, null Usuario, null codigoFormato, null numeroSolicitud    
END  
END   

select * from






select * from establecimiento where nombre like '%LRN%'


Update ordenmaterial set idLaboratorio =  24023  where idOrden in (
select o.idOrden from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod where codificacion in ('ISLCEAYOVK','ISLCEAYOUI','ISLCEAYOTE','ISLCEAYOTI','ISLCEAYOUG','ISLCEAYOUE','ISLCEAYOTG','ISLCEAYOSW','ISLCEAYOSC','ISLCEAYOSC','ISLCEAYOSC','ISLCEAYOTX','ISLCEAYOTL','ISLCEAYOSZ',
'ISLCEAYOTD','ISLCEAYOSK','ISLCEAYOUL','ISLCEAYOVI','ISLCEAYOSS','ISLCEAYOSU','ISLCEAYOTY','ISLCEAYOUJ','ISLCEAYOTQ','ISLCEAYOTC','ISLCEAYOTH','ISLCEAYOST','ISLCEAYOVD','ISLCEAYOUM',
'ISLCEAYOSR','ISLCEAYOSQ','ISLCEAYOVC','ISLCEAYOTZ','ISLCEAYOVB','ISLCEAYOUR','ISLCEAYOTR','ISLCEAYOVA','ISLCEAYOSG','ISLCEAYOVN','ISLCEAYOVE','ISLCEAYOTT','ISLCEAYOTB','ISLCEAYOTV',
'ISLCEAYOUX','ISLCEAYOSO','ISLCEAYOTP','ISLCEAYOTA','ISLCEAYOSH','ISLCEAYOUS','ISLCEAYOSI','ISLCEAYOVL','ISLCEAYOUK','ISLCEAYOUW','ISLCEAYOUB','ISLCEAYOSP','ISLCEAYOUO','ISLCEAYOUN',
'ISLCEAYOSX','ISLCEAYOVM','ISLCEAYOVF','ISLCEAYOUH','ISLCEAYOSF','ISLCEAYOTJ','ISLCEAYOUA','ISLCEAYOUD','ISLCEAYOTF','ISLCEAYOSV','ISLCEAYOVO','ISLCEAYOUU','ISLCEAYOUY','ISLCEAYOSL',
'ISLCEAYOUQ','ISLCEAYOUV','ISLCEAYOSD','ISLCEAYOUZ','ISLCEAYOSM','ISLCEAYOTK','ISLCEAYOSE','ISLCEAYOSE','ISLCEAYOUC','ISLCEAYOSN','ISLCEAYOVH','ISLCEAYOTW','ISLCEAYOUF','ISLCEAYOTS',
'ISLCEAYOSY','ISLCEAYOUT','ISLCEAYOUP','ISLCEAYOTU','ISLCEAYOVG','ISLCEAYOSJ','ISLCEAYOTM','ISLCEAYOTN','ISLCEAYOTO','ISLCEAYOVJ')
)
Update ORdenMuestraREcepcion set idLaboratorioDestino = 24023, idLaboratorioOrigen = 24023  where idOrden in (
select o.idOrden from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod where codificacion in ('ISLCEAYOVK','ISLCEAYOUI','ISLCEAYOTE','ISLCEAYOTI','ISLCEAYOUG','ISLCEAYOUE','ISLCEAYOTG','ISLCEAYOSW','ISLCEAYOSC','ISLCEAYOSC','ISLCEAYOSC','ISLCEAYOTX','ISLCEAYOTL','ISLCEAYOSZ',
'ISLCEAYOTD','ISLCEAYOSK','ISLCEAYOUL','ISLCEAYOVI','ISLCEAYOSS','ISLCEAYOSU','ISLCEAYOTY','ISLCEAYOUJ','ISLCEAYOTQ','ISLCEAYOTC','ISLCEAYOTH','ISLCEAYOST','ISLCEAYOVD','ISLCEAYOUM',
'ISLCEAYOSR','ISLCEAYOSQ','ISLCEAYOVC','ISLCEAYOTZ','ISLCEAYOVB','ISLCEAYOUR','ISLCEAYOTR','ISLCEAYOVA','ISLCEAYOSG','ISLCEAYOVN','ISLCEAYOVE','ISLCEAYOTT','ISLCEAYOTB','ISLCEAYOTV',
'ISLCEAYOUX','ISLCEAYOSO','ISLCEAYOTP','ISLCEAYOTA','ISLCEAYOSH','ISLCEAYOUS','ISLCEAYOSI','ISLCEAYOVL','ISLCEAYOUK','ISLCEAYOUW','ISLCEAYOUB','ISLCEAYOSP','ISLCEAYOUO','ISLCEAYOUN',
'ISLCEAYOSX','ISLCEAYOVM','ISLCEAYOVF','ISLCEAYOUH','ISLCEAYOSF','ISLCEAYOTJ','ISLCEAYOUA','ISLCEAYOUD','ISLCEAYOTF','ISLCEAYOSV','ISLCEAYOVO','ISLCEAYOUU','ISLCEAYOUY','ISLCEAYOSL',
'ISLCEAYOUQ','ISLCEAYOUV','ISLCEAYOSD','ISLCEAYOUZ','ISLCEAYOSM','ISLCEAYOTK','ISLCEAYOSE','ISLCEAYOSE','ISLCEAYOUC','ISLCEAYOSN','ISLCEAYOVH','ISLCEAYOTW','ISLCEAYOUF','ISLCEAYOTS',
'ISLCEAYOSY','ISLCEAYOUT','ISLCEAYOUP','ISLCEAYOTU','ISLCEAYOVG','ISLCEAYOSJ','ISLCEAYOTM','ISLCEAYOTN','ISLCEAYOTO','ISLCEAYOVJ')
)




Update ordenmaterial set idLaboratorio =  24023  where idOrden in (
select o.idOrden from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod where codificacion in ('ISLCEAYNXT','ISLCEAYOLC','ISLNOBBHFV','ISLCEAYOJX','ISLCEAYOKT','ISLCEAYNYH','ISLCEAYNYO','ISLCEAYNYI','ISLCEAYOJO','ISLCEAYNXW','ISLCEAYOLS','ISLCEAYNXV','ISLCEAYOKU','ISLCEAYOMF','ISLCEAYOJQ','ISLCEAYOLQ',
'ISLCEAYOJG','ISLCEAYOJH','JEPERAAMML','ISLCEAYNYL','ISLCEAYOKG','ISLCEAYOKW','ISLNOBBHGC','ISLCEAYNXZ','ISLNOBBHGN','ISLCEAYOJW','ISLCEAYOJE','ISLCEAYNYF','ISLNOBBHGF','ISLCEAYNYA','ISLCEAYOLV','ISLCEAYNXY',
'ISLCEAYOKB','ISLCEAYOJM','ISLCEAYOKJ','ISLCEAYOMP','ISLNOBBHFL','JEPERAAMMK','ISLCEAYOLT','ISLCEAYOLE','ISLCEAYOJT','ISLCEAYOLX','ISLCEAYOLM','ISLNOBBHFP','ISLNOBBHGI','ISLNOBBHFN','ISLCEAYOLD','ISLCEAYOKP',
'ISLCEAYOLK','ISLCEAYNYD','ISLCEAYOJF','ISLCEAYOKS','ISLCEAYNYC','ISLCEAYOKN','ISLCEAYNYG','ISLCEAYNYM','ISLCEAYOLI','ISLCEAYOKF','ISLCEAYOMJ','ISLCEAYOMQ','ISLCEAYOLG','ISLCEAYOLL','ISLCEAYOKL','ISLCEAYOML',
'ISLCEAYOKR','ISLCEAYOJP','ISLCEAYOMD','ISLNOBBHFW','ISLNOBBHFK','ISLNOBBHFU','ISLNOBBHGH','ISLNOBBHFY','ISLNOBBHFJ','ISLNOBBHFX','ISLCEAYOME','ISLCEAYOMM','ISLCEAYNXU','ISLNOBBHFT','ISLCEAYOJU','ISLCEAYOLR',
'ISLNOBBHGA','ISLNOBBHFS','ISLCEAYOKO','ISLCEAYOMA','ISLCEAYNYJ','ISLNOBBHGB','ISLCEAYOKX','ISLCEAYOKH','ISLNOBBHFH','ISLCEAYOLB','ISLCEAYNXX','ISLNOBBHGK','ISLCEAYOMN','ISLCEAYOLH','ISLNOBBHFI','ISLNOBBHFZ','ISLCEAYOJK',
'ISLCEAYOKM','ISLCEAYOMO','ISLNOBBHGP','ISLCEAYOJZ','ISLCEAYOKK','ISLCEAYOKQ','ISLCEAYOKY','ISLCEAYOKZ','ISLNOBBHFG','ISLCEAYOJJ','ISLCEAYNYE','ISLCEAYOLF','ISLCEAYOLZ','ISLNOBBHGG','ISLCEAYOJN','ISLNOBBHGJ','ISLCEAYOJY',
'ISLCEAYOMK','ISLCEAYOLO','ISLNOBBHGL','ISLCEAYOLY','ISLCEAYNYN','ISLCEAYOLU','ISLNOBBHFR','ISLCEAYOJL','ISLCEAYOLN','ISLCEAYOJV','ISLCEAYOKV','ISLCEAYOMB','ISLCEAYOLP','ISLNOBBHGM','ISLCEAYOKD','ISLNOBBHGE','ISLCEAYOLA',
'ISLCEAYOJR','ISLNOBBHFO','ISLCEAYOLJ','ISLCEAYOMC','ISLNOBBHGD','ISLNOBBHFQ','ISLCEAYOKI','ISLCEAYOKA','ISLCEAYNYK','ISLCEAYOKC','ISLNOBBHGO','ISLNOBBHGQ','ISLCEAYNYB','ISLNOBBHFM','ISLCEAYOMH','ISLCEAYOJI','ISLCEAYOKE',
'ISLCEAYOJS','ISLCEAYOMI','ISLCEAYOLW','ISLCEAYOMG'))

Update ORdenMuestraREcepcion set idLaboratorioDestino = 24023, idLaboratorioOrigen = 24023  where idOrden in (
select o.idOrden from Orden o inner join ordenmuestra om on o.idOrden= om.idOrden inner join muestracodificacion mc on om.idMuestracod = mc.idMuestraCod where codificacion in ('ISLCEAYNXT','ISLCEAYOLC','ISLNOBBHFV','ISLCEAYOJX','ISLCEAYOKT','ISLCEAYNYH','ISLCEAYNYO','ISLCEAYNYI','ISLCEAYOJO','ISLCEAYNXW','ISLCEAYOLS','ISLCEAYNXV','ISLCEAYOKU','ISLCEAYOMF','ISLCEAYOJQ','ISLCEAYOLQ',
'ISLCEAYOJG','ISLCEAYOJH','JEPERAAMML','ISLCEAYNYL','ISLCEAYOKG','ISLCEAYOKW','ISLNOBBHGC','ISLCEAYNXZ','ISLNOBBHGN','ISLCEAYOJW','ISLCEAYOJE','ISLCEAYNYF','ISLNOBBHGF','ISLCEAYNYA','ISLCEAYOLV','ISLCEAYNXY',
'ISLCEAYOKB','ISLCEAYOJM','ISLCEAYOKJ','ISLCEAYOMP','ISLNOBBHFL','JEPERAAMMK','ISLCEAYOLT','ISLCEAYOLE','ISLCEAYOJT','ISLCEAYOLX','ISLCEAYOLM','ISLNOBBHFP','ISLNOBBHGI','ISLNOBBHFN','ISLCEAYOLD','ISLCEAYOKP',
'ISLCEAYOLK','ISLCEAYNYD','ISLCEAYOJF','ISLCEAYOKS','ISLCEAYNYC','ISLCEAYOKN','ISLCEAYNYG','ISLCEAYNYM','ISLCEAYOLI','ISLCEAYOKF','ISLCEAYOMJ','ISLCEAYOMQ','ISLCEAYOLG','ISLCEAYOLL','ISLCEAYOKL','ISLCEAYOML',
'ISLCEAYOKR','ISLCEAYOJP','ISLCEAYOMD','ISLNOBBHFW','ISLNOBBHFK','ISLNOBBHFU','ISLNOBBHGH','ISLNOBBHFY','ISLNOBBHFJ','ISLNOBBHFX','ISLCEAYOME','ISLCEAYOMM','ISLCEAYNXU','ISLNOBBHFT','ISLCEAYOJU','ISLCEAYOLR',
'ISLNOBBHGA','ISLNOBBHFS','ISLCEAYOKO','ISLCEAYOMA','ISLCEAYNYJ','ISLNOBBHGB','ISLCEAYOKX','ISLCEAYOKH','ISLNOBBHFH','ISLCEAYOLB','ISLCEAYNXX','ISLNOBBHGK','ISLCEAYOMN','ISLCEAYOLH','ISLNOBBHFI','ISLNOBBHFZ','ISLCEAYOJK',
'ISLCEAYOKM','ISLCEAYOMO','ISLNOBBHGP','ISLCEAYOJZ','ISLCEAYOKK','ISLCEAYOKQ','ISLCEAYOKY','ISLCEAYOKZ','ISLNOBBHFG','ISLCEAYOJJ','ISLCEAYNYE','ISLCEAYOLF','ISLCEAYOLZ','ISLNOBBHGG','ISLCEAYOJN','ISLNOBBHGJ','ISLCEAYOJY',
'ISLCEAYOMK','ISLCEAYOLO','ISLNOBBHGL','ISLCEAYOLY','ISLCEAYNYN','ISLCEAYOLU','ISLNOBBHFR','ISLCEAYOJL','ISLCEAYOLN','ISLCEAYOJV','ISLCEAYOKV','ISLCEAYOMB','ISLCEAYOLP','ISLNOBBHGM','ISLCEAYOKD','ISLNOBBHGE','ISLCEAYOLA',
'ISLCEAYOJR','ISLNOBBHFO','ISLCEAYOLJ','ISLCEAYOMC','ISLNOBBHGD','ISLNOBBHFQ','ISLCEAYOKI','ISLCEAYOKA','ISLCEAYNYK','ISLCEAYOKC','ISLNOBBHGO','ISLNOBBHGQ','ISLCEAYNYB','ISLNOBBHFM','ISLCEAYOMH','ISLCEAYOJI','ISLCEAYOKE',
'ISLCEAYOJS','ISLCEAYOMI','ISLCEAYOLW','ISLCEAYOMG'))




