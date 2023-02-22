/*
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
sp_helptext pINTI_OrdenMaterial2

/**************************************************************************************************************************  
Descripcion:   
Creado por:     
Fecha Creacion:   
**************************************************************************************************************************/    
ALTER PROCEDURE [dbo].[pINTI_OrdenMaterial2]    
@idOrden uniqueidentifier,  
@idMaterial int,  --252  
@idLaboratorio int,    
@idUsuarioRegistro int,    
@idOrdenMuestra uniqueidentifier,  
@idOrdenExamen  uniqueidentifier  
AS    
BEGIN      
SET NOCOUNT ON    
--  
DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier , @newIdOrdenMaterial  uniqueidentifier, @fechaActual datetime  ,
@idExamen uniqueidentifier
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
Alter PROCEDURE pINTI_OrdenExamen2  
@idOrden  uniqueidentifier ,       
@idTipoMuestra int,              
@idUsuarioRegistro int,              
@estatus int,      
@idExamen uniqueidentifier,  
@idMetodo int  ,
@idPlataforma int
AS              
BEGIN              
SET NOCOUNT ON              
 BEGIN              
 declare @newIdOrdenExamen uniqueidentifier = NEWID(); 
 declare @idExamenNew uniqueidentifier, @idPlataformaNew int, @idMetodoNew int;
 ----  
 --select * from examenMetodo where idExamen = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'
    if @idPlataforma = 1 -- Convencional 600
    Begin
        set @idExamenNew = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
        set @idPlataformaNew = 7
        set @idMetodoNew = 600
    End
    if @idPlataforma = 2 -- GenExpert 601
    Begin
        set @idExamenNew = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'
        set @idPlataformaNew = 2
        set @idMetodoNew = 601
    End
    if @idPlataforma = 3 -- CObas6800
    Begin
        set @idExamenNew = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
        set @idPlataformaNew = 1
        set @idMetodoNew = 600
    End
    -- select top 10 * from OrdenExamen
    if @idExamenNew is not null
    Begin
      INSERT INTO OrdenExamen              
      (idOrdenExamen,idOrden,idExamen,idUsuarioRegistro,idEnfermedad,idTipoMuestra,estatus,estatusE,idExamenMetodo,idPlataforma)              
      VALUES              
      (@newIdOrdenExamen,@idOrden,  @idExamenNew,  @idUsuarioRegistro,  1005680 ,   @idTipoMuestra,2,7,@idMetodoNew,@idPlataformaNew)  
      --
      select @newIdOrdenExamen
    End
    else
    begin
     select null
    end
    --             
 END 
--  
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

select * from establecimiento where codigoUnico = '00026409'


select * from Usuario where idUsuario in (
select distinct idUsuario from usuarioestablecimiento where idEstablecimiento = 23736 and estado = 1)



select * from cargousuarioestablecimiento where idEstablecimiento = 24023

Update  cargousuarioestablecimiento  set nombreUsuario = 'Blga. GLORIA AROTINCO GARAYAR - CBP 5957' where idEstablecimiento = 24023

select* from menu where nombre like '%reporte%'
select* from menu where idMenuPadre = 5

Insert into Menu 
select 162,'Reporte Muestras Recibidas INS ROM','Reporte Muestras Recibidas INS ROM','/ReporteMuestrasRecibidasINSCOVID/Index',5,20,1,getdate(),72,NULL,	NULL,	NULL

sp_helptext pNLU_OrdenResultadoAnalitoResultadoInterfazSimed
sp_helptext pNLU_OrdenResultadoAnalitoResultado

Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,6))        

/*******************************************************************************                      
Descripcion: Registra los resultados de la prueba ejecutada interfaz.                      
Creado por: Juan Muga                      
Fecha Creacion: 02/09/2020        
*******************************************************************************/                      
ALTER PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultadoInterfazSimed]                      
@IdOrdenResultadoAnalito uniqueidentifier,                      
@Resultado varchar(max),             
@idExamenMetodo int,                       
@Observacion varchar(1000),                      
@CodigoOpcion varchar(10),              
@convResultado varchar(max),          
@login varchar(100),
@RESPUESTA varchar(100) OUTPUT  
AS                      
BEGIN                      
 DECLARE @GETDATE DATETIME      
 SELECT @GETDATE = GETDATE()      
 declare @idOrdenExamen varchar(36)         
 declare @estadoE int                      
 declare @IdUsuario int              
 --    select nombres +' '+ apellidoPaterno,* from usuario where login = 'plope' nombres +' '+ apellidoPaterno = 'PRISCILA LOPE'    
 select @idOrdenExamen = idOrdenExamen from OrdenResultadoAnalito with (nolock) where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                
 Select @IdUsuario = idUsuario from Usuario with (nolock) where login = @login  
 select @estadoE = estatusE from OrdenExamen with (nolock) where idOrdenExamen = @idOrdenExamen
 
Declare @valor int = (select dbo.fn_UsuarioActivo(@IdUsuario,6)) 
 --     
 if @valor = 1
 Begin
  if @estadoE=7                      
  begin                      
   update OrdenExamen set estatusE=10,ingresado=1,fechaIngreso=@GETDATE,idUsuarioIngreso=IsNull(@IdUsuario,1957),idExamenMetodo = @idExamenMetodo         
   where idOrdenExamen=@idOrdenExamen                
   --                         
   Update OrdenResultadoAnalito                       
   set resultado = @Resultado,observacion = @Observacion,idUsuarioRegistro = @IdUsuario,fechaRegistro = @GETDATE,         
    codigoOpcion = @CodigoOpcion, convResultado = @convResultado                
   where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                 
   -- 
   set @RESPUESTA = '1'
   --
   End        
 End
 else 
 
    set @RESPUESTA = 'Usuario sin acceso'
 
END

SP_HELPTEXT pNLS_ITramaNuevaOrdenExamen
sp_helptext pNLI_MuestraRecepcionPuntoCovid



sp_helptext pNLI_MuestraRecepcionPuntoCovid


