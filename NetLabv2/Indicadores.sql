SP_HELPTEXT pNLS_OportunidadResultadoLabINS
select * from usuario where apellidoMaterno like '%tadeu%'
Update Usuario set contrasenia = PWDENCRYPT('123') where login = 'ctadeu'
--5A4A5684-6FF5-48BC-AD05-79C12B66490D
select * from ExamenAgrupado
select * from ExamenMetodo where glosa like '%COBAS%'
select * from ordenExamen where idExamenMetodo = 607 and estatusE = 11
select * from ordenExamen where idExamenMetodo = 607 and estatusE = 11 and fechaValidado >= '2021-01-01' --2591
--exec pNLS_RechazoROMINS '01/01/2020','15/12/2020',14      
--revisar el count(1) no sirve para todos...     
Alter Procedure pNLS_RechazoROMINS            
@fechaini datetime
@fechafin datetime,
@idExamenAgrupado int
As            
Begin            
--  
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)  
--
--
If @idExamenAgrupado = 13
Begin
	Insert into @Indicador            
	select             
	(select Count(1)
	from Orden o1 (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeR = 1
	where 
	o1.fechaRecepcionRomINS  between @fechaini AND dateadd(dd,1,@fechafin)   
	and ex.idExamenAgrupado = @idExamenAgrupado           
	and oe.idExamenMetodo = 556
	and o.Anio = Year(o1.fechaRegistro)            
	and o.Mes  = Month(o1.fechaRegistro) 
	and o1.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
	and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),            
	o.Mes2,
	o.Anio,
	o.Mes,
	sum(o.Rechazo)            
	from (            
			select  
			   Year(omrr.fechaRegistro) Anio,            
			   Month(omrr.fechaRegistro) Mes,            
			   DateName(Month,(omrr.fechaRegistro)) Mes2,
			   count(omrr.idOrdenMuestraRecepcion) Rechazo
			 from Orden o (nolock) 
			 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
			 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
			 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
			 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
			 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
			 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
			 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
			 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeR = 0
			 inner join OrdenMuestraRecepcionRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
			where 
			 o.fechaRecepcionRomINS  between @fechaini AND dateadd(dd,1,@fechafin)            
			 and ex.idExamenAgrupado = @idExamenAgrupado        
			 and oe.idExamenMetodo = 556
			 and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
			 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
			 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
			 --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))
	) O            
	where Rechazo is not null and Rechazo > 0            
	Group by o.Mes2,o.Anio, o.Mes        
	order by o.Anio,o.Mes
End
if @idExamenAgrupado = 14
Begin
--
	Insert into @Indicador            
	select             
	(select Count(1)
	from Orden o1 (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeR = 1
	where 
	o1.fechaRecepcionRomINS  between @fechaini AND dateadd(dd,1,@fechafin)   
	and ex.idExamenAgrupado = @idExamenAgrupado           
	and oe.idExamenMetodo = 556
	and o.Anio = Year(o1.fechaRegistro)            
	and o.Mes  = Month(o1.fechaRegistro) 
	and o1.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
	and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),            
	o.Mes2,
	o.Anio,
	o.Mes,
	sum(o.Rechazo)            
	from (            
			select  
			   Year(omrr.fechaRegistro) Anio,            
			   Month(omrr.fechaRegistro) Mes,            
			   DateName(Month,(omrr.fechaRegistro)) Mes2,
			   count(omrr.idOrdenMuestraRecepcion) Rechazo
			 from Orden o (nolock) 
			 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
			 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
			 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
			 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
			 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
			 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
			 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
			 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeR = 0
			 inner join OrdenMuestraRecepcionRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
			where 
			 o.fechaRecepcionRomINS  between @fechaini AND dateadd(dd,1,@fechafin)            
			 and ex.idExamenAgrupado = @idExamenAgrupado        
			 and oe.idExamenMetodo = 550
			 and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
			 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
			 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
			 --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))
	) O            
	where Rechazo is not null and Rechazo > 0            
	Group by o.Mes2,o.Anio, o.Mes        
	order by o.Anio,o.Mes
--
End
Else
Begin
	Insert into @Indicador            
	select             
	(select Count(1)
	from Orden o1 (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeR = 1
	where 
	o1.fechaRecepcionRomINS  between @fechaini AND dateadd(dd,1,@fechafin)   
	and ex.idExamenAgrupado = @idExamenAgrupado            
	and o.Anio = Year(o1.fechaRegistro)            
	and o.Mes  = Month(o1.fechaRegistro) 
	and o1.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
	and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),            
	o.Mes2,
	o.Anio,
	o.Mes,
	sum(o.Rechazo)            
	from (            
			select  
			   Year(omrr.fechaRegistro) Anio,            
			   Month(omrr.fechaRegistro) Mes,            
			   DateName(Month,(omrr.fechaRegistro)) Mes2,
			   count(omrr.idOrdenMuestraRecepcion) Rechazo
			 from Orden o (nolock) 
			 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
			 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
			 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
			 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
			 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
			 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
			 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
			 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeR = 0
			 inner join OrdenMuestraRecepcionRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
			where 
			 o.fechaRecepcionRomINS  between @fechaini AND dateadd(dd,1,@fechafin)            
			 and ex.idExamenAgrupado = @idExamenAgrupado            
			 and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
			 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
			 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
	) O            
	where Rechazo is not null and Rechazo > 0            
	Group by o.Mes2,o.Anio, o.Mes        
	order by o.Anio,o.Mes            
--        
End
--
Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 /Total))) porcRechazos           
from @Indicador
order by anio,NroMes   
--
End

N° de muestras rechazadas por incumplimiento de criterios de aceptación x 100 / N° total de muestras recibidas en el ROM


select * from usuario where idusuario in(
select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1)
and idUsuario not in (1,72,105,160,190,214,215,367)
select count(1) from orden where idUsuarioRegistro in(
select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1
and idUsuario not in (1,72,105,160,190,214,215,367))
select * from OrdenMuestraRecepcionRechazo

select count(1) from Orden


select Count(1)            
from OrdenExamen oe (nolock)            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
where             
	o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))            
and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))      
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)            
and ex.idExamenAgrupado = @idExamenAgrupado        
and o.idUsuarioRegistro in (
select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1
and idUsuario not in (1,72,105,160,190,214,215,367))


select  * 
from Examen ex   
inner join ExamenMetodo ep on  ep.idExamen =  ex.idexamen
where idExamenAgrupado =   13

select * from ExamenAgrupado
select * from ExamenPlataforma
select * from ExamenMetodo


select  --ex.idExamenAgrupado,            
--omrr.fechaRegistro,
		   Year(omrr.fechaRegistro) Anio,            
		   Month(omrr.fechaRegistro) Mes,            
		   DateName(Month,(omrr.fechaRegistro)) Mes2,
		   count(omrr.idOrdenMuestraRecepcion)
		 from Orden o (nolock) 
		 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
		 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
		 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
		 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
		 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
		 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
		 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
		 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.conformeR = 0
		 inner join OrdenMuestraRecepcionRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
		 where --oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)   and         
		  ex.idExamenAgrupado = 6            
		 and o.idUsuarioRegistro in (select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 991 AND ESTADO = 1 and idUsuario not in (1,72,105,160,190,214,215,367)) 
		 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
		 order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))


---






1	BACILOSCOPIA
2	CULTIVO_BACTEC
3	CULTIVO_LOWENSTEIN_ JENSEN
4	CULTIVO_OGAWA
5	ENSAYO_SONDA_LINEAL 2L
6	ENSAYO_SONDA_LINEAL 1L
7	TIPIFICACION
8	IDENTIFICACION_INMUNOCROMATOGRAFICA
9	MODS
10	PIRAZINAMIDA
11	PRUEBA_SUSCEPTIBILIDAD_POR_BACTEC_MGIT
12	APP
13	CARGA_VIRAL
14	CD4/CD8
15	GENOTIPIFICACION
16	TROPISMO
17	RT-PCR
18	INMUNOFLUORESCENCIA
19	coronavirus

select * from paciente where nroDocumento = '43993415'
Update paciente set apellidoMaterno = '' where nroDocumento = '43993415'
select * from menu

Insert into menu
select 88,'Inidicador Rechazos ROM','Inidicador Rechazos ROM',null,null,70,1,getdate(),72,null,null,null
Insert into menu
select 89,'Tuberculosis',null,null,88,71,1,getdate(),72,null,null,null
Insert into menu
select 90,'VIH',null,null,88,71,1,getdate(),72,null,null,null
Insert into menu
select 91,'Virus Respiratorio',null,null,88,71,1,getdate(),72,null,null,null

Insert into menu
select 92,'Ensayo de Sonda en Linea 1era Linea',null,'/Indicador/indexRechazos/6',89,71,1,getdate(),72,null,null,null
Insert into menu
select 93,'Ensayo de Sonda en Linea 2da Linea',null, '/Indicador/indexRechazos/5',89,71,1,getdate(),72,null,null,null


Insert into menu
select 95,'Cuantificación de carga viral VIH-1',null,'/Indicador/indexRechazos/13',90,71,1,getdate(),72,null,null,null
Insert into menu
select 96,'Recuento de linfocitos T CD4,CD8,CD3',null,'/Indicador/indexRechazos/14',90,71,1,getdate(),72,null,null,null


Insert into menu
select 97,'RT-PCR',null,'/Indicador/indexRechazos/17',91,71,1,getdate(),72,null,null,null
--

Insert into menu
select 98,'Inidicador Rechazos Laboratorio','Inidicador Rechazos Laboratorio',null,null,73,1,getdate(),72,null,null,null
Insert into menu
select 99,'Tuberculosis',null,null,98,71,1,getdate(),72,null,null,null
Insert into menu
select 100,'VIH',null,null,98,71,1,getdate(),72,null,null,null
Insert into menu
select 101,'Virus Respiratorio',null,null,98,71,1,getdate(),72,null,null,null

Insert into menu
select 102,'Ensayo de Sonda en Linea 1era Linea',null,'/Indicador/indexRechazos/6',99,71,1,getdate(),72,null,null,null
Insert into menu
select 103,'Ensayo de Sonda en Linea 2da Linea',null,'/Indicador/indexRechazos/5',99,71,1,getdate(),72,null,null,null


Insert into menu
select 104,'Cuantificación de carga viral VIH-1',null,'/Indicador/indexRechazos/13',100,71,1,getdate(),72,null,null,null
Insert into menu
select 105,'Recuento de linfocitos T CD4,CD8,CD3',null,'/Indicador/indexRechazos/14',100,71,1,getdate(),72,null,null,null


Insert into menu
select 106,'RT-PCR',null,'/Indicador/indexRechazos/17',101,71,1,getdate(),72,null,null,null


Update Menu set idMenuPadre = 119 where idMenu in(120,121,122)
Update Menu set url = '/Indicador/indexRechazosLab/14' where idMenu = 105
Update Menu set url = '/Indicador/indexRechazosLab/5' where idMenu = 103
Update Menu set url = '/Indicador/indexRechazosLab/6' where idMenu = 102
Update Menu set url = '/Indicador/index/19' where idMenu = 86
select * from ExamenAgrupado
Insert into menu
select 112,'Inidicador Rechazo Codificación','Inidicador Rechazos Codificación',null,null,73,1,getdate(),72,null,null,null
Insert into menu
select 113,'Tuberculosis',null,null,112,71,1,getdate(),72,null,null,null
Insert into menu
select 114,'Genotype 1er linea',null,'/Indicador/indexRechazoCodificacion/6',113,71,1,getdate(),72,null,null,null
Insert into menu
select 115,'Genotype 2da linea',null,'/Indicador/indexRechazoCodificacion/5',113,71,1,getdate(),72,null,null,null
--
Insert into menu
select 116,'VIH',null,null,112,71,1,getdate(),72,null,null,null
Insert into menu
select 117,'Carga Viral',null,'/Indicador/indexRechazoCodificacion/13',116,71,1,getdate(),72,null,null,null
Insert into menu
select 118,'CD4',null,'/Indicador/indexRechazoCodificacion/14',116,71,1,getdate(),72,null,null,null
--
Insert into menu
select 119,'Virus Respiratorio',null,null,112,71,1,getdate(),72,null,null,null
Insert into menu
select 120,'Sars Cov2',null,'/Indicador/indexRechazoCodificacion/19',117,71,1,getdate(),72,null,null,null
Insert into menu
select 121,'INMUNOFLUORESCENCIA',null,'/Indicador/indexRechazoCodificacion/18',113,71,1,getdate(),72,null,null,null
Insert into menu
select 122,'RT-PCR',null,'/Indicador/indexRechazoCodificacion/17',113,71,1,getdate(),72,null,null,null
-----------------------------
select * from Menu where idMenu = 80
select * from rol where idRol = 81
select * from MenuRol where idRol = 77
INSERT INTO MenuRol
select 112,81,1,getdate(),72,null,null

INSERT INTO MenuRol
select 119,81,1,getdate(),72,null,null

INSERT INTO MenuRol
select 120,81,1,getdate(),72,null,null

INSERT INTO MenuRol
select 121,81,1,getdate(),72,null,null
INSERT INTO MenuRol
select 122,81,1,getdate(),72,null,null
----------------------------

Update Menu set nombre = 'Sars Cov2' where idMenu = 120
Update Menu set nombre = 'Tuberculosis' where idMenu = 113
Update Menu set nombre = 'INMUNOFLUORESCENCIA' where idMenu = 121
Update Menu set nombre = 'RT-PCR' where idMenu = 122
Update Menu set nombre = 'RT-PCR' where idMenu = 122
----
select * from menu where idMenu = 112
Update Menu set nombre = '1 Tuberculosis' where idMenu = 124
Update Menu set nombre = '1 Genotype 1er linea' where idMenu = 125
Update Menu set nombre = '1 Genotype 2da linea' where idMenu = 126
Update Menu set nombre = '2 VIH' where idMenu = 127
Update Menu set nombre = '2 Carga Viral' where idMenu = 128
Update Menu set nombre = '2 CD4' where idMenu = 129
Update Menu set nombre = '3 Virus Respiratorio' where idMenu = 130
Update Menu set nombre = '3 Sars Cov2' where idMenu = 131
Update Menu set nombre = '3 INMUNOFLUORESCENCIA' where idMenu = 132
Update Menu set nombre = '3 RT-PCR' where idMenu = 133

