/****************************************************************************************************************  
*                            *  
*   Variante de SP pNLS_BuscarHistorialPaciente para buscar por Tipo de Acceso de Usuario Logueado  *  
*                            *  
exec pNLS_BuscarHistorialPacientePorUsuario3 0,'','','mug','',1  
*****************************************************************************************************************/  
Alter PROCEDURE [dbo].[pNLS_BuscarHistorialPacientePorUsuario]  
@tipoDocumento int,    
@nroDocumento varchar(12),  
@apePaterno varchar(50),  
@apeMaterno varchar(50),  
@nombre varchar (50)  
,@idUsuario int  
AS    
BEGIN    
 SET NOCOUNT ON    
 --  
 If @nroDocumento is not null and @nroDocumento <> ''  
 Begin  
  print 1  
  Select --distinct top 100   
   p.idPaciente,     
   p.apellidoPaterno,    
   p.apellidoMaterno,    
   p.nombres,    
   p.fechaNacimiento,    
   p.tipoDocumento,    
   p.nroDocumento,    
   ld.glosa glosaTipoDocumento,  
   (select count(1)   
    from PruebaRapidaKobo(nolock)   
    where nrodocumento = p.nroDocumento) as 'TienePruebaRapidaSiscovid'  
  From Paciente p With (nolock)   
  Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista  
  Where ld.idLista = 7    
    And p.nroDocumento = @nroDocumento  
 End  
 Else  
 Begin  
     If @apePaterno is not null  
     Begin  
     print 2  
      Set @apePaterno = LTrim(RTrim(@apePaterno))  
   ----------------------------------  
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
   if (  
   @tipoDocumento != -1   
   and   
   (@nroDocumento is not null and len(@nroDocumento)>7)  
  )  
	  or ( len(@apePaterno)>=3)  
	  or ( len(@apeMaterno)>=3)  
	  or ( len(@nombre)>=3)  
  
 begin  
   Select  --top 100   
    p.idPaciente,     
    p.apellidoPaterno,    
    p.apellidoMaterno,    
    p.nombres,    
    p.fechaNacimiento,    
    p.tipoDocumento,    
    p.nroDocumento,    
    ld.glosa glosaTipoDocumento,  
    (select count(1)   
     from PruebaRapidaKobo(nolock)   
     where nrodocumento = p.nroDocumento) as 'TienePruebaRapidaSiscovid'  
   From Paciente p With (nolock)   
   Inner Join dbo.ListaDetalle ld With (nolock) On p.tipoDocumento = ld.idDetalleLista  
   WHERE ld.idLista = 7    
     And p.apellidoPaterno    LIKE '%' + @apePaterno +'%'
     and p.apellidoMaterno    LIKE '%' + @apeMaterno +'%'
     and p.nombres            LIKE '%' + @nombre + '%'
  End
  End  
 End   
  
 -- CODIGO ORIGINAL AL 11 ENE 2021 A LAS 12 HORAS 15 MIN  
 /*  
 if (  
   @tipoDocumento != -1   
   and   
   (@nroDocumento is not null and len(@nroDocumento)>7)  
  )  
  or (@apePaterno is not null and len(@apePaterno)>3)  
  or (@apeMaterno is not null and len(@apeMaterno)>3)  
  or (@nombre is not null and len(@nombre)>3)  
  
 begin  
  print 1  
  SELECT distinct top 100   
   p.idPaciente,     
   p.apellidoPaterno,    
   p.apellidoMaterno,    
   p.nombres,    
   p.fechaNacimiento,    
   p.tipoDocumento,    
   p.nroDocumento,    
   ld.glosa glosaTipoDocumento  
   , (select count(1) from PruebaRapidaKobo(nolock) where nrodocumento = p.nroDocumento) as 'TienePruebaRapidaSiscovid'  
  FROM Paciente p (nolock)   
  INNER JOIN dbo.ListaDetalle ld (nolock)    
   ON p.tipoDocumento = ld.idDetalleLista    
  WHERE   
   ld.idLista = 7    
   AND (@nroDocumento is null or p.nroDocumento = @nroDocumento )  
   AND (@apePaterno is null or p.apellidoPaterno LIKE '%'+@apePaterno +'%' )  
   AND (@apeMaterno is null or p.apellidoMaterno LIKE '%'+@apeMaterno +'%' )  
   AND (@nombre is null or p.nombres LIKE '%'+@nombre +'%' )  
   AND (@tipoDocumento = 0 or   
     @tipoDocumento is null or   
     p.tipoDocumento = @tipoDocumento)  
  
 end  
 */  
