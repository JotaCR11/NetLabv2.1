using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.InventarioMTV
{
    public class DistribucionMTV : General
    {
        public Guid idDistribucionMTV { get; set; }
        public Guid idSolicitudMTV { get; set; }
        public int idEstablecimientoRecepcion { get; set; }
        public int estatusRecepcion { get; set; }
        public int cantidadAsignadoMtv { get; set; }
        public string nroLoteMTV { get; set; }
    }
    public class BandejaDistribucion
    {
        public Guid idDistribucionMTV { get; set; }
        public Guid idSolicitudMTV { get; set; }
        public string estadoSolicitud { get; set; }
        public string codigoSolicitudMTV { get; set; }
        public string establecimiento { get; set; }
        public DateTime? fechaEnvioSolicitudMTV { get; set; }
        public int cantidadAsignadoMtv { get; set; }
        public int cantidadSolicitadoMtv { get; set; }
        public DateTime? fechaAsignaMTV { get; set; }
    }
    public class SolicitudMTV : General
    {
        public Guid idSolicitudMTV { get; set; }
        public string codigoSolicitudMTV { get; set; }
        public int cantidadSolicitadoMtv { get; set; }
        public DateTime fechaEnvioSolicitudMTV { get; set; }
        public int estatusR { get; set; }
        public int idEstablecimiento { get; set; }
        public string Establecimiento { get; set; }
    }
    public class BandejaDistribucionRecepcion
    {
        public Guid idDistribucionMTV { get; set; }
        public Guid idSolicitudMTV { get; set; }
        public string estadoRecepcionMTV { get; set; }
        public string estadoSolicitud { get; set; }
        public string codigoSolicitudMTV { get; set; }
        public DateTime? fechaEnvioSolicitudMTV { get; set; }
        public int cantidadAsignadoMtv { get; set; }
        public DateTime? fechaAsignaMTV { get; set; }
        public DateTime? fechaRecepcionMTV { get; set; }
        
    }
}