Insert into menu
select 123,'Inidicador Error de Ingreso de Datos','Inidicador Error de Ingreso de Datos',null,null,73,1,getdate(),72,null,null,null
Insert into menu
select 124,'1 Tuberculosis',null,null,123,71,1,getdate(),72,null,null,null
Insert into menu
select 125,'1 Genotype 1er linea',null,'/Indicador/indexRechazoDatosSolicitud/6',124,71,1,getdate(),72,null,null,null
Insert into menu
select 126,'1 Genotype 2da linea',null,'/Indicador/indexRechazoDatosSolicitud/5',124,71,1,getdate(),72,null,null,null
--
Insert into menu
select 127,'2 VIH',null,null,123,71,1,getdate(),72,null,null,null
Insert into menu
select 128,'2 Carga Viral',null,'/Indicador/indexRechazoDatosSolicitud/13',127,71,1,getdate(),72,null,null,null
Insert into menu
select 129,'2 CD4',null,'/Indicador/indexRechazoDatosSolicitud/14',127,71,1,getdate(),72,null,null,null
--
Insert into menu
select 130,'3 Virus Respiratorio',null,null,112,71,1,getdate(),72,null,null,null
Insert into menu
select 131,'3 Sars Cov2',null,'/Indicador/indexRechazoDatosSolicitud/19',130,71,1,getdate(),72,null,null,null
Insert into menu
select 132,'3 INMUNOFLUORESCENCIA',null,'/Indicador/indexRechazoDatosSolicitud/18',130,71,1,getdate(),72,null,null,null
Insert into menu
select 133,'3 RT-PCR',null,'/Indicador/indexRechazoDatosSolicitud/17',130,71,1,getdate(),72,null,null,null
----------------
select * from Menu where idMenu = 82x
select * from rol where idRol = 84b
select * from MenuRol where idRol = 77
-------------------------------
INSERT INTO MenuRol
select 123,84,1,getdate(),72,null,null

INSERT INTO MenuRol
select 130,84,1,getdate(),72,null,null

INSERT INTO MenuRol
select 131,84,1,getdate(),72,null,null

INSERT INTO MenuRol
select 132,84,1,getdate(),72,null,null

INSERT INTO MenuRol
select 133,84,1,getdate(),72,null,null

exec pNLS_RechazoLABINS '01/01/2020','15/12/2020',14 
--revisar el count(1) no sirve para todos...     
Alter Procedure pNLS_RechazoLABINS            
@fechaini datetime,            
@fechafin datetime      ,
@idExamenAgrupado int
As            
Begin            
--  
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)  
declare @idLaboratorio int
--
--
Select @idLaboratorio = ee.idestablecimiento            
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen          
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'        
where idExamenAgrupado = @idExamenAgrupado 
--
If @idExamenAgrupado = 13
Begin
--
	Insert into @Indicador            
	select             
	(select Count(1)
	from Orden o1 (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 
	where 
	omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)   
	and ex.idExamenAgrupado = @idExamenAgrupado           
	and oe.idExamenMetodo = 556
	and o.Anio = Year(o1.fechaRegistro)            
	and o.Mes  = Month(o1.fechaRegistro) 
	and omr.idLaboratorioDestino = @idLaboratorio
	and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),            
	o.Mes2,
	o.Anio,
	o.Mes,
	sum(o.Rechazo)            
	from (            
			select  
			   Year(omrr.fechaRegistro) Anio,            
			   Month(omrr.fechaRegistro) Mes,            
			   DateName(Month,(omrr.fechaRegistro)) Mes2,
			   count(omrr.idOrdenMuestraRecepcion) Rechazo
			 from Orden o (nolock) 
			 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
			 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
			 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
			 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
			 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
			 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
			 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
			 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1
			 inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
			where 
			 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)            
			 and ex.idExamenAgrupado = @idExamenAgrupado 
			 and oe.idExamenMetodo = 556
			 and omr.idLaboratorioDestino = @idLaboratorio
			 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
			 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
			 --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))
	) O            
	where Rechazo is not null and Rechazo > 0            
	Group by o.Mes2,o.Anio, o.Mes        
	order by o.Anio,o.Mes            
--            
End
else
If @idExamenAgrupado = 14
Begin
--
	Insert into @Indicador            
	select             
	(select Count(1)
	from Orden o1 (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 
	where 
	omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)   
	and ex.idExamenAgrupado = @idExamenAgrupado           
	and oe.idExamenMetodo = 550
	and o.Anio = Year(o1.fechaRegistro)            
	and o.Mes  = Month(o1.fechaRegistro) 
	and omr.idLaboratorioDestino = @idLaboratorio
	and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),            
	o.Mes2,
	o.Anio,
	o.Mes,
	sum(o.Rechazo)            
	from (            
			select  
			   Year(omrr.fechaRegistro) Anio,            
			   Month(omrr.fechaRegistro) Mes,            
			   DateName(Month,(omrr.fechaRegistro)) Mes2,
			   count(omrr.idOrdenMuestraRecepcion) Rechazo
			 from Orden o (nolock) 
			 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
			 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
			 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
			 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
			 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
			 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
			 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
			 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1
			 inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
			where 
			 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)            
			 and ex.idExamenAgrupado = @idExamenAgrupado 
			 and oe.idExamenMetodo = 550
			 and omr.idLaboratorioDestino = @idLaboratorio
			 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
			 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
			 --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))
	) O            
	where Rechazo is not null and Rechazo > 0            
	Group by o.Mes2,o.Anio, o.Mes        
	order by o.Anio,o.Mes    
--
End
else
Begin
--
Insert into @Indicador            
select             
(select Count(1)
from Orden o1 (nolock) 
inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
inner join examen ex (nolock) on oe.idExamen = ex.idExamen 
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 
where 
omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)   
and ex.idExamenAgrupado = @idExamenAgrupado   
and o.Anio = Year(o1.fechaRegistro)            
and o.Mes  = Month(o1.fechaRegistro) 
and omr.idLaboratorioDestino = @idLaboratorio
and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),            
o.Mes2,
o.Anio,
o.Mes,
sum(o.Rechazo)            
from (            
		select  
		   Year(omrr.fechaRegistro) Anio,            
		   Month(omrr.fechaRegistro) Mes,            
		   DateName(Month,(omrr.fechaRegistro)) Mes2,
		   count(omrr.idOrdenMuestraRecepcion) Rechazo
		 from Orden o (nolock) 
		 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
		 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
		 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
		 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
		 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
		 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
		 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
		 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1
		 inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
		where 
		 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)            
		 and ex.idExamenAgrupado = @idExamenAgrupado 
		 and omr.idLaboratorioDestino = @idLaboratorio
		 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
		 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
		 --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))
) O            
where Rechazo is not null and Rechazo > 0            
Group by o.Mes2,o.Anio, o.Mes        
order by o.Anio,o.Mes    
--
End

Select idIndicador,Total,Anio,Mes,NroRechazo,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroRechazo * 100.00 /Total))) porcRechazosLab           
from @Indicador            
order by anio,NroMes   
--
End

select * from OrdenMuestraResultadoRechazo

select * from OrdenMuestraRecepcion where idOrdenMuestraRecepcion = '1855996F-E00C-4439-8D32-0000B31F0426'

select * from examen where nombre like '%cd4%'

select * from ExamenMetodo where idExamen in (select idExamen from examen where nombre like '%cd4%')


-- sp_helptext pNLS_OportunidadResultadoLabINS
--exec pNLS_OportunidadResultadoLabINS '01/01/2020','01/12/2020',6       
--revisar el count(1) no sirve para todos...   
--5A4A5684-6FF5-48BC-AD05-79C12B66490D  
--select * from examenagrupado  
--select * from examen where idExamenAgrupado = 17  
Alter Procedure pNLS_OportunidadResultadoLabINS              
@fechaini datetime,              
@fechafin datetime,              
@idExamenAgrupado int             
As              
Begin              
--              
Declare @nroDiasEntrega int               
Declare @idLaboratorio int              
          
Select distinct @idLaboratorio = ee.idestablecimiento              
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen            
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'          
where idExamenAgrupado = @idExamenAgrupado
            
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado           
from ExamenEstablecimiento ee              
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1              
where idEstablecimiento =  @idLaboratorio              
and idExamenAgrupado =   @idExamenAgrupado         
      
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)     
if @idExamenAgrupado = 13  
Begin  
--  
Insert into @Indicador              
select               
(select Count(1)              
from OrdenExamen oe (nolock)              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen    
where               
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))              
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))              
and oe.estatusE = 11              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
and ex.idExamenAgrupado = @idExamenAgrupado          
and oe.idExamenMetodo = 556  
  and oe.estado > 0  
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),              
o.Mes2,              
o.Anio,              
o.Mes,              
sum(o.Oportuno)              
from (              
    select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado                     
 and oe.idExamenMetodo = 556  
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))              
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)              
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamenMetodo = 556  
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))              
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)              
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado      
 and oe.idExamenMetodo = 556  
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen is null              
 and oe.fechaAgregaExamen is null      
 and oe.estado > 0  
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)              
) O              
where Oportuno is not null and Oportuno > 0              
Group by o.Mes2,o.Anio, o.Mes          
order by o.Mes    
--  
End  
else
If @idExamenAgrupado = 14  
Begin
--  
Insert into @Indicador              
select               
(select Count(1)              
from OrdenExamen oe (nolock)              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen    
where               
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))              
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))              
and oe.estatusE = 11              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
and ex.idExamenAgrupado = @idExamenAgrupado          
and oe.idExamenMetodo = 550  
  and oe.estado > 0  
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),              
o.Mes2,              
o.Anio,              
o.Mes,              
sum(o.Oportuno)              
from (              
    select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado                     
 and oe.idExamenMetodo = 550  
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))              
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)              
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamenMetodo = 550  
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))              
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)              
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado      
 and oe.idExamenMetodo = 550  
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen is null              
 and oe.fechaAgregaExamen is null      
 and oe.estado > 0  
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)              
) O              
where Oportuno is not null and Oportuno > 0              
Group by o.Mes2,o.Anio, o.Mes          
order by o.Mes    
--
End
else
If @idExamenAgrupado = 17
Begin  
set @nroDiasEntrega = 5;
set @idLaboratorio = 995;
declare @idExamen uniqueidentifier 
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
print @idExamenAgrupado
print @nroDiasEntrega
print @idLaboratorio
Insert into @Indicador              
select               
(select Count(1)              
from Orden o1 (nolock) 
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
where               
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))              
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))              
and oe.estatusE = 11              
and oe.estado > 0 -- and o1.estado > 1
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
--and ex.idExamenAgrupado = @idExamenAgrupado     
and oe.idExamen = @idExamen
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),              
o.Mes2,              
o.Anio,              
o.Mes,              
sum(o.Oportuno)              
from (              
    select  --ex.idExamenAgrupado,             
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
 --and ex.idExamenAgrupado = @idExamenAgrupado      
 and oe.idExamen = @idExamen
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 --and ex.idExamenAgrupado = @idExamenAgrupado      
 and oe.idExamen = @idExamen
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                          
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 --and ex.idExamenAgrupado = @idExamenAgrupado              
 and oe.idExamen = @idExamen
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen is null              
 and oe.fechaAgregaExamen is null                        
) O              
where Oportuno is not null and Oportuno > 0              
Group by o.Mes2,o.Anio, o.Mes          
order by o.Mes              
--   
End
else
Begin 
PRINT '0'
Insert into @Indicador              
select               
(select Count(1)              
from OrdenExamen oe (nolock)              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
where               
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))              
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))              
and oe.estatusE = 11              
and oe.estado > 0  
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
and ex.idExamenAgrupado = @idExamenAgrupado     
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),              
o.Mes2,              
o.Anio,              
o.Mes,              
sum(o.Oportuno)              
from (              
    select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado          
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))              
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)              
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado      
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))              
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)              
 union all              
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)              
 and ex.idExamenAgrupado = @idExamenAgrupado              
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)          
 and oe.idusuarioAgregaExamen is null              
 and oe.fechaAgregaExamen is null              
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)              
) O              
where Oportuno is not null and Oportuno > 0              
Group by o.Mes2,o.Anio, o.Mes          
order by o.Mes              
--   
End 
--
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo              
from @Indicador    
--             
End

select * from Establecimiento where clasificacion = 'LAB INS'
Select distinct ee.idestablecimiento              
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen            
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'          
where idExamenAgrupado = 6
            
select distinct Top 1  diasEmisionResultado           
from ExamenEstablecimiento ee              
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1              
where idEstablecimiento =  983              
and idExamenAgrupado =   6    

select * from examen where idExamenAgrupado = 6 

select *            
from Orden o1 (nolock) 
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
where   oe.estatusE = 11              
and oe.estado > 0
and oe.fechavalidado between '01/12/2020' AND '03/12/2020'            
and ex.idExamenAgrupado = 6   
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 983)

Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)  
Insert into @Indicador
select               
(select Count(1)              
from Orden o1 (nolock) 
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
where               
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))              
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))              
and oe.estatusE = 11              
and oe.estado > 0 -- and o1.estado > 1
and oe.fechavalidado between'01/12/2020' AND '03/12/2020'            
and ex.idExamenAgrupado = 6     
--and oe.idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 983)),              
o.Mes2,              
o.Anio,              
o.Mes,              
sum(o.Oportuno2)              
from ( 
select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
  --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= 5 Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              ,
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= 7 Then 1 else 0 end Oportuno2              
 from OrdenExamen oe (nolock)              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 where oe.estatusE = 11 and oe.fechavalidado  between '01/12/2020' AND dateadd(dd,1,'03/12/2020')               
 and ex.idExamenAgrupado = 6      
 --and oe.idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 983)          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 983))              
 union all
  select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= 7 Then 1 else 0 end Oportuno              
 from OrdenExamen oe (nolock)              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 where oe.estatusE = 11 and  oe.fechavalidado between '01/12/2020' AND dateadd(dd,1,'03/12/2020')                
 and ex.idExamenAgrupado = 6
 --and oe.idExamen =  'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 983)          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 983))          
 
 union all
 select  --ex.idExamenAgrupado,              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= 7 Then 1 else 0 end Oportuno    
 from OrdenExamen oe (nolock)              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 where oe.estatusE = 11 and  oe.fechavalidado between '01/12/2020' AND dateadd(dd,1,'03/12/2020')           
 and ex.idExamenAgrupado = 6
 --and oe.idExamen =  'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 998)          
 and oe.idusuarioAgregaExamen is null              
 and oe.fechaAgregaExamen is null          )
 O
 where Oportuno2 is not null and Oportuno2 > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Mes  

 
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,7 tiempoCatalogo              
from @Indicador     


select  omr.fechaRecepcion,oe.fechaValidado
from OrdenExamen oe (nolock)              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 where oe.estatusE = 11 and oe.fechavalidado  between '01/12/2020' AND dateadd(dd,1,'03/12/2020')               
 and ex.idExamenAgrupado = 6      
 --and oe.idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
 and oe.estado > 0  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 983)        


