

--recepcion y validacion

--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  =44106 , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra =44106, estatusP = 6, secuenObtencion = null
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  =44106 , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra =44106, estatusP = 6, secuenObtencion = null where idOrdenMuestraREcepcion = ' C352EF40-1074-408B-9EF3-21C3A036819C'
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  =44106 , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra =44106, estatusP = 6, secuenObtencion = null where idOrdenMuestraREcepcion = ' C352EF40-1074-408B-9EF3-21C3A036819C'
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  ='44106' , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra =44106, estatusP = 6, secuenObtencion = null where idOrdenMuestraREcepcion = ' C352EF40-1074-408B-9EF3-21C3A036819C'
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  ='44106' , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra =44106, estatusP = 6, secuenObtencion = null where idOrdenMuestraREcepcion = ' C352EF40-1074-408B-9EF3-21C3A036819C'
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  ='02/10/20' , horaRecepcionP =  getdate(), idUsuarioRecepcionP =247g22, conformeP = 1,fechaValidarMuestra =44106, estatusP = 6, secuenObtencion = null where idOrdenMuestraREcepcion = ' C352EF40-1074-408B-9EF3-21C3A036819C'
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  ='02/10/2020' , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra =44106, estatusP = 6, secuenObtencion = null where idOrdenMuestraREcepcion = ' C352EF40-1074-408B-9EF3-21C3A036819C'
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  ='02/10/2020' , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra =02/10/2020, estatusP = 6, secuenObtencion = null where idOrdenMuestraREcepcion = ' C352EF40-1074-408B-9EF3-21C3A036819C'
--UPDATE OrdenMuestraRecepcion SET   fechaRecepcionP  ='02/10/2020' , horaRecepcionP =  getdate(), idUsuarioRecepcionP =2422, conformeP = 1,fechaValidarMuestra ='02/10/2020', estatusP = 6, secuenObtencion = null where idOrdenMuestraRecepcion = 'C352EF40-1074-408B-9EF3-21C3A036819C'
UPDATE OrdenMuestraRecepcion SET fechaRecepcionP  = getdate() , horaRecepcionP =  getdate(), 
idUsuarioRecepcionP =2817, conformeP = 1, idUsuarioValidarMuestra =2817,fechaValidarMuestra =getdate(), 
estatusP = 6, secuenObtencion = null where idOrdenMuestraRecepcion in (
		Select distinct omr.idOrdenMuestraRecepcion 
		from Orden o (nolock)                
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden           
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen and ora.estado = 1             
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra  
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden                
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen              
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden         
  and omr.idOrden=oe.idOrden                
  and omr.idOrdenMaterial = oma.idOrdenMaterial 
  and omr.estado = 1 and omr.estatusP=4 and conformeR = 1  
  where
  oe.idExamen = 'C5F591F3-C858-42CA-8CC8-32B42972F13B'
  and omr.idLaboratorioDestino = 24023)


  select* from muestracodificacion where codificacion = 'ISLNOBBFUF'
  select * from establecimiento where nombre like '%LRN%'
  select * from establecimiento where idEstablecimiento  = 24023
select * from usuario where login = 'kcuquian'

--UPDATE OrdenMuestraRecepcion SET   
--fechaRecepcionP  =  getdate()-7, horaRecepcionP =  getdate()-7, idUsuarioRecepcionP = 1957, conformeP = 1,fechaValidarMuestra = getdate()-7, idUsuarioValidarMuestra = 1957, estatusP = 6, secuenObtencion = null 
--WHERE idOrdenMuestraRecepcion in
--  (
--'13038F19-3EB8-4811-9832-3F045FD8D5AD',
--'24C1BE17-5988-4F3F-A02A-835246428415',
--'043A36E2-00A4-4A39-B04E-4C6E6E8BE8DF',
--'CD66A467-35E5-4728-BC8F-F8110A164556',
--'88601B7D-2D48-4815-A750-4B2BB6A2EFDD'
--  )

