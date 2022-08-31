select * from Categoriadato where idCategoriaDato in(165,172)
select * from dato where iddato = 570
select * from DatoCategoriaDato where idCategoriaDato in(165,172)

select * from Dato where idDato in (select idDato from DatoCategoriaDato where idCategoriaDato in(165,172))

pNLI_InsertarRegistroCovidFallido
557	Tos
558	Dolor de garganta
559	Congestión nasal
560	Dificultad respiratoria
561	Fiebre/Escalofrío
562	Malestar general
563	Diarrea
564	Nauseas/Vomitos
565	Cefalea
566	Irritabilidad/Confusión
567	Dolor Muscular
568	Dolor Adbominal
569	Dolor Pecho
570	Dolor Articulaciones
571	Otros

578	Comorbilidad - Emabarzo
579	Comorbilidad - Enf. Cardiovascular
580	Comorbilidad - Diabetes
581	Comorbilidad - Enf. Hepática
582	Comorbilidad - Enf. Crónica Neurológica o Neuromuscular
583	Comorbilidad - Pos Parto(< 6 semenas)
584	Comorbilidad - Inmunodeficiencia (Incluye VIH)
585	Comorbilidad - Enf. Renal
586	Comorbilidad - Daño Hepático


select * from ResultadoValidadoCovid


Create table PruebaMolecularCovid(
idPruebaMolecularCovid	int identity(1,1),
Institucion	varchar(100),
EESSDepOrigen	varchar(100),
EESSProvOrigen	varchar(100),
EESSDistOrigen	varchar(100),
EESSDisaOrigen	varchar(100),
EESSRedOrigen	varchar(100),
EESSMicroRedOrigen	varchar(100),
EstablecimientoOrigen	varchar(100),
EESSDepDestino	varchar(100),
EESSProvDestino	varchar(100),
EESSDistDestino	varchar(100),
EESSDisaDestino	varchar(100),
EESSRedDestino	varchar(100),
EESSMicroRedDestino	varchar(100),
EESS_LAB_Destino	varchar(100),
tipodoc	varchar(20),
DocIdentidad	varchar(100),
DepartamentoPacienteReniec	varchar(100),
ProvinciaPacienteReniec	varchar(100),
DistritoPacienteReniec	varchar(100),
direccionReniec	varchar(100),
idUbigeoReniec	varchar(6),
idUbigeoActual	varchar(6),
DepartamentoPacienteActual	varchar(100),
ProvinciaPacienteActual	varchar(100),
DistritoPacienteActual	varchar(100),
direccionActual	varchar(100),
celular1	varchar(10),
celular2	varchar(10),
ocupacion	varchar(100),
tipoSeguroSalud	varchar(100),
fechaNacimiento	varchar(20),
Nombre_Apellido_Paciente	varchar(100),
ApellidoPaternoPaciente	varchar(100),
ApellidoMaternoPaciente	varchar(100),
nombrePaciente	varchar(100),
edad	varchar(100),
SexoPaciente	varchar(100),
TipoMuestra	varchar(100),
Enfermedad	varchar(100),
nombreExamen	varchar(100),
Fecha_Hora_Registro_Orden	varchar(20),
fechaRegistroOrden	varchar(20),
MesFechaRegistroOrden	varchar(50),
FechaHoraColeccion	varchar(20),
FechaHoraValidado	varchar(20),
CriteriosRechazo	varchar(100),
Resultado	varchar(50),
EstatusResultado	varchar(50),
Tos	varchar(10),
Dolor_garganta	varchar(10),
Congestion_nasal	varchar(10),
Dificultad_respiratoria	varchar(10),
Fiebre_Escalofrío	varchar(10),
Malestar_general	varchar(10),
Diarrea	varchar(10),
Nauseas_Vomitos	varchar(10),
Cefalea	varchar(10),
Irritabilidad_Confusion	varchar(10),
Dolor_Muscular	varchar(10),
Dolor_Adbominal	varchar(10),
Dolor_Pecho	varchar(10),
Dolor_Articulaciones	varchar(10),
OtrosSintomas	varchar(300),
comorbilidad_Emabarzo	varchar(10),
comorbilidad_EnfCardiovascular	varchar(10),
comorbilidad_Diabetes	varchar(10),
comorbilidad_EnfHepatica	varchar(10),
comorbilidad_EnfCronicaNeurologica	varchar(10),
comorbilidad_PosParto	varchar(10),
comorbilidad_Inmunodeficiencia	varchar(10),
comorbilidad_EnfRenal	varchar(10),
comorbilidad_DanioHepatico	varchar(10),
    PRIMARY KEY (ID)
)


select * from usuario where login like  '%salvatierra%'