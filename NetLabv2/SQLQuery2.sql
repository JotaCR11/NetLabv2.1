

recepcion y validacion

 UPDATE OrdenMuestraRecepcion                 
   SET  fechaRecepcionP     =  getdate()-7,        
  horaRecepcionP      =  getdate()-7,                
  idUsuarioRecepcionP = 1957,       
  conformeP           = 1,       
  fechaValidarMuestra =  getdate()-7,      
  idUsuarioValidarMuestra = 1957,      
  estatusP            = 6,        
  secuenObtencion     = null         
  WHERE idOrdenMuestraRecepcion in
  (
'13038F19-3EB8-4811-9832-3F045FD8D5AD',
'24C1BE17-5988-4F3F-A02A-835246428415',
'043A36E2-00A4-4A39-B04E-4C6E6E8BE8DF',
'CD66A467-35E5-4728-BC8F-F8110A164556',
'88601B7D-2D48-4815-A750-4B2BB6A2EFDD'
  )

  --5129
  select * from usuario where login = 'plope'
  select getdate()-8
  select * from orden where idorden = '39D42B16-191D-42B1-93A7-E9568AC8475D'
[1:14 p. m., 8/3/2021] Priscila: Xfis con fecha del 03/03/2021
[1:15 p. m., 8/3/2021] Priscila: Recepción, validación y resultados con mi usuario: plope (todos negativos)
[1:15 p. m., 8/3/2021] Priscila: Verificación (usuario) nancy rojas fecha 03/03/2021

select oe.* from OrdenExamen oe
inner join OrdenMuestra om on oe.idOrden = om.idOrden
inner join OrdenMaterial omt on oe.idOrdenExamen = omt.idOrdenExamen
inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
where mc.codificacion in ('13972AANLK','13972AANLL','07633ABDBC','03853AABKP','06212AACOE')and idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'

select * from OrdenMuestraRecepcion 
where idOrdenMaterial in(
'16FEDC6D-88D4-433B-A122-27CA817A3BC4',
'7727D81A-057C-4043-8E0F-217B15E8D2EF',
'839CA6DE-2C89-4B4D-BFCC-032307217EC2',
'50DCC21B-F4A1-44E7-B72E-541620DC4091',
'D774D904-8FFF-4A1D-97A8-A9ECD4927B3F')

select * from examen where idexamen in (
'C1662945-7E68-46D3-BD1E-CC5BF7DAC46B',
'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8')

select * from ExamenMetodo where idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'


'Negativos'
  select * from 
  ordenexamen  oe 
  inner join OrdenMuestra om on oe.idOrden = om.idOrden
  inner join muestracodificacion mc on om.idMuestraCod = mc.idMuestraCod
  where codificacion in ('08720AAAMO','20414AAAAD','05999AAACY','01704AACAB','09054AABHV','09054AABHW')

select * from ordenexamen where estatusE = 11 and idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
select * from OrdenMaterial where idOrdenExamen = '15243B06-AEBC-41FE-8044-00362347DBD2'
select * from OrdenMuestraRecepcion where idOrdenMaterial = '974A1E12-1E18-43A0-A281-51EBCEB81B97'
select * from OrdenResultadoAnalito where idOrdenExamen = '0C22B0B8-1C8D-45C9-AB92-002B7FD21A7B'

select GETDATE() -9

 UPDATE OrdenExamen      
SET  fechaValidado = GETDATE() -9
WHERE idOrdenExamen in (
'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
'8A800FFD-CB10-470A-B357-BF79955A4915',
'2AF84B8A-A325-4F51-A728-E459426FDDDF',
'997012AD-4795-4305-A203-9305A3FE69F4',
'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')  
 
UPDATE OrdenExamen      
SET idUsuarioValidado = 1958,fechaValidado = GETDATE(),motivoNoConforme = null,conforme = 1,validado = 1,estatusE=11  ,  idExamenMetodo = 588,
ingresado = 1,fechaIngreso =  getdate()-8,idUsuarioIngreso=1957
WHERE idOrdenExamen in (
'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
'8A800FFD-CB10-470A-B357-BF79955A4915',
'2AF84B8A-A325-4F51-A728-E459426FDDDF',
'997012AD-4795-4305-A203-9305A3FE69F4',
'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')   
 
Update OrdenResultadoAnalito set 
convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"checkbox"}]'
where idOrdenResultadoAnalito = 'CB7D595D-D31B-4D26-BF87-A665B8288A13'

Update OrdenResultadoAnalito set 
convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"checkbox"}]'
where idOrdenResultadoAnalito = 'E275B17F-A07F-4F25-927B-F0CCF271485A'

Update OrdenResultadoAnalito set 
convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"checkbox"}]'
where idOrdenResultadoAnalito = '3AF2FAE2-6509-447B-AC4D-0191C93ED5D2'

Update OrdenResultadoAnalito set 
convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"checkbox"}]'
where idOrdenResultadoAnalito = '04E185EA-578F-48AA-B982-11EEF5EF7F7A'

Update OrdenResultadoAnalito set 
convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"checkbox"}]'
where idOrdenResultadoAnalito = '466CE300-9571-4FCB-AB7D-4437D8FFCC5A'

select Lower(idOrdenResultadoAnalito) idOrdenResultadoAnalito ,lower(idOrdenExamen)  idOrdenExamen,
idOrdenResultadoAnalito, idOrdenExamen
from OrdenResultadoAnalito where idOrdenExamen  in (
'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
'8A800FFD-CB10-470A-B357-BF79955A4915',
'2AF84B8A-A325-4F51-A728-E459426FDDDF',
'997012AD-4795-4305-A203-9305A3FE69F4',
'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')