/*  
select * from analito  where idAnalito = '658DD06A-9D49-4539-A43B-5B72354041EA'      
select * from examen where idExamen  = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'  
Datos Clinicos      
select * from establecimiento where nombre like '%ISKAY%'  
select * from dato where idDato >= 557 and idDato <= 571  and visible = 1  
select * from dato where prefijo ='Fecha de Inicio de Sintomas'  
select * from dato where idDato = 527  
select * from dato where idDato = 736  
select * from categoriaDato where nombre = 'Datos Clinicos Epidemiologicos - F200'  
select * from datocategoriadato where idCategoriaDato = 174  
557 Tos  
562 Malestar general  
564 Nauseas/Vomitos  
565 Cefalea  
select * from ListaDato where idListaDato = 80  
select * from Lista where idListaDato = 78  
SELECT * FROM OpcionDato where idListaDato = 78  
select top 10 * from ordendatoclinico where idEnfermedad = 1005680 and idcategoriadato = 184  and iddato = 681 and valor is not null     
select * from dato where idDato = 681    
select * from ordenDAtoCLinico where idDato = 595 idOrden = '1D191F86-3905-4FE3-ACD5-63CDA9F43269'  
--  
--Select * from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc    
--  Select distinct(solicitante) from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc    
--61750 - ROBERTO GENARO J. LI REYES    
  
Declare @PersonalSalud varchar (1),@ContactoCovid varchar (1)  
  
set  @PersonalSalud = '1'  
set  @ContactoCovid = '2'  
  
declare @vPersonalSalud varchar(2) = ''  
declare @vContactoCovid varchar(2) = ''  
  
select  @vPersonalSalud = Case When @PersonalSalud = '1' then'SI' ELSE  'NO' END,  
  @vContactoCovid = Case When @ContactoCovid = '1' then'SI' ELSE  'NO' END  
select @vPersonalSalud ,@vContactoCovid  
*/  
Alter Procedure [dbo].[pNLI_MuestraRecepcionPuntoCovid]        
@idPaciente uniqueidentifier,        
@codificacion varchar(10),        
@idUsuario int,        
@idEstablecimientoOrigen int,      
@idEstablecimientoEnvio int,      
@fechaRecepcionRomINS varchar(10),      
@fechaObtencion varchar(10),      
@fechaIniSintomas varchar(10),      
@nroOficio varchar(100),      
@observacion varchar(200),      
@idTipoMuestra int  ,    
@fechasolicitud varchar(10)  ,  
@PersonalSalud varchar (1),  
@ContactoCovid varchar (1),  
@Tos varchar (1),  
@MalGeneral varchar (1),  
@Cefalea varchar (1),  
@DolorPecho varchar (1),  
@DolorGarganta varchar (1),  
@DificultadResp varchar (1),  
@IrritConfusion varchar (1),  
@DolorArticular varchar (1),  
@CongNasal varchar (1),  
@DolorMuscular varchar (1),  
@NauseasVomito varchar (1),  
@Diarrea varchar (1),  
@DolorAbdominal varchar (1),  
@Fiebre varchar (1),  
@Solicitante int,  
@LugarMuestra varchar(100)  
as        
--        
Declare   @idMuestraCod uniqueidentifier,         
    @idEstablecimiento int,        
    @fechaHoy datetime = getdate(),        
    @horaEnvio time = (select convert(time,getDate(),108)),        
    @idOrden uniqueidentifier = newid(),        
    @idOrdenExamen uniqueidentifier = newid(),        
    @idOrdenMuestra uniqueidentifier = newid(),        
    @idOrdenMaterial uniqueidentifier = newid(),        
    @idOrdenMuestraRecepcion uniqueidentifier = newid(),        
    @idOrdenResultadoAnalito uniqueidentifier = newid(),        
    @conformeR int = 1,          
    @estado int = 1,        
    @estatus int = 2,      
    @idSolicitante int = 0,      
    @codigoOrden varchar(15)      
--        
select @idMuestraCod = idMuestraCod,       
       @idEstablecimiento = @idEstablecimientoOrigen       
from MuestraCodificacion (nolock)      
where codificacion = @codificacion and estado = 0        
--       
/*  
select  idMuestraCod,       
        idEstablecimiento  
from MuestraCodificacion (nolock)      
where codificacion = '00R16ADAQF' and estado = 0    
*/  
--declare @fecahReg datetime = (Select Max(fecharegistro) from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen)      
-- Select * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante > 0  order by fechaRegistro desc        
-- Select DISTINCT * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante = '0 - PRUEBAS NATCLAR HUANCAYO'  order by fechaRegistro desc  
-- Update Orden set solicitante = 0 where idOrden = '1E455961-233C-4EFA-8848-7B42EE92F356'  
  
--Select top 1 @idSolicitante = solicitante from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen  and solicitante > 0  order by fechaRegistro desc    
--select * from tipoMuestra where nombre like '%Tejido%'  
--select * from material With(nolock) where idtipomuestra = 79  
Declare @idMaterial int = (select idMaterial from material With(nolock) where idtipomuestra = @idTipoMuestra and estado = 1)      
--      
Declare @vAnioMes int      
Set @vAnioMes = substring(convert(varchar,@fechaHoy,112),1,6)      
--      
print @idMaterial      
print @idMuestraCod      
print @idEstablecimiento      
--print @fecahReg      
print @idSolicitante      
print @vAnioMes      
--      
      
