using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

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
        Resultado = 2
    }
}
