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
        public string confirmarFechaRecojo { get; set; }
        public DateTime? fechaRecojoMtv { get; set; }
        public DateTime? fechaRecojoDespacho { get; set; }

        public string institucionPersonalRecojo { get; set; }
        public string datosPersonalRecojo { get; set; }
        public string nroDocumentoIdentidadPersonalRecojo { get; set; }

        
    }
    public class DespachoMTV : General
    {
        public Guid idDistribucionMTV { get; set; }
        public Guid idSolicitudMTV { get; set; }
        public string nroOficio { get; set; }
        public string nroGuiaEnvio { get; set; }
        public string fecVctoLote { get; set; }
        public string nroOrdenCompra { get; set; }
        public string nroPecosa { get; set; }
        public string nroLoteMTV { get; set; }
        public string cantidadAsignadoMtv { get; set; }
        public string cantidadSolicitadoMtv { get; set; }
        public byte[] imgDocumentoIdentidadRecojo { get; set; }
        public string fechaRecojo { get; set; }
        public string NroDocCourier { get; set; }
        public string Establecimiento { get; set; }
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
        public byte[] imgDocumentoIdentidadRecojo { get; set; }
        public byte[] imgSolicitudRecojo { get; set; }
        public string fechaRecojo { get; set; }
        public string imgSolicitud { get; set; }
        public string Usuario { get; set; }
        public Guid imgSolicitud2 { get; set; }

        public string institucionPersonalRecojo { get; set; }
        public string datosPersonalRecojo { get; set; }
        public string nroDocumentoIdentidadPersonalRecojo { get; set; }

        public int Pecosa { get; set; }
        public string rutaImg { get; set; }

    }
    public class ObservacionMTV: General
    {
        public int idObservacionMtv { get; set; }
        public Guid idSolicitudMTV { get; set; }
        public string codigoSolicitudMTV { get; set; }
        public int cantidadAfectadoMtv { get; set; }
        public int cantidadAsignadaMtv { get; set; }
        public string glosa { get; set; }
        public byte[] imgSustento { get; set; }
    }
    public class BandejaDistribucionRecepcion
    {
        public Guid idDistribucionMTV { get; set; }
        public Guid idSolicitudMTV { get; set; }
        public string estadoRecepcionMTV { get; set; }
        public string estadoSolicitud { get; set; }
        public string estadoFechaRecojoMTV { get; set; }
        public string codigoSolicitudMTV { get; set; }
        public DateTime? fechaEnvioSolicitudMTV { get; set; }
        public int cantidadAsignadoMtv { get; set; }
        public DateTime? fechaAsignaMTV { get; set; }
        public DateTime? fechaRecepcionMTV { get; set; }
        public DateTime? fechaRecojoMTV { get; set; }
        public byte[] imgDocumentoIdentidadRecojo { get; set; }
        public byte[] imgSolicitudRecojo { get; set; }
    }
    public class EnvioFechaRecojo
    {
        public DateTime? FechaAtencionMtv { get; set; }
        public string UsuarioAtencion { get; set; }
        public int NroMtvSolicitado { get; set; }
        public int NroMtvAsignado { get; set; }
        public DateTime? fechaRecojoMtv { get; set; }
        public Guid idSolicitudMTV { get; set; }
        public string email { get; set; }
    }
    public class SeguimientoInventario
    {
        public string SolicitudGenerada { get; set; }
        public string SolicitudAceptada { get; set; }
        public string ProcesoAtencion { get; set; }
        public string Despacho { get; set; }
        public string Despachado { get; set; }
        public string ConfirmarRecepcion { get; set; }
        public string NroSolicitud { get; set; }
    }
    public class SolicitudPDF
    {
        public Establecimiento sEstablecimiento { get; set; }
        public Laboratorio laboratorio { get; set; }
        public string NroMtvSolicitado { get; set; }
        public DateTime fechaEnvioSolicitudMTV { get; set; }
        public string UsuarioRegistro { get; set; }
    }
    public class EstablecimientoMTV
    {
        public int data { get; set; }
        public string value { get; set; }
    }
    public class MonitoreoMTV
    {
        public string Establecimiento { get; set; }
        public int Utilizado { get; set; }
        public int Enviado { get; set; }
        public string Mes { get; set; }
        public string Anio { get; set; }
    }
}
