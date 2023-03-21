using System;
using System.ComponentModel;

namespace Model.Enums
{
    [Serializable]
    public enum MotivoLiberacion
    {
        //[Description("Datos Paciente")]
        //DatosPaciente = 1,
        //[Description("Fecha de Ingreso ROM")]
        //FechaIngresoROM = 2,
        //[Description("Dato Clínico")]
        //DatoClinico = 3,
        //[Description("Código de Muestra")]
        //Codificacion = 4,
        //[Description("Fecha/Hora Evaluación")]
        //FechaEvaluacionFicha = 5,
        //[Description("Fecha Solicitud")]
        //FechaSolicitud = 6,
        //[Description("Fecha Obtención de Muestra")]
        //FechaObtencionMuestra = 7,
        //[Description("Solicitante")]
        //Solicitante = 8,
        //[Description("Nro. de Oficio")]
        //NnroOficio = 9,
        //[Description("EESS de Origen")]
        //EESSOrigen = 10
        [Description("EESS de Origen")]
        EESSOrigen = 1,
        [Description("Resultado")]
        Resultado = 2,
        [Description("Paciente_Nombres")]
        Paciente_Nombres = 3,
        [Description("Paciente_Apellido_Paterno")]
        Paciente_Apellido_Paterno = 4,
        [Description("Paciente_Apellido_Materno")]
        Paciente_Apellido_Materno = 5,
        [Description("Paciente_direccion")]
        Paciente_direccion = 6,
        [Description("Paciente_telefono")]
        Paciente_telefono = 7,
        [Description("Fecha de Nacimiento")]
        FechaNacimiento = 8,
        [Description("Tipo de Muestra")]
        TipoMuestra = 9
    }
}