select * from OrdenExamen where idOrdenExamen  in (
'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
'8A800FFD-CB10-470A-B357-BF79955A4915',
'2AF84B8A-A325-4F51-A728-E459426FDDDF',
'997012AD-4795-4305-A203-9305A3FE69F4',
'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')



select * from establecimiento where idEstablecimiento = 995
--

Declare
@fechaini datetime,                      
@fechafin datetime,                      
@idExamenAgrupado int ,
@nroDiasEntrega int
--
set @nroDiasEntrega= 2
set @fechaini = '01/06/2022'
set @fechafin = '22/09/2022'
set @idExamenAgrupado = 19
--
--
Select distinct idUsuario into #UsuarioPanel from UsuarioEstablecimiento (nolock) where idEstablecimiento in(995,24023) and estado in(1,2,3)  
--
Declare @Indicador Table (idIndicador int identity(1,1),Total int,  Mes varchar(100), Anio int, NroMes int, NroOportuno int)             
---
Insert into @Indicador                      
select                       
(select Count(1)                      
from OrdenExamen oe (nolock)                      
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen    
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario            
where                       
    o.Anio = Year (convert(varchar(10),oe.fechavalidado,103))                      
and o.Mes  = Month(convert(varchar(10),oe.fechavalidado,103))                      
and oe.estatusE = 11                      
and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                      
--and oe.idExamen in ('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66')),
and ex.idExamenAgrupado = @idExamenAgrupado),
o.Mes2,                      
o.Anio,                      
o.Mes,                      
sum(o.Oportuno)                      
from (                      
 select
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                      
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno
 from Orden o (nolock)
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden
 inner join examen ex (nolock) on oe.idExamen = ex.idExamen                      
 inner join OrdenResultadoAnalito ora (nolock) on oe.idOrdenExamen = ora.idOrdenExamen and ora.estado = 1                      
 inner join OrdenExamenOrdenMuestra oeom (nolock) on oe.idOrdenExamen = oeom.idOrdenExamen                      
 inner join OrdenMuestra om (nolock) on om.idOrden = oe.idOrden                          
 inner join OrdenMaterial oma (nolock) on oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrden = oE.idOrden 
 and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden and oma.idOrdenExamen=oe.idOrdenExamen                          
 inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrdenMaterial = oma.idOrdenMaterial                            
 and omr.idOrden=oe.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden and omr.idOrden=oe.idOrden and omr.estado = 1 and omr.estatus = 3                  
 inner join #UsuarioPanel u on oe.idUsuarioValidado = u.idUsuario 
 where oe.estatusE = 11 and oe.fechavalidado  between @fechaini AND dateadd(dd,1,@fechafin)            
 --and oe.idExamen in('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66') 
 and ex.idExamenAgrupado = @idExamenAgrupado
 and oe.idusuarioAgregaExamen not in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in(991,995,24023))                      
 Group by ex.idExamenAgrupado,o.fechaRecepcionRomINS,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                      
 union all                      
 select  --ex.idExamenAgrupado,                      
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,                      
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,                      
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,                 
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno
 from Orden o (nolock)
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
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
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)                      
 --and oe.idExamen in('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66')                        
 and ex.idExamenAgrupado = @idExamenAgrupado
 and oe.idusuarioAgregaExamen in (Select distinct idUsuario from UsuarioEstablecimiento (nolock) where idEstablecimiento in (991,995,24023))                      
 Group by ex.idExamenAgrupado,o.fechaRecepcionRomINS,oe.fechavalidado,oe.fechaAgregaExamen,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),oe.fechaAgregaExamen,103)                      
 Union All 
 select 
   Year(convert(varchar(10),oe.fechavalidado,103)) Anio,
   Month(convert(varchar(10),oe.fechavalidado,103)) Mes,
   DateName(Month,(convert(varchar(10),oe.fechavalidado,103))) Mes2,
   CASE WHEN datediff(day,convert(varchar(10),isnull(o.fechaRecepcionRomINS,omr.fechaRecepcion),103),convert(varchar(10),oe.fechavalidado,103)) <= @nroDiasEntrega Then 1 else 0 end Oportuno 
 from Orden o (nolock)
 inner join OrdenExamen oe (nolock) on o.idOrden = oe.idOrden                      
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
 and oe.fechavalidado between @fechaini AND dateadd(dd,1,@fechafin)
 --and oe.idExamen in('8ECBF81A-8F5C-47E1-AB6B-1BD9A37CF1D7','CEC4005D-0E2B-41F0-A3B8-476B11386B66')
 and ex.idExamenAgrupado = @idExamenAgrupado
 and oe.idusuarioAgregaExamen is null
 and oe.fechaAgregaExamen is null
 and oe.estado > 0
 Group by ex.idExamenAgrupado,o.fechaRecepcionRomINS,oe.fechavalidado,omr.fechaRecepcion,DateName(Month,(convert(varchar(10),oe.fechavalidado,103))),convert(varchar(10),omr.fechaRecepcion,103)
) O                      
where Oportuno is not null and Oportuno > 0                      
Group by o.Mes2,o.Anio, o.Mes                  
order by o.Mes            
--          


Select idIndicador,Total,Anio,Mes,NroOportuno,Convert(varchar(18),CONVERT(DECIMAL(16,2),(NroOportuno * 100.00 /Total))) porcOportunidad,@nroDiasEntrega tiempoCatalogo               
from @Indicador

drop table #UsuarioPanel












sp_helptext pNLS_InformacionOrdenByOrdenIdParaRechazoRom



