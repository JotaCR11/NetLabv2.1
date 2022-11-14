using System;

namespace Model.Entomologia
{
    public class Orden
    {
        public Guid idOrden { get; set; }
        public string codigoOrden { get; set; }
        public string nroOficio { get; set; }
        public int idEstablecimientoOrigen { get; set; }
        public int idEstablecimientoEnvio { get; set; }
        public string observacion { get; set; }
        public int totalVectores { get; set; }
        public string solicitante { get; set; }
        public DateTime fechaIngresoINS { get; set; }
        public DateTime fechaRecepcionINS { get; set; }
        public Estado Estado { get; set; }
        public DateTime fechaRegistro { get; set; }
        public int idUsuarioRegistro { get; set; }
    }
}