--exec pNLS_OportunidadResultadoLabINS '01/01/2020','31/12/2020',14          
--revisar el count(1) no sirve para todos...     
--5A4A5684-6FF5-48BC-AD05-79C12B66490D    
--select * from examenagrupado    
--select * from examen where idExamenAgrupado = 17    
CREATE Procedure pNLS_OportunidadResultadoLabINS                
@fechaini datetime,                
@fechafin datetime,                
@idExamenAgrupado int               
As                
Begin                
--                
Declare @nroDiasEntrega int                 
Declare @idLaboratorio int                
            
Select @idLaboratorio = ee.idestablecimiento                
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen              
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'            
where idExamenAgrupado = @idExamenAgrupado              
              
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado             
from ExamenEstablecimiento ee                
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                
where idEstablecimiento =  @idLaboratorio                
and idExamenAgrupado =   @idExamenAgrupado           
        
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)       
if @idExamenAgrupado = 13    
Begin    
--    
Insert into @Indicador                
select                 
(select Count(1)                
from OrdenExamen oe (nolock)                
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen      
where                 
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                
and oe.estatusE = 11                
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
and ex.idExamenAgrupado = @idExamenAgrupado            
and oe.idExamenMetodo = 556    
  and oe.estado > 0    
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                
o.Mes2,                
o.Anio,                
o.Mes,                
sum(o.Oportuno)                
from (                
    select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)           
 and ex.idExamenAgrupado = @idExamenAgrupado                       
 and oe.idExamenMetodo = 556    
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                
 union all                
 select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado              
 and oe.idExamenMetodo = 556    
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                
 union all                
 select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado        
 and oe.idExamenMetodo = 556    
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen is null                
 and oe.fechaAgregaExamen is null        
 and oe.estado > 0    
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                
) O                
where Oportuno is not null and Oportuno > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Mes      
--    
End    
else  
If @idExamenAgrupado = 14    
Begin  
--    
Insert into @Indicador                
select                 
(select Count(1)                
from OrdenExamen oe (nolock)                
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen      
where                 
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                
and oe.estatusE = 11                
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
and ex.idExamenAgrupado = @idExamenAgrupado            
and oe.idExamenMetodo = 550    
  and oe.estado > 0    
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                
o.Mes2,                
o.Anio,                
o.Mes,                
sum(o.Oportuno)                
from (                
    select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                       
 and oe.idExamenMetodo = 550    
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                
 union all                
 select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado              
 and oe.idExamenMetodo = 550    
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                
 union all                
 select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado        
 and oe.idExamenMetodo = 550    
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen is null                
 and oe.fechaAgregaExamen is null        
 and oe.estado > 0    
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                
) O                
where Oportuno is not null and Oportuno > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Mes      
--  
End  
else  
Begin    
Insert into @Indicador                
select                 
(select Count(1)                
from OrdenExamen oe (nolock)                
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen              
where                 
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                
and oe.estatusE = 11                
and oe.estado > 0    
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
and ex.idExamenAgrupado = @idExamenAgrupado       
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                
o.Mes2,                
o.Anio,                
o.Mes,                
sum(o.Oportuno)                
from (                
    select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                
 union all                
 select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado        
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                
 union all                
 select  --ex.idExamenAgrupado,                
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                
 and oe.estado > 0    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)            
 and oe.idusuarioAgregaExamen is null                
 and oe.fechaAgregaExamen is null                
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                
) O                
where Oportuno is not null and Oportuno > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Mes                
--     
End   
--select * from @Indicador    
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                
from @Indicador                
--               
End



----------------------

select * from paciente where nroDocumento = '41343963'
select * from PruebaRapidaKobo where  nroDocumento = '41343963'

-09/04/2021

--exec pNLS_OportunidadResultadoLabINS '01/01/2020','01/12/2020',19             
--revisar el count(1) no sirve para todos...         
--5A4A5684-6FF5-48BC-AD05-79C12B66490D        
--select * from examenagrupado        
--select * from examen where idExamenAgrupado = 19       
CREATE Procedure pNLS_OportunidadResultadoLabINS                    
@fechaini datetime,                    
@fechafin datetime,                    
@idExamenAgrupado int                   
As                    
Begin                    
--                    
Declare @nroDiasEntrega int                     
Declare @idLaboratorio int                    
                
Select distinct @idLaboratorio = ee.idestablecimiento                    
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                  
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                
where idExamenAgrupado = @idExamenAgrupado      
                  
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado                 
from ExamenEstablecimiento ee                    
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                    
where idEstablecimiento =  @idLaboratorio                    
and idExamenAgrupado =   @idExamenAgrupado               
            
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)           
if @idExamenAgrupado = 13        
Begin        
--        
Insert into @Indicador                    
select                     
(select Count(1)                    
from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado                
and oe.idExamenMetodo = 556        
  and oe.estado > 0        
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)          
 and ex.idExamenAgrupado = @idExamenAgrupado                           
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null            
 and oe.estado > 0        
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes          
--        
End        
else      
If @idExamenAgrupado = 14        
Begin      
--        
Insert into @Indicador                    
select                     
(select Count(1)                    
from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado                
and oe.idExamenMetodo = 550        
  and oe.estado > 0        
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                    
 from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 550        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                    
 from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 550        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno          
 from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamenMetodo = 550        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null            
 and oe.estado > 0        
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes          
--      
End      
else      
If @idExamenAgrupado = 17      
Begin        
set @nroDiasEntrega = 5;      
set @idLaboratorio = 995;      
declare @idExamen uniqueidentifier       
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'      
print @idExamenAgrupado      
print @nroDiasEntrega      
print @idLaboratorio      
Insert into @Indicador                    
select                     
(select Count(1)                    
from Orden o1 (nolock)       
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.estado > 0 -- and o1.estado > 1      
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
--and ex.idExamenAgrupado = @idExamenAgrupado           
and oe.idExamen = @idExamen      
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                   
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                    
 --and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamen = @idExamen      
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                          
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 --and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamen = @idExamen      
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                                
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 --and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamen = @idExamen      
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null                              
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes                    
--         
End      
else  
if @idExamenAgrupado = 19  
Begin  
--  
  
set @nroDiasEntrega = 5  
set @idLaboratorio = 995  
--    
Insert into @Indicador                  
select                   
(select Count(1)            
from OrdenExamen oe (nolock)       
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                   
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                  
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and              
  oe.estatusE = 11                  
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)               
 and ex.idExamenAgrupado = @idExamenAgrupado              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995))      
),                  
o.Mes2,                  
o.Anio,                  
o.Mes,                  
sum(o.Oportuno)                  
from (                  
     select o.codigoOrden,                 
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                  
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                  
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                             
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno      
  from Orden o (nolock)      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                  
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
  where oe.estatusE = 11       
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)      
  and ex.idExamenAgrupado = 19                  
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995))        
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))       
) o                  
where Oportuno is not null and Oportuno > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Mes                  
--        
End  
else  
Begin       
PRINT '0'      
Insert into @Indicador                    
select                     
(select Count(1)                    
from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.estado > 0        
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado           
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                     and ex.idExamenAgrupado = @idExamenAgrupado                
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes                    
--         
End       
--select * from @Indicador        
--      
--      
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                    
from @Indicador            
--Select *      
--from @Indicador        
--                   
End

select getdate() - 404

Declare @fechaini datetime      = getdate() - 404          
Declare @fechafin datetime      = getdate()          
Declare @idExamenAgrupado int  = 19
-- select * from establecimiento where nombre like '%tropicales%'
Declare @nroDiasEntrega int           = 5          
Declare @idLaboratorio int   = 23686
--
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)     
--
Insert into @Indicador                    
select                     
(select Count(1)                    
from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.estado > 0        
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado           
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                     and ex.idExamenAgrupado = @idExamenAgrupado                
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes    
--select * from @Indicador        
--      
--      
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo 
from @Indicador
--
pNLS_OportunidadResultadoCovid19

exec pNLS_OportunidadResultadoCovid19 '01/01/2020', '31/12/2020',19
pNLS_OportunidadResultadoCovid19
Alter Procedure pNLS_OportunidadResultadoCovid19                
@fechaini datetime,                
@fechafin datetime,                
@idExamenAgrupado int ,
@idEstablecimiento int
As                
Begin                
--                
Declare @nroDiasEntrega int                       
              
set @nroDiasEntrega = 2       
        
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)     
--    
--select * from examen where idExamenAgrupado = 19  
--  
Insert into @Indicador                
select                 
(select Count(1)          
from OrdenExamen oe (nolock)     
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen              
where                 
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and            
  oe.estatusE = 11                
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)             
 and ex.idExamenAgrupado = 19            
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (@idEstablecimiento))    
),                
o.Mes2,                
o.Anio,                
o.Mes,                
sum(o.Oportuno)                
from (                
     select o.codigoOrden,               
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                           
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno    
  from Orden o (nolock)    
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden       
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen     
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                    
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                    
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                      
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                    
  where oe.estatusE = 11     
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)    
  and ex.idExamenAgrupado = 19                
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (995))      
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))     
) o                
where Oportuno is not null and Oportuno > 0                
Group by o.Mes2,o.Anio, o.Mes            
order by o.Mes                
--                
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                
from @Indicador     
    
               
End

Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroRechazo int)  
declare @idLaboratorio int
--
--
Select @idLaboratorio = ee.idestablecimiento            
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen          
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'        
where idExamenAgrupado = @idExamenAgrupado 
--
Insert into @Indicador            
	select             
	(select Count(1)
	from Orden o1 (nolock) 
	inner join OrdenExamen oe (nolock) on oe.idOrden =  o1.idOrden 
	inner join examen ex (nolock) on oe.idExamen = ex.idExamen 
	inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
	inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden
	inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden
	and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen
	inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial
	and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 
	where 
	omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)   
	and ex.idExamenAgrupado = @idExamenAgrupado           
	and oe.idExamenMetodo = 550
	and o.Anio = Year(o1.fechaRegistro)            
	and o.Mes  = Month(o1.fechaRegistro) 
	and omr.idLaboratorioDestino = @idLaboratorio
	and o1.estado > 0 and o1.estatus > 0 and oe.estatus > 0),            
	o.Mes2,
	o.Anio,
	o.Mes,
	sum(o.Rechazo)            
	from (            
			select  
			   Year(omrr.fechaRegistro) Anio,            
			   Month(omrr.fechaRegistro) Mes,            
			   DateName(Month,(omrr.fechaRegistro)) Mes2,
			   count(omrr.idOrdenMuestraRecepcion) Rechazo
			 from Orden o (nolock) 
			 inner join OrdenExamen oe (nolock) on oe.idOrden =  o.idOrden 
			 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            		           
			 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen            
			 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
			 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
			 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                
			 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                  
			 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1
			 inner join OrdenMuestraResultadoRechazo omrr on omr.idOrdenMuestraRecepcion = omrr.idOrdenMuestraRecepcion and omrr.estado = 1
			where 
			 omr.fechaRecepcionP  between @fechaini AND dateadd(dd,1,@fechafin)            
			 and ex.idExamenAgrupado = @idExamenAgrupado 
			 and oe.idExamenMetodo = 550
			 and omr.idLaboratorioDestino = @idLaboratorio
			 and o.estado > 0 and o.estatus > 0 and oe.estatus > 0
			 group by omrr.fechaRegistro,omrr.idOrdenMuestraRecepcion
			 --order by Year(convert(varchar(10),omrr.fechaRegistro,103)), Month(convert(varchar(10),omrr.fechaRegistro,103))
	) O            
	where Rechazo is not null and Rechazo > 0            
	Group by o.Mes2,o.Anio, o.Mes        
	order by o.Anio,o.Mes    


----
select* from paciente where idPaciente= 'CC5B6624-C00F-48B9-9931-DDBD64EEE821'
select * from orden where idPaciente= 'CC5B6624-C00F-48B9-9931-DDBD64EEE821'
select * from PruebaRapidaKobo where nroDocumento  = '40612681'
pNLS_BuscarPacientePorNroDocumentoEnPRK
select * from ExamenAgrupado
select * from establecimiento where nombre like '%Tropical%'
exec pNLS_OportunidadResultadoCovid19 '01/01/2021', '31/12/2021',19,4033
exec pNLS_OportunidadResultadoCovid19 '01/01/2021', '31/12/2021',19,23686
Alter Procedure pNLS_OportunidadResultadoCovid19                    
@fechaini datetime,                    
@fechafin datetime,                    
@idExamenAgrupado int ,
@idEstablecimiento int
As                    
Begin                    
--                    
Declare @nroDiasEntrega int       
            
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)         
--        
Declare @IndicadorFinal Table (idIndicador int,Total int,  Anio int, Mes varchar(100), NroOportuno int, porcOportunidad varchar(18),tiempoCatalogo varchar(20),nroMes int)         
--  
if convert(varchar, @fechaini, 112) <= '20210531'  
Begin  
print 1  
 set @nroDiasEntrega = 5    
 Insert into @Indicador                    
 select                     
 (select Count(1)              
 from OrdenExamen oe (nolock)         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
 where                     
   o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))  and                  
   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and                
   oe.estatusE = 11                    
  and oe.fechavalidado between @fechaini AND dateadd(dd,1,'31/05/2021')                 
  and ex.idExamenAgrupado = 19                
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (@idEstablecimiento))        
 ),                    
 o.Mes2,                    
 o.Anio,                    
 o.Mes,                    
 sum(o.Oportuno)                    
 from (                    
   select o.codigoOrden,                   
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                               
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno        
   from Orden o (nolock)        
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden           
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
   where oe.estatusE = 11         
   and oe.fechavalidado  between @fechaini AND dateadd(dd,1,'31/05/2021')        
   and ex.idExamenAgrupado = 19                    
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (@idEstablecimiento))          
   Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))         
    --  
-- union all                    
-- select  o.codigoOrden,                  
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                    
-- from Orden o (nolock)        
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                 
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
-- where oe.estatusE = 11 
-- and  oe.fechavalidado between @fechaini AND dateadd(dd,1,'31/05/2021')                    
-- and ex.idExamenAgrupado = 19            
-- and oe.estado > 0        
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                
-- and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idEstablecimiento))                    
-- Group by o.codigoOrden ,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103) 
--union all                    
-- select  o.codigoOrden,                      
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno          
-- from Orden o (nolock)        
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                                     
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
-- where oe.estatusE = 11 
-- and  oe.fechavalidado between @fechaini AND dateadd(dd,1,'31/05/2021')                    
-- and ex.idExamenAgrupado =  19                     
-- and oe.estado > 0        
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                
-- and oe.idusuarioAgregaExamen is null                    
-- and oe.fechaAgregaExamen is null                    
-- Group by o.codigoOrden,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)  
 ) o                    
 where Oportuno is not null and Oportuno > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes  
 --
 Insert into @IndicadorFinal  
 Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,'5' tiempoCatalogo        ,NroMes            
 from @Indicador    