/*******************************************************************************          
Descripcion: Obtiene informacion de las ordene filtrado por el Id de las ordenes.          
Creado por: Terceros          
Fecha Creacion: 16/02/2021          
Modificacion: Se agegaron comentarios          
select * from orden where idorden = 'cf916095-fa1b-48d0-b95a-e57335a5e113'    
exec pNLS_InformacionOrdenByOrdenIdParaRechazoRom '40240081-8564-4B29-B519-3E9BB13E9DAF',991    
*******************************************************************************/    
ALTER PROCEDURE [dbo].[pNLS_InformacionOrdenByOrdenIdParaRechazoRom]    
@IdOrden uniqueidentifier,    
@IdLaboratorioDestino int    = null    
AS    
BEGIN    
 SELECT distinct o.codigoOrden as codigoOrden, o.nroOficio as nroOficio, e.descripcion as nombreExamen,    
 tm.nombre as nombreTipoMuestra, en.nombre as nombreEnfermedad,    
 omrep.conformeR as 'ConformeR',    
 oe.estado as 'EstadoOrdenExamen',    
 om.estado as 'EstadoOrdenMuestra',    
 oeom.estado as 'EstadoOrdenExamenOrdenMuestra',    
 omrep.estado as 'EstadoOrdenMuestraRecepcion',    
 e.idExamen  ,omrep.idLaboratorioDestino,    
 o.fechaRecepcionRomINS,o.fechaReevaluacionFicha    
 FROM OrdenExamen oe    
 INNER JOIN Orden o on o.idOrden = oe.idOrden    
 INNER JOIN Examen e on oe.idExamen = e.idExamen    
 INNER JOIN OrdenExamenOrdenMuestra oeom on oeom.idOrdenExamen = oe.idOrdenExamen    
 INNER JOIN OrdenMuestra om on oeom.idOrdenMuestra = om.idOrdenMuestra AND O.idOrden=OM.idOrden and om.idOrden=oe.idOrden    
 INNER JOIN OrdenMaterial omt on omt.idOrden=o.idOrden and omt.idOrden=om.idOrden and omt.idOrden=oe.idOrden    
 and omt.idOrdenExamen=oe.idOrdenExamen and omt.idOrdenExamen=oeom.idOrdenExamen and omt.idOrdenMuestra=oeom.idOrdenMuestra    
 INNER JOIN TipoMuestra tm on tm.idTipoMuestra = om.idTipoMuestra    
 INNER JOIN Enfermedad en on oe.idEnfermedad = en.idEnfermedad    
 INNER JOIN dbo.OrdenMuestraRecepcion omrep on omrep.idOrdenMaterial = omt.idOrdenMaterial    
 WHERE    
 oe.estado = 1 AND om.estado = 1 AND oeom.estado = 1 and omrep.estado = 1    
 AND oe.idOrden= @IdOrden and omrep.idLaboratorioDestino in (983,995,996,982,23737,994,24020,24021,24022,24023)    
 and omrep.estatusR = 3 and omrep.estatusP = 4 and omrep.estatus = 3    
 and omrep.fechaRecepcionP is null and omrep.horaRecepcionP is null and omrep.idUsuarioRecepcionP is null     
 and omrep.conformeP is null and omrep.fechaValidarMuestra is null and omrep.idUsuarioValidarMuestra is null    
 and omrep.conformeR=1    
END 
select * from establecimiento where nombre like '%LRN%'
select * from establecimiento where idEstablecimiento in (983,995,996,982,23737,994)



select * from plataforma
sp_helptext pNLI_RegistroDatosAdionalesGexExpert
------------
Cambio Edson
select * from Analito where idAnalito in (
select distinct idAnalito from Examenanalito where idExamen in (select idExamen from examen where nombre like '%FLUOROQUINOLONAS%'))
select  * from Examenanalito where idExamen in (select idExamen from examen where nombre like '%FLUOROQUINOLONAS%')

sp_helptext pNLS_MostrarAnalitosPorExamen

  
/*******************************************************************************              
Descripcion: Obtiene los componentes de las pruebas filtrado por las pruebas seleccionadas.            
Creado por: Terceros              
Fecha Creacion: 01/01/2017              
Modificacion: Se agegaron comentarios          
  exec pNLS_MostrarAnalitosPorExamen '4D201E00-67D0-497C-B206-C526A3B4B922',3
*******************************************************************************/              
ALTER PROCEDURE [dbo].[pNLS_MostrarAnalitosPorExamen]            
 @idOrdenExamen varchar(1000),          
 @GeneroPaciente int           
AS            
            
BEGIN            
            
  SET NOCOUNT ON            
--
--declare @idAnalito uniqueidentifier;

--Select idAnalito, Max(ordenAnalito) 
--from OrdenExamen oe (nolock)
--inner join ExamenAnalito ea (nolock) on oe.idExamen = ea.idExamen
--where idOrdenExamen =  @idOrdenExamen
--group by idAnalito
--
Select DISTINCT OE.idOrden, oe.IdExamen,ora.idAnalito, ORA.idOrdenResultadoAnalito, e.nombre Examen, A.nombre Analito,ORA.codigoOpcion, ORA.resultado Resultado,             
LD.glosa Unidad, AVN.glosa ValorReferencia, AVN.valorInferior, AVN.valorSuperior, 
IsNull(ORA.observacion,'')'observacion',ora.orden,isnull(oe.estatusE,0) as estatusE,
a.tipo,oe.idOrdenExamen ,ORA.idSecuen    
from OrdenResultadoAnalito ORA (nolock)            
inner join OrdenExamen OE (nolock) on ORA.idOrdenExamen = OE.idOrdenExamen            
inner join Examen e (nolock) on oe.idExamen = e.idExamen            
inner join Analito A (nolock) on ORA.idAnalito = A.idAnalito AND A.estado = 1  
inner join ListaDetalle LD (nolock) on A.idListaUnidad = LD.idDetalleLista and LD.idLista = 2            
left join AnalitoValorNormal AVN (nolock) on A.idAnalito = AVN.idAnalito             
and ((a.tipo = 1 and AVN.grupoGenero = @GeneroPaciente) or (a.tipo = 3))            
where OE.idOrdenExamen in (SELECT Item FROM dbo.fNLS_SplitString(@idOrdenExamen, ','))           
/**AGREGADO SOTERO BUSTAMANTE 24-10-2017 SELECCIONAR EL ULTIMO RESULTADO INGRESADO POR EL VERIFICADOR*/          
AND ORA.idSecuen = (SELECT MAX(idSecuen) FROM OrdenResultadoAnalito (nolock) WHERE idOrdenResultadoAnalito = ORA.idOrdenResultadoAnalito)

