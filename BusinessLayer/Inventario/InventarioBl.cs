using BusinessLayer.Interfaces;
using DataLayer.InventarioMTV;
using System.Collections.Generic;
using Model.InventarioMTV;
using System;

namespace BusinessLayer.Inventario
{
    public class InventarioBl : IinventarioBL
    {
        public List<BandejaDistribucion> getDistribucionMTV()
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.getDistribucionMTV();
            }
        }

        public SolicitudMTV getSolicitudMTV(Guid idSolicitudMTV)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.getSolicitudMTV(idSolicitudMTV);
            }
        }
        public string RecepcionarSolicitudMTV(DistribucionMTV oDistribucionMTV)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.RecepcionarSolicitudMTV(oDistribucionMTV);
            }
        }
        public List<BandejaDistribucionRecepcion> getDistribucionRecepcionMTV(int idEstablecimiento, string codigoSolicitudMTV)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.getDistribucionRecepcionMTV(idEstablecimiento, codigoSolicitudMTV);
            }
        }

        public string RegistrarSolicitudMTV(SolicitudMTV oSolicitudMTV)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.RegistrarSolicitudMTV(oSolicitudMTV);
            }
        }

        public string RecepcionarMTV(string idDistribucionMTV, int idUsuario)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.RecepcionarMTV(idDistribucionMTV,idUsuario);
            }
        }

        public EnvioFechaRecojo ActualizarFechaRecojoMtv(string fechaRecojo, string idSolicitudMtv)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.ActualizarFechaRecojoMtv(fechaRecojo, idSolicitudMtv);
            }
        }

        public void ConfirmarFechaRecojoMtv(SolicitudMTV oSolicitudMTV)
        {
            using (var InventarioDal = new InventarioDal())
            {
                InventarioDal.ConfirmarFechaRecojoMtv(oSolicitudMTV);
            }
        }
       
        public void DespachoSolicitudMTV(DespachoMTV despachoMtv)
        {
            using (var InventarioDal = new InventarioDal())
            {
                InventarioDal.DespachoSolicitudMTV(despachoMtv);
            }
        }

        public string SeguimientoSolicitud(string NroSolicitud, int idEstablecimiento)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.SeguimientoSolicitud(NroSolicitud, idEstablecimiento);
            }
        }

        public List<EstablecimientoMTV> EstablecimientoMTV(string nombre)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.EstablecimientoMTV(nombre);
            }
        }
        public List<MonitoreoMTV> MonitoreoInventarioMTV(string Establecimiento, DateTime fechaDesde, DateTime fechaHasta)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.MonitoreoInventarioMTV(Establecimiento,fechaDesde,fechaHasta);
            }
        }

        public void RegistrarObservacionMTV(ObservacionMTV ObservacionMTV)
        {
            using (var InventarioDal = new InventarioDal())
            {
                InventarioDal.RegistrarObservacionMTV(ObservacionMTV);
            }
        }
        public DespachoMTV FOR059_DespachoMTV(Guid idSolicitudMtv)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.FOR059_DespachoMTV(idSolicitudMtv);
            }
        }
    }
}
