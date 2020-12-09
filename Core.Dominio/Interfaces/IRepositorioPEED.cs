//using Core.DAL;
using Core.Modelo;
using System.Collections.Generic;
using static Core.Modelo.PEED;

namespace Core.Dominio.Interfaces
{
    public interface IRepositorioPEED
    {
        void AgregarMaterial(PEEDMaterial material);
        void AgregarPanel(PEEDPanel panel, int idLaboratorio);
        void AgregarEvaluacion(PEEDEvaluacion evaluacion);

        List<PEEDEvaluacion> ObtenerEvaluaciones(int idLaboratorioUsuario);
        List<PEEDEvaluacion> ObtenerEvaluaciones(string filtro, int idLaboratorioUsuario);
        PEEDEvaluacion ObtenerEvaluacionPorId(int IdEvaluacion);
        void EditarEvaluacion(PEEDEvaluacion evaluacion);
        List<PEEDPanel> ObtenerPaneles(int idEvaluacion);
        List<PEEDPanel> ObtenerPaneles(int idEvaluacion, string filtro);
        List<PEEDMaterial> ObtenerMateriales(int idPanel);
        List<PEEDMaterial> ObtenerMateriales(int idPanel, string nroCodigo);
        List<PEEDMaterialCOVID> ObtenerMaterialesCOVID(int idPanel);
        List<PEEDMaterialCOVID> ObtenerMaterialesCOVID(int idPanel, string nroCodigo);
        PEEDMaterialCOVID ObtenerMaterialCovidPorId(int idMaterialCovid);
        void EditarMaterialCovid(PEEDMaterialCOVID material);
        string ObtenerNombreEvaluacion(int idEvaluacion);
        string ObtenerNroCodigoPanel(int idPanel);
        PEEDPanel ObtenerPanelPorId(int idPanel);

        bool ExisteMaterialPorNroCodigo(int idPanel, string nroCodigo);
        void EditarMaterial(PEEDMaterial material);
        PEEDMaterial ObtenerMaterialPorId(int idMaterial);
        void FinalizarEvaluacion(int idEvaluacion);
        List<PEEDEvaluacion> ObtenerEvaluacionesParaEvaluado(int idLaboratorioUsuario);
        void FinalizarEvaluacionEvaluado(int idEvaluacion);
        void EditarMaterialEvaluado(PEEDMaterial material);
        PEEDMaterial ObtenerSiguienteMaterialPorIdAnterior(int idMaterial);
        bool VerificarIngresoResultados(int idPanel);
        bool VerificarIngresoResultadosEvaluado(int idPanel);
    }
}
