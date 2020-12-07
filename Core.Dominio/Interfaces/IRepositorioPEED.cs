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

        List<PEEDPanelLaboratorio> ObtenerPanelesEvaluado(int idEvaluacion, int idEstablecimiento);

        string ObtenerNombreEvaluacion(int idEvaluacion);
        string ObtenerNroCodigoPanel(int idPanel);
        PEEDPanel ObtenerPanelPorId(int idPanel);

        bool ExisteMaterialPorNroCodigo(int idPanel, string nroCodigo);
        void EditarMaterial(PEEDMaterial material);
        PEEDMaterial ObtenerMaterialPorId(int idMaterial);
        void FinalizarEvaluacion(int idEvaluacion);
        List<PEEDPanelLaboratorio> ObtenerEvaluacionesParaEvaluado(int idEstablecimiento);
        void FinalizarEvaluacionEvaluado(int IdPanelLaboratorio);
        void EditarMaterialEvaluado(PEEDPanelLaboratorioMaterial material);
        PEEDMaterial ObtenerSiguienteMaterialPorIdAnterior(int idMaterial);
        bool VerificarIngresoResultados(int idPanel);
        bool VerificarIngresoResultadosEvaluado(int idPanel);
        Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>> ObtenerResultadosDePanel(int idPanelLaboratorio);
        List<PEEDPanelLaboratorio> ObtenerLaboratoriosEvaluadosPorPanel(int idPanel);
        void AsignarLaboratorioAPanel(PEEDPanelLaboratorio nuevoPanelLab);
        void EliminarAsignacionPanelLab(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterial> ObtenerMaterialesEvaluado(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterial> ObtenerMaterialesEvaluado(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterial ObtenerMaterialEvaluadoPorId(int idPanelLaboratorioMaterial);
        bool VerificarPanel(int ordenamiento, string nroCodigo);
        List<PEEDPanel> ObtenerTodosPaneles();
        string VerificarAsignarPanelLab(int idPanel, int laboratorioevaluado, int ordenamiento);
        List<PEEDPanelLaboratorio> ObtenerTodosPanelLaboratorio();
        void EliminarAsignacionPanelLaboratorioPorId(int idPanelLaboratorio);
        List<PEEDPanel> ObtenerTodosPaneles(string nroCodigo);
        PEEDPanelLaboratorioMaterial ObtenerSiguienteMaterialPorIdAnteriorEvaluado(int idMaterial);
        PEEDPanelLaboratorioMaterial ObtenerPrimerMaterialEvaluado(int idPanelLaboratorio);
        PEEDMaterial ObtenerPrimerMaterial(int idPanel);
        PEEDPanelLaboratorio ObtenerPanelLaboratorioPorId(int idPanelLaboratorio);
    }
}
