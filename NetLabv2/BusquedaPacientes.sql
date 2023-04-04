


/****************************************************************************************************************  
*   Variante de SP pNLS_BuscarHistorialPaciente para buscar por Tipo de Acceso de Usuario Logueado    *  
*                            *  
* Actualizado: 19-feb                       *  
*                            *  
exec pNLS_BuscarHistorialPacientePorUsuario 1,'45540201','PAZ','LLANOS','WILFREDO',190  
exec pNLS_BuscarHistorialPacientePorUsuariov2 0,'','ALVARADO','','GILBERTO JOSE',190  
exec pNLS_BuscarHistorialPacientePorUsuario 1,'06043253','','','',72
*****************************************************************************************************************/  
ALTER PROCEDURE [dbo].[pNLS_BuscarHistorialPacientePorUsuario]      
@tipoDocumento int,        
@nroDocumento varchar(12) = NULL,      
@apePaterno varchar(50) = NULL,      
@apeMaterno varchar(50) = NULL,      
@nombre varchar (50)  = NULL     
,@idUsuario int      
AS        
BEGIN  
  
 SET NOCOUNT ON        
 --  
 If @nroDocumento is not null and @nroDocumento <> '' and len(@nroDocumento) > 6  
 BegiN  
  --if @tipoDocumento = 1 --DNI  
  --begin  
   Select  
    p.idPaciente,  
    p.apellidoPaterno,  
    p.apellidoMaterno,  
    p.nombres,  
    isnull(p.fechaNacimiento,'01-01-0001') fechaNacimiento,  
    p.tipoDocumento,  
    p.nroDocumento,  
    ld.glosa glosaTipoDocumento,  
    ( select count(1)  
     from PruebaRapidaKobo(nolock)  
     where nrodocumento = p.nroDocumento  
    ) as 'TienePruebaRapidaSiscovid'  
   From Paciente p With (nolock)  
   Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista  
   Where ld.idLista = 7  
   And p.nroDocumento = @nroDocumento
   And p.tipoDocumento =  @tipoDocumento
   and p.estado >= 0
   and p.estatus >= 0
  --end  
  --else  
  --begin  
  -- Select  
  --  p.idPaciente,  
  --  p.apellidoPaterno,  
  --  p.apellidoMaterno,  
  --  p.nombres,  
  --  p.fechaNacimiento,  
  --  p.tipoDocumento,  
  --  p.nroDocumento,  
  --  ld.glosa glosaTipoDocumento,  
  --  ( select count(1)  
  --   from PruebaRapidaKobo(nolock)  
  --   where nrodocumento = p.nroDocumento  
  --  ) as 'TienePruebaRapidaSiscovid'  
  -- From Paciente p With (nolock)  
  -- Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista  
  -- Where ld.idLista = 7  
  -- And p.nroDocumento like @nroDocumento + '%'  
  -- And p.tipoDocumento <> 1 --diferente a DNI  
  --end  
 End      
 Else      
 Begin  
    
  If @apePaterno is Null  
  Begin  
   Set @apePaterno = ''  
  End  
  Else  
  Begin  
   Set @apePaterno = LTrim(RTrim(@apePaterno))  
  End  
  -----------------------------------  
  If @apeMaterno is Null  
  Begin  
   Set @apeMaterno = ''  
  End  
  Else  
  Begin  
   Set @apeMaterno = LTrim(RTrim(@apeMaterno))  
  End  
  -----------------------------------  
  If @nombre is Null  
  Begin   
   Set @nombre = ''  
  End  
  Else  
  Begin  
   Set @nombre = LTrim(RTrim(@nombre))  
  End  
  -----------------------------------  
  
  If len(@apePaterno) >= 3  
  BegiN  
   print('len(@apePaterno) > 3')  
   If @apeMaterno = '' --or len(@apeMaterno) < 4  
   begin  
    --  
    print('@apeMaterno =vacio')  
    if @nombre = '' or len(@nombre) < 4 --busqueda solo por apellido paterno  
    begin  
    print('busqueda solo por apellido paterno')  
     Select  --top 100       
      p.idPaciente,         
      p.apellidoPaterno,        
      p.apellidoMaterno,        
      p.nombres,        
      isnull(p.fechaNacimiento,'01-01-0001') fechaNacimiento,        
      p.tipoDocumento,        
      p.nroDocumento,        
      ld.glosa glosaTipoDocumento,      
      (  
       select count(1)       
       from PruebaRapidaKobo(nolock)       
       where nrodocumento = p.nroDocumento  
      ) as 'TienePruebaRapidaSiscovid'      
     From Paciente p With (nolock)       
     Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista      
     WHERE ld.idLista = 7        
     --And p.apellidoPaterno    LIKE @apePaterno +'%'  
     And p.apellidoPaterno = @apePaterno  
     and p.estado >= 0
     and p.estatus >= 0
    end  
    else if @nombre != '' or len(@nombre) > 4 --busqueda solo por apellido paterno  
    begin  
    print('busqueda por apellido paterno y nombre')  
     Select  --top 100       
      p.idPaciente,         
      p.apellidoPaterno,        
      p.apellidoMaterno,        
      p.nombres,        
      isnull(p.fechaNacimiento,'01-01-0001') fechaNacimiento,        
      p.tipoDocumento,        
      p.nroDocumento,        
      ld.glosa glosaTipoDocumento,      
      (  
       select count(1)       
       from PruebaRapidaKobo(nolock)       
       where nrodocumento = p.nroDocumento  
      ) as 'TienePruebaRapidaSiscovid'      
     From Paciente p With (nolock)       
     Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista      
     WHERE ld.idLista = 7        
     --And p.apellidoPaterno    LIKE @apePaterno +'%'  
     --and p.nombres            LIKE @nombre + '%'  
     and p.apellidoPaterno = @apePaterno  
     and p.nombres = @nombre  
     and p.estado >= 0
   and p.estatus >= 0
    end  
   end  
   else  
   begin  
    --  
    if @nombre = '' or len(@nombre) < 4  
    begin  
    print('busqueda solo por los 2 apellidos')  
     --busqueda solo por los 2 apellidos  
     Select  --top 100       
      p.idPaciente,         
      p.apellidoPaterno,        
      p.apellidoMaterno,        
      p.nombres,        
      isnull(p.fechaNacimiento,'01-01-0001') fechaNacimiento,        
      p.tipoDocumento,        
      p.nroDocumento,        
      ld.glosa glosaTipoDocumento,      
      (  
       select count(1)       
       from PruebaRapidaKobo(nolock)       
       where nrodocumento = p.nroDocumento  
      ) as 'TienePruebaRapidaSiscovid'      
     From Paciente p With (nolock)       
     Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista      
     WHERE ld.idLista = 7        
     --And p.apellidoPaterno    LIKE @apePaterno +'%'    
     --and p.apellidoMaterno    LIKE @apeMaterno +'%'  
     and p.apellidoPaterno = @apePaterno  
     and p.apellidoMaterno = @apeMaterno  
     and p.estado >= 0
   and p.estatus >= 0
    end  
    else  
    begin  
    print('busqueda por todo')  
     --busqueda por todo  
     Select  --top 100       
      p.idPaciente,         
      p.apellidoPaterno,        
      p.apellidoMaterno,        
      p.nombres,        
      isnull(p.fechaNacimiento,'01-01-0001') fechaNacimiento,        
      p.tipoDocumento,        
      p.nroDocumento,        
      ld.glosa glosaTipoDocumento,      
      (  
       select count(1)       
       from PruebaRapidaKobo(nolock)       
       where nrodocumento = p.nroDocumento  
      ) as 'TienePruebaRapidaSiscovid'      
     From Paciente p With (nolock)       
     Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista      
     WHERE ld.idLista = 7        
     --And p.apellidoPaterno    LIKE @apePaterno +'%'    
     --and p.apellidoMaterno    LIKE @apeMaterno +'%'    
     --and p.nombres            LIKE @nombre + '%'  
     and p.apellidoPaterno = @apePaterno  
     and p.apellidoMaterno = @apeMaterno  
     and p.nombres = @nombre  
     and p.estado >= 0
   and p.estatus >= 0
    end  
   end  
  End      
 End       
   
   
 --select convert(uniqueidentifier,'00000000-0000-0000-0000-000000000000') idPaciente, null apellidoPaterno, null apellidoMaterno, null nombres, null fechaNacimiento, -99 tipoDocumento,  
 --null nroDocumento, null glosaTipoDocumento, -99 TienePruebaRapidaSiscovid  