order by ora.orden            
            
END   



sp_helptext pNLI_OrdenResultadoAnalito


-- sp_helptext 'pNLI_OrdenResultadoAnalito'  
  
/*******************************************************************************      
Descripcion: Registra la información del resultado en la tabla OrdenResultadoAnalito      
Creado por: Terceros      
Fecha Creacion: 01/01/2017      
Modificacion: Se agegaron comentarios      
*******************************************************************************/      
Alter PROCEDURE  [dbo].[pNLI_OrdenResultadoAnalito]      
@IdOrden uniqueidentifier      
AS      
BEGIN      
 INSERT INTO OrdenResultadoAnalito (idOrdenExamen,idAnalito,orden,idSecuen)       
 SELECT distinct oe.idOrdenExamen, ea.idAnalito,ea.ordenAnalito,1     
 FROM ExamenAnalito ea With (Nolock)     
 INNER JOIN Examen      e               With (Nolock) ON e.idExamen = ea.idExamen      
 INNER JOIN OrdenExamen oe              With (Nolock) ON oe.idExamen = e.idExamen and oe.idExamen=ea.idExamen      
 INNER JOIN OrdenMaterial omat          With (Nolock) ON omat.idOrdenExamen = oe.idOrdenExamen and oe.idOrden=omat.idOrden      
 INNER JOIN OrdenMuestraRecepcion omtre With (Nolock) ON omtre.idOrdenMaterial = omat.idOrdenMaterial and omtre.idOrden=omat.idOrden and omtre.idOrden=oe.idOrden and conformeR = 1     
 WHERE ea.estado=1   
   and e.estado in (1,2)   
   and oe.estado = 1    
   and omtre.estado = 1   
   and omat.estado=1   
   and oe.idOrden =@IdOrden       
   AND omtre.estatus = 3   
   and oe.idOrdenExamen not in (select x1.idOrdenExamen   
                                from OrdenResultadoAnalito x1 With (Nolock)  
                                inner join OrdenExamen x2 With (Nolock) on x2.idOrdenExamen=x1.idOrdenExamen     
                                where x2.idOrden=@IdOrden)
   And ea.OrdenAnalito = (Select Max(ordenAnalito) from ExamenAnalito eax (nolock) where idExamen = e.idExamen and ea.estado = 1) --Revisar si el examen tiene mas de un componente o analito jmuga 26-09-2022
END  

sp_helptext pNLI_InsertarNuevoExamenAnalista



  
ALTER PROCEDURE [dbo].[pNLI_InsertarNuevoExamenAnalista]      
 @Lista varchar(max),      
 @idEstablecimiento int,      
 @idUsuario int      
