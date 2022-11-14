using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.Entomologia
{
    [Serializable]
    public enum Tipo
    {
        TipoVector = 1,
        TipoColeecion = 2,
        EstadoVector = 3,
        IdentificacionTaxonomica = 4,
        Estado = 5,
        MotivoRechazo = 6
    }
}
