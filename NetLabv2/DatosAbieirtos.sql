select 
convert(varchar(10),FechaHoraColeccion) as FECHATOMAMUESTRA,
tipomuestra,
convResultado as RESULTADO,
Case When edad between 0 and 4 then '0-4 Años'
	 When edad between 5 and 10 then '5-10 Años' 
	 When edad between 11 and 15 then '11-15 Años'
	 When edad between 16 and 20 then '16-20 Años'
	 When edad between 21 and 25 then '21-25 Años'
	 When edad between 26 and 30 then '26-30 Años'
	 When edad between 31 and 35 then '31-35 Años'
	 When edad between 36 and 40 then '36-40 Años'
	 When edad between 41 and 45 then '36-40 Años'
	 When edad between 46 and 50 then '46-50 Años'
	 When edad between 51 and 55 then '51-55 Años'
	 When edad between 56 and 60 then '56-60 Años'
	 When edad between 61 and 65 then '61-65 Años'
	 When edad between 66 and 70 then '66-70 Años'
	 When edad between 71 and 75 then '71-75 Años'
	 When edad between 76 and 80 then '76-80 Años'
	 When edad between 81 and 85 then '81-85 Años'
	 When edad between 86 and 90 then '86-90 Años'
	 When edad between 91 and 95 then '91-95 Años'
	 When edad between 96 and 100 then '96-100 Años'
else  convert(varchar(2),edad) end edadpaciente_c,
sexopaciente,
i.nombreInstitucion Institucion,
EESSDepOrigen DepOrigen,
EESSProvOrigen ProvOrigen,
EESSDisaOrigen Disa_DiresaOrigen,
EESSRedOrigen RedOrigen
from PruebaMolecularCovid cdc with (nolock)
inner join [INSSQL2_3A\S2K8R204].[NetLab_Nuevo].[dbo].[Institucion] i with (nolock) on i.codigoInstitucion = cdc.Institucion
where convResultado is not null
and EstatusResultado = 'Resultado Verificado'
and fechavalidado is not null