AS      
BEGIN      
SET NOCOUNT ON          
      
 BEGIN TRANSACTION      
 DECLARE @GETDATE DATETIME  
 SELECT @GETDATE = GETDATE()  
 Declare @Tabla table (id int identity(1,1),valor varchar(50))      
 insert @Tabla Select * From fnSplitString(@Lista,'|')      
       
        
 Declare @idOrden uniqueidentifier      
 Declare @idLaboratorio int      
 Declare @idEnfermedad int      
 Declare @idExamen uniqueidentifier      
 Declare @idTipoMuestra int      
 Declare @fechaColeccion DATETIME    
 Declare @horaColeccion TIME(7)      
 Declare @idMaterial int       
 Declare @noPrecisaVolumen int        
 Declare @volumen decimal(18,2)      
 Declare @cantidad int      
 Declare @tipoMaterial int      
       
 DECLARE @newIdOrdenExamen uniqueidentifier        
 DECLARE @newIdOrdenMuestra uniqueidentifier           
 DECLARE @newIdOrdenMaterial uniqueidentifier      
 DECLARE @newIdOrdenMuestraRecepcion uniqueidentifier           
 DECLARE @newIdOrdenResultadoAnalito uniqueidentifier          
 --DECLARE @tablaAnalito table (idExamen varchar(50),idAnalito varchar(50),ordenAnalito int)      
 DECLARE @idOrdenExAnt varchar (50)      
 --Select * From fnSplitString('ebe5774c-0917-48eb-8033-96be40a3e582|991|1005634|f38268a5-96fc-4391-b357-2ee9af4cff8e|46|26/04/2018|17:10|0|0|1|1|1','|')      
     
  set @idOrden   = (select valor from @Tabla where id = 1)             --1602d3b9-a9c6-4b11-a79a-049e28672688    
  set @idLaboratorio  = (select valor from @Tabla where id = 2)        --983    
  set @idEnfermedad  = (select valor from @Tabla where id = 3)         --1005634      
  set @idExamen   = (select valor from @Tabla where id = 4)             --794cdf39-536b-45e6-b5e8-de800da2ae22    
  set @idTipoMuestra  = (select valor from @Tabla where id = 5)   --75    
  --set @fechaColeccion  = (select valor from @Tabla where id = 6)      
  --set @horaColeccion  = (select valor from @Tabla where id = 7)      
  set @idMaterial   = (select valor from @Tabla where id = 8)   --0 Nunca cambia    
  set @noPrecisaVolumen =   (select valor from @Tabla where id = 9)  --0 Nunca cambia    
  set @volumen   =   (select valor from @Tabla where id = 10)   --1    
  set @cantidad   =   (select valor from @Tabla where id = 11)   --1    
  set @tipoMaterial  =   (select valor from @Tabla where id = 12)  --1    
        
 --select * from @Tabla    
         
        
  BEGIN      
        
  /*ACTUALZAMOS TABLA ORDEN**/      
  UPDATE Orden      
  SET tipoO = 1      
  WHERE idOrden = @idOrden        
        
  /*INSERTAMOS TABLA ORDENEXAMEN**/      
  SET @newIdOrdenExamen = NEWID()       
    
  Declare @idExamenMetodo int    
  set @idExamenMetodo = (Select TOP 1 idExamenMetodo from ExamenMetodo where idExamen =  @idExamen and estado = 1)    
    
  Declare @codigoExamen varchar(12) = (select top 1 codigoLineal from MuestraCodificacion where idMuestraCod in   
           (select idMuestraCod from OrdenMuestra where idOrdenMuestra in  
            (select idOrdenMuestra from OrdenExamenOrdenMuestra where idOrdenExamen in  
             (select idOrdenExamen from OrdenExamen where idOrden = @idOrden))))  
  
  INSERT INTO OrdenExamen (idOrdenExamen,idOrden,idEnfermedad,idTipoMuestra,idExamen,idExamenMetodo,estatusE,estatus,estado,      
         fechaRegistro,idUsuarioRegistro,fechaAgregaExamen,idUsuarioAgregaExamen,codigoExamen)      
               
      SELECT  TOP 1  @newIdOrdenExamen, @idOrden, @idEnfermedad, @idTipoMuestra, @idExamen, @idExamenMetodo,7,  1,  1,       
      fechaRegistro, idUsuarioRegistro, @GETDATE,@idUsuario,@codigoExamen     
   FROM OrdenExamen     
   WHERE idOrden = @idOrden    
  -- and idtipomuestra= @idTipoMuestra    
   and estatusE >= 7            
               
  /*INSERTAMOS TABLA ORDENMUESTRA**/      
  SET @newIdOrdenMuestra = NEWID()      
         INSERT INTO OrdenMuestra (idOrdenMuestra,idOrden,idTipoMuestra,idProyecto,idMuestraCod,fechaColeccion,horaColeccion,       
                                   numero,seriado,estatus,estado,fechaRegistro,idUsuarioRegistro,fechaEdicion,idUsuarioEdicion)     
         SELECT TOP 1  @newIdOrdenMuestra,@idOrden,@idTipoMuestra,idProyecto,idMuestraCod,fechaColeccion,horaColeccion,numero,      
         seriado,1,1,fechaRegistro,@idUsuario,@GETDATE,@idUsuario     
   from OrdenMuestra     
   WHERE idOrden = @idOrden     
   --and idTipoMuestra = @idTipoMuestra    
        
  /*INSERTAMOS OrdenExamenOrdenMuestra*/      
  INSERT INTO OrdenExamenOrdenMuestra (idOrdenExamen, idOrdenMuestra, estatus, estado,fechaRegistro, idUsuarioRegistro)      
      VALUES      (@newIdOrdenExamen,@newIdOrdenMuestra,1,1,@GETDATE,@idUsuario)       
        
  /*INSERTAMOS TABLA ORDENMATERIAL**/      
  set @idMaterial = (Select Top 1 idMaterial from Material where idTipoMuestra = @idTipoMuestra and estado = 1)    
  set @newIdOrdenMaterial = NEWID()      
      INSERT INTO OrdenMaterial (idOrdenMaterial, idOrden, idOrdenMuestra, idOrdenExamen, idMaterial, idLaboratorio, Tipo, fechaEnvio, horaEnvio, cantidad,       
                                 volumenMuestraColectada, noPrecisaVolumen, estatus, estado, fechaRegistro, idUsuarioRegistro, fechaEdicion, idUsuarioEdicion)      
    
      SELECT TOP 1   @newIdOrdenMaterial,@idOrden,@newIdOrdenMuestra,@newIdOrdenExamen,@idMaterial,@idLaboratorio,tipo,@GETDATE,convert(varchar(10), @GETDATE, 108),      
                     @cantidad,@volumen,@noPrecisaVolumen,1,1,fechaRegistro,idUsuarioRegistro,@GETDATE,@idUsuario           
   FROM OrdenMaterial    
   WHERE     
    idOrden = @idOrden      
   --and idMaterial = @idMaterial    
        
  /*INSERTAMOS TABLA ORDENMUESTRARECEPCION**/      
  SET @newIdOrdenMuestraRecepcion = NEWID()      
  INSERT INTO OrdenMuestraRecepcion (idOrdenMuestraRecepcion, idOrden, idOrdenMaterial, conformeR,fechaRecepcion, horaRecepcion, idLaboratorioOrigen,   
     idLaboratorioDestino, fechaEnvio, horaEnvio,FechaRecepcionP,         
     HorarecepcionP,idUsuarioRecepcionP,conformeP,    
              fechavalidarMuestra,IdUsuariovalidarMuestra,estatusR, estatusP,estatus, estado,fechaRegistro, idUsuarioRegistro,idOrdenMuestraRecepcionAnterior)      
            
      SELECT TOP 1    @newIdOrdenMuestraRecepcion,    
       @idOrden,    
       @newIdOrdenMaterial,    
       1,    
       @GETDATE,    
       convert(varchar(10), @GETDATE, 108),    
       @idEstablecimiento,    
       @idLaboratorio,    
       @GETDATE,      
       convert(varchar(10), @GETDATE, 108),    
       @GETDATE,      
       convert(varchar(10), @GETDATE, 108),    
       @idUsuario,1,@GETDATE,@idUsuario,    
       3,6,3,1,@GETDATE,@idUsuario,idOrdenMuestraRecepcion     
   FROM OrdenMuestraRecepcion where idOrden = @idOrden       
             and fechaRecepcion = (select MIN(fechaRecepcion) from OrdenMuestraRecepcion where idOrden = @idOrden)     
        
  /*InsertOrdenResultadoAnalito*/      
  --Declare @idAnalito uniqueidentifier    
  --set @idAnalito = (Select idAnalito from ExamenAnalito where idExamen = '9220255f-1b29-455b-ac42-4b14b517f3d3' and estado = 1);    
  --DECLARE @TotalidSecuencia  int    
  --set @TotalidSecuencia = (Select idAnalito from ExamenAnalito where idExamen = '9220255f-1b29-455b-ac42-4b14b517f3d3' and estado = 1)    
  INSERT INTO OrdenResultadoAnalito(idOrdenResultadoAnalito, idOrdenExamen,idSecuen,idUsuarioRegistro,idAnalito,orden)        
  SELECT NEWID(),@newIdOrdenExamen,1,@idUsuario,ea.idAnalito,ea.ordenAnalito     
  from ExamenAnalito ea (nolock)
  where ea.idExamen = @idExamen and estado = 1 
  And ea.OrdenAnalito = (Select Max(eax.ordenAnalito) from ExamenAnalito eax (nolock) where eax.idExamen = @idExamen and ea.estado = 1) --Revisar si el examen tiene mas de un componente o analito jmuga 26-09-2022
 -- SELECT * FROM ExamenAnalito where idexamen = '9220255f-1b29-455b-ac42-4b14b517f3d3'    
