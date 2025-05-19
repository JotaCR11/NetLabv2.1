using Core.Modelo;
using System;
using System.Collections.Generic;
using static Core.Comun.Enums;
using static Core.Modelo.PEED;
using VM = Core.Modelo.VMPEED;

namespace Core.Dominio.Interfaces
{
    public interface IRepositorioPEED
    {
        void AgregarMaterial(PEEDMaterial material);
        void AgregarPanel(PEEDPanel panel, int idEstablecimientoUsuario, int version);
        void AgregarEvaluacion(PEEDEvaluacion evaluacion);

        List<PEEDEvaluacion> ObtenerEvaluaciones(int idEstablecimientoUsuario);
        List<PEEDEvaluacion> ObtenerEvaluaciones(string filtro, int idEstablecimientoUsuario);
        PEEDEvaluacion ObtenerEvaluacionPorId(int IdEvaluacion);
        void EditarEvaluacion(PEEDEvaluacion evaluacion);
        List<PEEDPanel> ObtenerPaneles(int idEvaluacion);
        List<PEEDPanel> ObtenerPaneles(int idEvaluacion, string filtro);
        List<PEEDMaterial> ObtenerMateriales(int idPanel);
        List<PEEDMaterial> ObtenerMateriales(int idPanel, string nroCodigo);

        string ObtenerNombreEvaluacion(int idEvaluacion);
        string ObtenerNroCodigoPanel(int idPanel);
        PEEDPanel ObtenerPanelPorId(int idPanel);