--  --5129
--  select * from usuario where login = 'plope'
--  select getdate()-8
--  select * from orden where idorden = '39D42B16-191D-42B1-93A7-E9568AC8475D'
--[1:14 p. m., 8/3/2021] Priscila: Xfis con fecha del 03/03/2021
--[1:15 p. m., 8/3/2021] Priscila: Recepción, validación y resultados con mi usuario: plope (todos negativos)
--[1:15 p. m., 8/3/2021] Priscila: Verificación (usuario) nancy rojas fecha 03/03/2021

--select oe.* from OrdenExamen oe
--inner join OrdenMuestra om on oe.idOrden = om.idOrden
--inner join OrdenMaterial omt on oe.idOrdenExamen = omt.idOrdenExamen
--inner join MuestraCodificacion mc on om.idMuestraCod = mc.idMuestraCod
--where mc.codificacion in ('13972AANLK','13972AANLL','07633ABDBC','03853AABKP','06212AACOE')and idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'

--select * from OrdenMuestraRecepcion 
--where idOrdenMaterial in(
--'16FEDC6D-88D4-433B-A122-27CA817A3BC4',
--'7727D81A-057C-4043-8E0F-217B15E8D2EF',
--'839CA6DE-2C89-4B4D-BFCC-032307217EC2',
--'50DCC21B-F4A1-44E7-B72E-541620DC4091',
--'D774D904-8FFF-4A1D-97A8-A9ECD4927B3F')

--select * from examen where idexamen in (
--'C1662945-7E68-46D3-BD1E-CC5BF7DAC46B',
--'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8')

--select * from ExamenMetodo where idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'


--'Negativos'
--  select * from 
--  ordenexamen  oe 
--  inner join OrdenMuestra om on oe.idOrden = om.idOrden
--  inner join muestracodificacion mc on om.idMuestraCod = mc.idMuestraCod
--  where codificacion in ('08720AAAMO','20414AAAAD','05999AAACY','01704AACAB','09054AABHV','09054AABHW')

--select * from ordenexamen where estatusE = 11 and idExamen = 'BDC97BA2-CCCF-46FE-A9A0-4AE0EEFC9CE8'
--select * from OrdenMaterial where idOrdenExamen = '15243B06-AEBC-41FE-8044-00362347DBD2'
--select * from OrdenMuestraRecepcion where idOrdenMaterial = '974A1E12-1E18-43A0-A281-51EBCEB81B97'
--select * from OrdenResultadoAnalito where idOrdenExamen = '0C22B0B8-1C8D-45C9-AB92-002B7FD21A7B'

--select GETDATE() -9

-- UPDATE OrdenExamen      
--SET  fechaValidado = GETDATE() -9
--WHERE idOrdenExamen in (
--'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
--'8A800FFD-CB10-470A-B357-BF79955A4915',
--'2AF84B8A-A325-4F51-A728-E459426FDDDF',
--'997012AD-4795-4305-A203-9305A3FE69F4',
--'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')  
 
--UPDATE OrdenExamen      
--SET idUsuarioValidado = 1958,fechaValidado = GETDATE(),motivoNoConforme = null,conforme = 1,validado = 1,estatusE=11  ,  idExamenMetodo = 588, ingresado = 1,fechaIngreso =  getdate()-8,idUsuarioIngreso=1957
--WHERE idOrdenExamen in (
--'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
--'8A800FFD-CB10-470A-B357-BF79955A4915',
--'2AF84B8A-A325-4F51-A728-E459426FDDDF',
--'997012AD-4795-4305-A203-9305A3FE69F4',
--'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')   
 
--Update OrdenResultadoAnalito set 
--convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
--resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"d1bfb883-3afb-41a2-9a2c-30b585d9f4cd","IdOrdenResultadoAnalito":"cb7d595d-d31b-4d26-bf87-a665b8288a13","Tipo":"checkbox"}]'
--where idOrdenResultadoAnalito = 'CB7D595D-D31B-4D26-BF87-A665B8288A13'

