
namespace Model.ViewData
{
    public class MuestraCodificacionVd
    {
        public class GenerarCodigos
        {
            public int IdEstablecimiento { get; set; }
            public int CantidadMuestras { get; set; }
        }

        public class CodigosGenerados
        {
            public string Codificacion { get; set; }
            public string CodigoLineal { get; set; }
        }
    }
}
