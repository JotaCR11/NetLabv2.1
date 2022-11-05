Declare @tipoDocumento int,@nroDocumento varchar(12)
set @tipoDocumento = 1
set @nroDocumento = '10867295'
Create table #OrdenResultado (idAnalito uniqueidentifier,idOrdenExamen uniqueidentifier, idOrdenResultadoAnalito uniqueidentifier, codigo varchar(200), descripcion varchar(200), resultado varchar(200))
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

DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier, @idOrdenResultadoAnalito uniqueidentifier
declare cCursor CURSOR
FOR
   SELECT Resultado,oe.idOrdenExamen,ora.idOrdenResultadoAnalito
	from #OrdenPaciente o (nolock)            
		inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
		inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                      
		inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
		and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito) 
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
WHILE @@FETCH_STATUS = 0
    BEGIN try
		Insert into #OrdenResultado
		SELECT 
		IdOrdenExamen,
		idOrdenResultadoAnalito,
		id,		
		(select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = id),
		(select glosa from AnalitoOpcionResultado where convert(varchar(100),idAnalitoOpcionResultado) = value and idOpcionParent = id) 
		FROM 
		DBO.fNLS_ResultadosJson(@Resultado)
		where tipo = 'combo'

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
select * from #OrdenResultado
--
select jsonRes.codigo,
jsonRes.descripcion,
jsonRes.resultado 
from #OrdenPaciente o (nolock)            
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden        
inner join Examen ex (nolock) on ex.idExamen = oe.idExamen                      
left join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1        
and  ora.idSecuen = (SELECT MAX(x.idSecuen) FROM OrdenResultadoAnalito (nolock) x where ora.idOrdenResultadoAnalito = x.idOrdenResultadoAnalito)   
left join #OrdenResultado jsonRes on jsonRes.idOrdenResultadoAnalito = ora.idOrdenResultadoAnalito and jsonRes.idOrdenExamen = ora.idOrdenExamen

drop table #OrdenResultado
drop table #OrdenPaciente


select * from establecimiento where codigoUnico = '00024367'
select * from examen where nombre like '%sars%'
sp_helptext pNLU_OrdenResultadoAnalitoResultado

/**************************************************************************************************************************  
Descripcion:   
Creado por:     
Fecha Creacion:   
**************************************************************************************************************************/    
CREATE PROCEDURE [dbo].[pINTI_OrdenMaterial2]    
@idOrden uniqueidentifier,  
@idMaterial int,  --252  
@idLaboratorio int,    
@idUsuarioRegistro int,    
@idOrdenMuestra uniqueidentifier,  
@idOrdenExamen uniqueidentifier  
AS    
BEGIN      
SET NOCOUNT ON    
--  
DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier , @newIdOrdenMaterial  uniqueidentifier, @fechaActual datetime  
--  
set @fechaActual = getdate();  
--  
SET @newIdOrdenMaterial = NEWID()    
--  
INSERT INTO OrdenMaterial    
(idOrdenMaterial,idOrden,idMaterial,cantidad,idUsuarioRegistro,estatus,idOrdenMuestra,volumenMuestraColectada,    
noPrecisaVolumen,fechaEnvio,horaEnvio,idOrdenExamen,tipo,idlaboratorio)    
VALUES    
(@newIdOrdenMaterial,@idOrden,@idMaterial,1,@idUsuarioRegistro,2,@idOrdenMuestra,1,1,@fechaActual,@fechaActual,@idOrdenExamen,1,@idlaboratorio)  
  
--  
INSERT INTO OrdenExamenOrdenMuestra    
 ([idOrdenExamen],[idOrdenMuestra],[idUsuarioRegistro],[estatus])    
 VALUES    
 (@idOrdenExamen,@idOrdenMuestra,@idUsuarioRegistro,2)    