--      
Begin try      
--       
 BEGIN TRANSACTION;       
 --      
 declare @vfechaRecepcionRomINS date = (select convert(date,@fechaRecepcionRomINS))      
 declare @vfechaObtencion date = (select convert(date,@fechaObtencion))      
 declare @vfechaIniSintomas date = (select convert(date,@fechaIniSintomas))      
 declare @vfechaSolicitud date = (select convert(date,@fechasolicitud))    
 declare @vPersonalSalud varchar(2) = ''  
 declare @vContactoCovid varchar(2) = ''  
  
 declare @vTos varchar(2) = ''  
 declare @vMalGeneral varchar(2) = ''  
 declare @vCefalea varchar(2) = ''  
 declare @vDolorPecho varchar(2) = ''  
 declare @vDolorGarganta varchar(2) = ''  
 declare @vDificultadResp varchar(2) = ''  
 declare @vIrritConfusion varchar(2) = ''  
 declare @vDolorArticular varchar(2) = ''  
 declare @vCongNasal varchar(2) = ''  
 declare @vDolorMuscular varchar(2) = ''  
 declare @vNauseasVomito varchar(2) = ''  
 declare @vDiarrea varchar(2) = ''  
 declare @vDolorAbdominal varchar(2) = ''  
 declare @vFiebre varchar(2) = ''  
 --      
 If @idMuestraCod is null         
 Begin          
  select '0'      
 End        
 Else        
 Begin        
  set @codigoOrden = dbo.[Fn_GenerarCodigoPorEstablecimiento](@idEstablecimiento)      
  if @codigoOrden is not null      
  Begin      
  --      
  print 1      
    Insert into Orden(idOrden,idEstablecimiento,idProyecto,idPaciente,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,estatus,estado,fechaRegistro,idUsuarioRegistro,tipoO,idEstablecimientoEnvio, fechaRecepcionRomINS,horaRecepcionINS)         
    values(@idOrden,@idEstablecimientoOrigen,1,@idPaciente,@codigoOrden,@nroOficio,@Solicitante,@observacion,@vfechaSolicitud,@estatus,@estado,@fechaHoy,@idUsuario,0,@idEstablecimientoOrigen,@vfechaRecepcionRomINS,@horaEnvio)   
 print 2       
    
    Insert into OrdenExamen(idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)         
    values(@idOrdenExamen,@idOrden,1005680,@idTipoMuestra,'C5F591F3-C858-42CA-8CC8-32B42972F13B',7,@estatus,@estado,@fechaHoy,0,0,@codificacion,1)        
  print 3      
    Insert into OrdenMuestra values(@idOrdenMuestra,@idOrden,@idTipoMuestra,1,@idMuestraCod,@vfechaObtencion,@horaEnvio,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)          
  print 4      
    Insert into OrdenExamenOrdenMuestra values(@idOrdenExamen,@idOrdenMuestra,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)        
  print 5        
    Insert into OrdenMaterial values(@idOrdenMaterial,@idOrden,@idOrdenMuestra,@idOrdenExamen,@idMaterial,24023,1,@vfechaSolicitud,@horaEnvio,1,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)        
  print 6      
    Insert into OrdenMuestraRecepcion values(@idOrdenMuestraRecepcion,@idOrden,@idOrdenMaterial,@conformeR,@fechaSolicitud,@horaEnvio,24023,24023,@fechaSolicitud,@horaEnvio,        
             null,null,null,null,null,null,3,4,3,@estado,@fechaHoy,@idUsuario,null,null,null,0,null,null,null,null)        
  print 7        
    update MuestraCodificacion set estado = 1 where idMuestraCod = @idMuestraCod        
    print 8      
    Insert into OrdenResultadoAnalito values(@idOrdenResultadoAnalito,@idOrdenExamen,'658DD06A-9D49-4539-A43B-5B72354041EA',1,1,null,null,null,@estado,@fechaHoy,null,null,null,null,null)       
    print 9      
 select  @vPersonalSalud = Case When @PersonalSalud = '1' then'SI' ELSE  'NO' END,  
   @vContactoCovid = Case When @ContactoCovid = '1' then'SI' ELSE  'NO' END,  
  
   @vTos            = Case When @Tos = '1' then'SI' ELSE 'NO' END,  
   @vMalGeneral     = Case When @MalGeneral = '1' then'SI' ELSE 'NO' END,  
   @vCefalea        = Case When @Cefalea = '1' then'SI' ELSE 'NO' END,  
   @vDolorPecho     = Case When @DolorPecho = '1' then'SI' ELSE 'NO' END,  
   @vDolorGarganta  = Case When @DolorGarganta = '1' then'SI' ELSE 'NO' END,  
   @vDificultadResp = Case When @DificultadResp = '1' then'SI' ELSE 'NO' END,  
   @vIrritConfusion = Case When @IrritConfusion = '1' then'SI' ELSE 'NO' END,  
   @vDolorArticular = Case When @DolorArticular = '1' then'SI' ELSE 'NO' END,  
   @vCongNasal      = Case When @CongNasal = '1' then'SI' ELSE 'NO' END,  
   @vDolorMuscular  = Case When @DolorMuscular = '1' then'SI' ELSE 'NO' END,  
   @vNauseasVomito  = Case When @NauseasVomito = '1' then'SI' ELSE 'NO' END,  
   @vDiarrea        = Case When @Diarrea = '1' then'SI' ELSE 'NO' END,  
   @vDolorAbdominal = Case When @DolorAbdominal = '1' then'SI' ELSE 'NO' END,   
   @vFiebre         = Case When @Fiebre = '1' then'SI' ELSE 'NO' END  
 ------  
      Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,165,527,1,@vfechaIniSintomas,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaIniSintomas,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,704,0,@PersonalSalud    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vPersonalSalud  ,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,595,0,@ContactoCovid    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vContactoCovid  ,@vAnioMes)       
  
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,557,0,@Tos              ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vTos            ,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,562,0,@MalGeneral       ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vMalGeneral     ,@vAnioMes)       
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,565,0,@Cefalea          ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCefalea        ,@vAnioMes)       
   
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,569,0,@DolorPecho,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorPecho,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,558,0,@DolorGarganta,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorGarganta,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,560,0,@DificultadResp,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDificultadResp,@vAnioMes)    
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,561,0,@Fiebre,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vFiebre,@vAnioMes)        
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,566,0,@IrritConfusion,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vIrritConfusion,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,570,0,@DolorArticular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorArticular,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,559,0,@CongNasal,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCongNasal,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,567,0,@DolorMuscular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorMuscular,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,564,0,@NauseasVomito,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vNauseasVomito,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,563,0,@Diarrea,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDiarrea,@vAnioMes)       
 Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,568,0,@DolorAbdominal ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorAbdominal ,@vAnioMes)       
  Commit Transaction;      
  --      
  End      
 End      
 --      
  select '1'      
--      
End Try      
Begin Catch      
 rollback transaction;      
 SELECT        
    ERROR_NUMBER()    + ' ' +    
    ERROR_SEVERITY()    + ' ' +    
    ERROR_STATE()      + ' ' +    
    ERROR_PROCEDURE()     + ' ' +    
    ERROR_LINE()      + ' ' +    
    ERROR_MESSAGE() AS ErrorMessage;        