        void EditarMaterial(PEEDMaterial material);
        PEEDMaterial ObtenerMaterialPorId(int idMaterial);
        void FinalizarPanel(int idPanel, int idUsuario);
        List<PEEDPanelLaboratorio> ObtenerEvaluacionesParaEvaluado(int idEstablecimiento);//, string filtro);
        void FinalizarPanelEvaluado(int IdPanelLaboratorio, int usuarioFinalizacion, VMPEED.PEEDCOVIDOtrosDatos otrosdatos, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        void EditarMaterialEvaluado(PEEDPanelLaboratorioMaterial material);
        PEEDMaterial ObtenerSiguienteMaterialPorIdAnterior(int idMaterial);
        bool VerificarIngresoResultados(int idPanel);
        bool VerificarIngresoResultadosEvaluado(int idPanel);
        Dictionary<string, string> ObtenerMaterialesMalariaeOvale(int idPanel);
        PEEDResultadoCabecera ObtenerResultados(int idPanelLaboratorio, bool nuevaversion = true);
        Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>> ObtenerResultadosDePanel(int idPanelLaboratorio);
        List<PEEDPanelLaboratorio> ObtenerLaboratoriosEvaluadosPorPanel(int idPanel);
        void AsignarLaboratorioAPanel(VMPEED.PEEDPanelLaboratorioVM panelLab);
        void EliminarAsignacionPanelLab(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterial> ObtenerMaterialesEvaluado(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterial> ObtenerMaterialesEvaluado(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterial ObtenerMaterialEvaluadoPorId(int idPanelLaboratorioMaterial);
        bool VerificarPanel(int ordenamiento, string nroCodigo);
        bool VerificarPanel(int idEvaluacion, int ordenamiento, string nroCodigo);
        List<PEEDPanel> ObtenerTodosPaneles();
        //string VerificarAsignarPanelLab(int idPanel, int laboratorioevaluado, int ordenamiento);
        string VerificarAsignarPanelLab(int idPanel, string nroCodigo, int laboratorioevaluado, int ordenamiento);
        List<PEEDPanelLaboratorio> ObtenerPanelLaboratorioOPS();
        List<PEEDPanelLaboratorio> ObtenerPanelLaboratorioHonduras();
        List<PEEDPanelLaboratorio> ObtenerTodosPanelLaboratorio(int usuarioLogueado, int idEstablecimientoSeleccionado, int tipopeec, List<Model.UsuarioEESSPEEC> permisos);
        void EliminarAsignacionPanelLaboratorioPorId(int idPanelLaboratorio);
        List<Tuple<int, string, string>> ObtenerTodosPaneles(int establecimientoseleccionado, string nroCodigo);
        PEEDPanelLaboratorioMaterial ObtenerSiguienteMaterialPorIdAnteriorEvaluado(int idMaterial);
        PEEDPanelLaboratorioMaterial ObtenerPrimerMaterialEvaluado(int idPanelLaboratorio);
        PEEDMaterial ObtenerPrimerMaterial(int idPanel);
        PEEDPanelLaboratorio ObtenerPanelLaboratorioPorId(int idPanelLaboratorio);
        bool VerificarPanelLaboratorioFinalizado(int idPanel);

        List<PEEDMaterialCovid> ObtenerMaterialesCovid(int idPanel);
        List<PEEDMaterialCovid> ObtenerMaterialesCovid(int idPanel, string nroCodigo);
        PEEDMaterialCovid ObtenerPrimerMaterialCovid(int idPanel);
        PEEDMaterialCovid ObtenerSiguienteMaterialPorIdAnteriorCovid(int idMaterial);
        void EditarMaterialCovid(PEEDMaterialCovid material);
        PEEDMaterialCovid ObtenerMaterialPorIdCovid(int idMaterial);
        void AsignarLaboratorioAPanelCovid(VMPEED.PEEDPanelLaboratorioVM nuevoPanelLab);
        PEEDPanelLaboratorioMaterialCovid ObtenerMaterialEvaluadoCovidPorId(int idPanelLaboratorioMaterial);
        PEEDPanelLaboratorioMaterialCovid ObtenerSiguienteMaterialPorIdAnteriorEvaluadoCovid(int idMaterial);
        List<PEEDPanelLaboratorioMaterialCovid> ObtenerMaterialesEvaluadoCovid(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialCovid> ObtenerMaterialesEvaluadoCovid(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialCovid ObtenerPrimerMaterialEvaluadoCovid(int idPanelLaboratorio);
        bool VerificarIngresoResultadosEvaluadoCovid(int idPanel);
        void EditarMaterialEvaluadoCovid(PEEDPanelLaboratorioMaterialCovid material);
        Tuple<VM.PEEDConcordancia, List<VM.PEEDCOVIDResultados>, List<PEEDPanelLaboratorioMaterialCovid>> ObtenerResultadosDePanelCovid(int idPanelLaboratorio);
        PEEDEnfermedad ObtenerEnfermedadPorEvaluacion(int idEvaluacion);
        void CargarPanelDesdeExcel(int idpanel, string rutaarchivo, int idusuarioregistro);
        List<PEEDPanelLaboratorio> ObtenerPanelesPorRecepcionar(int idEstablecimientoUsuario);
        void RecepcionarPanelCovid(PEEDPanelLaboratorioRecepcion panellabrecepcion);
        List<PEEDResultadoCabecera> ObtenerResultadosPorEvaluacion(int idEvaluacion);


        //Bioquimica

        List<PEEDMaterialBioquimica> ObtenerMaterialesBioquimica(int idPanel);
        List<PEEDMaterialBioquimica> ObtenerMaterialesBioquimica(int idPanel, string nroCodigo);
        PEEDMaterialBioquimica ObtenerPrimerMaterialBioquimica(int idPanel);
        PEEDMaterialBioquimica ObtenerSiguienteMaterialPorIdAnteriorBioquimica(int idMaterial);
        void EditarMaterialBioquimica(PEEDMaterialBioquimica material);
        PEEDMaterialBioquimica ObtenerMaterialPorIdBioquimica(int idMaterial);

        void AsignarLaboratorioAPanelBioquimica(VMPEED.PEEDPanelLaboratorioVM panelLab);
        bool VerificarIngresoResultadosEvaluadoBioq(int idPanel);
        List<PEEDPanelLaboratorioMaterialBioquimica> ObtenerMaterialesEvaluadoBioquimica(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialBioquimica> ObtenerMaterialesEvaluadoBioquimica(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialBioquimica ObtenerMaterialEvaluadoBioqPorId(int idPanelLaboratorioMaterial);
        PEEDPanelLaboratorioMaterialBioquimica ObtenerPrimerMaterialEvaluadoBioq(int idPanelLaboratorio);
        PEEDPanelLaboratorioMaterialBioquimica ObtenerSiguienteMaterialPorIdAnteriorEvaluadoBioquimica(int idMaterial);
        List<PEEDEquipo> GetEquipos();
        List<VM.PEEDAnalizadorVM> GetAnalizador(int idAnalito);
        List<PEEDReactivo> GetReactivo();
        List<PEEDMetodo> GetMetodo();
        List<VMPEED.PEEDReactivoVM> GetReactivo(int idAnalito, int idAnalizador);
        List<VMPEED.PEEDMetodoVM> GetMetodo(int idAnalito, int idAnalizador, int idReactivo);
        void EditarMaterialEvaluadoBiquimica(PEEDPanelLaboratorioMaterialBioquimica material);
        void FinalizarPanelEvaluadoBioquimica(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        Tuple<VM.PEEDConcordancia, List<VM.PEEDBioquimicaResultados>, List<PEEDPanelLaboratorioMaterialBioquimica>> ObtenerResultadosDePanelBioquimica(int idPanelLaboratorio);
        void RetirarPanelBioquimica(PEEDPanelLaboratorioRecepcion panellabrecepcion);

        //RAM
        List<PEEDRamGenero> ObtenerGenero();
        List<PEEDRamGenero> ObtenerGenero(int id);
        List<PEEDRamEspecie> ObtenerGeneroEspecie(int id);
        List<PEEDRamEspecie> ObtenerGeneroEspecie(int idEspecie, int idGenero);
        List<PEEDMecanismo> ObtenerMecanismo();
        List<PEEDMaterialRam> ObtenerMaterialesRam(int idPanel);
        List<PEEDMaterialRam> ObtenerMaterialesRam(int idPanel, string nroCodigo);

        PEEDMaterialRam ObtenerPrimerMaterialRam(int idPanel);
        PEEDMaterialRam ObtenerSiguienteMaterialPorIdAnteriorRam(int idMaterialRam);
        void EditarMaterialRam(PEEDMaterialRam materialRam);
        PEEDMaterialRam ObtenerMaterialPorIdRam(int idMaterialRam);
        void AsignarLaboratorioAPanelRam(VMPEED.PEEDPanelLaboratorioVM panelLab);
        PEEDPanelLaboratorioMaterialRam ObtenerSiguienteMaterialRamPorIdAnteriorEvaluado(int idMaterial);
        PEEDPanelLaboratorioMaterialRam ObtenerPrimerMaterialRamEvaluado(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialRam> ObtenerMaterialesRamEvaluado(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialRam> ObtenerMaterialesRamEvaluado(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialRam ObtenerMaterialRamEvaluadoPorId(int idPanelLaboratorioMaterial);
        void EditarMaterialRamEvaluado(PEEDPanelLaboratorioMaterialRam material);
        bool VerificarIngresoResultadosRamEvaluado(int idPanel);
        void FinalizarPanelEvaluadoRam(int IdPanelLaboratorio, int usuarioFinalizacion, DateTime? fecharecepcionpanel);
        Tuple<VM.PEEDConcordanciaRam,List<VM.PEEDResultadosRam>, List<PEEDPanelLaboratorioMaterialRam>> ObtenerResultadosPanelRam(int idPanelLaboratorio);
        PEEDResultadoCabeceraRam ObtenerResultadosRam(int idPanelLaboratorio);
        string ObtenerResumenMaterial(int idMaterial);
        List<PEEDResultadoCabeceraRam> ObtenerPEEDResultadoCabeceraRam();

        //Baciloscopia
        List<PEEDMaterialBaciloscopia> ObtenerMaterialesBaciloscopia(int idPanel);
        List<PEEDMaterialBaciloscopia> ObtenerMaterialesBaciloscopia(int idPanel, string nroCodigo);
        PEEDMaterialBaciloscopia ObtenerPrimerMaterialBaciloscopia(int idPanel);
        void EditarMaterialBaciloscopia(PEEDMaterialBaciloscopia model);
        PEEDMaterialBaciloscopia ObtenerSiguienteMaterialBaciloscopiaPorIdAnterior(int idMaterial);
        PEEDMaterialBaciloscopia ObtenerMaterialBaciloscopiaPorId(int idMaterial);
        void AsignarLaboratorioAPanelBaciloscopia(VMPEED.PEEDPanelLaboratorioVM panelLab);
        List<PEEDPanelLaboratorioMaterialBaciloscopia> ObtenerMaterialesEvaluadoBaciloscopia(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialBaciloscopia> ObtenerMaterialesEvaluadoBaciloscopia(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialBaciloscopia ObtenerPrimerMaterialEvaluadoBaciloscopia(int idPanelLaboratorio);
        void EditarMaterialEvaluadoBaciloscopia(PEEDPanelLaboratorioMaterialBaciloscopia material);
        PEEDPanelLaboratorioMaterialBaciloscopia ObtenerMaterialEvaluadoBaciloscopiaPorId(int idPanelLaboratorioMaterial);
        bool VerificarIngresoResultadosEvaluadoBaciloscopia(int idPanel);
        PEEDPanelLaboratorioMaterialBaciloscopia ObtenerSiguienteMaterialBaciloscopiaPorIdAnteriorEvaluado(int idMaterial);
        void FinalizarPanelEvaluadoBaciloscopia(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        PEEDResultadoCabeceraBaciloscopia ObtenerResultadosBaciloscopia(int idPanelLaboratorio);

        #region Dengue
        List<PEEDMaterialDengue> ObtenerMaterialesDengue(int idPanel);
        List<PEEDMaterialDengue> ObtenerMaterialesDengue(int idPanel, string nroCodigo);
        PEEDMaterialDengue ObtenerSiguienteMaterialPorIdAnteriorDengue(int idMaterial);
        PEEDMaterialDengue ObtenerMaterialPorIdDengue(int idMaterial);
        PEEDMaterialDengue ObtenerPrimerMaterialDengue(int idPanel);
        void EditarMaterialDengue(PEEDMaterialDengue material);
        void AsignarLaboratorioAPanelDengue(VMPEED.PEEDPanelLaboratorioVM panelLab);
        bool VerificarIngresoResultadosEvaluadoDengue(int idPanel);
        List<PEEDPanelLaboratorioMaterialDengue> ObtenerMaterialesEvaluadoDengue(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialDengue> ObtenerMaterialesEvaluadoDengue(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialDengue ObtenerMaterialEvaluadoDenguePorId(int idPanelLaboratorioMaterial);
        PEEDPanelLaboratorioMaterialDengue ObtenerPrimerMaterialEvaluadoDengue(int idPanelLaboratorio);
        PEEDPanelLaboratorioMaterialDengue ObtenerSiguienteMaterialPorIdAnteriorEvaluadoDengue(int idMaterial);
        void RecepcionarPanelDengue(PEEDPanelLaboratorioRecepcion panellabrecepcion);
        void FinalizarPanelEvaluadoDengue(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        void EditarMaterialEvaluadoDengue(PEEDPanelLaboratorioMaterialDengue material);
        PEEDResultadoCabeceraDengue ObtenerResultadoDengue(int idPanelLaboratorio);
        #endregion

        #region Leptospirosis
        List<PEEDMaterialLeptospirosis> ObtenerMaterialesLeptospirosis(int idPanel);
        List<PEEDMaterialLeptospirosis> ObtenerMaterialesLeptospirosis(int idPanel, string nroCodigo);
        PEEDMaterialLeptospirosis ObtenerPrimerMaterialLeptospirosis(int idPanel);
        void EditarMaterialLeptospirosis(PEEDMaterialLeptospirosis model);
        PEEDMaterialLeptospirosis ObtenerSiguienteMaterialLeptospirosisPorIdAnterior(int idMaterial);
        PEEDMaterialLeptospirosis ObtenerMaterialLeptospirosisPorId(int idMaterial);
        void AsignarLaboratorioAPanelLeptospirosis(VMPEED.PEEDPanelLaboratorioVM panelLab);
        List<PEEDPanelLaboratorioMaterialLeptospirosis> ObtenerMaterialesEvaluadoLeptospirosis(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialLeptospirosis> ObtenerMaterialesEvaluadoLeptospirosis(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialLeptospirosis ObtenerPrimerMaterialEvaluadoLeptospirosis(int idPanelLaboratorio);
        void EditarMaterialEvaluadoLeptospirosis(PEEDPanelLaboratorioMaterialLeptospirosis material);
        PEEDPanelLaboratorioMaterialLeptospirosis ObtenerMaterialEvaluadoLeptospirosisPorId(int idPanelLaboratorioMaterial);
        bool VerificarIngresoResultadosEvaluadoLeptospirosis(int idPanel);
        PEEDPanelLaboratorioMaterialLeptospirosis ObtenerSiguienteMaterialLeptospirosisPorIdAnteriorEvaluado(int idMaterial);
        void FinalizarPanelEvaluadoLeptospirosis(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        PEEDResultadoCabeceraLeptospirosis ObtenerResultadosLeptospirosis(int idPanelLaboratorio);
        #endregion

        #region GenexpertRif
        List<PEEDMaterialGenexpertRif> ObtenerMaterialesGenexpertRif(int idPanel);
        List<PEEDMaterialGenexpertRif> ObtenerMaterialesGenexpertRif(int idPanel, string nroCodigo);
        PEEDMaterialGenexpertRif ObtenerPrimerMaterialGenexpertRif(int idPanel);
        void EditarMaterialGenexpertRif(PEEDMaterialGenexpertRif model);
        PEEDMaterialGenexpertRif ObtenerSiguienteMaterialGenexpertRifPorIdAnterior(int idMaterial);
        PEEDMaterialGenexpertRif ObtenerMaterialGenexpertRifPorId(int idMaterial);
        void AsignarLaboratorioAPanelGenexpertRif(VMPEED.PEEDPanelLaboratorioVM panelLab);
        List<PEEDPanelLaboratorioMaterialGenexpertRif> ObtenerMaterialesEvaluadoGenexpertRif(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialGenexpertRif> ObtenerMaterialesEvaluadoGenexpertRif(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialGenexpertRif ObtenerPrimerMaterialEvaluadoGenexpertRif(int idPanelLaboratorio);
        void EditarMaterialEvaluadoGenexpertRif(PEEDPanelLaboratorioMaterialGenexpertRif material);
        PEEDPanelLaboratorioMaterialGenexpertRif ObtenerMaterialEvaluadoGenexpertRifPorId(int idPanelLaboratorioMaterial);
        bool VerificarIngresoResultadosEvaluadoGenexpertRif(int idPanel);
        PEEDPanelLaboratorioMaterialGenexpertRif ObtenerSiguienteMaterialGenexpertRifPorIdAnteriorEvaluado(int idMaterial);
        void FinalizarPanelEvaluadoGenexpertRif(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        PEEDResultadoCabeceraGenexpertRif ObtenerResultadosGenexpertRif(int idPanelLaboratorio);
        #endregion

        #region GenexpertXDR
        List<PEEDMaterialGenexpertXDR> ObtenerMaterialesGenexpertXDR(int idPanel);
        List<PEEDMaterialGenexpertXDR> ObtenerMaterialesGenexpertXDR(int idPanel, string nroCodigo);
        PEEDMaterialGenexpertXDR ObtenerPrimerMaterialGenexpertXDR(int idPanel);
        void EditarMaterialGenexpertXDR(PEEDMaterialGenexpertXDR model);
        PEEDMaterialGenexpertXDR ObtenerSiguienteMaterialGenexpertXDRPorIdAnterior(int idMaterial);
        PEEDMaterialGenexpertXDR ObtenerMaterialGenexpertXDRPorId(int idMaterial);
        void AsignarLaboratorioAPanelGenexpertXDR(VMPEED.PEEDPanelLaboratorioVM panelLab);
        List<PEEDPanelLaboratorioMaterialGenexpertXDR> ObtenerMaterialesEvaluadoGenexpertXDR(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialGenexpertXDR> ObtenerMaterialesEvaluadoGenexpertXDR(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialGenexpertXDR ObtenerPrimerMaterialEvaluadoGenexpertXDR(int idPanelLaboratorio);
        void EditarMaterialEvaluadoGenexpertXDR(PEEDPanelLaboratorioMaterialGenexpertXDR material);
        PEEDPanelLaboratorioMaterialGenexpertXDR ObtenerMaterialEvaluadoGenexpertXDRPorId(int idPanelLaboratorioMaterial);
        bool VerificarIngresoResultadosEvaluadoGenexpertXDR(int idPanel);
        PEEDPanelLaboratorioMaterialGenexpertXDR ObtenerSiguienteMaterialGenexpertXDRPorIdAnteriorEvaluado(int idMaterial);
        void FinalizarPanelEvaluadoGenexpertXDR(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        //PEEDResultadoCabeceraGenexpertXDR ObtenerResultadosGenexpertXDR(int idPanelLaboratorio);
        #endregion

        #region CargaViralVih
        List<PEEDMaterialCargaViralVih> ObtenerMaterialesCargaViralVih(int idPanel);
        List<PEEDMaterialCargaViralVih> ObtenerMaterialesCargaViralVih(int idPanel, string nroCodigo);
        PEEDMaterialCargaViralVih ObtenerPrimerMaterialCargaViralVih(int idPanel);
        void EditarMaterialCargaViralVih(PEEDMaterialCargaViralVih model);
        PEEDMaterialCargaViralVih ObtenerSiguienteMaterialCargaViralVihPorIdAnterior(int idMaterial);
        PEEDMaterialCargaViralVih ObtenerMaterialCargaViralVihPorId(int idMaterial);
        void AsignarLaboratorioAPanelCargaViralVih(VMPEED.PEEDPanelLaboratorioVM panelLab);
        List<PEEDPanelLaboratorioMaterialCargaViralVih> ObtenerMaterialesEvaluadoCargaViralVih(int idPanelLaboratorio);
        List<PEEDPanelLaboratorioMaterialCargaViralVih> ObtenerMaterialesEvaluadoCargaViralVih(int idPanelLaboratorio, string nroCodigo);
        PEEDPanelLaboratorioMaterialCargaViralVih ObtenerPrimerMaterialEvaluadoCargaViralVih(int idPanelLaboratorio);
        void EditarMaterialEvaluadoCargaViralVih(PEEDPanelLaboratorioMaterialCargaViralVih material);
        PEEDPanelLaboratorioMaterialCargaViralVih ObtenerMaterialEvaluadoCargaViralVihPorId(int idPanelLaboratorioMaterial);
        bool VerificarIngresoResultadosEvaluadoCargaViralVih(int idPanel);
        PEEDPanelLaboratorioMaterialCargaViralVih ObtenerSiguienteMaterialCargaViralVihPorIdAnteriorEvaluado(int idMaterial);
        void FinalizarPanelEvaluadoCargaViralVih(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null);
        //PEEDResultadoCabeceraCargaViralVih ObtenerResultadosCargaViralVih(int idPanelLaboratorio);
        #endregion
        bool RetornaIdEstablecimientoAgrupado(int IdLaboratorioEvaluado);
    }
}