--Update OrdenResultadoAnalito set 
--convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
--resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"997012ad-4795-4305-a203-9305a3fe69f4","IdOrdenResultadoAnalito":"e275b17f-a07f-4f25-927b-f0ccf271485a","Tipo":"checkbox"}]'
--where idOrdenResultadoAnalito = 'E275B17F-A07F-4F25-927B-F0CCF271485A'

--Update OrdenResultadoAnalito set 
--convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
--resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"8a800ffd-cb10-470a-b357-bf79955a4915","IdOrdenResultadoAnalito":"3af2fae2-6509-447b-ac4d-0191c93ed5d2","Tipo":"checkbox"}]'
--where idOrdenResultadoAnalito = '3AF2FAE2-6509-447B-AC4D-0191C93ED5D2'

--Update OrdenResultadoAnalito set 
--convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
--resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"bae13aa8-6206-4ef8-9bc3-ce3490cf0535","IdOrdenResultadoAnalito":"04e185ea-578f-48aa-b982-11eef5ef7f7a","Tipo":"checkbox"}]'
--where idOrdenResultadoAnalito = '04E185EA-578F-48AA-B982-11EEF5EF7F7A'

--Update OrdenResultadoAnalito set 
--convResultado = 'Identificación del ARN del Virus de Influenza -  Identificación del ARN del Virus de Influenza : Virus de Influenza A -  NEGATIVO -  Identificación del ARN del Virus de Influenza : Virus de Influenza B -  NEGATIVO -' ,
--resultado = '[{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"261AE6DF-A10D-4473-B8A1-A66D67C76BE6","Value":"2468","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"combo"}{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"2471","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"2489","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"combo"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2469","Value":"on","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"checkbox"},{"AnalitoId":"261ae6df-a10d-4473-b8a1-a66d67c76be6","Id":"2470","Value":"on","IdOrdenExamen":"2af84b8a-a325-4f51-a728-e459426fdddf","IdOrdenResultadoAnalito":"466ce300-9571-4fcb-ab7d-4437d8ffcc5a","Tipo":"checkbox"}]'
--where idOrdenResultadoAnalito = '466CE300-9571-4FCB-AB7D-4437D8FFCC5A'

--select Lower(idOrdenResultadoAnalito) idOrdenResultadoAnalito ,lower(idOrdenExamen)  idOrdenExamen,
--idOrdenResultadoAnalito, idOrdenExamen
--from OrdenResultadoAnalito where idOrdenExamen  in (
--'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
--'8A800FFD-CB10-470A-B357-BF79955A4915',
--'2AF84B8A-A325-4F51-A728-E459426FDDDF',
--'997012AD-4795-4305-A203-9305A3FE69F4',
--'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')


--select * from OrdenExamen where idOrdenExamen  in (
--'D1BFB883-3AFB-41A2-9A2C-30B585D9F4CD',
--'8A800FFD-CB10-470A-B357-BF79955A4915',
--'2AF84B8A-A325-4F51-A728-E459426FDDDF',
--'997012AD-4795-4305-A203-9305A3FE69F4',
--'BAE13AA8-6206-4EF8-9BC3-CE3490CF0535')

--pNLS_OrdenesResultado
--pNLS_OrdenesParaResultados
--select convert(varchar(36),'F9044905-BF2F-43E8-83F3-410E84ED6FF3'),'F9044905-BF2F-43E8-83F3-410E84ED6FF3'
--select * from establecimiento where nombre like '%virus%'
--select * from UsuarioAreaProcesamiento where idUsuario = 5421
--Update UsuarioAreaProcesamiento set idAreaProcesamiento = 1 where idUsuario = 5420
--select * from AreaProcesamiento where idAreaProcesamiento in (1,10)
--select * from AreaProcesamientoExamen where idexamen in ('F9044905-BF2F-43E8-83F3-410E84ED6FF3',
--'365F452F-D5A8-4664-9599-53D8034CAA94',
--'251C748B-FE7A-466C-B7CD-C92BEEB79FB5')
--select * from examen where idexamen in ('F9044905-BF2F-43E8-83F3-410E84ED6FF3','251C748B-FE7A-466C-B7CD-C92BEEB79FB5')