End catch      
--
select * from paciente where nrodocumento = '41561035'
select * from paciente where nrodocumento = '82264010'
select * from paciente where nrodocumento = '80410776'
select * from orden where idPAciente = '1743A469-3F31-4361-9753-9092DF826D10'

---


select * from paciente where nrodocumento = '001890174'
select * from orden where idPAciente = '50D34851-8D30-49E6-AF4B-D3E03BC58A57'
MARCANO	ALVARADO	LEIDY CAROLINA  001890174

Update paciente set nroDocumento = '001890174'  where idPaciente = '50D34851-8D30-49E6-AF4B-D3E03BC58A57'
--

SP_HELPTEXT pINTI_OrdenResultadoAnalito

  
CREATE Procedure pNLS_GetIdOrden        
@codigoOrden varchar(11),        
@idSolicitante varchar(20),        
@idUsuarioRegistro int       
as        
Begin           
--    
Update Orden set solicitante = @idSolicitante where codigoOrden = @codigoOrden        
--        
Select idOrden from Orden where codigoOrden = @codigoOrden        
--        
End



CREATE Procedure pINTU_OrdenPacienteExamenResultadoPendiente      
(      
@idUsuarioRegistro int,          
@codigoOrden varchar(20),        
@fechaRecepcion varchar(10),        
@horaRecepcion varchar(20),        
@idLaboratorioOrigen int ,        
@idLaboratorioDestino int,        
@fechaRecepcionP varchar(10),        
@horaRecepcionP varchar(20),        
@idUsuarioRecepcionP int,        
@fechaValidarMuestra varchar(10),        
@idUsuarioValidarMuestra int ,      
@idUsuarioRegistroResultado int,      
@idUsuarioValidaResultado int,      
@FechaValidacion datetime,    
@HoraValidacion varchar(20),      
@FechaResultado datetime,      
@HoraResultado varchar(20)      
)       
--      
As      
--      
Begin      
--declare @FechaValidacion datetime = getdate()    
--declare @HoraValidacion varchar(20) = '20:20:000'      
    
--select  convert(VARCHAR,@FechaValidacion,103) + ' '+ convert(varchar, @HoraValidacion, 14)    
--select convert(varchar, @HoraValidacion, 14)    
    
Declare @idOrden Uniqueidentifier      
Declare @idPaciente uniqueidentifier      
declare @fechaActual datetime = getdate()      
--      
select @idOrden = idorden, @idPaciente = idPaciente from Orden where codigoOrden = @codigoOrden;      
--      
--      
Update Paciente set idUsuarioRegistro = @idUsuarioRegistro where idPaciente = @idPaciente;      
--      
Update OrdenExamen  set conforme = 1, ingresado = 1,       
idUsuarioIngreso = @idUsuarioRegistroResultado, validado = 1, fechaIngreso = @FechaResultado,      
fechaValidado = convert(VARCHAR,@fechaActual,103) + ' '+ convert(varchar, @fechaActual, 14) ,estatusE = 11 ,idUsuarioValidado =  @idUsuarioValidaResultado    
where idOrden = @idOrden;      
--      
Update OrdenMuestra set fechaColeccion = @fechaRecepcion, horaColeccion =convert(varchar, @horaRecepcion, 14)  ,   idUsuarioRegistro = @idUsuarioRegistro where idOrden = @idOrden;      
--      
Update MuestraCodificacion set idUsuarioRegistro = @idUsuarioRegistro where idMuestraCod in (Select idMuestraCod from OrdenMuestra where idOrden = @idOrden);      
--      
Update OrdenMaterial set idUsuarioRegistro = @idUsuarioRegistro where idOrden = @idOrden;      
--      
declare @idOrdenMaterial uniqueidentifier = (Select idOrdenMaterial from OrdenMaterial  where idOrden = @idOrden);      
--      
IF Not Exists (select '1' from OrdenMuestraRecepcion where idOrden = @idOrden)    
Begin    
INSERT INTO OrdenMuestraRecepcion          
(idOrdenMuestraRecepcion,idOrdenMaterial,idOrden,conformeR        
,fechaRecepcion,horaRecepcion,          
idLaboratorioOrigen,        
idLaboratorioDestino,fechaEnvio,horaEnvio,        
fechaRecepcionP,        
horaRecepcionP,        
idUsuarioRecepcionP,        
conformeP,        
fechaValidarMuestra,        
idUsuarioValidarMuestra,estatusR,estatusP,estatus,estado,fechaRegistro,        
idUsuarioRegistro)          
VALUES          
(NewId(),@idOrdenMaterial,@idOrden,1,        
@fechaRecepcion,@horaRecepcion,          
@idLaboratorioOrigen,        
@idLaboratorioDestino,        
@fechaActual,@fechaActual,        
@fechaRecepcionP,        
@horaRecepcionP,        
@idUsuarioRecepcionP,        
1,        
@fechaValidarMuestra,        
@idUsuarioValidarMuestra,3,6,3,1,        
@fechaActual,@idUsuarioRegistro)      
End    
--       
select idOrdenExamen from OrdenExamen   where idOrden = @idOrden      
--      
End


/*******************************************************************************                  
Descripcion: Registra información de la Orden y obtiene/actualiza la tabla de establecimientos frecuentes.                  
Creado por: Terceros                  
Fecha Creacion: 01/01/2017                  
Modificacion: Se agegaron comentarios                  
*******************************************************************************/                  
CREATE PROCEDURE [dbo].[pINTI_Orden]        
@idUsuarioRegistro int,        
@idEstablecimiento int,                
@idProyecto int,                  
@idPaciente uniqueidentifier,                  
@idsolicitante varchar(10),                  
@fechaSolicitud datetime,                  
@codigoOrden varchar(20)      
AS                  
BEGIN                  
--      
SET NOCOUNT ON       
declare @newIdOrden uniqueidentifier = NewId();     
declare @fechaActual datetime = getdate();  
  
 if Not Exists (select '1' from Orden where codigoOrden = @codigoOrden)    
 Begin    
 INSERT INTO Orden        
 (idOrden,idEstablecimiento,solicitante,codigoOrden,idPaciente,idProyecto,idUsuarioRegistro,      
 estatus,fechaSolicitud,idEstablecimientoEnvio,estado,fechaRegistro)               
 VALUES                  
 (@newIdOrden,@idEstablecimiento,      
  @idsolicitante,@codigoOrden,@idPaciente,@idProyecto,@idUsuarioRegistro,2,@fechaSolicitud,      
  @idEstablecimiento,1,@fechaActual)      
 --     
 select @newIdOrden      
 --    
 End    
 Else    
 Begin    
 select @newIdOrden = idOrden from Orden where codigoOrden = @codigoOrden    
 End    
