using DataLayer;
using Model.Entomologia;
using System;
using System.Collections.Generic;

namespace BusinessLayer
{
    public class EntomologiaBl
    {
        public DatosGenerales DatosGenerales(int tipo)
        {
            using (var entomologiaDal = new EntomologiaDal())
            {
                return entomologiaDal.DatosGenerales(tipo);
            }
        }
        public List<BandejaOrden> ListarOrdenes(string codigoOrden, string nroOficio, DateTime fechaInicio, DateTime fechaFin)
        {
            using (var entomologiaDal = new EntomologiaDal())
            {
                return entomologiaDal.ListarOrdenes(codigoOrden, nroOficio, fechaInicio,fechaFin);
            }
        }
        public List<BandejaOrdenResultado> ListarOrdenesResultado(string codigoOrden, string nroOficio, DateTime fechaInicio, DateTime fechaFin)
        {
            using (var entomologiaDal = new EntomologiaDal())
            {
                return entomologiaDal.ListarOrdenResultado(codigoOrden, nroOficio, fechaInicio, fechaFin);
            }
        }
    }
}