-- and estado =1    
 END      
    
Commit Transaction         
       
END  
  

sp_helptext pNLU_RegistrarMuestraSinRecepcion


/*******************************************************************************    
Descripcion: Actualiza el regitro de la orden para recepcionarla.    
Creado por: Terceros    
Fecha Creacion: 01/01/2017    
Modificacion: Se agegaron comentarios.    
*******************************************************************************/    
CREATE PROCEDURE [dbo].[pNLU_RecepcionarOrdenMuestra]     
@IdOrdenMuestraRecepcion uniqueidentifier,      
@FechaRecep date,    
@HoraRecep time,    
@Conforme int,  
@idUsuario int  
AS    
BEGIN    
----    
UPDATE OrdenMuestraRecepcion     
 SET conformeR = @Conforme, fechaRecepcion = @FechaRecep,     
 horaRecepcion = @HoraRecep,EstatusR=3,EstatusP=4, estatus = 3 ,   
 --fechaLlegada = GETDATE(), horaLlegada = convert(varchar(10), GETDATE(), 108),          
 usuarioLlegada= @idUsuario  
 WHERE idOrdenMuestraRecepcion = @IdOrdenMuestraRecepcion    
END 



sp_helptext pNLU_OrdenResultadoAnalitoResultado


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
  else If @idExamen in('5A4A5684-6FF5-48BC-AD05-79C12B66490D','E1078698-F706-4EB7-9D29-C5F863FBCCBC') and @idPlataforma in(2,12)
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


Select * from estadoreniec
Update EstadoReniec set Activo = 0 

sp_helptext pNLI_OrdenResultadoAnalito
EXEC pNLI_OrdenResultadoAnalito '5D028205-2640-422B-8CBC-DFF7C7EA4737'
/*******************************************************************************        
Descripcion: Registra la información del resultado en la tabla OrdenResultadoAnalito        
Creado por: Terceros        
Fecha Creacion: 01/01/2017        
Modificacion: Se agegaron comentarios        
*******************************************************************************/        
ALTER PROCEDURE  [dbo].[pNLI_OrdenResultadoAnalito]        
@IdOrden uniqueidentifier        
AS        
BEGIN        
 INSERT INTO OrdenResultadoAnalito (idOrdenExamen,idAnalito,orden,idSecuen)         
 SELECT distinct oe.idOrdenExamen, ea.idAnalito,ea.ordenAnalito,1  
 FROM ExamenAnalito ea With (Nolock)       
 INNER JOIN Examen      e               With (Nolock) ON e.idExamen = ea.idExamen        
 INNER JOIN OrdenExamen oe              With (Nolock) ON oe.idExamen = e.idExamen and oe.idExamen=ea.idExamen        
 INNER JOIN OrdenMaterial omat          With (Nolock) ON omat.idOrdenExamen = oe.idOrdenExamen and oe.idOrden=omat.idOrden        
 INNER JOIN OrdenMuestraRecepcion omtre With (Nolock) ON omtre.idOrdenMaterial = omat.idOrdenMaterial and omtre.idOrden=omat.idOrden and omtre.idOrden=oe.idOrden and conformeR = 1       
 WHERE ea.estado=1     
   and e.estado in (1,2)     
   and oe.estado = 1      
   and omtre.estado = 1     
   and omat.estado=1     
   and oe.idOrden = 'B3D5917D-368F-473A-80F7-5A7A8CBED65E'       
   AND omtre.estatus = 3     
   and oe.idOrdenExamen not in (select x1.idOrdenExamen     
                                from OrdenResultadoAnalito x1 With (Nolock)    
                                inner join OrdenExamen x2 With (Nolock) on x2.idOrdenExamen=x1.idOrdenExamen       
                                where x2.idOrden=@IdOrden )  
   And ea.OrdenAnalito = (Select Max(eax.ordenAnalito) from ExamenAnalito eax (nolock) where eax.idExamen = ea.idExamen and eax.estado = 1) --Revisar si el examen tiene mas de un componente o analito jmuga 26-09-2022  
END 




sp_helptext pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert

/*******************************************************************************                                      
Descripcion: Obtiene informacion de las ordenes listas para ingresar resultados                              
Creado por: Juan Muga.                            
Fecha Creacion: 28/06/2019                                
select * from examen where descripcion like '%xpert%'            
select * from ordenexamen where idexamen = 'E1078698-F706-4EB7-9D29-C5F863FBCCBC'             
*******************************************************************************/                            
--exec pNLS_TramaOrdenAnalitoResultadobyCodigoExamenGenXpert        '06170AAGJA','E1078698-F706-4EB7-9D29-C5F863FBCCBC'                 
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

select * from DatosAdionalesGexExpert order by fecharegistro desc


Select * from Usuario where login = 'nmata'
Select * from UsuarioEstablecimiento where idUsuario = 3171
select * from 
select * from establecimiento where idEstablecimiento = 23745
sp_help OrdenExamen
select top 100 *  from ordenexamen where idUsuarioIngreso = 3171 or idUsuarioValidado = 3171 order by fechaValidado Desc
select top 100 *  from Orden where idUsuarioRegistro = 3171   order by fechaRegistro Desc


02959081	VILLEGAS	HERNANDEZ	BERENICE DE LA CARIDAD netlab.bcvh2.00027295@gmail.com
00027295	CENTRO MEDICO BLAU

Ultimo ingreso como analista = 2022-05-23 18:25:07.567
Ultimo ingreso como verificador = 2022-05-23 18:26:03.217
Ultimo ingreso como digitador = 2022-01-29 16:26:15.397


42042610	RIVERA	JIMENEZ	MARIA SOCORRO  netlab.mrj1.00024367@gmail.com 2022-12-06 17:03:07.917
00024367	SYNLAB

Ultimo ingreso como digitador = 2022-09-16 17:37:44.763


01148818    MATA	ROJAS	NAIRET CAROLINA  netlab.ncmr2.00027295@gmail.com
00027295	CENTRO MEDICO BLAU

Ultimo ingreso como digitador =  2022-01-19 12:27:33.773


Puntos covid


sp_helptext pNLI_RegistroDatosAdionalesGexExpert


  
    
Alter Procedure pNLI_RegistroDatosAdionalesGexExpert    
@codigoExamenNetLab varchar(20) ,    
@desc_examen varchar(20) ,    
@valor1 varchar(200),    
@valor2 varchar(200),    
@valor3 varchar(200),    
@Instrument varchar(200),    
@Module varchar(200),    
@Cartridge varchar(200),    
@Reagent varchar(200),    
@ProbeA varchar(200),    
@ProbeB varchar(200),    
@ProbeC varchar(200),    
@ProbeD varchar(200),    
@ProbeE varchar(200),    
@QC1 varchar(200),    
@QC2 varchar(200),    
@HIV1 varchar(200),    
@IQSH varchar(200),    
@IQSL varchar(200)  ,    
@SPC varchar(200) ,
@usuario varchar(100) = null
AS    
--    
SET NOCOUNT ON    
--    
declare @today datetime = getdate();    
--    sp_help DatosAdionalesGexExpert
Insert into DatosAdionalesGexExpert    
Values    
(@codigoExamenNetLab ,    
@desc_examen ,    
@valor1 ,    
@valor2 ,    
@valor3 ,    
@Instrument ,    
@Module ,    
@Cartridge ,    
@Reagent ,    
@ProbeA ,    
@ProbeB ,    
@ProbeC ,    
@ProbeD ,    
@ProbeE ,    
@QC1 ,    
@QC2 ,    
@HIV1 ,    
@IQSH ,    
@IQSL,    
@today,@SPC)



select* from plataforma
21

select * from AnalitoOpcionResultadoPlataforma where idPlataforma = 9
select * from AnalitoOpcionResultado where idanalitoOpcionResultado in (select idanalitoOpcionResultado from AnalitoOpcionResultadoPlataforma where idPlataforma = 9)

insert into AnalitoOpcionResultadoPlataforma
select idAnalitoOpcionREsultado ,  22,1,getdate(),72,null,null
from AnalitoOpcionResultadoPlataforma where idPlataforma = 9




select * from analito  where nombre like '%FLUOROQUINOLONAS%'
select * from ExamenAnalito Where idAnalito in ('85452880-7E6D-41D5-AB58-9F993EB7AD3D','07BE94C0-8F47-47E0-9C00-B6B5AA4390D1')








Select *
from OrdenResultadoAnalito 
where idOrdenExamen in (select idOrdenExamen from ordenexamen where estatuse= 11) and convResultado is null and observacion = 'GE'

declare @cResultado varchar(max)
declare @Resultado varchar(max) = '[{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"C8EF896A-191E-46CD-A8EB-F75D928CD279","Value":"2318","IdOrdenExamen":"be0600d2-75c1-4dd1-a1d0-0e6c6a618e37","IdOrdenResultadoAnalito":"6534bd28-b63e-4253-b646-ce5a107be994","Tipo":"combo","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2466","Value":"165","IdOrdenExamen":"be0600d2-75c1-4dd1-a1d0-0e6c6a618e37","IdOrdenResultadoAnalito":"6534bd28-b63e-4253-b646-ce5a107be994","Tipo":"inputtext","Visible":"1"},{"AnalitoId":"c8ef896a-191e-46cd-a8eb-f75d928cd279","Id":"2467","Value":"2.22","IdOrdenExamen":"be0600d2-75c1-4dd1-a1d0-0e6c6a618e37","IdOrdenResultadoAnalito":"6534bd28-b63e-4253-b646-ce5a107be994","Tipo":"inputtext","Visible":"1"}]'
Declare @String varchar(200)   
Set @String =  (Select resultado.Id + ': ' + resultado.value  + ' - ' AS 'data()'
                from (SELECT codigo = IdOrdenExamen,
                             Id     = (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = id),           
                             Value  = Case When tipo = 'inputtext' then Value end          
                      FROM dbo.fNLS_ResultadosJson(@Resultado)          
                Where tipo != 'combo') resultado FOR XML PATH(''))   