--      
--      
END



  
  



select count(1) from orden where idUsuarioRegistro = 0 
select * from usuario where documentoIdentidad = '45268187'

select * from usuario where idUsuario = 3522
select * from paciente where nroDocumento = '46971094'

Datos Orden:
===================
CodigoOrden = 17929ADF040
Establecimiento Orden = 00017929	MULTILAB  - AVENIDA AV. ANTUNEZ DE MAYOLO 1360, URB. LOS PINARES DISTRITO LOS OLIVOS PROVINCIA LIMA DEPARTAMENTO LIMA 
Fecha de registro =     2021-06-08 11:47:01.310
Fecha Ultimo acceso = 	2021-11-22 00:16:52


Datos Usuario UTM:
========================
Usuario de registro = klopezr
establecimiento usuario = 00023638 - Multilab
email usuario = netlab.kllr.00023638@gmail.com


DAtos Usuario Rechazo 
========================
Usuario Rechazo = 44398316	GARCIA	PACHECO	OMAR EDU
Fecah REchazo = 2022-11-29 22:35:24.543


select * from exameninacal
select * from examen where nombre like '%Carga Vira%' --5A4A5684-6FF5-48BC-AD05-79C12B66490D
select * from examenmetodo where idExamenMetodo = 556
insert into exameninacal 
select '5A4A5684-6FF5-48BC-AD05-79C12B66490D','30/11/2022','30/11/2026',72,getdate(),556,1

select * from EstablecimientoNominal

select * from examen where nombre like '%viruela%'

select * from rol where nombre =  'CONSULTA EXTERNA MONKEY POX'

select 
u.login,
enm.*
from usuario u (nolock) 
inner join usuariorol  urol (nolock) on u.idUsuario = urol.idUsuario
inner join usuarioestablecimiento oest (nolock) on u.idUsuario = oest.idUsuario
inner join EstablecimientoNominal enm (nolock) on oest.idEstablecimiento = enm.idEstablecimiento
where idRol = 108
and institucion not in ('MINISTERIO DE SALUD - INSTITUTO NACIONAL DE SALUD','INSTITUTO NACIONAL DE SALUD')
and u.idUSuario not in (72,160,190)


select * from institucion


select * from establecimiento where nombre like '%mask%'
select* from usuario where correo like '%fa%'

Juan Jose Muga Rivera
netlab.jjmr1.CDMASKAQ@gmail.com



select * from paciente where nroDocumento = '48855125'
select * from ubigeoPaciente where idUbigeo = '110000'




select * from examen where idExamen  in ('C5F591F3-C858-42CA-8CC8-32B42972F13B','AC902142-398F-4FF3-8D29-B353329F73F4')
select * from ExamenAnalito where idAnalito = 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B'
if Not Exists (select '1' from OrdenResultadoAnalito (nolock) where idOrdenExamen = '32523a6c-ba9d-4f97-bd9c-fdea86148258')  
Begin  
    Declare @idAnalitoExamen uniqueidentifier,@idExamen uniqueidentifier
    --
    select @idExamen = '3232323' from OrdenExamen where idOrdenExamen = '32523a6c-ba9d-4f97-bd9c-fdea86148258'
    --
    if @idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B','AC902142-398F-4FF3-8D29-B353329F73F4')
    begin
     set @idAnalitoExamen = '658DD06A-9D49-4539-A43B-5B72354041EA'
    end
    if @idExamen = (select Cast(char(38),'C9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'))
    begin
    print 1
     --set @idAnalitoExamen = 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B'
    end
    print @idExamen
    print @idAnalitoExamen

    select @idAnalitoExamen =  (case When @idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B' then '658DD06A-9D49-4539-A43B-5B72354041EA'
                                     When @idExamen = 'AC902142-398F-4FF3-8D29-B353329F73F4' then '658DD06A-9D49-4539-A43B-5B72354041EA'
                                     When @idExamen = 'C9D454F39-ED5F-4C4A-8A1A-BD4E298534FE' then '658DD06A-9D49-4539-A43B-5B72354041EA'
                                    end)
End

Alter Procedure pINTI_OrdenResultadoAnalito      
@idOrdenResultadoAnalito uniqueidentifier,       
@resultado varchar(300),      
@convResultado varchar(300),      
@idAnalito varchar(100),      
@idUsuarioRegistro int,      
@idOrdenExamen varchar(100)      
as      
declare @fechaActual datetime = getdate();      
--registro OrdenResultadoAnalito      
if Not Exists (select '1' from OrdenResultadoAnalito (nolock) where idOrdenExamen = @idOrdenExamen)  
Begin  
    --
    Declare @idAnalitoExamen uniqueidentifier,@idExamen uniqueidentifier
    --
    select @idExamen = idExamen from OrdenExamen where idOrdenExamen = @idOrdenExamen
    --
    if @idExamen in ('C5F591F3-C858-42CA-8CC8-32B42972F13B','AC902142-398F-4FF3-8D29-B353329F73F4')
    begin
     set @idAnalitoExamen = '658DD06A-9D49-4539-A43B-5B72354041EA'
    end
    if @idExamen in ('9D454F39-ED5F-4C4A-8A1A-BD4E298534FE')
    begin
     set @idAnalitoExamen = 'F2A69469-D3A1-4F06-9E89-7060B1CFDD2B'
    end
    --
    Insert into OrdenResultadoAnalito(      
    idOrdenResultadoAnalito,      
    idOrdenExamen,      
    idAnalito,      
    idSecuen,      
    orden,      
    codigoOpcion,      
    resultado,      
    estado,      
    fechaRegistro,      
    idUsuarioRegistro,      
    convResultado)      
    Values(      
    @idOrdenResultadoAnalito,      
    @idOrdenExamen,      
    @idAnalitoExamen,      
    1,      
    1,      
    null,      
    @resultado,      
    1,      
    @fechaActual,      
    @idUsuarioRegistro,      
    @convResultado      
    )  
    End  
