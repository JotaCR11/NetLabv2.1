select * from orden where observacion like '%odk%' and idEstablecimiento = 22533 order by codigoOrden
select * from orden where observacion like '%odk%' and idEstablecimiento = 22536 order by codigoOrden
select * from orden where observacion like '%odk%' and idEstablecimiento = 22538 order by codigoOrden
select * from orden where observacion like '%odk%' and idEstablecimiento = 22540 order by codigoOrden
pNLI_GenerarCodigosMuestra

select * from paciente where nroDocumento=  '42239147'
OrdenExamenOrdenMuestra

select max(codigoLineal) from MuestraCodificacion
select * from MuestraCodificacion where idEstablecimiento = 1991 order by 4
--Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)  
Select * from ordenmuestra where idMuestraCod = '4CC235F8-4FAE-42F3-A163-003CD5F7EA11'
select * from OrdenMaterial where idOrden = '3DE3C656-5ED4-4A1A-97E7-6ECF8B3F0431'
select * from OrdenExamen where idOrden = '3DE3C656-5ED4-4A1A-97E7-6ECF8B3F0431' and idExamen = '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667'
select * from OrdenExamenOrdenMuestra where idOrdenExamen = '100AD145-A0F0-4E7B-8B19-7FCE7D7F2E77'
select * from OrdenExamenOrdenMuestra where idOrdenMuestra in (Select idOrdenMuestra from OrdenMuestra where idMuestraCod in(select idMuestraCod from MuestraCodificacion where idEstablecimiento = 22533))
select * from ordenExamen where idOrden in (
select idorden from orden where observacion like '%odk%' and idEstablecimiento = 22533
inner join )
and idExamen = '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667'
and codigoExamen is null


select * from MuestraCodificacion where idEstablecimiento = 22540 and codigoLineal is null order by codigoLineal
DECLARE @Description AS nvarchar(400)
DECLARE cidOrden CURSOR FOR select distinct  o.idOrden from orden o inner join ordenexamen oe on o.idorden = oe.idorden where idEstablecimiento = 22533 and codigoExamen is null
OPEN cidOrden

FETCH NEXT FROM cidOrden INTO @Description

WHILE @@fetch_status = 0

BEGIN
	declare @codigoLineal varchar(12)
    PRINT @Description
	Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)  from MuestraCodificacion
	print @codigoLineal
	--select codigoExamen from OrdenExamen where idOrden =@Description and idExamen = '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667'
	Update MuestraCodificacion set codigoLineal = @codigoLineal where idmuestraCod = @Description
    FETCH NEXT FROM cidOrden INTO @Description

END

CLOSE cidOrden

DEALLOCATE cidOrden

declare @otpt varchar(50)
exec pNLI_GenerarCodigosMuestra 1991, @otpt OUTPUT
select @otpt


DECLARE @Description AS nvarchar(400),@codigoOrden2 varchar(20)
DECLARE cidOrden CURSOR FOR select distinct  o.idOrden,codigoORden from orden o  where idEstablecimiento = 1991 order by 2
OPEN cidOrden

FETCH NEXT FROM cidOrden INTO @Description,@codigoOrden2

WHILE @@fetch_status = 0

BEGIN
	declare @codigoOrden varchar(12), @idmuestraCod uniqueidentifier
    PRINT @Description
	declare @otpt varchar(50)
	exec pNLI_GenerarCodigosMuestra 1991, @otpt OUTPUT
	--select @otpt
	print @otpt
	---
	declare @codigoLineal varchar(12)
    --PRINT @Description
	Select @codigoLineal = RIGHT('000000000000' + Ltrim(Rtrim(Max(isnull(codigoLineal,0))+1)),12)  from MuestraCodificacion
	print @codigoLineal
	print '--------------------'
	--select codigoExamen from OrdenExamen where idOrden =@Description and idExamen = '1B2BEC28-772C-49DF-BCC2-85E0C5CCA667'
	--Update MuestraCodificacion set codigoLineal = @codigoLineal where idmuestraCod = @Description
	set @idmuestraCod = NEWID()
	Insert into MuestraCodificacion (idMuestraCod,idEstablecimiento,codificacion,estado,fechaEdicion,idUsuarioRegistro,codigoLineal)
	values (@idmuestraCod,1991,@otpt,1,getdate(),2461,@codigoLineal)
	--

    FETCH NEXT FROM cidOrden INTO @Description ,@codigoOrden2

