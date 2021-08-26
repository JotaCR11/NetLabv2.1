using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.Enums
{
    [Serializable]
    public enum TipoAlerta
    {
        Informativo,
        Restrictivo
    }

    [Serializable]
    public enum HorasComparacion
    {
        Horas24 = 24,
        Horas48 = 48
    }

    [Serializable]
    public enum TipoComparacion
    {
        MayorA,
        MayorIgualA,
        MenorA,
        MenorIgualA
    }

    [Serializable]
    public enum ProcesoValidacion
    {
        CrearOrden,
        AgregarExamen,
        RecepcionMuestra
    }
}