Else  
Begin  
    Update OrdenResultadoAnalito set resultado = @resultado, convResultado = @convResultado where idOrdenExamen = @idOrdenExamen  
End
--
*/


--select * from EstablecimientoNominal where establecimiento like '%Refer%'


/*    
select * from analito  where idAnalito = '658DD06A-9D49-4539-A43B-5B72354041EA'        
select * from examen where idExamen  = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'    
Datos Clinicos        
select * from establecimiento where nombre like '%ISKAY%'    
select * from dato where idDato >= 557 and idDato <= 571  and visible = 1    
select * from dato where prefijo ='Fecha de Inicio de Sintomas'    
select * from dato where idDato = 527    
select * from dato where idDato = 736    
select * from categoriaDato where nombre = 'Datos Clinicos Epidemiologicos - F200'    
select * from datocategoriadato where idCategoriaDato = 174    
557 Tos    
562 Malestar general    
564 Nauseas/Vomitos    
565 Cefalea    
select * from ListaDato where idListaDato = 80    
select * from Lista where idListaDato = 78    
SELECT * FROM OpcionDato where idListaDato = 78    
select top 10 * from ordendatoclinico where idEnfermedad = 1005680 and idcategoriadato = 184  and iddato = 681 and valor is not null       
select * from dato where idDato = 681      
select * from ordenDAtoCLinico where idDato = 595 idOrden = '1D191F86-3905-4FE3-ACD5-63CDA9F43269'    
--    
--Select * from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc      
--  Select distinct(solicitante) from Orden o with(nolock) where idEstablecimiento = 22533 and solicitante > 0 order by fechaRegistro desc      
--61750 - ROBERTO GENARO J. LI REYES      
    
Declare @PersonalSalud varchar (1),@ContactoCovid varchar (1)    
    
set  @PersonalSalud = '1'    
set  @ContactoCovid = '2'    
    
declare @vPersonalSalud varchar(2) = ''    
declare @vContactoCovid varchar(2) = ''    
    
select  @vPersonalSalud = Case When @PersonalSalud = '1' then'SI' ELSE  'NO' END,    
  @vContactoCovid = Case When @ContactoC
107

Select * from menu where url like '%OrdenCovid%'
select * from Menurol where idMenu = 153


select * from Usuario where idUsuario in (Select idUsuario from usuarioRol where idRol = 107 and estado = 1)
Select * from usuarioRol where idRol = 107ovid = '1' then'SI' ELSE  'NO' END    
select @vPersonalSalud ,@vContactoCovid 


sp_helptext pNLI_MuestraRecepcionPuntoCovid
Alter Procedure [dbo].[pNLI_MuestraRecepcionPuntoCovid]          
@idPaciente uniqueidentifier,          
@codificacion varchar(10),          
@idUsuario int,          
@idEstablecimientoOrigen int,        
@idEstablecimientoEnvio int,        
@fechaRecepcionRomINS varchar(10),        
@fechaObtencion varchar(10),        
@fechaIniSintomas varchar(10),        
@nroOficio varchar(100),        
@observacion varchar(200),        
@idTipoMuestra int  ,      
@fechasolicitud varchar(10)  ,    
@PersonalSalud varchar (1),    
@ContactoCovid varchar (1),    
@Tos varchar (1),    
@MalGeneral varchar (1),    
@Cefalea varchar (1),    
@DolorPecho varchar (1),    
@DolorGarganta varchar (1),    
@DificultadResp varchar (1),    
@IrritConfusion varchar (1),    
@DolorArticular varchar (1),    
@CongNasal varchar (1),    
@DolorMuscular varchar (1),    
@NauseasVomito varchar (1),    
@Diarrea varchar (1),    
@DolorAbdominal varchar (1),    
@Fiebre varchar (1),    
@Solicitante int,    
@LugarMuestra varchar(100)    
as          
--          
Declare @idMuestraCod uniqueidentifier,           
        @idEstablecimiento int,          
        @fechaHoy datetime = getdate(),          
        @horaEnvio time = (select convert(time,getDate(),108)),          
        @idOrden uniqueidentifier = newid(),          
        @idOrdenExamen uniqueidentifier = newid(),          
        @idOrdenMuestra uniqueidentifier = newid(),          
        @idOrdenMaterial uniqueidentifier = newid(),          
        @idOrdenMuestraRecepcion uniqueidentifier = newid(),          
        @idOrdenResultadoAnalito uniqueidentifier = newid(),          
        @conformeR int = 1,            
        @estado int = 1,          
        @estatus int = 2,        
        @idSolicitante int = 0,        
        @codigoOrden varchar(15)        
--          
select @idMuestraCod = idMuestraCod,         
       @idEstablecimiento = @idEstablecimientoOrigen         
from MuestraCodificacion (nolock)        
where codificacion = @codificacion and estado = 0          
--         
/*    
select  idMuestraCod,         
        idEstablecimiento    
from MuestraCodificacion (nolock)        
where codificacion = '00R16ADAQF' and estado = 0  

23737	20	CDMASKAQ	LABORATORIO MOVIL COVID MASKAQ
23804	20	MKQISKAY	LABORATORIO MOVIL COVID MASKAQ ISKAY
23805	20	MKQKIMSA	LABORATORIO MOVIL COVID MASKAQ KIMSA


select * from examen where nombre like '%arn%'

select * from examenAnalito where idExamen  = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'  

declare @fecahReg datetime = (Select Max(fecharegistro) from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen)        
 Select * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante > 0  order by fechaRegistro desc          
 Select DISTINCT * from Orden o with(nolock) where idEstablecimiento = 991  and solicitante = '0 - PRUEBAS NATCLAR HUANCAYO'  order by fechaRegistro desc    
 Update Orden set solicitante = 0 where idOrden = '1E455961-233C-4EFA-8848-7B42EE92F356'    
    
Select top 1 @idSolicitante = solicitante from Orden o with(nolock) where idEstablecimiento = @idEstablecimientoOrigen  and solicitante > 0  order by fechaRegistro desc      
select * from tipoMuestra where nombre like '%hisopado%'    
select * from material With(nolock) where idtipomuestra = 79 
*/       
Declare @idMaterial int = (select idMaterial from material With(nolock) where idtipomuestra = @idTipoMuestra and estado = 1)        
--        
Declare @vAnioMes int        
Set @vAnioMes = substring(convert(varchar,@fechaHoy,112),1,6)        
--        
print @idMaterial        
print @idMuestraCod        
print @idEstablecimiento        
--print @fecahReg        
print @idSolicitante        
print @vAnioMes        
--        
        