END

CLOSE cidOrden

DEALLOCATE cidOrden  

------------

select * from ORden where idEstablecimiento = 1991 order by codigoOrden
select * from MuestraCodificacion where idEstablecimiento = 1991 order by codificacion

--Update OrdenMuestra set idMuestraCod = '7C8CF2A0-741D-4D94-B467-5C68436AC8EE'   where idOrden = 'A4FFDA96-3DD5-44A8-ADF1-8C449C760235'  
--Update OrdenMuestra set idMuestraCod = '8170973C-AFF4-41E5-92B0-48FBD94D6C90'   where idOrden = 'ED74A6ED-A05D-43E8-964B-8AD13BC7B4B8'  
--Update OrdenMuestra set idMuestraCod = '48FDC72E-9C41-4463-990E-4C555845A336'   where idOrden = '2DA8A66A-7416-48F8-B38D-956F7F5FF213'  
--Update OrdenMuestra set idMuestraCod = 'C53E5F7C-EF61-4844-9F47-E3E4B5313754'   where idOrden = 'F4D979EA-A136-47DF-AFFC-A08EB28AA699'  
--Update OrdenMuestra set idMuestraCod = '37C52553-3C31-4790-8233-E4DC9FFF1DB3'   where idOrden = '53E89B96-F465-4C8B-B1F8-56CF397F421B'  
--Update OrdenMuestra set idMuestraCod = 'EAB77ABC-53DB-4568-8899-8DB8CDE2F2DC'   where idOrden = '2F805ADD-21E7-4730-BFB3-0A152D99119E'  
--Update OrdenMuestra set idMuestraCod = '6D752D2F-11EC-4EDE-B673-A238B2514939'   where idOrden = '4F59A7ED-923C-4720-AFB1-E40F3C4460BD'  
--Update OrdenMuestra set idMuestraCod = 'A68DD09B-E600-4C92-9786-71D93BABC9B5'   where idOrden = '4D02B86A-5602-4823-A914-7797E2D202FB'  
--Update OrdenMuestra set idMuestraCod = '70986C13-8DE2-4DEA-AF3E-E0BBDDBB4288'   where idOrden = 'D047D9B1-C211-4DB5-8CF6-F57A17CD689A'  
--Update OrdenMuestra set idMuestraCod = '81DA61AC-E050-4FA9-9F11-7238EAE9F833'   where idOrden = '6CE7A85F-6185-4315-9873-ED64B7EA185E'  
--Update OrdenMuestra set idMuestraCod = '18184090-9CF5-422D-B68B-07970E4FC0A5'   where idOrden = '1A8664FC-A926-4864-987F-5F1BB09FC8CC'  
--Update OrdenMuestra set idMuestraCod = '6456E69A-B5CA-4C3E-88BD-351A6658E45D'   where idOrden = '8D8CB6B7-27C0-4D42-9A97-0B39F0207593'  
--Update OrdenMuestra set idMuestraCod = '66874F3E-4AA9-4844-AB23-75904CD3E292'   where idOrden = '10D5B9AF-0947-4223-926A-A24FBDBCF5E2'  
--Update OrdenMuestra set idMuestraCod = 'A0FA6E7C-8C56-44C7-B2D3-92FB835D3CA4'   where idOrden = 'A542EAFA-AC4A-4F83-8823-ECCBF2E7988B'  
--Update OrdenMuestra set idMuestraCod = '99E033EA-87A5-4F88-9076-42C77E15D631'   where idOrden = '1CF52506-01C0-4AC7-B9E8-43EE4AA286C3'  
--Update OrdenMuestra set idMuestraCod = '98307115-7029-42B8-ADEE-31567746B5ED'   where idOrden = 'F8B7FC3E-9EC2-47C0-AD31-3B230961E6BB'  
--Update OrdenMuestra set idMuestraCod = '01D79286-7033-49CC-A115-C9AA21394FC3'   where idOrden = '977EF882-952C-491E-9BF4-1724F5BCCD13'  
--Update OrdenMuestra set idMuestraCod = 'AE6D0B84-72B4-473C-9005-D17CA0CC34E1'   where idOrden = 'B5B86F36-EAFA-4489-8537-EEB94AA75C37'  
--Update OrdenMuestra set idMuestraCod = '1113F4BA-2F87-44A0-844C-26B9D6444281'   where idOrden = '26E5B126-AAF0-4C60-97C5-B2F84BA81778'  