--select * from MuestrasQ where estado = 0
	
--select * from usuario where login = 'nruizg'
--select * from usuario where login like '%cabezudo%'



--Carga Resultados quimiolu
drop table #tblResultado
 select  ora.idOrdenResultadoAnalito, mc.codificacion , oe.idexamen, o.idPaciente , mc.codigoLineal , oe.idOrdenExamen-- into #tblResultado
  from Orden o (nolock)            
  inner join OrdenExamen oe (nolock) on oe.idOrden = o.idOrden and o.estado = 1            
  --inner join UsuarioEnfermedadExamen eu (nolock) on oe.idexamen = eu.idexamen and eu.estado = 1 and eu.idUsuario = @idUsuario      
  inner join AreaProcesamientoExamen ape (nolock) on ape.idExamen = oe.idExamen        
  --inner join UsuarioAreaProcesamiento apu (nolock) on apu.idUsuario = @idUsuario and apu.idAreaProcesamiento = ape.idAreaProcesamiento             
  inner join OrdenResultadoAnalito ora (nolock) on ora.idOrdenExamen = oe.idOrdenExamen  and ora.estado = 1       
  inner join OrdenMuestra om (nolock) on om.idOrden = o.idOrden and om.idOrden=oe.idOrden and om.idTipoMuestra=oe.idTipoMuestra             
  inner join MuestraCodificacion mc (nolock) on mc.idMuestraCod = om.idMuestraCod             
  inner join OrdenMaterial oma (nolock) on oma.idOrden=o.idOrden and oma.idOrden=om.idOrden and oma.idOrden=oe.idOrden            
  and oma.idOrdenMuestra = om.idOrdenMuestra and oma.idOrdenExamen=ora.idOrdenExamen and oma.idOrdenExamen=oe.idOrdenExamen            
  inner join OrdenMuestraRecepcion omr (nolock) on omr.idOrden=o.idOrden and om.idOrden=omr.idOrden and oma.idOrden=omr.idOrden     
  and omr.idOrden=oe.idOrden            
  and omr.idOrdenMaterial = oma.idOrdenMaterial and omr.estado = 1 
  and omr.estatusP=6
  and conformeR = 1   
  --and ora.resultado is null
  where mc.codigoLineal in (select distinct codigo from MuestrasQ where estado = 0)-- and codigo= '000000639026' 
  and oe.idexamen in ('F9044905-BF2F-43E8-83F3-410E84ED6FF3','251C748B-FE7A-466C-B7CD-C92BEEB79FB5')
  --
