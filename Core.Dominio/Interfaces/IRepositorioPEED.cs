//using Core.DAL;
using Core.Modelo;
using System.Collections.Generic;
using static Core.Modelo.PEED;

namespace Core.Dominio.Interfaces
{
    public interface IRepositorioPEED
    {
        void AgregarMaterial(PEEDMaterial material);
        void AgregarPanel(PEEDPanel panel);
        void AgregarEvaluacion(PEEDEvaluacion evaluacion);

        List<PEEDMaterial> ObtenerMateriales();
        List<PEEDPanel> ObtenerPaneles();
        List<PEEDPanel> ObtenerPaneles(string filtro);
        List<PEEDEvaluacion> ObtenerEvaluaciones();
        List<PEEDEvaluacion> ObtenerEvaluaciones(string filtro);
    }
}