--        
Begin try        
--         
 BEGIN TRANSACTION;         
 --        
 declare @vfechaRecepcionRomINS date = (select convert(date,@fechaRecepcionRomINS))        
 declare @vfechaObtencion date = (select convert(date,@fechaObtencion))        
 declare @vfechaIniSintomas date = (select convert(date,@fechaIniSintomas))        
 declare @vfechaSolicitud date = (select convert(date,@fechasolicitud))      
 declare @vPersonalSalud varchar(2) = ''    
 declare @vContactoCovid varchar(2) = ''    
    
 declare @vTos varchar(2) = ''    
 declare @vMalGeneral varchar(2) = ''    
 declare @vCefalea varchar(2) = ''    
 declare @vDolorPecho varchar(2) = ''    
 declare @vDolorGarganta varchar(2) = ''    
 declare @vDificultadResp varchar(2) = ''    
 declare @vIrritConfusion varchar(2) = ''    
 declare @vDolorArticular varchar(2) = ''    
 declare @vCongNasal varchar(2) = ''    
 declare @vDolorMuscular varchar(2) = ''    
 declare @vNauseasVomito varchar(2) = ''    
 declare @vDiarrea varchar(2) = ''    
 declare @vDolorAbdominal varchar(2) = ''    
 declare @vFiebre varchar(2) = ''    
 --        
 If @idMuestraCod is null           
 Begin            
  select '0'        
 End          
 Else          
 Begin          
  set @codigoOrden = dbo.[Fn_GenerarCodigoPorEstablecimiento](@idEstablecimiento)        
  if @codigoOrden is not null        
  Begin        
  --        
  print 1        
    Insert into Orden(idOrden,idEstablecimiento,idProyecto,idPaciente,codigoOrden,nroOficio,solicitante,observacion,fechaSolicitud,estatus,estado,fechaRegistro,idUsuarioRegistro,tipoO,idEstablecimientoEnvio, fechaRecepcionRomINS,horaRecepcionINS)         
  
    values(@idOrden,@idEstablecimientoOrigen,1,@idPaciente,@codigoOrden,@nroOficio,@Solicitante,@observacion,@vfechaSolicitud,@estatus,@estado,@fechaHoy,@idUsuario,0,@idEstablecimientoOrigen,@vfechaRecepcionRomINS,@horaEnvio)     
 print 2         
      --C5F591F3-C858-42CA-8CC8-32B42972F13B
    Insert into OrdenExamen(idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,estatusE,estatus,estado,fechaRegistro,idUsuarioRegistro,estatusSol,codigoExamen,Activo)           
    values(@idOrdenExamen,@idOrden,1005680,@idTipoMuestra,'C5F591F3-C858-42CA-8CC8-32B42972F13B',7,@estatus,@estado,@fechaHoy,0,0,@codificacion,1)          
  print 3        
    Insert into OrdenMuestra values(@idOrdenMuestra,@idOrden,@idTipoMuestra,1,@idMuestraCod,@vfechaObtencion,@horaEnvio,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)            
  print 4        
    Insert into OrdenExamenOrdenMuestra values(@idOrdenExamen,@idOrdenMuestra,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)          
  print 5    
    Insert into OrdenMaterial values(@idOrdenMaterial,@idOrden,@idOrdenMuestra,@idOrdenExamen,@idMaterial,23804,1,@vfechaSolicitud,@horaEnvio,1,1,0,@estatus,@estado,@fechaHoy,@idUsuario,null,null,1)          
  print 6        
    Insert into OrdenMuestraRecepcion values(@idOrdenMuestraRecepcion,@idOrden,@idOrdenMaterial,@conformeR,@fechaSolicitud,@horaEnvio,23804,23804,@fechaSolicitud,@horaEnvio,          
             null,null,null,null,null,null,3,4,3,@estado,@fechaHoy,@idUsuario,null,null,null,0,null,null,null,null)          
  print 7          
    update MuestraCodificacion set estado = 1 where idMuestraCod = @idMuestraCod          
    print 8        --658DD06A-9D49-4539-A43B-5B72354041EA
    Insert into OrdenResultadoAnalito values(@idOrdenResultadoAnalito,@idOrdenExamen,'658DD06A-9D49-4539-A43B-5B72354041EA',1,1,null,null,null,@estado,@fechaHoy,null,null,null,null,null)         
    print 9        
   select  @vPersonalSalud  = Case When @PersonalSalud = '1' then'SI' ELSE 'NO' END,    
           @vContactoCovid  = Case When @ContactoCovid = '1' then'SI' ELSE 'NO' END,    
           @vTos            = Case When @Tos = '1'           then'SI' ELSE 'NO' END,    
           @vMalGeneral     = Case When @MalGeneral = '1'    then'SI' ELSE 'NO' END,    
           @vCefalea        = Case When @Cefalea = '1'       then'SI' ELSE 'NO' END,    
           @vDolorPecho     = Case When @DolorPecho = '1'    then'SI' ELSE 'NO' END,    
           @vDolorGarganta  = Case When @DolorGarganta = '1' then'SI' ELSE 'NO' END,    
           @vDificultadResp = Case When @DificultadResp = '1' then'SI' ELSE 'NO' END,    
           @vIrritConfusion = Case When @IrritConfusion = '1' then'SI' ELSE 'NO' END,    
           @vDolorArticular = Case When @DolorArticular = '1' then'SI' ELSE 'NO' END,    
           @vCongNasal      = Case When @CongNasal = '1'      then'SI' ELSE 'NO' END,    
           @vDolorMuscular  = Case When @DolorMuscular = '1'  then'SI' ELSE 'NO' END,    
           @vNauseasVomito  = Case When @NauseasVomito = '1'  then'SI' ELSE 'NO' END,    
           @vDiarrea        = Case When @Diarrea = '1'        then'SI' ELSE 'NO' END,    
           @vDolorAbdominal = Case When @DolorAbdominal = '1' then'SI' ELSE 'NO' END,     
           @vFiebre         = Case When @Fiebre = '1'         then'SI' ELSE 'NO' END    
 ------    
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,165,527,1,@vfechaIniSintomas,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@fechaIniSintomas,@vAnioMes)         
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,704,0,@PersonalSalud    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vPersonalSalud  ,@vAnioMes)         
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,172,595,0,@ContactoCovid    ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vContactoCovid  ,@vAnioMes)         
    
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,557,0,@Tos              ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vTos            ,@vAnioMes)         
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,562,0,@MalGeneral       ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vMalGeneral     ,@vAnioMes)         
   Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,565,0,@Cefalea          ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCefalea        ,@vAnioMes)         
     
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,569,0,@DolorPecho,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorPecho,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,558,0,@DolorGarganta,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorGarganta,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,560,0,@DificultadResp,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDificultadResp,@vAnioMes)      
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,561,0,@Fiebre,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vFiebre,@vAnioMes)          
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,566,0,@IrritConfusion,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vIrritConfusion,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,570,0,@DolorArticular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorArticular,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,559,0,@CongNasal,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vCongNasal,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,567,0,@DolorMuscular,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorMuscular,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,564,0,@NauseasVomito,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vNauseasVomito,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,563,0,@Diarrea,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDiarrea,@vAnioMes)         
     Insert into OrdenDatoClinico values(newid(),@idOrden,1005680,174,568,0,@DolorAbdominal ,NULL,@estatus,@estado,@fechaHoy,@idUsuario,NULL,NULL,@vDolorAbdominal ,@vAnioMes)         
  Commit Transaction;        
  --        
  End        
 End        
 --        
  select '1'        
