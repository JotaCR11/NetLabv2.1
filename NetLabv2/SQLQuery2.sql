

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