End  

if convert(varchar, @fechafin, 112) >= '20210601'  
Begin  
print 2  
 delete from @Indicador  
 set @nroDiasEntrega = 2    
 Insert into @Indicador                    
 select                     
 (select Count(1)              
 from OrdenExamen oe (nolock)         
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
 where                     
   o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                    
  and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))    
  and oe.estatusE = 11                    
  and oe.fechavalidado between '20210601'   AND dateadd(dd,1,@fechafin)                 
  and ex.idExamenAgrupado = 19                
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (@idEstablecimiento))        
 ),                    
 o.Mes2,                    
 o.Anio,                    
 o.Mes,                    
 sum(o.Oportuno)                    
 from (                    
   select o.codigoOrden,                   
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                               
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno        
   from Orden o (nolock)        
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden           
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen         
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
   where oe.estatusE = 11         
   and oe.fechavalidado  between '01/06/2021'   AND dateadd(dd,1,@fechafin)          
   and ex.idExamenAgrupado = 19                    
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (@idEstablecimiento))          
   Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))    
--union all                    
-- select  o.codigoOrden,                   
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                    
-- from Orden o (nolock)        
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                                     
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
-- where oe.estatusE = 11 
-- and oe.fechavalidado  between '01/06/2021'   AND dateadd(dd,1,@fechafin)          
-- and ex.idExamenAgrupado =  19             
-- and oe.estado > 0        
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                
-- and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idEstablecimiento))                    
-- Group by o.codigoOrden,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103) 
--union all                    
-- select  o.codigoOrden,                   
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno          
-- from Orden o (nolock)        
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                                    
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
-- where oe.estatusE = 11 
-- and oe.fechavalidado  between '01/06/2021'   AND dateadd(dd,1,@fechafin)          
-- and ex.idExamenAgrupado = @idExamenAgrupado                    
-- and oe.estado > 0        
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                
-- and oe.idusuarioAgregaExamen is null                    
-- and oe.fechaAgregaExamen is null                    
-- Group by o.codigoOrden,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)     
 ) o                    
 where Oportuno is not null and Oportuno > 0                    
 Group by o.Mes2,o.Anio, o.Mes                
 order by o.Mes  
 --  
 Insert into @IndicadorFinal  
 Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,'48 hrs' tiempoCatalogo  ,NroMes                  
 from @Indicador              
End    

Declare @Anio int =  Year(@fechafin) 
Declare @Mes  int =  Month(@fechaini)    
  
select * from @IndicadorFinal   where Anio <= @Anio order by anio, nroMes
--              
End




  



--exec pNLS_OportunidadResultadoLabINS '01/01/2020','01/12/2020',19             
--revisar el count(1) no sirve para todos...         
--5A4A5684-6FF5-48BC-AD05-79C12B66490D        
--select * from examenagrupado        
--select * from examen where idExamenAgrupado = 17        
CREATE Procedure pNLS_OportunidadResultadoLabINS                    
@fechaini datetime,                    
@fechafin datetime,                    
@idExamenAgrupado int                   
As                    
Begin                    
--                    
Declare @nroDiasEntrega int                     
Declare @idLaboratorio int                    
                
Select distinct @idLaboratorio = ee.idestablecimiento                    
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                  
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                
where idExamenAgrupado = @idExamenAgrupado      
                              
            
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)           
if @idExamenAgrupado = 13        
Begin        
--        
Insert into @Indicador                    
select                     
(select Count(1)                    
from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado                
and oe.idExamenMetodo = 556        
  and oe.estado > 0        
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)          
 and ex.idExamenAgrupado = @idExamenAgrupado                           
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamenMetodo = 556        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null            
 and oe.estado > 0        
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes          
--        
End        
else      
If @idExamenAgrupado = 14        
Begin      
--        
Insert into @Indicador                    
select                     
(select Count(1)                    
from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado                
and oe.idExamenMetodo = 550        
  and oe.estado > 0        
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                    
 from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 550        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                    
 from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 550        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno          
 from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                    
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                    
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                        
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                        
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                          
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamenMetodo = 550        
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null            
 and oe.estado > 0        
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes          
--      
End      
else      
If @idExamenAgrupado = 17      
Begin        
set @nroDiasEntrega = 5;      
set @idLaboratorio = 995;      
declare @idExamen uniqueidentifier       
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'      
print @idExamenAgrupado      
print @nroDiasEntrega      
print @idLaboratorio      
Insert into @Indicador                    
select                     
(select Count(1)                    
from Orden o1 (nolock)       
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.estado > 0 -- and o1.estado > 1      
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
--and ex.idExamenAgrupado = @idExamenAgrupado           
and oe.idExamen = @idExamen      
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                   
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                    
 --and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamen = @idExamen      
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                          
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 --and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.idExamen = @idExamen      
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                                
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 --and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamen = @idExamen      
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null                              
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes                    
--         
End      
else  
if @idExamenAgrupado = 19  
Begin  
--  
  
set @nroDiasEntrega = 5  
set @idLaboratorio = 995  
--    
Insert into @Indicador                  
select                   
(select Count(1)            
from OrdenExamen oe (nolock)       
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                   
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                  
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and              
  oe.estatusE = 11                  
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)               
 and ex.idExamenAgrupado = @idExamenAgrupado              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995))      
),                  
o.Mes2,                  
o.Anio,                  
o.Mes,                  
sum(o.Oportuno)                  
from (                  
     select o.codigoOrden,                 
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                  
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                  
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                             
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno      
  from Orden o (nolock)      
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden         
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen       
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                  
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                  
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                      
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                      
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                      
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                        
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
  where oe.estatusE = 11       
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)      
  and ex.idExamenAgrupado = 19                  
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995))        
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))       
) o                  
where Oportuno is not null and Oportuno > 0                  
Group by o.Mes2,o.Anio, o.Mes              
order by o.Mes                  
--        
End  
else  
Begin       
PRINT '0'      
Insert into @Indicador                    
select                     
(select Count(1)                    
from OrdenExamen oe (nolock)                    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                     
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                    
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                    
and oe.estatusE = 11                    
and oe.estado > 0        
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
and ex.idExamenAgrupado = @idExamenAgrupado           
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                    
o.Mes2,                    
o.Anio,                    
o.Mes,                    
sum(o.Oportuno)                    
from (                    
    select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                     and ex.idExamenAgrupado = @idExamenAgrupado                
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado            
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                    
 union all                    
 select  --ex.idExamenAgrupado,                    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                    
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                    
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                    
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.estado > 0        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                
 and oe.idusuarioAgregaExamen is null                    
 and oe.fechaAgregaExamen is null                    
 Group by ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)                    
) O                    
where Oportuno is not null and Oportuno > 0                    
Group by o.Mes2,o.Anio, o.Mes                
order by o.Mes                    
--         
End       
--select * from @Indicador        
--      
--      
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                    
from @Indicador            
--Select *      
--from @Indicador        
--                   
End



exec pNLS_OportunidadResultadoCovid19 '01/01/2022','01/03/2022',19,24023

select * from establecimiento where nombre like '%Inmunopre%'


sp_helptext pNLS_OportunidadResultadoCovid19

exec pNLS_OportunidadResultadoCovid19_prb '01/01/2022','30/03/2022'
--
drop Procedure pNLS_OportunidadResultadoCovid19_prb                          
@fechaini datetime,                          
@fechafin datetime    
As                          
Begin 
	If convert(varchar, @fechaini, 112) <= '20210531'        
	Begin        
	print 1
	end
	--
	If convert(varchar, @fechafin, 112) >= '20210601'        
	Begin
	print 2
	End
End

Alter Procedure pNLS_OportunidadResultadoCovid19                          
@fechaini datetime,                          
@fechafin datetime,                          
@idExamenAgrupado int,      
@idLaboratorio int      
As                          
Begin                          
--                          
Declare @nroDiasEntrega int             
--                  
Declare @Indicador      Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)               
--              
Declare @IndicadorFinal Table (idIndicador int,Total int,  Anio int, Mes varchar(100), NroOportuno int, porcOportunidad varchar(18),tiempoCatalogo varchar(20),nroMes int)               
--        
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10),FechaVerificacion varchar(10))  
--
if convert(varchar, @fechaini, 112) <= '20210531'        
Begin        
print 1        
set @nroDiasEntrega = 5   
--
Insert into @tbl_001
select distinct 
   o.codigoOrden,                         
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                     
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion
   from Orden o (nolock)              
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                 
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen               
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden       
   inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                              
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                
   inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
   left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
   where oe.estatusE = 11               
   and oe.fechavalidado  between @fechaini AND dateadd(dd,1,'31/05/2021')              
   and ex.idExamenAgrupado = 19                          
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (995))                
--
Insert into @Indicador                          
 select                           
 (select Count(1)                    
 from OrdenExamen oe (nolock)               
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
 where                           
   o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))  and                        
   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103)) and                      
   oe.estatusE = 11                          
  and oe.fechavalidado between @fechaini AND dateadd(dd,1,'31/05/2021')                       
  and ex.idExamenAgrupado = 19                      
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = 995)              
 ),                          
 o.Mes2,                          
 o.Anio,                          
 o.Mes,                          
 sum(o.Oportuno)                          
 from (                          
   select o.codigoOrden,                         
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                     
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno              
   from Orden o (nolock)              
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                 
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen               
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
   where oe.estatusE = 11               
   and oe.fechavalidado  between @fechaini AND dateadd(dd,1,'31/05/2021')              
   and ex.idExamenAgrupado = 19                          
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = 995)                
   Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))               
    --            
 ) o                          
 where Oportuno is not null and Oportuno > 0                          
 Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes        
--      
Insert into @IndicadorFinal        
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,'5' tiempoCatalogo,NroMes
from @Indicador  
--
End        
--      
if convert(varchar, @fechafin, 112) >= '20210601'        
Begin        
print 2    
 Delete from @Indicador        
 set @nroDiasEntrega = 2  
 --
insert into @tbl_001
select distinct 
   o.codigoOrden,                         
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                     
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion
   from Orden o (nolock)              
   inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                 
   inner join examen ex (nolock) on oe.idExamen = ex.idExamen               
   inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
   inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
   inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden       
   inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                              
   inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
   and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
   inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
   and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                
   inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
   left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
   where oe.estatusE = 11               
   and oe.fechavalidado  between convert(date,@fechaini) AND dateadd(dd,1,@fechafin)                
   and ex.idExamenAgrupado = 19                          
   and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (995,24023))                
--
Insert into @Indicador                          
select                           
(select Count(1)                    
from OrdenExamen oe (nolock)               
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
    o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                          
and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))          
and oe.estatusE = 11                          
--and oe.fechavalidado between '20210601'   AND dateadd(dd,1,@fechafin)                       
and oe.fechavalidado between convert(date,@fechaini)   AND dateadd(dd,1,@fechafin)                       
and ex.idExamenAgrupado = 19                      
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))              
),                          
o.Mes2,                          
o.Anio,                          
o.Mes,                          
sum(o.Oportuno)                          
from (                          
select o.codigoOrden,                         
Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                     
CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno              
from Orden o (nolock)              
inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                 
inner join examen ex (nolock) on oe.idExamen = ex.idExamen               
inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
where oe.estatusE = 11               
and oe.fechavalidado  between convert(date,@fechaini)   AND dateadd(dd,1,@fechafin)                
and ex.idExamenAgrupado = 19                          
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (995,24023))                
Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))          
-- select * from establecimiento where nombre like '%virus respiratorio%'  union all                          
-- select  o.codigoOrden,                         
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                          
-- from Orden o (nolock)              
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                                           
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
-- where oe.estatusE = 11       
-- and oe.fechavalidado  between '01/06/2021'   AND dateadd(dd,1,@fechafin)                
-- and ex.idExamenAgrupado =  19                   
-- and oe.estado > 0              
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                      
-- and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idEstablecimiento))                          
-- Group by o.codigoOrden,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)       
--union all                          
-- select  o.codigoOrden,                         
--   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
--   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
--   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
--   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                
-- from Orden o (nolock)              
-- inner join OrdenExamen oe (nolock) on  oe.idOrden = o.idOrden                                          
-- inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
-- inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
-- inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
-- inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
-- inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
-- and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
-- inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
-- and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
-- where oe.estatusE = 11       
-- and oe.fechavalidado  between '01/06/2021'   AND dateadd(dd,1,@fechafin)                
-- and ex.idExamenAgrupado = @idExamenAgrupado                          
-- and oe.estado > 0              
-- and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idEstablecimiento)                      
-- and oe.idusuarioAgregaExamen is null                          
-- and oe.fechaAgregaExamen is null                          
-- Group by o.codigoOrden,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)           
) o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes        
--        
Insert into @IndicadorFinal        
Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,'48 hrs' tiempoCatalogo  ,NroMes                        
from @Indicador where Convert(varchar,Anio)+Convert(varchar,nroMes)+'01' >= '20210601'
--
End          
-- 
--Select * from @Indicador where anio >= 2021 and nroMes >= 6 
--        
select * from @IndicadorFinal-- where Anio <= @Anio order by anio, nroMes      
--                    
select * from @tbl_001 order by anio, iMes desc
--
End






sp_helptext pNLS_OportunidadResultadoLabINS 


/*      
sp_helptext pNLS_OportunidadResultadoLabINS    
select * from examenagrupado    
select* from examen where  idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'    
select * from examen where idExamenAgrupado = 11    
Update Examen set idExamenAgrupado = 11 where idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'    
Update Examen set idExamenAgrupado = null where idExamenAgrupado = 11    
select * from ordenExamen where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'    
---------    
select * from menu where idMenu = 59      
select * from menu where idMenu = 63      
select * from menu where idMenuPadre = 63      
select * from examen where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'      
select * from examenagrupado       
Select * from ordenexamen where idExamenAgrupado = 21      
select * from establecimiento where nombre like '%TRANSMISIÓN%'      
Update Examen set idExamenAgrupado = 22 where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'      
Update Menu set nombre = 'VIH2' where idMenu = 63      
insert into ExamenAgrupado select 22,'Inmunofluorescencia para Ac de VIH 1', 1,null      
insert into menu select 116,'Inmunofluorescencia para Ac de VIH 1',null,'/Indicador/index/22',63,54,1,getdate(),72,null,null,null      
--      
select * from usuario where idUsuario in (72,190,1806,2256)      
drop table #UsuarioInmuno      
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado = 1      
Select * from UsuarioEstablecimiento (nolock) where idUsuario = 190 and idEstablecimiento= 23927 in (72,190,1806,2256) idEstablecimiento in(996,23927) and estado = 1      
select       *      
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario      
where  oe.estatusE = 11                                      
 and  ex.idExamenAgrupado = 22                     
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)      

Modificado por: Jose Chavez      
Cambio: Se agrega nuevo " if @idExamenAgrupado = 21 " para el examen INMUNOBLOT DE VIH      
Cambio: Se agrega nuevo " if @idExamenAgrupado = 22 " para el examen Inmunofluorescencia DE VIH      
      
exec pNLS_OportunidadResultadoLabINS '01/01/2022','31/12/2022',17                  
--revisar el count(1) no sirve para todos...               
--5A4A5684-6FF5-48BC-AD05-79C12B66490D              
--select * from examenagrupado              
--select * from examen where idExamenAgrupado = 17        
*/      
Alter Procedure pNLS_OportunidadResultadoLabINS                          
@fechaini datetime,                          
@fechafin datetime,                          
@idExamenAgrupado int                         
As                          
Begin                          
--                          
Declare @nroDiasEntrega int                           
Declare @idLaboratorio int                          
--                      
Select distinct @idLaboratorio = ee.idestablecimiento                          
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                        
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                      
where idExamenAgrupado = @idExamenAgrupado            
                        
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado                       
from ExamenEstablecimiento ee                          
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                          
where idEstablecimiento =  @idLaboratorio                          
and idExamenAgrupado =   @idExamenAgrupado                     
--                  
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                 
--  
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10),
 FechaVerificacion varchar(10))  