Declare @idEstablecimiento int, @idUsuarioAnalista int, @secuenObtencion int, @idUsuarioVal int
set @idEstablecimiento  = 995 
set @idUsuarioAnalista =  5575
set @secuenObtencion  = 1
set @idUsuarioVal = 3545
--
 DECLARE @cidOrdenResultadoAnalito uniqueidentifier, @ccodificacion varchar(50) , @cidExamen uniqueidentifier, @cidPaciente uniqueidentifier, @ccodificacionlineal varchar(12),@cidOrdenExamen uniqueidentifier
 DECLARE cMuestras CURSOR FOR    
 --
 select * from #tblResultado
 where codigoLineal = '000001273813'
 OPEN cMuestras    
    
 FETCH NEXT FROM cMuestras INTO @cidOrdenResultadoAnalito,@ccodificacion ,@cidExamen, @cidPaciente , @ccodificacionlineal ,@cidOrdenExamen
    
 WHILE @@FETCH_STATUS = 0
 BEGIN    
 --  
 print  'Inicio: ' +  @ccodificacionlineal
 declare @res1 varchar(100),@res2 varchar(100),@res3 varchar(100),@res4 varchar(100),@res5 varchar(100),@res6 varchar(100),@res7 varchar(100),@Resultado varchar(1000), @valornumerico varchar(20),@interpretacion varchar(100),
 @cdRes varchar(20)
 --  conformeP = 1,fechaValidarMuestra = getdate()-7, idUsuarioValidarMuestra = 1957, estatusP = 6, secuenObtencion = null 
 Update OrdenExamen 
 set conforme = 1, 
	 ingresado = 1,
	 fechaIngreso = getdate(),
	 idUsuarioIngreso = @idUsuarioAnalista,
	 validado= 1, 
	 fechaValidado= getdate(),
	 idUsuarioValidado = @idUsuarioVal, 
	 estatusE= 11 
 where idOrdenExamen = @cidOrdenExamen
 --
 select @valornumerico = valornumerico,
		@cdRes = resultado
 from MuestrasQ 
 where estado = 0 
 and codigo = @ccodificacionlineal
 and idExamen = @cidExamen
 print @valornumerico
 print @cdRes
 print @cidExamen
 print  'Inicio 2: ' +  @ccodificacionlineal
 ----
 If @cidExamen = '251C748B-FE7A-466C-B7CD-C92BEEB79FB5'
 Begin
  set @interpretacion =  'Si es < a 33.8 es negativo, si es = a 33.8 es positivo. Si es > a 2080 es positivo, por encima del límite de detección si es < a 4.81 es negativo, por debajo del límite de detección.' --IGG
	if @cdRes = 'REACTIVO'
	Begin
    --REACTIVO
       set @res1 = '[{"AnalitoId":"8738e85b-5fe0-47e3-b4a3-987fdac01de2","Id":"8738E85B-5FE0-47E3-B4A3-987FDAC01DE2","Value":"2629'
	   set @res2 = '","IdOrdenExamen":"'
	   set @res3 = '","IdOrdenResultadoAnalito":"'
	   set @res4 = '","Tipo":"combo","visible":0},{"AnalitoId":"8738e85b-5fe0-47e3-b4a3-987fdac01de2","Id":"3266","Value":"'
	   set @res5 = '","IdOrdenExamen":"'
	   set @res6 = '","IdOrdenResultadoAnalito":"'
	   set @res7 = '","Tipo":"inputtext","visible":0}]'
	   set @Resultado = @res1 + @res2 + convert(varchar(36),@cidOrdenExamen) + @res3 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res4 + @valornumerico + @res5 + convert(varchar(36),@cidOrdenExamen) + @res6 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res7

	   Update OrdenResultadoAnalito set convResultado = 'Positivo - Valor numerico: ' + @valornumerico, resultado = @Resultado, interpretacion = @interpretacion  where idOrdenResultadoAnalito = @cidOrdenResultadoAnalito
	   Update MuestrasQ set estado = 1 where codigo = @ccodificacionlineal and idExamen = @cidExamen
	   print  '1 - fin: ' +  @ccodificacionlineal
	End
	if @cdRes = 'NO REACTIVO'
	Begin
	--NO REACTIVO
       set @res1 = '[{"AnalitoId":"8738e85b-5fe0-47e3-b4a3-987fdac01de2","Id":"8738E85B-5FE0-47E3-B4A3-987FDAC01DE2","Value":"2628'
	   set @res2 = '","IdOrdenExamen":"'
	   set @res3 = '","IdOrdenResultadoAnalito":"'
	   set @res4 = '","Tipo":"combo","visible":0},{"AnalitoId":"8738e85b-5fe0-47e3-b4a3-987fdac01de2","Id":"3265","Value":"'
	   set @res5 = '","IdOrdenExamen":"'
	   set @res6 = '","IdOrdenResultadoAnalito":"'
	   set @res7 = '","Tipo":"inputtext","visible":0}]'
	   set @Resultado = @res1 + @res2 + convert(varchar(36),@cidOrdenExamen) + @res3 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res4 + @valornumerico + @res5 + convert(varchar(36),@cidOrdenExamen) + @res6 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res7
	   Update OrdenResultadoAnalito set convResultado = 'Negativo - Valor numerico: ' + @valornumerico, resultado = @Resultado, interpretacion = @interpretacion  where idOrdenResultadoAnalito = @cidOrdenResultadoAnalito
	   Update MuestrasQ set estado = 1 where codigo = @ccodificacionlineal and idExamen = @cidExamen
	   print  '2 - fin: ' +  @ccodificacionlineal
	End
 End
 If @cidExamen = 'F9044905-BF2F-43E8-83F3-410E84ED6FF3'
 Begin
  set @interpretacion =  'Si es < a 1.10 es Negativo, si es >= a 1.10 es Positivo.'--IGM
	if @cdRes = 'REACTIVO'
	Begin
    --REACTIVO
       set @res1 = '[{"AnalitoId":"cee80b6f-162a-4b2f-8e8c-9bc66b225fba","Id":"CEE80B6F-162A-4B2F-8E8C-9BC66B225FBA","Value":"2633'
	   set @res2 = '","IdOrdenExamen":"'
	   set @res3 = '","IdOrdenResultadoAnalito":"'
	   set @res4 = '","Tipo":"combo","visible":0},{"AnalitoId":"cee80b6f-162a-4b2f-8e8c-9bc66b225fba","Id":"3268","Value":"'
	   set @res5 = '","IdOrdenExamen":"'
	   set @res6 = '","IdOrdenResultadoAnalito":"'
	   set @res7 = '","Tipo":"inputtext","visible":0}]'
	   set @Resultado = @res1 + @res2 + convert(varchar(36),@cidOrdenExamen) + @res3 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res4 + @valornumerico + @res5 + convert(varchar(36),@cidOrdenExamen) + @res6 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res7

	   Update OrdenResultadoAnalito set convResultado = 'Positivo - Valor numerico: ' + @valornumerico, resultado = @Resultado, interpretacion = @interpretacion  where idOrdenResultadoAnalito = @cidOrdenResultadoAnalito

	   Update MuestrasQ set estado = 1 where codigo = @ccodificacionlineal and idExamen = @cidExamen
	   print  '3 - fin: ' +  @ccodificacionlineal
	End
	if @cdRes = 'NO REACTIVO'
	Begin
	   --NO REACTIVO
       set @res1 = '[{"AnalitoId":"cee80b6f-162a-4b2f-8e8c-9bc66b225fba","Id":"CEE80B6F-162A-4B2F-8E8C-9BC66B225FBA","Value":"2631'
	   set @res2 = '","IdOrdenExamen":"'
	   set @res3 = '","IdOrdenResultadoAnalito":"'
	   set @res4 = '","Tipo":"combo","visible":0},{"AnalitoId":"cee80b6f-162a-4b2f-8e8c-9bc66b225fba","Id":"3267","Value":"'
	   set @res5 = '","IdOrdenExamen":"'
	   set @res6 = '","IdOrdenResultadoAnalito":"'
	   set @res7 = '","Tipo":"inputtext","visible":0}]'
	   set @Resultado = @res1 + @res2 + convert(varchar(36),@cidOrdenExamen) + @res3 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res4 + @valornumerico + @res5 + convert(varchar(36),@cidOrdenExamen) + @res6 + convert(varchar(36),@cidOrdenResultadoAnalito) + @res7
	   --
	   Update OrdenResultadoAnalito set convResultado = 'Negativo - Valor numerico: ' + @valornumerico, resultado = @Resultado, interpretacion = @interpretacion where idOrdenResultadoAnalito = @cidOrdenResultadoAnalito
	   --
	   Update MuestrasQ set estado = 1 where codigo = @ccodificacionlineal and idExamen = @cidExamen
	   print  '4 - fin: ' +  @ccodificacionlineal
	End
 End
 --
 --
 FETCH NEXT FROM cMuestras INTO @cidOrdenResultadoAnalito,@ccodificacion ,@cidExamen, @cidPaciente , @ccodificacionlineal ,@cidOrdenExamen 
 END    
    
IF @@FETCH_STATUS <> 0
 CLOSE cMuestras    
 DEALLOCATE cMuestras