END  
--

/****************************************************************************************************************      
*                            *      
*   Variante de SP pNLS_BuscarHistorialPaciente para buscar por Tipo de Acceso de Usuario Logueado  *      
*                            *      
IDENTIFICAR PARA QUE P´ROCESO SE UTILIZA..... POR REVISAR.
*****************************************************************************************************************/      
--exec pNLS_BuscarHistorialPacientePorUsuario 0,'','','','',366      
ALTER PROCEDURE [dbo].[pNLS_BuscarHistorialPacientePorUsuario2]      
@tipoDocumento int,        
@nroDocumento varchar(12),      
@apePaterno varchar(50),      
@apeMaterno varchar(50),      
@nombre varchar (50)      
,@idUsuario int      
AS        
BEGIN        
 SET NOCOUNT ON        
      
 declare @idTipoUsuario int      
 Declare @Institucion int, @idDisa varchar(4), @idRed varchar(4), @idMicroRed varchar(4)      
 Declare @ubigeo varchar(6)      
      
 set @ubigeo = (      
      Select  top 1 SUBSTRING(ubigeo,1,2)       
      from Establecimiento       
      where      
       idEstablecimiento in (      
              select idestablecimiento       
              from usuarioestablecimiento       
              where idusuario = @IdUsuario      
             )      
     )      
  PRINT @ubigeo  
 set @idTipoUsuario = (      
        Select idTipoAcceso       
        from Usuario       
        where       
         idUsuario = @idUsuario      
       )      
    print @idTipoUsuario  
 select top 1 @Institucion = codigoInstitucion, @idDisa = idDISA, @idRed = idRed, @idMicroRed = idMicroRed       
 from UsuarioEstablecimiento       
 where       
  idUsuario = @IdUsuario       
  and estado = 1      
      
 SELECT          
  DISTINCT p.idPaciente,         
  p.apellidoPaterno,        
  p.apellidoMaterno,        
  p.nombres,        
  p.fechaNacimiento,        
  p.tipoDocumento,        
  p.nroDocumento,        
  ld.glosa glosaTipoDocumento        
 FROM Paciente p        
 INNER JOIN dbo.ListaDetalle ld        
  ON p.tipoDocumento = ld.idDetalleLista        
 --inicio cambio abril07      
 LEFT join Orden o      
  On p.idPaciente = o.idPaciente      
 --fin cambio abril07      
 WHERE       
  ld.idLista = 7        
  AND (@nroDocumento is null or p.nroDocumento LIKE '%'+@nroDocumento +'%'   )      
  AND (@apePaterno is null or p.apellidoPaterno LIKE '%'+@apePaterno +'%' )      
  AND (@apeMaterno is null or p.apellidoMaterno LIKE '%'+@apeMaterno +'%' )      
  AND (@nombre is null or p.nombres LIKE '%'+@nombre +'%' )      
  AND (@tipoDocumento = 0 or       
    @tipoDocumento is null or       
    p.tipoDocumento = @tipoDocumento)      
      
AND      
 (      
  (@idTipoUsuario = 1 and o.idEstablecimiento in (select idEstablecimiento from UsuarioEstablecimiento where estado = 1 and idusuario = @idUsuario)) or      
  (@idTipoUsuario = 2 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idDisa = @idDisa and idRed = @idRed and idMicroRed = @idMicroRed)) or      
  (@idTipoUsuario = 3 and @Institucion != 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idDisa = @idDisa and idRed = @idRed)) or      
  (@idTipoUsuario = 3 and @Institucion = 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idRed = @idRed)) or      
  (@idTipoUsuario = 4 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where idDisa = @idDisa)) or      
  (@idTipoUsuario = 5 and @Institucion != 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where ubigeo LIKE @ubigeo + '%')) or      
  (@idTipoUsuario = 5 and @Institucion = 13 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where codigoInstitucion = 13 and ubigeo LIKE @ubigeo + '%')) or      
  (@idTipoUsuario = 6 ) or      
    (@idTipoUsuario = 7 and o.idEstablecimiento in (select idEstablecimiento from Establecimiento where codigoInstitucion = @Institucion))      
   )      
 order by 2,3      
END 