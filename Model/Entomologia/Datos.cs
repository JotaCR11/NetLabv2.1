using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.Entomologia
{
    [Serializable]
    public class DatosGenerales
    {
        public List<TipoColeccion> tipoColeccion { get; set; }
        public List<TipoVector> tipoVector { get; set; }
        public List<Estado> estado { get; set; }
        public List<Especie> especie { get; set; }
        public List<EstadoVector> estadoVector { get; set; }
        public List<MotivoRechazo> motivoRechazo { get; set; }
    }
    [Serializable]
    public class MotivoRechazo
    {
        public int idMotivoRechazo { get; set; }
        public string descripcion { get; set; }
    }
    [Serializable]
    public class TipoColeccion
    {
        public int idTipoColeccion { get; set; }
        public string descripcion { get; set; }
    }
    [Serializable]
    public class TipoVector
    {
        public int idTipoVector { get; set; }
        public string descripcion { get; set; }
    }
    [Serializable]
    public class Estado
    {
        public int idEstado { get; set; }
        public string descripcion { get; set; }
    }
    [Serializable]
    public class Especie
    {
        public int idEspecie { get; set; }
        public string descripcion { get; set; }
    }
    [Serializable]
    public class EstadoVector
    {
        public int idEstadoVector { get; set; }
        public string descripcion { get; set; }
    }
    [Serializable]
    public class BandejaOrden
    {
        public string codigoOrden { get; set; }
        public string codigoMuestra { get; set; }
        public string nroOficio { get; set; }
        public string eessEnvio { get; set; }
        public string fechaRegistro { get; set; }
        public string fechaIngresoINS { get; set; }
        public string fechaRecepcionINS { get; set; }
        public string totalVectores { get; set; }
        public string Estado { get; set; }
        public string localidad { get; set; }
    }
    [Serializable]
    public class BandejaOrdenResultado
    {
        public string codigoOrden { get; set; }
        public string codigoMuestra { get; set; }
        public string nroOficio { get; set; }
        public string eessEnvio { get; set; }
        public string fechaRegistro { get; set; }
        public string fechaIngresoINS { get; set; }
        public string totalVectores { get; set; }
        public string localidad { get; set; }
        public string Estado { get; set; }
    }

    //[Serializable]
    //public class Orden
}