--    
if @idExamenAgrupado = 11              
Begin              
--    
set @nroDiasEntrega = 25   
--      
-- Select * from establecimiento where nombre like '%micobact%'    
-- Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)      
Select distinct idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)      
--  
Insert into @tbl_001  
 select    
   o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11   
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idusuarioAgregaExamen not in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991,983,24020))                          
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                          
 union all                          
 select  --ex.idExamenAgrupado,                          
   o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,             
   Month(convert(varchar(10),oe.fechavalidado,103)),                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion   
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden              
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                       
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                     
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                                        
 and oe.idusuarioAgregaExamen in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991,983,24020))                          
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                          
 Union All     
 select     
    o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,             
   Month(convert(varchar(10),oe.fechavalidado,103)),                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,     
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion           
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                 
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                     
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario               
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
 left  join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)    
 and ex.idExamenAgrupado = @idExamenAgrupado    
 and oe.idusuarioAgregaExamen is null    
 and oe.fechaAgregaExamen is null    
 and oe.estado > 0     
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                
where                           
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                          
and o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado),    
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.iMes,o.Anio, o.Mes                      
order by o.iMes                
--  
End              
else   
if @idExamenAgrupado = 13              
Begin              
--  
Insert into @tbl_001  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                                 
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 996, 24021))    
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where  
 oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991, 996, 24021))   
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,         
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
  from Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
  where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                  
 and oe.estado > 0              
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                           
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                          
and o.iMes = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                      
and oe.idExamenMetodo = 556 and oe.estado > 0              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)),                          
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                
--              
End              
else            
If @idExamenAgrupado = 14   --CD4/CD8           
Begin            
--             
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                              
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991, 996, 24021))             
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion                        
union all  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
        
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 996, 24021))  
  Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion    
union all  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                  
 and oe.estado > 0               
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion          
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                           
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and   o.iMes   = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                      
and oe.idExamenMetodo = 550 and oe.estado > 0              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))),                          
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes,o.Anio, o.iMes                      
order by o.iMes                
--            
End            
else            
If @idExamenAgrupado = 17    --  select * from examenagrupado       
Begin              
declare @idExamen uniqueidentifier     
set @nroDiasEntrega = 5;            
set @idLaboratorio = 995;                    
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'            
         
Insert into @Indicador                          
select                           
(select Count(1)                          
from Orden o1 (nolock)             
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0  --and o1.estado > 1            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
--and ex.idExamenAgrupado = @idExamenAgrupado                 
and oe.idExamen = @idExamen            
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))),                          
o.Mes2,                          
o.Anio,                          
o.Mes,                          
sum(o.Oportuno)                          
from (                          
    select  --ex.idExamenAgrupado,                         
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                          
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3        
 where oe.estatusE = 11 
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 995,24023)) 
 --group by oe.fechavalidado,omr.fechaRecepcion
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                          
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                          
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 995,24023))          
 --group by oe.fechavalidado,omr.fechaRecepcion,oe.fechaAgregaExamen
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                
 from OrdenExamen oe (nolock)                        
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null   
 --group by oe.fechavalidado,omr.fechaRecepcion
) O                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes                          
--               
End            
else        
If @idExamenAgrupado = 23    --  select * from examen where nombre like '%mono%'  select * from establecimiento where nombre like '%inmuno%'     
Begin              
declare @idExamen uniqueidentifier     
set @nroDiasEntrega = 2;            
set @idLaboratorio = 24023;                    
set  @idExamen = '45561D2F-AA2D-4CAA-BF4A-DB68DBD9F840'            
         
Insert into @Indicador                          
select                           
(select Count(1)                          
from Orden o1 (nolock)             
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0  --and o1.estado > 1            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
--and ex.idExamenAgrupado = @idExamenAgrupado                 
and oe.idExamen = @idExamen            
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                          
o.Mes2,                          
o.Anio,                          
o.Mes,                          
sum(o.Oportuno)                          
from (                          
    select  --ex.idExamenAgrupado,                         
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                          
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3        
 where oe.estatusE = 11 
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991,24023)) 
 --group by oe.fechavalidado,omr.fechaRecepcion
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                          
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                          
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991,24023))          
 --group by oe.fechavalidado,omr.fechaRecepcion,oe.fechaAgregaExamen
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                
 from OrdenExamen oe (nolock)                        
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null   
 --group by oe.fechavalidado,omr.fechaRecepcion
) O                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes                          
--               
End            

if @idExamenAgrupado = 19        
Begin        
--         
set @nroDiasEntrega = 2        
set @idLaboratorio = 995        
--          
Insert into @Indicador                        
select                         
(select Count(1)                  
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
where                         
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                        
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and                    
  oe.estatusE = 11                        
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                     
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))            
),                        
o.Mes2,                        
o.Anio,                        
o.Mes,                        
sum(o.Oportuno)                        
from (                        
     select o.codigoOrden,                       
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                        
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                        
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                   
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno            
  from Orden o (nolock)            
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen             
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                        
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                        
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                            
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                            
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                            
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                              
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                            
  where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 19                        
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995,24023))              
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))             
) o                        
where Oportuno is not null and Oportuno > 0                        
Group by o.Mes2,o.Anio, o.Mes                    
order by o.Mes                        
--              
End        
else        
if @idExamenAgrupado = 21        
Begin        
--         
set @nroDiasEntrega = 20 --      
set @idLaboratorio = 23927        
-- Select * from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)      
Select idUsuario into #Usuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)      
--      
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 21        
--  
Insert into @Indicador                        
select                         
(select Count(1)                  
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
  inner join #Usuario u on oe.idUsuarioValidado = u.idUsuario      
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                        
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))         
 and  oe.estatusE = 11                                      
 and  ex.idExamenAgrupado = @idExamenAgrupado                     
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)       
),                        
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                            
--              
End        
else    
if @idExamenAgrupado = 22        
Begin        
--         
set @nroDiasEntrega = 15 --      
set @idLaboratorio = 23927        
--          
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)      
--      
     
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 22    
--  
Insert into @Indicador                        
select                         
(select Count(1)                  
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario      
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                        
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))         
 and  oe.estatusE = 11                                      
 and  ex.idExamenAgrupado = @idExamenAgrupado                     
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)       
),                        
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                       
--              
End        
else    
if @idExamenAgrupado in (5,6)    
Begin             
PRINT '022'    
--           
Insert into @tbl_001  
select  --ex.idExamenAgrupado,                          
    o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)),          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end,  
   UbigeoEstablecimientoOrigen.Establecimiento,  
   UbigeoEstablecimientoEnvio.Establecimiento,  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103),  
   convert(varchar(10),oe.fechavalidado,103)  
 from Orden(nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3        
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                            
 where oe.estatusE = 11  
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                       
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 983,24020))                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion ,omr.fechaRecepcion ,oe.fechaAgregaExamen                   
 union all                          
 select  o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103),  
   convert(varchar(10),oe.fechavalidado,103)  
 from Orden(nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                             
 where oe.estatusE = 11   
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (983,24020))                      
 and oe.idusuarioAgregaExamen in (Select idUsuario from UsuarioEstablecimiento  (nolock) where idEstablecimiento in (991,983,24020))                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,
UbigeoEstablecimientoEnvio.Establecimiento ,mc.codificacion  ,omr.fechaRecepcion ,oe.fechaAgregaExamen                      
 union all  
 select  o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,  
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion                
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                             
 where oe.estatusE = 11   
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103),
 UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion,omr.fechaRecepcion,oe.fechaAgregaExamen  
--  
Insert into @Indicador                          
select   
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
     o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and  o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                 
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020))),                          
o.Mes,                          
o.Anio,                          o.iMes,                        
sum(o.Oportuno)                          
from @tbl_001 o  
where Oportuno is not null and Oportuno > 0                          
Group by o.iMes,o.Anio, o.Mes                       
order by o.iMes                          
--               
End  
--            
Select distinct idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                   
from @Indicador    
--  
select * from @tbl_001 order by Anio,iMes  
--  
End  



  
  
/*        
sp_helptext pNLS_OportunidadResultadoLabINS      
select * from examenagrupado      
select* from examen where  idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'      
select * from examen where idExamenAgrupado = 11      
Update Examen set idExamenAgrupado = 11 where idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'      
Update Examen set idExamenAgrupado = null where idExamenAgrupado = 11      
select * from ordenExamen where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'      
---------      
select * from menu where idMenu = 59        
select * from menu where idMenu = 63        
select * from menu where idMenuPadre = 63        
select * from examen where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'        
select * from examenagrupado         
Select * from ordenexamen where idExamenAgrupado = 21        
select * from establecimiento where nombre like '%TRANSMISIÓN%'        
Update Examen set idExamenAgrupado = 22 where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'        
Update Menu set nombre = 'VIH2' where idMenu = 63        
insert into ExamenAgrupado select 22,'Inmunofluorescencia para Ac de VIH 1', 1,null        
insert into menu select 116,'Inmunofluorescencia para Ac de VIH 1',null,'/Indicador/index/22',63,54,1,getdate(),72,null,null,null        
--        
select * from usuario where idUsuario in (72,190,1806,2256)        
drop table #UsuarioInmuno        
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado = 1        
Select * from UsuarioEstablecimiento (nolock) where idUsuario = 190 and idEstablecimiento= 23927 in (72,190,1806,2256) idEstablecimiento in(996,23927) and estado = 1        
select       *        
from OrdenExamen oe (nolock)               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario        
where  oe.estatusE = 11                                        
 and  ex.idExamenAgrupado = 22                       
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)        
  
Modificado por: Jose Chavez        
Cambio: Se agrega nuevo " if @idExamenAgrupado = 21 " para el examen INMUNOBLOT DE VIH        
Cambio: Se agrega nuevo " if @idExamenAgrupado = 22 " para el examen Inmunofluorescencia DE VIH        
                         
--revisar el count(1) no sirve para todos...                 
--5A4A5684-6FF5-48BC-AD05-79C12B66490D                
--select * from examenagrupado                
--select * from examen where idExamenAgrupado = 17          
*/        
Alter Procedure pNLS_OportunidadResultadoLabINS                            
@fechaini datetime,                            
@fechafin datetime,                            
@idExamenAgrupado int                           
As                            
Begin                            
--                            
Declare @nroDiasEntrega int                             
Declare @idLaboratorio int                            
--                        
Select distinct @idLaboratorio = ee.idestablecimiento                            
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                          
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                        
where idExamenAgrupado = @idExamenAgrupado              
                          
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado                         
from ExamenEstablecimiento ee                            
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                            
where idEstablecimiento =  @idLaboratorio                            
and idExamenAgrupado =   @idExamenAgrupado                       
--                    
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                   
--    
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10),
  
 FechaVerificacion varchar(10))    
--      
if @idExamenAgrupado = 11                
Begin                
--      
set @nroDiasEntrega = 25     
--        
-- Select * from establecimiento where nombre like '%micobact%'      
-- Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)        
Select distinct idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)        
--    
Insert into @tbl_001    
 select      
   o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from     
 Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden       
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11     
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                  
 and ex.idExamenAgrupado = @idExamenAgrupado                            
 and oe.idusuarioAgregaExamen not in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991,983,24020))                            
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                            
 union all                            
 select  --ex.idExamenAgrupado,                            
   o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,               
   Month(convert(varchar(10),oe.fechavalidado,103)),                 
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                            
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion     
 from     
 Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                           
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                         
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                       
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario         
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11       
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                                          
 and oe.idusuarioAgregaExamen in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991,983,24020))                            
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                            
 Union All       
 select       
    o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,               
   Month(convert(varchar(10),oe.fechavalidado,103)),                        
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,       
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno ,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion             
 from     
 Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                           
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod               
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                       
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                 
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento      
 left  join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11       
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)      
 and ex.idExamenAgrupado = @idExamenAgrupado      
 and oe.idusuarioAgregaExamen is null      
 and oe.fechaAgregaExamen is null      
 and oe.estado > 0       
--    
Insert into @Indicador                            
select                             
(select Count(1)                            
from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                  
where                             
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                            
and o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado),      
o.Mes,                            
o.Anio,                            
o.iMes,                            
sum(o.Oportuno)                            
from @tbl_001 o                            
where Oportuno is not null and Oportuno > 0                            
Group by o.iMes,o.Anio, o.Mes                        
order by o.iMes                  
--    
End                
else     
if @idExamenAgrupado = 13                
Begin                
--    
Insert into @tbl_001    
 select o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from     
 Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden             
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                  
 and ex.idExamenAgrupado = @idExamenAgrupado                                   
 and oe.idExamenMetodo = 556                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (996, 24021))                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 996, 24021))      
 union all     
 select o.codigoOrden,    
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                            
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from  Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden              
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where    
 oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idExamenMetodo = 556                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991, 996, 24021))     
 union all     
 select o.codigoOrden,    
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,           
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                            
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
  from Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                               
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
  where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamenMetodo = 556                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null                    
 and oe.estado > 0                
--    
Insert into @Indicador                            
select                             
(select Count(1)                            
from OrdenExamen oe (nolock)                            
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                             
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                            
and o.iMes = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado                        
and oe.idExamenMetodo = 556 and oe.estado > 0                
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)),    
o.Mes,                            
o.Anio,                            
o.iMes,                            
sum(o.Oportuno)                            
from @tbl_001 O                            
where Oportuno is not null and Oportuno > 0       
Group by o.Mes,o.Anio,o.iMes                        
order by o.iMes                  
--                
End                
else              
If @idExamenAgrupado = 14   --CD4/CD8             
Begin              
--               
Insert into @tbl_001    
select o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from  Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                           
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                     
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                                
 and oe.idExamenMetodo = 550                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996, 24021))                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991, 996, 24021))               
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion                          
union all    
 select o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from  Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                           
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                     
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
          
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idExamenMetodo = 550                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 996, 24021))    
  Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion      
