using System;
using Model;
using DataLayer;
using System.Collections.Generic;

namespace BusinessLayer
{
    public class AdministrarFichasBl
    {
        public List<AdministrarFichas> GetAdministrarFichas(int tipo,int idUsuario, DateTime fechaInicio, DateTime fechaFin, string codigoMuestra)
        {
            using (var AdministrarFichasDal = new AdministrarFichasDal())
            {
                return AdministrarFichasDal.GetAdministrarFichas(tipo,idUsuario, fechaInicio, fechaFin, codigoMuestra);
            }
        }
    }
}