--        
End Try        
Begin Catch        
 rollback transaction;        
 SELECT          
    ERROR_NUMBER()    + ' ' +      
    ERROR_SEVERITY()    + ' ' +      
    ERROR_STATE()      + ' ' +      
    ERROR_PROCEDURE()     + ' ' +      
    ERROR_LINE()      + ' ' +      
    ERROR_MESSAGE() AS ErrorMessage;          
End catch 




sp_helptext pINTI_OrdenExamen2
CREATE PROCEDURE pINTI_OrdenExamen2    
@idOrden  uniqueidentifier ,         
@idTipoMuestra int,                
@idUsuarioRegistro int,                
@estatus int,        
@idExamen uniqueidentifier,    
@idMetodo int  ,  
@idPlataforma int  
AS                
BEGIN                
SET NOCOUNT ON                
 BEGIN                
 declare @newIdOrdenExamen uniqueidentifier = NEWID();   
 declare @idExamenNew uniqueidentifier, @idPlataformaNew int, @idMetodoNew int;  
 ----    
 --select * from examenMetodo where idExamen = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'  
    if @idPlataforma = 1 -- Convencional 600  
    Begin  
        set @idExamenNew = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'  
        set @idPlataformaNew = 7  
        set @idMetodoNew = 600  
    End  
    if @idPlataforma = 2 -- GenExpert 601  
    Begin  
        set @idExamenNew = '9D454F39-ED5F-4C4A-8A1A-BD4E298534FE'  
        set @idPlataformaNew = 2  
        set @idMetodoNew = 601  
    End  
    if @idPlataforma = 3 -- Cobas6800  
    Begin  
        set @idExamenNew = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'  
        set @idPlataformaNew = 1  
        set @idMetodoNew = 600  
    End  
    -- select * from plataforma 
    if @idExamenNew is not null  
    Begin  
      INSERT INTO OrdenExamen                
      (idOrdenExamen,idOrden,idExamen,idUsuarioRegistro,idEnfermedad,idTipoMuestra,estatus,estatusE,idExamenMetodo,idPlataforma)                
      VALUES                
      (@newIdOrdenExamen,@idOrden,  @idExamenNew,  @idUsuarioRegistro,  1005680 ,   @idTipoMuestra,2,7,@idMetodoNew,@idPlataformaNew)    
      --  
      select @newIdOrdenExamen  
    End  
    else  
    begin  
     select null  
    end  
    --               
 END   
--    
--    
END 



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
 pre.glosa nombrePresentacion,r.idReactivo, r.glosa  nombreReactivo, mc.idMuestraCod, mc.codificacion, oe.motivoNoConforme,ea.ordenAnalito, oe.codigoExamen CodigoBarra,e.descripcion  ,
 oe.idPlataforma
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

*/





select * from establecimiento where idEstablecimiento in (23732,23746,995,977)
select top 100 * from establecimiento where nombre like '%patalogia%' order by fecharegistro desc


sp_helptext fNLS_RetornaDatoEstadoLiberacion
select  [dbo].[fNLS_RetornaDatoEstadoLiberacion]('d98d956d-cf60-4a19-9d8a-2173ffd755c3',3)
select  [dbo].[fNLS_RetornaDatoEstadoLiberacion]('5B9E65FA-00ED-48FD-B253-6D976A97CDFA',7)
select  [dbo].[fNLS_RetornaDatoEstadoLiberacion]('5B9E65FA-00ED-48FD-B253-6D976A97CDFA',6)
select * from OrdenExamenLiberacionResultado order by fechaSolicitud desc

select * from opciondato

Create function [dbo].[fNLS_RetornaDatoEstadoLiberacion](@idOrdenExamen uniqueidentifier, @idMotivo int)  
Returns int  
as  
Begin  
Declare @estado int = 0  
 If @idMotivo > 0  
 Begin  
  Select @estado = Estado 
  From OrdenExamenLiberacionResultado  
  Where IdOrdenExamen = @idOrdenExamen and IdMotivo = @idMotivo   
 End  
 Else  
 Begin  
  Select @estado = count(1) 
  From OrdenExamenLiberacionResultado  
  Where IdOrdenExamen = @idOrdenExamen and Estado > 0  
 End  
Return @estado  
End  


exec pNLS_DescargaDatosCovidLabDestino 17436