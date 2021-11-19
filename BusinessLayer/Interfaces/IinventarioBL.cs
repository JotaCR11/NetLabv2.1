using Model.InventarioMTV;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLayer.Interfaces
{
    public interface IinventarioBL
    {
        List<BandejaDistribucion> getDistribucionMTV();
        SolicitudMTV getSolicitudMTV(Guid idSolicitudMTV);
        string RecepcionarSolicitudMTV(DistribucionMTV oDistribucionMTV);
        List<BandejaDistribucionRecepcion> getDistribucionRecepcionMTV(int idEstablecimiento, string codigoSolicitudMTV);
        //
        string RegistrarSolicitudMTV(SolicitudMTV oSolicitudMTV);
        string RecepcionarMTV(string idDistribucionMTV, int idUsuario);
        //
        EnvioFechaRecojo ActualizarFechaRecojoMtv(string fechaRecojo, string idSolicitudMtv);
        void ConfirmarFechaRecojoMtv(SolicitudMTV SolicitudMtv);
        void DespachoSolicitudMTV(DespachoMTV despachoMTV);
        string SeguimientoSolicitud(string NroSolicitud, int idEstablecimiento);
        List<EstablecimientoMTV> EstablecimientoMTV(string nombre);
        List<MonitoreoMTV> MonitoreoInventarioMTV(string Establecimiento, DateTime fechaDesde, DateTime fechaHasta);
        //
        void RegistrarObservacionMTV(ObservacionMTV ObservacionMTV);
        DespachoMTV FOR059_DespachoMTV(Guid idSolicitudMtv);
    }
}