--Update OrdenExamen set codigoExamen = '000000082502'  where idOrdenExamen = '1E79E967-DC74-4CE8-8D3B-2B2A7580C0E0'  
--Update OrdenExamen set codigoExamen = '000000082503'  where idOrdenExamen = 'C147F8A2-E1BB-4376-903B-ADC014DD8DB9'  
--Update OrdenExamen set codigoExamen = '000000082504'  where idOrdenExamen = 'B9D2CDE5-FA71-4D3A-A22E-0D842AAC1D9D'  
--Update OrdenExamen set codigoExamen = '000000082505'  where idOrdenExamen = '26EDD181-0756-4265-8BFE-7FCDE382626C'  
--Update OrdenExamen set codigoExamen = '000000082506'  where idOrdenExamen = '0F6CD027-F450-42AD-BCBF-D75E84A5D607'  
--Update OrdenExamen set codigoExamen = '000000082507'  where idOrdenExamen = '1CE0A0F6-A237-40C4-80B8-CA218ECB7EFE'  
--Update OrdenExamen set codigoExamen = '000000082508'  where idOrdenExamen = '850CE2B7-C804-4221-B326-098D6D2C757F'  
--Update OrdenExamen set codigoExamen = '000000082509'  where idOrdenExamen = '7E40648F-3CB6-4D37-ABD7-AD581F45FC02'  
--Update OrdenExamen set codigoExamen = '000000082510'  where idOrdenExamen = '59853B00-889B-4717-B787-32B18B865D19'  
--Update OrdenExamen set codigoExamen = '000000082511'  where idOrdenExamen = '7DA560CF-38EA-42B4-AAF0-08B545BA8950'  
--Update OrdenExamen set codigoExamen = '000000082512'  where idOrdenExamen = 'E3A1101A-FA18-4FA8-997D-B2E33E97ED4F'  
--Update OrdenExamen set codigoExamen = '000000082513'  where idOrdenExamen = '00D5DDBE-AAA2-4E20-8FB6-188EBE8607D8'  
--Update OrdenExamen set codigoExamen = '000000082514'  where idOrdenExamen = '7CFA8720-FAE2-4E04-B7D0-9187635ABA77'  
--Update OrdenExamen set codigoExamen = '000000082515'  where idOrdenExamen = '3CE043ED-4718-48EE-8EFB-E8063857EC05'  
--Update OrdenExamen set codigoExamen = '000000082516'  where idOrdenExamen = '8AFAE443-DFED-4244-BD58-4E373A829D25'  
--Update OrdenExamen set codigoExamen = '000000082517'  where idOrdenExamen = '671BA207-628E-4032-B19E-E6F22A704E0A'  
--Update OrdenExamen set codigoExamen = '000000082518'  where idOrdenExamen = 'F997DAE0-938C-4A14-B1F8-B3F3D5B1D1CD'  
--Update OrdenExamen set codigoExamen = '000000082519'  where idOrdenExamen = '83B6AF5E-4DCC-48D4-A90F-ABE078A6729E'  
--Update OrdenExamen set codigoExamen = '000000082520'  where idOrdenExamen = 'F4A8105A-8871-46DF-96A5-EDEB853529ED'  

