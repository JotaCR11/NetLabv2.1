using Core.Modelo;
using System;
using System.Collections.Generic;
using static Core.Modelo.PEED;
using VM = Core.Modelo.VMPEED;

namespace Core.Dominio.Interfaces
{
    public interface IRepositorioPEED
    {
        void AgregarMaterial(PEEDMaterial material);
        void AgregarPanel(PEEDPanel panel);
        void AgregarEvaluacion(PEEDEvaluacion evaluacion);

        List<PEEDEvaluacion> ObtenerEvaluaciones();
        List<PEEDEvaluacion> ObtenerEvaluaciones(string filtro);
        PEEDEvaluacion ObtenerEvaluacionPorId(int IdEvaluacion);
        void EditarEvaluacion(PEEDEvaluacion evaluacion);
        List<PEEDPanel> ObtenerPaneles(int idEvaluacion);
        List<PEEDPanel> ObtenerPaneles(int idEvaluacion, string filtro);
        List<PEEDMaterial> ObtenerMateriales(int idPanel);
        List<PEEDMaterial> ObtenerMateriales(int idPanel, string nroCodigo);

        string ObtenerNombreEvaluacion(int idEvaluacion);
        string ObtenerNroCodigoPanel(int idPanel);
        PEEDPanel ObtenerPanelPorId(int idPanel);

        bool ExisteMaterialPorNroCodigo(int idPanel, string nroCodigo);
        void EditarMaterial(PEEDMaterial material);
        PEEDMaterial ObtenerMaterialPorId(int idMaterial);
        void FinalizarEvaluacion(int idEvaluacion);
        List<PEEDEvaluacion> ObtenerEvaluacionesParaEvaluado();
        void FinalizarEvaluacionEvaluado(int idEvaluacion);
        void EditarMaterialEvaluado(PEEDPanelLaboratorioMaterial material);
        PEEDMaterial ObtenerSiguienteMaterialPorIdAnterior(int idMaterial);
        bool VerificarIngresoResultados(int idPanel);
        bool VerificarIngresoResultadosEvaluado(int idPanel);
        Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>> ObtenerResultadosDePanel(int idPanelLaboratorio);
        List<Establecimiento> ObtenerLaboratoriosEvaluadosPorPanel(int idPanel);
        void AsignarLaboratorioAPanel(PEEDPanelLaboratorio nuevoPanelLab);
        void EliminarAsignacionPanelLab(int idPanel, int idLaboratorio);
    }
}