END 






Select  *
   From Paciente p With (nolock)     
   Where idPaciente =  '1A9AE292-754D-4092-8C22-DE2D87C0A6E4'

uPDATE Paciente set estado = -300 , estatus = -300
Where idPaciente not in ('1A9AE292-754D-4092-8C22-DE2D87C0A6E4') and nroDocumento = '06043253' And tipoDocumento =  1

Update Orden set 
idPaciente = '1A9AE292-754D-4092-8C22-DE2D87C0A6E4' where idOrden in (
'AFB877DF-B7D8-400C-9736-06ED70478CF3',
'6BCC3B32-E348-4E10-BF5C-08DC8A0534E6',
'EED3C539-CCE0-4BE2-8279-2403A05D937A',
'DB294405-6B1F-4E8E-82C9-3A3F660F0F25',
'4F2EE09F-57F0-46CF-AF13-7B2872A9E051',
'123E8C21-6379-4516-8AA1-80449F0BF2C4',
'174D8760-80BD-4F68-9C82-92F0AB8FD5C0',
'EA67DEC9-2A27-4BFC-9783-E4A1B0D6B651',
'194D677B-B290-4F0B-A2F4-FC32FE27C91C')

select * from orden where idPaciente in (Select  idPaciente
   From Paciente p With (nolock)     
   Where p.nroDocumento = '06043253'   
   And p.tipoDocumento =  1)

   select * from paciente where idPaciente in ('09C437F3-5E8E-4F72-A511-02A200E1471A','1A9AE292-754D-4092-8C22-DE2D87C0A6E4')

   select * from paciente where  idPaciente not in ('1A9AE292-754D-4092-8C22-DE2D87C0A6E4') and nroDocumento = '06043253' And tipoDocumento =  1