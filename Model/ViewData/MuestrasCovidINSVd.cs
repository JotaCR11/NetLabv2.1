using System;
using System.Collections.Generic;

namespace Model.ViewData
{
    [Serializable]
    public class MuestrasCovidINSVd
    {
        public List<MuestrasporEstado> MuestrasporEstado { get; set; }
        public List<MuestrasporEESS> MuestrasporEESS { get; set; }
    }
    [Serializable]
    public class MuestrasporEstado
    {
        public int id { get; set; }
        public string Region { get; set; }
        public string Diris { get; set; }
        public int dia { get; set; }
        public int Mes { get; set; }
        public int ResPendFinalizar { get; set; }
        public int ResObsVerificador { get; set; }
        public int ResVerificado { get; set; }
        public int PenVerificador { get; set; }
        public int RechazoRom { get; set; }
        public int RechLabRom { get; set; }
        public int RechazoLab { get; set; }
        public int ResPendiente { get; set; }
        public int PendRecepRom { get; set; }
        public int Total { get; set; }
    }
    [Serializable]
    public class MuestrasporEESS
    {
        public string Diris { get; set; }
        public int Mes { get; set; }
        public int dia_1 { get; set; }
        public int dia_2 { get; set; }
        public int dia_3 { get; set; }
        public int dia_4 { get; set; }
        public int dia_5 { get; set; }
        public int dia_6 { get; set; }
        public int dia_7 { get; set; }
        public int dia_8 { get; set; }
        public int dia_9 { get; set; }
        public int dia_10 { get; set; }
        public int dia_11 { get; set; }
        public int dia_12 { get; set; }
        public int dia_13 { get; set; }
        public int dia_14 { get; set; }
        public int dia_15 { get; set; }
        public int dia_16 { get; set; }
        public int dia_17 { get; set; }
        public int dia_18 { get; set; }
        public int dia_19 { get; set; }
        public int dia_20 { get; set; }
        public int dia_21 { get; set; }
        public int dia_22 { get; set; }
        public int dia_23 { get; set; }
        public int dia_24 { get; set; }
        public int dia_25 { get; set; }
        public int dia_26 { get; set; }
        public int dia_27 { get; set; }
        public int dia_28 { get; set; }
        public int dia_29 { get; set; }
        public int dia_30 { get; set; }
        public int dia_31 { get; set; }
        public int total { get; set; }
    }

    [Serializable]
    public class MuestrasInsGeneral
    {
        public List<MuestrasLaboratorioEstado> ListaMuestrasLaboratorioEstado { get; set; }
        public List<MuestrasLaboratorioExamenEstado> ListaMuestrasLaboratorioExamenEstado { get; set; }
        public List<MuestrasInsTotal> ListaMuestrasInsTotal { get; set; }
    }
    [Serializable]
    public class MuestrasLaboratorioEstado
{
        public string Laboratorio { get; set; }
        public int ResultadoPendienteFinalizar { get; set; }
        public int ResultadoRechazoVerificacion { get; set; }
        public int ResultadoPendienteVerificacion { get; set; }
        public int ResultadoVerificado { get; set; }
        public int ResultadoPendiente { get; set; }
        public int total { get; set; }
    }
    [Serializable]
    public class MuestrasLaboratorioExamenEstado
    {
        public string Laboratorio { get; set; }
        public string Examen { get; set; }

        public int ResultadoPendienteFinalizar { get; set; }
        public int ResultadoRechazoVerificacion { get; set; }
        public int ResultadoPendienteVerificacion { get; set; }
        public int ResultadoVerificado { get; set; }
        public int ResultadoPendiente { get; set; }
        public int total { get; set; }
    }
    [Serializable]
    public class MuestrasInsTotal
    {
        public int idMuestrasIns { get; set; }
        public string codigoOrden { get; set; }
        public string Laboratorio { get; set; }
        public string examen { get; set; }
        public string fechaRegistro { get; set; }
        public string fechaRecepcionRom { get; set; }
        public string fechaRecepcionLab { get; set; }
        public string fechaValidadoLab { get; set; }
        public string fechaIngresoResultado { get; set; }
        public string fechaValidado { get; set; }
        public string EstatusResultado { get; set; }
    }
}