Set @cResultado = LEFT(@String, LEN(@String) - 1)  
select @cResultado
  --  

DECLARE @Resultado varchar(max),@idOrdenExamen uniqueidentifier,@idOrdenResultadoAnalito uniqueidentifier
Declare cCursor CURSOR
FOR
    Select resultado,idOrdenExamen ,idOrdenResultadoAnalito
    from OrdenResultadoAnalito 
    where idOrdenExamen in (select idOrdenExamen from ordenexamen where estatuse= 11) and convResultado is null and observacion = 'GE'
OPEN cCursor;
FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito
WHILE @@FETCH_STATUS = 0
    BEGIN Try
	--
	if @Resultado is not null
	Begin
		Declare @String varchar(200),@cResultado varchar(200)   
        Set @String =  (Select resultado.Id + ': ' + resultado.value  + ' - ' AS 'data()'
                        from (SELECT codigo = IdOrdenExamen,
                                     Id     = (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = id),           
                                     Value  = Case When tipo = 'inputtext' then Value end          
                              FROM dbo.fNLS_ResultadosJson(@Resultado)          
                        Where tipo != 'combo') resultado FOR XML PATH(''))   
        Set @cResultado = LEFT(@String, LEN(@String) - 1)  
        print @cResultado
        --Update OrdenResultadoAnalito set convResultado = @cResultado where idOrdenExamen = @idOrdenExamen and idOrdenResultadoAnalito = @idOrdenResultadoAnalito
	End
	--
	FETCH NEXT FROM cCursor INTO @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
END TRY  
BEGIN CATCH  
		print @idOrdenExamen
		SELECT  
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_SEVERITY() AS ErrorSeverity  
        ,ERROR_STATE() AS ErrorState  
        ,ERROR_PROCEDURE() AS ErrorProcedure  
        ,ERROR_LINE() AS ErrorLine  
        ,ERROR_MESSAGE() AS ErrorMessage;  
		FETCH NEXT FROM cCursor INTO  @Resultado, @idOrdenExamen,@idOrdenResultadoAnalito;
END CATCH 
IF @@FETCH_STATUS <> 0
    
CLOSE cCursor;
DEALLOCATE cCursor;
--vanessa gugluiermino
select * from usuario where login ='vgugliermino'
select * from orden where idUsuarioREgistro = 2067 order by fechaRegistro desc
select * from solicitante where codigocolegio = '33763'
--Update solicitante set estado = 0 where codigocolegio = '33763'

select  * from ordenExamen where idUsuarioIngreso = 4375 order by fechaIngreso desc

sp_helptext pNLU_OrdenResultadoAnalitoResultado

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
*******************************************************************************/                  
CREATE PROCEDURE  [dbo].[pNLU_OrdenResultadoAnalitoResultado]      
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
 Declare @idEnfermedad int  
 --               
    Select @idOrdenExamen = idOrdenExamen       
 From OrdenResultadoAnalito With (Nolock)      
 Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito                  
    --      
    Select @validado = validado,      
           @estadoE  = estatusE,  
     @idExamen = Upper(idExamen),  
     @idEnfermedad = idEnfermedad  
    From OrdenExamen With (Nolock)      
 Where idOrdenExamen = @idOrdenExamen         
    --      
    If @idPlataforma = -1      
     set @idPlataforma = 0               
    -- select * from ordenexamen where idOrdenExamen = '0fc9235f-c278-4ae7-9bbc-3da16cee7f6d'   
 /*Inicio Juan Muga camabio*/  
 If @idExamen = '952FAB63-2A4D-4561-AE80-0A9491E8C4C2' --cd4  
 Begin  
 --  
  ALTER TABLE OrdenExamen DISABLE TRIGGER UsuarioCeroAnalista  
  --  
  Declare @String varchar(200)   Set @String =  (Select resultado.Id + ': ' + resultado.value  + ' - ' AS 'data()'          from (SELECT codigo = IdOrdenExamen,           Id     = (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionRes
ultado = id),           Value  = Case When tipo = 'inputtext' then Value end          FROM dbo.fNLS_ResultadosJson(@Resultado)          Where tipo != 'combo') resultado FOR XML PATH('')          )   Set @cResultado = LEFT(@String, LEN(@String) - 1)  
  --  
  ALTER TABLE OrdenExamen ENABLE TRIGGER UsuarioCeroAnalista  
 --  
 End  
 Else if @idEnfermedad = 1005684  
 Begin  
  Set @cResultado =  (SELECT Case            when tipo = 'inputtext' or tipo = 'inputnumber' then Value            when tipo = 'combo' then (select glosa from AnalitoOpcionResultado (nolock) where idAnalitoOpcionResultado = Value)            End as Valor 
  
  
  
  
       FROM dbo.fNLS_ResultadosJson(@Resultado))  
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
     idExamenMetodo = @idExamenMetodo,       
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
   Set validado    = null,      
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
  @Resultado,@Observacion,1,@fecharesultado,@IdUsuario,@fecharesultado,@IdUsuario,@cResultado,@interpretacion)                 
                  
   --Update OrdenResultadoAnalito set estado = 0 Where idOrdenResultadoAnalito = @IdOrdenResultadoAnalito and idSecuen = @idSecuen     
  update OrdenExamenLiberacionResultado  
  set Estado = 0, FechaCorreccion = getdate(), UsuarioCorreccion = @IdUsuario  
  where idOrdenExamen = @idOrdenExamen and IdMotivo = 2 and Estado = 2              
 EnD                      
END