union all    
 select o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from  Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                           
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                             
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                     
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamenMetodo = 550                
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null                    
 and oe.estado > 0                 
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion            
--    
Insert into @Indicador                            
select                             
(select Count(1)                            
from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                  
where                             
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and   o.iMes   = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado                        
and oe.idExamenMetodo = 550 and oe.estado > 0                
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))),                            
o.Mes,                            
o.Anio,                            
o.iMes,                            
sum(o.Oportuno)                            
from @tbl_001 o                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes,o.Anio, o.iMes                        
order by o.iMes                  
--              
End              
else              
If @idExamenAgrupado = 17    --  select * from examenagrupado         
Begin                
declare @idExamen uniqueidentifier       
set @nroDiasEntrega = 5;              
set @idLaboratorio = 995;                      
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'              
           
Insert into @Indicador                            
select                             
(select Count(1)                            
from Orden o1 (nolock)               
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.estado > 0  --and o1.estado > 1              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
--and ex.idExamenAgrupado = @idExamenAgrupado                   
and oe.idExamen = @idExamen              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            
sum(o.Oportuno)                            
from (                            
    select  --ex.idExamenAgrupado,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3          
 where oe.estatusE = 11   
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                            
 --and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 995,24023))   
 --group by oe.fechavalidado,omr.fechaRecepcion  
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                            
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 --and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 995,24023))            
 --group by oe.fechavalidado,omr.fechaRecepcion,oe.fechaAgregaExamen  
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                  
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 --and ex.idExamenAgrupado = @idExamenAgrupado                            
 and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null     
 --group by oe.fechavalidado,omr.fechaRecepcion  
) O                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes                            
--                 
End              
else          
if @idExamenAgrupado = 19          
Begin          
--           
set @nroDiasEntrega = 2          
set @idLaboratorio = 995          
--            
Insert into @Indicador                          
select                           
(select Count(1)                    
from OrdenExamen oe (nolock)               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                          
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and                      
  oe.estatusE = 11                          
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                       
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))              
),                          
o.Mes2,                          
o.Anio,                          
o.Mes,                          
sum(o.Oportuno)                          
from (                          
     select o.codigoOrden,                         
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                     
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno              
  from Orden o (nolock)              
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                 
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen               
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
  where oe.estatusE = 11               
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
  and ex.idExamenAgrupado = 19                          
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995,24023))                
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))               
) o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes                          
--                
End          
else          
if @idExamenAgrupado = 21          
Begin          
--           
set @nroDiasEntrega = 20 --        
set @idLaboratorio = 23927          
-- Select * from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)        
Select idUsuario into #Usuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)        
--        
Insert into @tbl_001    
select o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from     
 Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden             
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11               
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
  and ex.idExamenAgrupado = 21          
--    
Insert into @Indicador                          
select                           
(select Count(1)                    
from OrdenExamen oe (nolock)               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
  inner join #Usuario u on oe.idUsuarioValidado = u.idUsuario        
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                          
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))           
 and  oe.estatusE = 11                                        
 and  ex.idExamenAgrupado = @idExamenAgrupado                       
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)         
),                          
o.Mes,                            
o.Anio,                            
o.iMes,                            
sum(o.Oportuno)                            
from @tbl_001 O                            
where Oportuno is not null and Oportuno > 0       
Group by o.Mes,o.Anio,o.iMes                        
order by o.iMes                              
--                
End          
else      
if @idExamenAgrupado = 22          
Begin          
--           
set @nroDiasEntrega = 15 --        
set @idLaboratorio = 23927          
--            
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)        
--        
       
Insert into @tbl_001    
select o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion    
 from     
 Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden             
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento     
 where oe.estatusE = 11               
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)              
  and ex.idExamenAgrupado = 22      
--    
Insert into @Indicador                          
select                           
(select Count(1)                    
from OrdenExamen oe (nolock)               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen          
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario        
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                          
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))           
 and  oe.estatusE = 11                                        
 and  ex.idExamenAgrupado = @idExamenAgrupado                       
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)         
),                          
o.Mes,                            
o.Anio,                            
o.iMes,                            
sum(o.Oportuno)                            
from @tbl_001 O                            
where Oportuno is not null and Oportuno > 0       
Group by o.Mes,o.Anio,o.iMes                        
order by o.iMes                         
--                
End          
else      
If @idExamenAgrupado = 23    --  select * from examen where nombre like '%monke%' 

/*
Update Examen set idExamenAgrupado = 23 where idExamen in  ('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66')
select * from establecimiento where nombre like '%inmuno%'   
--Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 24023
select *                         
from Orden o1 (nolock)             
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
oe.estatusE = 11                          
and oe.estado > 0 
and oe.idExamen = '45561D2F-AA2D-4CAA-BF4A-DB68DBD9F840'                  
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio
*/
Begin 
print @idExamenAgrupado
set @nroDiasEntrega = 2;            
set @idLaboratorio = 24023;                    
set  @idExamen = '45561D2F-AA2D-4CAA-BF4A-DB68DBD9F840'            
         
Insert into @Indicador                          
select                           
(select Count(1)                          
from Orden o1 (nolock)             
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0  --and o1.estado > 1            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                 
--and oe.idExamen = @idExamen            
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                          
o.Mes2,                          
o.Anio,                          
o.Mes,                          
sum(o.Oportuno)                          
from (                          
    select  --ex.idExamenAgrupado,                         
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                          
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3        
 where oe.estatusE = 11 
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 --and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991,24023)) 
 --group by oe.fechavalidado,omr.fechaRecepcion
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                          
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                          
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 --and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991,24023))          
 --group by oe.fechavalidado,omr.fechaRecepcion,oe.fechaAgregaExamen
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                
 from OrdenExamen oe (nolock)                        
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                              
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 where oe.estatusE = 11 
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 --and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null   
 --group by oe.fechavalidado,omr.fechaRecepcion
) O                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes                          
--               
End            

if @idExamenAgrupado in (5,6)      
Begin               
PRINT '022'      
--             
Insert into @tbl_001    
select  --ex.idExamenAgrupado,                            
    o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)),            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end,    
   UbigeoEstablecimientoOrigen.Establecimiento,    
   UbigeoEstablecimientoEnvio.Establecimiento,    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103),    
   convert(varchar(10),oe.fechavalidado,103)    
 from Orden(nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                        
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden       
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3          
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                              
 where oe.estatusE = 11    
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                         
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 983,24020))                            
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion ,omr.fechaRecepcion ,oe.fechaAgregaExamen                     
 union all                            
 select  o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,      
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103),    
   convert(varchar(10),oe.fechavalidado,103)    
 from Orden(nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                        
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden       
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                               
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (983,24020))                        
 and oe.idusuarioAgregaExamen in (Select idUsuario from UsuarioEstablecimiento  (nolock) where idEstablecimiento in (991,983,24020))                            
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento ,mc.codificacion  ,omr.fechaRecepcion ,oe.fechaAgregaExamen                        
 union all    
 select  o.codigoOrden,    
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,            
   Month(convert(varchar(10),oe.fechavalidado,103)),    
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,    
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',    
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',    
   mc.codificacion codigoMuestra,    
   convert(varchar(10),oe.fechaAgregaExamen,103),    
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,    
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion                  
 from  Orden (nolock) o     
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden    
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden       
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                        
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento      
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                               
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                            
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null                            
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103),  
 UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion,omr.fechaRecepcion,oe.fechaAgregaExamen    
--    
Insert into @Indicador                            
select     
(select Count(1)                            
from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
     o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and  o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.estado > 0                
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado                   
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020))),                            
o.Mes,                            
o.Anio,                          o.iMes,                          
sum(o.Oportuno)                            
from @tbl_001 o    
where Oportuno is not null and Oportuno > 0                            
Group by o.iMes,o.Anio, o.Mes                         
order by o.iMes                            
--                 
End    
--              
Select distinct idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                     
from @Indicador      
--    
select * from @tbl_001 order by Anio,iMes    
--    
End 

DECLARE @DateStart    DATETIME
DECLARE @DateEnd    DATETIME
SET @DateStart    = '2023-01-01 08:00:00'
SET @DateEnd    = '2023-01-10 09:00:00'
-- La consulta SQL devuelve la diferencia en segundos : 3600 segundos
SELECT DATEDIFF(SECOND, @DateStart, @DateEnd) AS [Diferencia en segundos]
-- La consulta SQL devuelve la diferencia en minutos : 60 minutos
SELECT DATEDIFF(MINUTE, @DateStart, @DateEnd) AS [Diferencia en Minutos]
-- La consulta SQL devuelve la diferencia en horas : 1 hora
SELECT DATEDIFF(HOUR, @DateStart, @DateEnd)  AS [Diferencia en Horas]

sp_helptext DiasLaborales
select DATEPART(dw,getdate()+3) ,getdate()+3
select datename(dw,getdate()+3) ,getdate()+3
select dbo.DiasLaborales(CONVERT(DATE,getdate()), CONVERT(DATE,getdate() + 4))
/*********************************************************************************************      
Descripcion: Función que retorna el numero de días laborales (L-V) que existe entre dos fecha  
    sin días feriado calendario.      
Creado por: Marcos Mejia Suazo      
Fecha Creacion: 23/02/2018      
*********************************************************************************************/   
ALTER FUNCTION [dbo].[DiasLaborales]   
 (@FechaInicial datetime,   
  @FechaFinal   datetime )   
RETURNS INT   
AS   
BEGIN   
  
DECLARE @varfecha DATETIME   
DECLARE @diaslaborales int  
Declare @minutos int
  
SET @varfecha = @FechaInicial   
SET @diaslaborales = 0   
  
WHILE (@fechafinal > @varfecha)   
BEGIN   
 IF (DATEPART(dw,@varfecha) NOT IN (6,7)) and @varfecha not in (SELECT Fecha FROM Feriado)  
 BEGIN   
  SET @diaslaborales = @diaslaborales +1  
 END  
 SET @varfecha = @varfecha + 1   
END   
RETURN @diaslaborales   
END   
  
  06 V
  
  07
  08
  
  09
  10
  
  pNLS_OportunidadResultadoLabINS '01/01/2022','31/12/2022',23
/*********************************************************************************************      
Descripcion: Función que retorna el numero de días laborales (L-V) que existe entre dos fecha  
    sin días feriado calendario.      
Creado por: Juan Muga     
Fecha Creacion: 23/02/2018      
*********************************************************************************************/   
CREATE FUNCTION [dbo].[HorasLaborales]   
 (@FechaInicial datetime,   
  @FechaFinal   datetime )   
RETURNS INT   
AS   
BEGIN   


select 
dbo.DiasLaborales(
CONVERT(DATE,getdate()), CONVERT(DATE,getdate() + 4)),
CONVERT(DATE,getdate()), CONVERT(DATE,getdate() + 4)

declare @FechaInicial datetime,@FechaFinal   datetime

set @FechaInicial = getdate()
set @FechaFinal   = getdate() + 4 

DECLARE @varfecha DATETIME   
DECLARE @diaslaborales int   
  
SET @varfecha = @FechaInicial   
SET @diaslaborales = 0   
declare @i int = 0  
WHILE (@fechafinal >= @varfecha)   
BEGIN   
 IF (DATEPART(dw,@varfecha) NOT IN (6,7)) and @varfecha not in (SELECT Fecha FROM Feriado)  
 BEGIN   
	print @varfecha
	SET @diaslaborales = @diaslaborales + 1 
 END    
	set @i = @i + 1
 SET @varfecha = @varfecha + 1   
 print @i
 print @varfecha
END   
SELECT @FechaInicial,@FechaFinal,@diaslaborales   







/*          
sp_helptext pNLS_OportunidadResultadoLabINS        
select * from examenagrupado        
select* from examen where  idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'        
select * from examen where idExamenAgrupado = 11        
Update Examen set idExamenAgrupado = 11 where idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'        
Update Examen set idExamenAgrupado = null where idExamenAgrupado = 11        
select * from ordenExamen where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'        
---------        
select * from menu where idMenu = 59          
select * from menu where idMenu = 63          
select * from menu where idMenuPadre = 63          
select * from examen where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'          
select * from examenagrupado           
Select * from ordenexamen where idExamenAgrupado = 21          
select * from establecimiento where nombre like '%TRANSMISIÓN%'          
Update Examen set idExamenAgrupado = 22 where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'          
Update Menu set nombre = 'VIH2' where idMenu = 63          
insert into ExamenAgrupado select 22,'Inmunofluorescencia para Ac de VIH 1', 1,null          
insert into menu select 116,'Inmunofluorescencia para Ac de VIH 1',null,'/Indicador/index/22',63,54,1,getdate(),72,null,null,null          
--          
select * from usuario where idUsuario in (72,190,1806,2256)          
drop table #UsuarioInmuno          
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado = 1          
Select * from UsuarioEstablecimiento (nolock) where idUsuario = 190 and idEstablecimiento= 23927 in (72,190,1806,2256) idEstablecimiento in(996,23927) and estado = 1          
select       *          
from OrdenExamen oe (nolock)                 
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario          
where  oe.estatusE = 11                                          
 and  ex.idExamenAgrupado = 22                         
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)          
    
Modificado por: Jose Chavez          
Cambio: Se agrega nuevo " if @idExamenAgrupado = 21 " para el examen INMUNOBLOT DE VIH          
Cambio: Se agrega nuevo " if @idExamenAgrupado = 22 " para el examen Inmunofluorescencia DE VIH          
          
exec pNLS_OportunidadResultadoLabINS '01/01/2022','31/12/2022',23                      
--revisar el count(1) no sirve para todos...                   
--5A4A5684-6FF5-48BC-AD05-79C12B66490D                  
--select * from examenagrupado                  
--select * from examen where idExamenAgrupado = 17            
*/          
CREATE Procedure pNLS_OportunidadResultadoLabINS                              
@fechaini datetime,                              
@fechafin datetime,                              
@idExamenAgrupado int                             
As                              
Begin                              
--                              
Declare @nroDiasEntrega int                               
Declare @idLaboratorio int                              
--                          
Select distinct @idLaboratorio = ee.idestablecimiento                              
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                            
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                          
where idExamenAgrupado = @idExamenAgrupado                
                            
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado                           
from ExamenEstablecimiento ee                              
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                              
where idEstablecimiento =  @idLaboratorio                              
and idExamenAgrupado =   @idExamenAgrupado                        
--                      
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                     
--      
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10)
,  
    
 FechaVerificacion varchar(10))      
