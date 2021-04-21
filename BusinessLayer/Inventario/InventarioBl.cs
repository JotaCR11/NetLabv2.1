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
        public List<BandejaDistribucionRecepcion> getDistribucionRecepcionMTV(int idEstablecimiento)
        {
            using (var InventarioDal = new InventarioDal())
            {
                return InventarioDal.getDistribucionRecepcionMTV(idEstablecimiento);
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
    }
}