--  
END 





  
/*******************************************************************************      
Descripcion: Registra y genera el nuevo codigo de muesta para un establecimiento.      
Creado por:     
*******************************************************************************/      
CREATE PROCEDURE [dbo].[pINTI_ordenMuestra]      
@idOrden uniqueidentifier,        
@idTipoMuestra int,        
@idProyecto int,        
@idMuestraCod varchar(50),        
@fechaColeccion datetime,        
@horaColeccion varchar(5),        
@numero int,        
@seriado int,       
@idUsuarioRegistro int,        
@estatus int    
AS      
BEGIN     
declare @newIdOrdenMuestra uniqueidentifier = NEWID();    
INSERT INTO OrdenMuestra        
  ([idOrdenMuestra],[idOrden],[idTipoMuestra],[idProyecto],[idMuestraCod],[fechaColeccion],[horaColeccion],[numero],[seriado],[idUsuarioRegistro],[estatus],estado)        
  VALUES        
  (@newIdOrdenMuestra,@idOrden,@idTipoMuestra,@idProyecto,@idMuestraCod,@fechaColeccion,@horaColeccion,@numero,@seriado,@idUsuarioRegistro,@estatus,1)    
--    
select @newIdOrdenMuestra    
--    
End




  
/*******************************************************************************              
Descripcion:             
Creado por:            
*******************************************************************************/              
CREATE PROCEDURE pINTI_OrdenExamen2  
@idOrden  uniqueidentifier ,       
@idTipoMuestra int,              
@idUsuarioRegistro int,              
@estatus int,      
@idExamen uniqueidentifier,  
@idMetodo int  
AS              
BEGIN              
SET NOCOUNT ON              
 BEGIN              
 declare @newIdOrdenExamen uniqueidentifier = NEWID();  
 --  
  INSERT INTO OrdenExamen              
  (idOrdenExamen,idOrden,idExamen,idUsuarioRegistro,idEnfermedad,idTipoMuestra,estatus,estatusE,idExamenMetodo)              
  VALUES              
  (@newIdOrdenExamen,@idOrden,  @idExamen,  @idUsuarioRegistro,  1005680 ,   @idTipoMuestra,2,7,@idMetodo)          
 --             
 END       
--  
select @newIdOrdenExamen  
--  
END   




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
Alter Procedure  [dbo].[pNLU_OrdenResultadoAnalitoResultado]      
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
  --select * from examen where idExamen in('5A4A5684-6FF5-48BC-AD05-79C12B66490D','E1078698-F706-4EB7-9D29-C5F863FBCCBC')   
  /*Inicio Juan Muga camabio*/            
  If @idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2' --cd4            
  Begin            
  --            
   --ALTER TABLE OrdenExamen DISABLE TRIGGER UsuarioCeroAnalista            
   --            
   Declare @String varchar(400)            
   Set @String =  (Select resultado.Id + ': ' + resultado.value  + ' - ' AS 'data()'                    
   from (  SELECT codigo = IdOrdenExamen,                    
                  Id     = (select glosa from AnalitoOpcionResultado (nolock)  where idAnalitoOpcionResultado = id),                     
                  Value  = Case When tipo = 'inputtext' then Value end FROM dbo.fNLS_ResultadosJson(@Resultado)  Where tipo != 'combo')         
                  resultado FOR XML PATH(''))          
                  
               
          
   Set @cResultado = LEFT(@String, LEN(@String) - 1)       
   --            
  -- ALTER TABLE OrdenExamen ENABLE TRIGGER UsuarioCeroAnalista            
  --            
  End          --  5A4A5684-6FF5-48BC-AD05-79C12B66490D
  else If @idExamen in ('5A4A5684-6FF5-48BC-AD05-79C12B66490D','E1078698-F706-4EB7-9D29-C5F863FBCCBC') --and @idPlataforma in(1,2,12)  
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






select * from establecimiento where idEstablecimiento = 23882

select * from orden where idEstablecimiento = 23882 order by fechaRegistro desc



select * from Usuario where idUsuario in (
select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 23882)