--        
if @idExamenAgrupado = 11                  
Begin                  
--        
set @nroDiasEntrega = 25       
--          
-- Select * from establecimiento where nombre like '%micobact%'        
-- Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)          
Select distinct idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)          
--      
Insert into @tbl_001      
 select        
   o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from       
 Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden         
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                          
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario         
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11       
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                              
 and oe.idusuarioAgregaExamen not in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991,983,24020))                              
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                              
 union all            
 select  --ex.idExamenAgrupado,                              
   o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                 
   Month(convert(varchar(10),oe.fechavalidado,103)),                   
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                              
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion       
 from       
 Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                             
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                  
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                    
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                         
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario           
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11         
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                                            
 and oe.idusuarioAgregaExamen in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991,983,24020))                              
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                              
 Union All         
 select         
    o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                 
   Month(convert(varchar(10),oe.fechavalidado,103)),                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,         
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno ,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion               
 from       
 Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                             
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                     
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                 
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                         
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento        
 left  join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11         
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)        
 and ex.idExamenAgrupado = @idExamenAgrupado        
 and oe.idusuarioAgregaExamen is null        
 and oe.fechaAgregaExamen is null        
 and oe.estado > 0         
--      
Insert into @Indicador                              
select                               
(select Count(1)                              
from OrdenExamen oe (nolock)                              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                    
where                               
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                              
and o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                              
and oe.estatusE = 11                              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
and ex.idExamenAgrupado = @idExamenAgrupado),        
o.Mes,                              
o.Anio,                              
o.iMes,                              
sum(o.Oportuno)                              
from @tbl_001 o                              
where Oportuno is not null and Oportuno > 0                              
Group by o.iMes,o.Anio, o.Mes                          
order by o.iMes                    
--      
End                  
else       
if @idExamenAgrupado = 13                  
Begin                  
--      
Insert into @tbl_001      
 select o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from       
 Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden               
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                    
 and ex.idExamenAgrupado = @idExamenAgrupado                                     
 and oe.idExamenMetodo = 556                  
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (996, 24021))                          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 996, 24021))        
 union all       
 select o.codigoOrden,      
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                              
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from  Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                               
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where      
 oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                            
 and oe.idExamenMetodo = 556                  
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))                          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991, 996, 24021))       
 union all       
 select o.codigoOrden,      
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,             
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                              
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
  from Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden              
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                                 
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
  where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idExamenMetodo = 556                  
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)                          
 and oe.idusuarioAgregaExamen is null                              
 and oe.fechaAgregaExamen is null                      
 and oe.estado > 0                  
--      
Insert into @Indicador                              
select                               
(select Count(1)                              
from OrdenExamen oe (nolock)                              
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
where           
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                              
and o.iMes = Month(convert(varchar(10),oe.fechavalidado,103))                              
and oe.estatusE = 11                              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
and ex.idExamenAgrupado = @idExamenAgrupado                          
and oe.idExamenMetodo = 556 and oe.estado > 0                  
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)),      
o.Mes,                              
o.Anio,                              
o.iMes,                              
sum(o.Oportuno)                              
from @tbl_001 O                              
where Oportuno is not null and Oportuno > 0         
Group by o.Mes,o.Anio,o.iMes                          
order by o.iMes                    
--                  
End                  
else                
If @idExamenAgrupado = 14   --CD4/CD8               
Begin                
--                 
Insert into @tbl_001      
select o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from  Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                             
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                       
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                  
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                                  
 and oe.idExamenMetodo = 550                  
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996, 24021))                          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991, 996, 24021))                 
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnv
io.Establecimiento,mc.codificacion                            
union all      
 select o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from  Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                             
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                       
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                  
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
            
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                            
 and oe.idExamenMetodo = 550                  
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 996, 24021))      
  Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnv
io.Establecimiento,mc.codificacion        
union all      
 select o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from  Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                             
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                               
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                       
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                        
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                  
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idExamenMetodo = 550                  
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                          
 and oe.idusuarioAgregaExamen is null                              
 and oe.fechaAgregaExamen is null                      
 and oe.estado > 0                   
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvi
o.Establecimiento,mc.codificacion              
--      
Insert into @Indicador                              
select                               
(select Count(1)                              
from OrdenExamen oe (nolock)                              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                    
where                               
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                              
and   o.iMes   = Month(convert(varchar(10),oe.fechavalidado,103))                              
and oe.estatusE = 11                              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
and ex.idExamenAgrupado = @idExamenAgrupado                          
and oe.idExamenMetodo = 550 and oe.estado > 0                  
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))),                              
o.Mes,                              
o.Anio,                              
o.iMes,                              
sum(o.Oportuno)                              
from @tbl_001 o                              
where Oportuno is not null and Oportuno > 0                              
Group by o.Mes,o.Anio, o.iMes                          
order by o.iMes                    
--                
End                
else                
If @idExamenAgrupado = 17    --  select * from examenagrupado           
Begin                  
declare @idExamen uniqueidentifier         
set @nroDiasEntrega = 5;                
set @idLaboratorio = 995;                        
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'                
             
Insert into @Indicador                              
select                               
(select Count(1)                              
from Orden o1 (nolock)                 
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
where                               
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                              
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                              
and oe.estatusE = 11                              
and oe.estado > 0  --and o1.estado > 1                
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
--and ex.idExamenAgrupado = @idExamenAgrupado                     
and oe.idExamen = @idExamen                
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))),                              
o.Mes2,                              
o.Anio,                              
o.Mes,                              
sum(o.Oportuno)                              
from (                              
    select  --ex.idExamenAgrupado,                             
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                              
 from OrdenExamen oe (nolock)                              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3            
 where oe.estatusE = 11     
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                              
 --and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idExamen = @idExamen                
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 995,24023))     
 --group by oe.fechavalidado,omr.fechaRecepcion    
 union all                              
 select  --ex.idExamenAgrupado,                              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                              
 from OrdenExamen oe (nolock)                              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 --and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.idExamen = @idExamen                
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                          
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 995,24023))              
 --group by oe.fechavalidado,omr.fechaRecepcion,oe.fechaAgregaExamen    
 union all                              
 select  --ex.idExamenAgrupado,                              
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                              
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                              
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                              
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                    
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                  
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                  
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 --and ex.idExamenAgrupado = @idExamenAgrupado                              
 and oe.idExamen = @idExamen                
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                          
 and oe.idusuarioAgregaExamen is null                              
 and oe.fechaAgregaExamen is null       
 --group by oe.fechavalidado,omr.fechaRecepcion    
) O                              
where Oportuno is not null and Oportuno > 0                              
Group by o.Mes2,o.Anio, o.Mes                          
order by o.Mes                              
--                   
End                
else            
if @idExamenAgrupado = 19            
Begin            
--             
set @nroDiasEntrega = 2            
set @idLaboratorio = 995            
--              
Insert into @Indicador                            
select                             
(select Count(1)                      
from OrdenExamen oe (nolock)                 
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                            
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and                        
  oe.estatusE = 11                            
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                         
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))                
),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            
sum(o.Oportuno)                            
from (                            
     select o.codigoOrden,                           
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                       
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                
  from Orden o (nolock)                
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden                   
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                 
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
  where oe.estatusE = 11                 
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
  and ex.idExamenAgrupado = 19                            
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995,24023))                  
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))                 
) o                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes                            
--                  
End            
else            
if @idExamenAgrupado = 21            
Begin            
--             
set @nroDiasEntrega = 20 --          
set @idLaboratorio = 23927            
-- Select * from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)          
Select idUsuario into #Usuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)          
--          
Insert into @tbl_001      
select o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from       
 Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden               
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11                 
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
  and ex.idExamenAgrupado = 21            
--      
Insert into @Indicador                            
select                             
(select Count(1)                      
from OrdenExamen oe (nolock)                 
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
  inner join #Usuario u on oe.idUsuarioValidado = u.idUsuario          
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                            
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))             
 and  oe.estatusE = 11                                          
 and  ex.idExamenAgrupado = @idExamenAgrupado                         
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)           
),                            
o.Mes,                              
o.Anio,                              
o.iMes,                              
sum(o.Oportuno)                              
from @tbl_001 O                              
where Oportuno is not null and Oportuno > 0         
Group by o.Mes,o.Anio,o.iMes                          
order by o.iMes                                
--                  
End            
else        
if @idExamenAgrupado = 22            
Begin            
--             
set @nroDiasEntrega = 15 --          
set @idLaboratorio = 23927            
--              
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)          
--          
         
Insert into @tbl_001      
select o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion      
 from       
 Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden               
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                  
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento       
 where oe.estatusE = 11                 
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
  and ex.idExamenAgrupado = 22        
--      
Insert into @Indicador                            
select                             
(select Count(1)                      
from OrdenExamen oe (nolock)                 
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen            
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario          
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                            
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))             
 and  oe.estatusE = 11                                          
 and  ex.idExamenAgrupado = @idExamenAgrupado                         
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)           
),                            
o.Mes,                              
o.Anio,                              
o.iMes,                              
sum(o.Oportuno)                              
from @tbl_001 O                              
where Oportuno is not null and Oportuno > 0         
Group by o.Mes,o.Anio,o.iMes                          
order by o.iMes                           
--                  
End            
else        
If @idExamenAgrupado = 23    --  select * from examen where nombre like '%monke%'   
  
/*  
Update Examen set idExamenAgrupado = 23 where idExamen in  ('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66')  
select * from establecimiento where nombre like '%inmuno%'     
--Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = 24023  
select *                           
from Orden o1 (nolock)               
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
oe.estatusE = 11                            
and oe.estado > 0   
and oe.idExamen = '45561D2F-AA2D-4CAA-BF4A-DB68DBD9F840'                    
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio  
*/  
Begin   
print @idExamenAgrupado  
set @nroDiasEntrega = 2;              
set @idLaboratorio = 24023;                      
set  @idExamen = '45561D2F-AA2D-4CAA-BF4A-DB68DBD9F840'              
           
Insert into @Indicador                            
select                             
(select Count(1)                            
from Orden o1 (nolock)               
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
where                             
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                            
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                            
and oe.estatusE = 11                            
and oe.estado > 0  --and o1.estado > 1              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
and ex.idExamenAgrupado = @idExamenAgrupado                   
--and oe.idExamen = @idExamen              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                            
o.Mes2,                            
o.Anio,                            
o.Mes,                            
sum(o.Oportuno)                            
from (                            
    select  --ex.idExamenAgrupado,                           
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3          
 where oe.estatusE = 11   
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 --and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991,24023))   
 --group by oe.fechavalidado,omr.fechaRecepcion  
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                            
 from OrdenExamen oe (nolock)                            
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                            
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 --and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991,24023))            
 --group by oe.fechavalidado,omr.fechaRecepcion,oe.fechaAgregaExamen  
 union all                            
 select  --ex.idExamenAgrupado,                            
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                            
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                            
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                            
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                            
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno                  
 from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
 --inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                            
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                            
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                                
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                  
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                                
 where oe.estatusE = 11   
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                            
 and ex.idExamenAgrupado = @idExamenAgrupado                            
 --and oe.idExamen = @idExamen              
 and oe.estado > 0                
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                        
 and oe.idusuarioAgregaExamen is null                            
 and oe.fechaAgregaExamen is null     
 --group by oe.fechavalidado,omr.fechaRecepcion  
) O                            
where Oportuno is not null and Oportuno > 0                            
Group by o.Mes2,o.Anio, o.Mes                        
order by o.Mes                            
--                 
End              
  
if @idExamenAgrupado in (5,6)        
Begin                 
PRINT '022'        
--               
Insert into @tbl_001      
select  --ex.idExamenAgrupado,                              
    o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)),              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),                              
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end,      
   UbigeoEstablecimientoOrigen.Establecimiento,      
   UbigeoEstablecimientoEnvio.Establecimiento,      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103),      
   convert(varchar(10),oe.fechavalidado,103)      
 from Orden(nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden         
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3            
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                                
 where oe.estatusE = 11      
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                           
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                          
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 983,24020))                              
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,Ubi
geoEstablecimientoEnvio.Establecimiento,mc.codificacion ,omr.fechaRecepcion ,oe.fechaAgregaExamen                       
 union all                              
 select  o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,        
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103),      
   convert(varchar(10),oe.fechavalidado,103)      
 from Orden(nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden         
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                                 
 where oe.estatusE = 11       
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (983,24020))                          
 and oe.idusuarioAgregaExamen in (Select idUsuario from UsuarioEstablecimiento  (nolock) where idEstablecimiento in (991,983,24020))                              
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,
UbigeoEstablecimientoEnvio.Establecimiento ,mc.codificacion  ,omr.fechaRecepcion ,oe.fechaAgregaExamen                          
 union all      
 select  o.codigoOrden,      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,              
   Month(convert(varchar(10),oe.fechavalidado,103)),      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,      
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,      
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',      
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',      
   mc.codificacion codigoMuestra,      
   convert(varchar(10),oe.fechaAgregaExamen,103),      
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,      
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion                    
 from  Orden (nolock) o       
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                              
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                              
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                              
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden         
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                                  
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                    
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                          
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento        
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                                 
 where oe.estatusE = 11       
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
 and ex.idExamenAgrupado = @idExamenAgrupado                              
 and oe.estado > 0                  
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                          
 and oe.idusuarioAgregaExamen is null                              
 and oe.fechaAgregaExamen is null                              
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103),    
 UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion,omr.fechaRecepcion,oe.fechaAgregaExamen      
--      
Insert into @Indicador                              
select       
(select Count(1)                              
from OrdenExamen oe (nolock)                              
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                            
where                               
     o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                              
and  o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                              
and oe.estatusE = 11                              
and oe.estado > 0                  
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                              
and ex.idExamenAgrupado = @idExamenAgrupado                     
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020))),                              
o.Mes,                              
o.Anio,                          o.iMes,                            
sum(o.Oportuno)                              
from @tbl_001 o      
where Oportuno is not null and Oportuno > 0                              
Group by o.iMes,o.Anio, o.Mes                           
order by o.iMes                              
--                   
End      
--                
Select distinct idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo                       
from @Indicador        
--      
select * from @tbl_001 order by Anio,iMes      
--      
End 

/*Modificacion de los indicadores, se cambia el tiempo de emision de resultado*/
sp_helptext pNLS_OportunidadResultadoLabINS



