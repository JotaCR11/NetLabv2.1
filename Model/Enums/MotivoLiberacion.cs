using System;
using System.ComponentModel;

namespace Model.Enums
{
    [Serializable]
    public enum MotivoLiberacion
    {
        [Description("EESS de Origen")]
        EESSOrigen = 1,
        [Description("Resultado")]
        Resultado = 2
        //[Description("Paciente")]
        //Paciente = 3,        
        //[Description("Fecha de Nacimiento")]
        //FechaNacimiento = 4,
        //[Description("Tipo de Muestra")]
        //TipoMuestra = 5,
        //[Description("Fecha de Toma de Muestra")]
        //Fecha_Muestra = 6,
        //[Description("Fecha de Recpeción Muestra")]
        //Fecha_Recepcion = 7
    }
}