/*      
sp_helptext pNLS_OportunidadResultadoLabINS    
select * from examenagrupado    
select* from examen where  idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'    
select * from examen where idExamenAgrupado = 11    
Update Examen set idExamenAgrupado = 11 where idExamen = 'CC6400F0-4EC0-44C8-A367-1D294D4595C9'    
Update Examen set idExamenAgrupado = null where idExamenAgrupado = 11    
select * from ordenExamen where idExamen = 'A3BA319C-9F9D-43AA-B9E1-64212012C8C6'    
---------    
select * from menu where idMenu = 59      
select * from menu where idMenu = 63      
select * from menu where idMenuPadre = 63      
select * from examen where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'      
select * from examenagrupado       
Select * from ordenexamen where idExamenAgrupado = 21      
select * from establecimiento where nombre like '%TRANSMISIÓN%'      
Update Examen set idExamenAgrupado = 22 where idExamen = '4ACA3C8C-4B96-40E7-A220-B548A99B8FDC'      
Update Menu set nombre = 'VIH2' where idMenu = 63      
insert into ExamenAgrupado select 22,'Inmunofluorescencia para Ac de VIH 1', 1,null      
insert into menu select 116,'Inmunofluorescencia para Ac de VIH 1',null,'/Indicador/index/22',63,54,1,getdate(),72,null,null,null      
--      
select * from usuario where idUsuario in (72,190,1806,2256)      
drop table #UsuarioInmuno      
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado = 1      
Select * from UsuarioEstablecimiento (nolock) where idUsuario = 190 and idEstablecimiento= 23927 in (72,190,1806,2256) idEstablecimiento in(996,23927) and estado = 1      
select       *      
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario      
where  oe.estatusE = 11                                      
 and  ex.idExamenAgrupado = 22                     
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)       
*/      
/*      
Modificado por: Jose Chavez      
Cambio: Se agrega nuevo " if @idExamenAgrupado = 21 " para el examen INMUNOBLOT DE VIH      
Cambio: Se agrega nuevo " if @idExamenAgrupado = 22 " para el examen Inmunofluorescencia DE VIH      
      
exec pNLS_OportunidadResultadoLabINS '01/01/2022','31/12/2022',6                   
revisar el count(1) no sirve para todos...               
5A4A5684-6FF5-48BC-AD05-79C12B66490D              
select * from examenagrupado              
select * from examen where idExamenAgrupado = 17        
*/      
CREATE Procedure pNLS_OportunidadResultadoLabINS                          
@fechaini datetime,                          
@fechafin datetime,                          
@idExamenAgrupado int                         
As                          
Begin                          
--                          
Declare @nroDiasEntrega int                           
Declare @idLaboratorio int                          
--                      
Select distinct @idLaboratorio = ee.idestablecimiento                          
from Examen ex inner join ExamenEstablecimiento ee on ex.idExamen = ee.idExamen                        
inner join Establecimiento e on ee.idEstablecimiento = e.idEstablecimiento and e.clasificacion = 'LAB INS'                      
where idExamenAgrupado = @idExamenAgrupado            
                        
select distinct Top 1  @nroDiasEntrega = diasEmisionResultado                       
from ExamenEstablecimiento ee                          
inner join Examen ex on ee.idExamen = ex.idExamen and ee.estado = 1 and ex.estado = 1                          
where idEstablecimiento =  @idLaboratorio                          
and idExamenAgrupado =   @idExamenAgrupado                     
--                  
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)                 
--  
Declare @tbl_001 Table (codigoOrden varchar(12), anio int, iMes int, Mes varchar(50),Oportuno int,EstablecimientoOrigen varchar(200),EstablecimientoEnvio varchar(200), codigoMuestra varchar(12),FechaAgregarExamen varchar(10),FechaRecepcionRom varchar(10),
 FechaVerificacion varchar(10))  
--    
if @idExamenAgrupado = 11              
Begin              
--    
set @nroDiasEntrega = 25   
--      
-- Select * from establecimiento where nombre like '%micobact%'    
-- Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)      
Select distinct idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020) and estado in(1,2,3)      
--  
Insert into @tbl_001  
 select    
   o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario     
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11   
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idusuarioAgregaExamen not in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991,983,24020))                          
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                          
 union all                          
 select  --ex.idExamenAgrupado,                          
   o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,             
   Month(convert(varchar(10),oe.fechavalidado,103)),                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion   
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden              
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                       
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oE.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                     
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario       
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                                        
 and oe.idusuarioAgregaExamen in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991,983,24020))                          
 --Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                          
 Union All     
 select     
    o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,             
   Month(convert(varchar(10),oe.fechavalidado,103)),                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,     
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento 'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion           
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                 
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                     
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario               
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento = UbigeoEstablecimientoOrigen.idestablecimiento    
 left  join establecimientoNominal UbigeoEstablecimientoEnvio on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11     
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)    
 and ex.idExamenAgrupado = @idExamenAgrupado    
 and oe.idusuarioAgregaExamen is null    
 and oe.fechaAgregaExamen is null    
 and oe.estado > 0     
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario                
where                           
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                          
and o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado),    
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.iMes,o.Anio, o.Mes                      
order by o.iMes                
--  
End              
else   
if @idExamenAgrupado = 13              
Begin              
--  
Insert into @tbl_001  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                
 and ex.idExamenAgrupado = @idExamenAgrupado                                 
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 996, 24021))    
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden            
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                           
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where  
 oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991, 996, 24021))   
 union all   
 select o.codigoOrden,  
  Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,         
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,                          
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
  from Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden          
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                             
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
  where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 556              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                  
 and oe.estado > 0              
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                           
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                          
and o.iMes = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                      
and oe.idExamenMetodo = 556 and oe.estado > 0              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento = @idLaboratorio)),                          
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                
--              
End              
else            
If @idExamenAgrupado = 14   --CD4/CD8           
Begin            
--             
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                              
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991, 996, 24021))             
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion                        
union all  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
    CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
        
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                        
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, 996, 24021))  
  Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion    
union all  
 select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno ,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                         
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                   
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                    
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                              
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamenMetodo = 550              
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(996, 24021))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                  
 and oe.estado > 0               
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion          
--  
Insert into @Indicador                          
select                           
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                
where                           
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and   o.iMes   = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                      
and oe.idExamenMetodo = 550 and oe.estado > 0              
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (996, 24021))),                          
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 o                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes,o.Anio, o.iMes                      
order by o.iMes                
--            
End            
else            
If @idExamenAgrupado = 17    --        
Begin              
declare @idExamen uniqueidentifier     
set @nroDiasEntrega = 5;            
set @idLaboratorio = 995;                    
set  @idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'            
         
Insert into @Indicador                          
select                           
(select Count(1)                          
from Orden o1 (nolock)             
 inner join OrdenExamen oe (nolock) on o1.idOrden = oe.idOrden                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and   o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0 -- and o1.estado > 1            
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
--and ex.idExamenAgrupado = @idExamenAgrupado                 
and oe.idExamen = @idExamen            
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)),                          
o.Mes2,                          
o.Anio,                          
o.Mes,                          
sum(o.Oportuno)                          
from (                          
    select  --ex.idExamenAgrupado,                         
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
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
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, @idLaboratorio))                                
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen  in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (991, @idLaboratorio))                                      
 union all                          
 select  --ex.idExamenAgrupado,                          
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                          
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                          
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                          
   --CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then COUNT(oe.idOrdenExamen) else 0 end Oportuno                          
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
 where oe.estatusE = 11 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 --and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.idExamen = @idExamen            
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento = @idLaboratorio)                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                                    
) O                          
where Oportuno is not null and Oportuno > 0                          
Group by o.Mes2,o.Anio, o.Mes                      
order by o.Mes                          
--               
End            
else        
if @idExamenAgrupado = 19        
Begin        
--         
set @nroDiasEntrega = 2        
set @idLaboratorio = 995        
--          
Insert into @Indicador                        
select                         
(select Count(1)                  
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
where                         
     o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                        
 and o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))   and                    
  oe.estatusE = 11                        
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                     
 and ex.idExamenAgrupado = @idExamenAgrupado                    
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in (995,24023))            
),                        
o.Mes2,                        
o.Anio,                        
o.Mes,                        
sum(o.Oportuno)                        
from (                        
     select o.codigoOrden,                       
     Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                        
     Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                        
     DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                                   
     CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno            
  from Orden o (nolock)            
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden               
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen             
  inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                        
  inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                        
  inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                            
  inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                            
  and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                            
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                              
  and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                            
  where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 19                        
  and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento with(nolock) where idEstablecimiento in (995,24023))              
  Group by o.codigoOrden,oe.fechavalidado,o.fechaRecepcionRomINS,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103)))             
) o                        
where Oportuno is not null and Oportuno > 0                        
Group by o.Mes2,o.Anio, o.Mes                    
order by o.Mes                        
--              
End        
else        
if @idExamenAgrupado = 21        
Begin        
--         
set @nroDiasEntrega = 20 --      
set @idLaboratorio = 23927        
-- Select * from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)      
Select idUsuario into #Usuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)      
--      
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 21        
--  
Insert into @Indicador                        
select                         
(select Count(1)                  
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
  inner join #Usuario u on oe.idUsuarioValidado = u.idUsuario      
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                        
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))         
 and  oe.estatusE = 11                                      
 and  ex.idExamenAgrupado = @idExamenAgrupado                     
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)       
),                        
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                            
--              
End        
else    
if @idExamenAgrupado = 22        
Begin        
--         
set @nroDiasEntrega = 15 --      
set @idLaboratorio = 23927        
--          
Select idUsuario into #UsuarioInmuno from UsuarioEstablecimiento (nolock) where idEstablecimiento in(996,23927) and estado in(1,2,3)      
--      
     
Insert into @tbl_001  
select o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion  
 from   
 Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden           
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                            
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden=oE.idOrden                              
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento   
 where oe.estatusE = 11             
  and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
  and ex.idExamenAgrupado = 22    
--  
Insert into @Indicador                        
select                         
(select Count(1)                  
from OrdenExamen oe (nolock)             
  inner join examen ex (nolock) on oe.idExamen = ex.idExamen        
  inner join #UsuarioInmuno u on oe.idUsuarioValidado = u.idUsuario      
where o.Anio  = Year(convert(varchar(10),oe.fechavalidado,103))                        
 and  o.Mes   = Month(convert(varchar(10),oe.fechavalidado,103))         
 and  oe.estatusE = 11                                      
 and  ex.idExamenAgrupado = @idExamenAgrupado                     
 and  oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)       
),                        
o.Mes,                          
o.Anio,                          
o.iMes,                          
sum(o.Oportuno)                          
from @tbl_001 O                          
where Oportuno is not null and Oportuno > 0     
Group by o.Mes,o.Anio,o.iMes                      
order by o.iMes                       
--              
End        
else    
if @idExamenAgrupado in (5,6)    
Begin             
PRINT '022'    
--           
Insert into @tbl_001  
select  --ex.idExamenAgrupado,                          
    o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)),          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),                          
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end,  
   UbigeoEstablecimientoOrigen.Establecimiento,  
   UbigeoEstablecimientoEnvio.Establecimiento,  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103),  
   convert(varchar(10),oe.fechavalidado,103)  
 from Orden(nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3        
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                            
 where oe.estatusE = 11  
 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)                       
 and ex.idExamenAgrupado = @idExamenAgrupado                      
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                      
 and oe.idusuarioAgregaExamen not in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(991, 983,24020))                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion ,omr.fechaRecepcion ,oe.fechaAgregaExamen                   
 union all                          
 select  o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,    
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),oe.fechaAgregaExamen,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103),  
   convert(varchar(10),oe.fechavalidado,103)  
 from Orden(nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3   
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                             
 where oe.estatusE = 11   
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                  
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (983,24020))                      
 and oe.idusuarioAgregaExamen in (Select idUsuario from UsuarioEstablecimiento  (nolock) where idEstablecimiento in (991,983,24020))                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103),                     UbigeoEstablecimientoOrigen.Establecimiento,
UbigeoEstablecimientoEnvio.Establecimiento ,mc.codificacion  ,omr.fechaRecepcion ,oe.fechaAgregaExamen                      
 union all  
 select  o.codigoOrden,  
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,          
   Month(convert(varchar(10),oe.fechavalidado,103)),  
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes,  
   CASE WHEN dbo.DiasLaborales(convert(varchar(10),omr.fechaRecepcion,103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno,  
   UbigeoEstablecimientoOrigen.Establecimiento 'EstablecimientoOrigen',  
   UbigeoEstablecimientoEnvio.Establecimiento  'EstablecimientoEnvio',  
   mc.codificacion codigoMuestra,  
   convert(varchar(10),oe.fechaAgregaExamen,103),  
   convert(varchar(10),omr.fechaRecepcion,103) FechaRecepcionRom,  
   convert(varchar(10),oe.fechavalidado,103) FechaVerificacion                
 from  Orden (nolock) o   
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden  
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                          
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                          
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                          
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                        
 inner join MuestraCodificacion mc (nolock) on om.idMuestraCod = mc.idMuestraCod                      
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oe.idOrden     
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                              
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                                
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                      
 inner join establecimientoNominal UbigeoEstablecimientoOrigen on o.idestablecimiento      = UbigeoEstablecimientoOrigen.idestablecimiento    
 left join  establecimientoNominal UbigeoEstablecimientoEnvio  on o.idestablecimientoEnvio = UbigeoEstablecimientoEnvio.idestablecimiento                             
 where oe.estatusE = 11   
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
 and ex.idExamenAgrupado = @idExamenAgrupado                          
 and oe.estado > 0              
 and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento where idEstablecimiento in(983,24020))                      
 and oe.idusuarioAgregaExamen is null                          
 and oe.fechaAgregaExamen is null                          
 Group by o.codigoOrden,ex.idExamenAgrupado,oe.fechavalidado , omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103),                     UbigeoEstablecimientoOrigen.Establecimiento,UbigeoEstablecimientoEnvio.Establecimiento,mc.codificacion,omr.fechaRecepcion,oe.fechaAgregaExamen  
--  
Insert into @Indicador                          
select   
(select Count(1)                          
from OrdenExamen oe (nolock)                          
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                        
where                           
     o.Anio = Year(convert(varchar(10),oe.fechavalidado,103))                          
and  o.iMes  = Month(convert(varchar(10),oe.fechavalidado,103))                          
and oe.estatusE = 11                          
and oe.estado > 0              
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                          
and ex.idExamenAgrupado = @idExamenAgrupado                 
and oe.idUsuarioValidado in (Select idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(983,24020))),                          
o.Mes,                          
o.Anio,                          o.iMes,                        
sum(o.Oportuno)                          
from @tbl_001 o  
where Oportuno is not null and Oportuno > 0                          
Group by o.iMes,o.Anio, o.Mes                       
order by o.iMes                          
--               
End  
--            
Select 
distinct 
idIndicador,
Total,Anio,Mes,NroOportuno,
Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,
@nroDiasEntrega tiempoCatalogo                   
from @Indicador    
--  
select * from @tbl_001 order by Anio,iMes  
--  
--
End  



