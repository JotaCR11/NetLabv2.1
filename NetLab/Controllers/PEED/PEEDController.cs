using AutoMapper;
using Core.Dominio.Interfaces;
using Core.Dominio.Repositorios;
using Core.Modelo;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Mvc;
using System.Web.Mvc.Html;
using static Core.Comun.Enums;
using static Core.Modelo.PEED;
//using static Core.Dominio.Modelos;

namespace NetLab.Controllers
{
    public class PEEDController : ParentController
    {
        private IRepositorioPEED _repoPEED;
        public PEEDController(IRepositorioPEED repoPEED)
        {
            _repoPEED = repoPEED;
        }

        public PEEDController()
        {
            _repoPEED = new RepositorioPEED();
        }

        public ActionResult Index()
        {
            return RedirectToAction("Evaluacion");
        }

        #region Evaluacion

        public ActionResult Evaluacion()
        {
            return View();
        }

        public ActionResult ObtenerEvaluaciones(bool inicial, string filtro)
        {
            var idLaboratorioUsuario = EstablecimientoSeleccionado.IdEstablecimiento;
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerEvaluaciones(idLaboratorioUsuario) : _repoPEED.ObtenerEvaluaciones(filtro, idLaboratorioUsuario);
            return PartialView("_Evaluaciones", lista);
        }

        [HttpPost]
        public ActionResult CrearEvaluacion(PEEDEvaluacion model)
        {
            model.UsuarioRegistro = Logueado.IdUsuarioRegistro;
            _repoPEED.AgregarEvaluacion(model);
            return RedirectToAction("ObtenerEvaluaciones", new { inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarNuevoAgregarEvaluacion()
        {
            return PartialView("_Crear_Evaluacion", new PEEDEvaluacion());
        }

        public ActionResult EditarEvaluacion(int idEvaluacion)
        {
            var lista = _repoPEED.ObtenerEvaluacionPorId(idEvaluacion);
            return PartialView("_Editar_Evaluacion", lista);
        }

        [HttpPost]
        public ActionResult EditarEvaluacion(PEEDEvaluacion model)
        {
            _repoPEED.EditarEvaluacion(model);
            return RedirectToAction("ObtenerEvaluaciones", new { inicial = true });
        }

        public ActionResult FinalizarEvaluacion(int idEvaluacion)
        {
            _repoPEED.FinalizarEvaluacion(idEvaluacion);
            return RedirectToAction("Evaluacion");
        }

        //Registrador - Ingreso de Resultados
        public ActionResult RegistroEvaluacion()
        {
            return View();
        }

        public ActionResult ObtenerEvaluacionesRegistradas(bool inicial, string filtro)
        {
            //var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerEvaluacionesFinalizadas() : _repoPEED.ObtenerEvaluaciones(filtro);
            var lista = _repoPEED.ObtenerEvaluacionesParaEvaluado(EstablecimientoSeleccionado.IdEstablecimiento);
            return PartialView("_Evaluaciones_Registradas", lista);
        }

        public ActionResult IngresarResultados(int idEvaluacion)
        {
            var evaluacion = _repoPEED.ObtenerEvaluacionPorId(idEvaluacion);
            var panel = _repoPEED.ObtenerPaneles(idEvaluacion).FirstOrDefault();
            ViewBag.NombreEvaluacion = evaluacion.Nombre;
            ViewBag.IdPanel = panel.IdPanel;
            ViewBag.NombrePanel = panel.NroCodigo;
            ViewBag.IdEvaluacion = panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = (EstadoEvaluacion)evaluacion.Estado;
            return View();
        }

        public ActionResult FinalizarEvaluacionEvaluado(int idEvaluacion)
        {
            _repoPEED.FinalizarEvaluacionEvaluado(idEvaluacion);
            return RedirectToAction("RegistroEvaluacion");
        }

        #endregion

        #region Panel
        [Route("PEED/Panel/{idEvaluacion}")]
        public ActionResult Panel(int idEvaluacion)
        {
            ViewBag.IdEvaluacion = idEvaluacion;
            ViewBag.NombreEvaluacion = _repoPEED.ObtenerNombreEvaluacion(idEvaluacion);
            return View();
        }

        public ActionResult ObtenerPaneles(int idEvaluacion, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerPaneles(idEvaluacion) : _repoPEED.ObtenerPaneles(idEvaluacion, filtro);
            return PartialView("_Paneles", lista);
        }

        public ActionResult ObtenerPanelesSoloLectura(int idEvaluacion, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerPaneles(idEvaluacion) : _repoPEED.ObtenerPaneles(idEvaluacion, filtro);
            return PartialView("_Paneles_SoloLectura", lista);
        }

        [HttpPost]
        public ActionResult CrearPanel(PEEDPanel model)
        {
            model.UsuarioRegistro = Logueado.idUsuario;
            _repoPEED.AgregarPanel(model, EstablecimientoSeleccionado.IdEstablecimiento);
            return RedirectToAction("ObtenerPaneles", new { idEvaluacion = model.IdEvaluacion, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarNuevoAgregarPanel(int idEvaluacion)
        {
            return PartialView("_Crear_Panel", new PEEDPanel { IdEvaluacion = idEvaluacion });
        }
        #endregion

        #region Material
        public ActionResult Material(int idPanel)
        {
            ViewBag.IdPanel = idPanel;
            var panel = _repoPEED.ObtenerPanelPorId(idPanel);
            ViewBag.NombrePanel = panel.NroCodigo;
            ViewBag.IdEvaluacion = panel.IdEvaluacion;
            return View();
        }

        public ActionResult ObtenerMateriales(int idPanel, bool inicial, string filtro)
        {
            switch (EstablecimientoSeleccionado.IdEstablecimiento)
            {
                case 995:
                    return PartialView("_MaterialesCOVID",inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesCOVID(idPanel) : _repoPEED.ObtenerMaterialesCOVID(idPanel, filtro));
                case 977:
                    return PartialView("_Materiales", inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMateriales(idPanel) : _repoPEED.ObtenerMateriales(idPanel, filtro));
                default:
                    break;
            }
            return null;
        }

        public ActionResult ObtenerMaterialesSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMateriales(idPanel) : _repoPEED.ObtenerMateriales(idPanel, filtro);
            return PartialView("_Materiales_SoloLectura", lista);
        }

        [HttpPost]
        public ActionResult CrearMaterial(PEEDMaterial model)
        {
            model.UsuarioRegistro = Logueado.idUsuario;
            model.FechaRegistro = DateTime.Now;
            _repoPEED.AgregarMaterial(model);

            return RedirectToAction("ObtenerMateriales", new { idPanel = model.IdPanel, inicial = true });
        }

        public ActionResult CargarNuevoAgregarMaterial(int idPanel)
        {
            return PartialView("_Crear_Material", new PEEDMaterial { IdPanel = idPanel });
        }

        public ActionResult CargarEditarMaterial(int idMaterial)
        {
            //var material =_repoPEED.ObtenerMaterialPorId(idMaterial);
            switch (EstablecimientoSeleccionado.IdEstablecimiento)
            {
                case 995:
                    return PartialView("_Editar_MaterialCovid", _repoPEED.ObtenerMaterialCovidPorId(idMaterial));
                case 977:
                    return PartialView("_Editar_Material", _repoPEED.ObtenerMaterialPorId(idMaterial));
                default:
                    break;
            }
            return PartialView("_Editar_Material", null);
        }

        [HttpPost]
        public ActionResult EditarMaterial(PEEDMaterial model)
        {
            _repoPEED.EditarMaterial(model);
            return RedirectToAction("ObtenerMateriales", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        [HttpPost]
        public ActionResult EditarMaterialCovid(PEEDMaterialCOVID model)
        {
            _repoPEED.EditarMaterialCovid(model);
            return RedirectToAction("ObtenerMateriales", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }
        public ActionResult CargarEditarMaterialEvaluado(int idMaterial)
        {
            switch (EstablecimientoSeleccionado.IdEstablecimiento)
            {
                case 995:
                    return PartialView("_Editar_MaterialCovid_Evaluado", _repoPEED.ObtenerMaterialCovidPorId(idMaterial));
                case 977:
                    return PartialView("_Editar_Material_Evaluado", _repoPEED.ObtenerMaterialPorId(idMaterial));
                default:
                    break;
            }
            return PartialView("_Editar_Material_Evaluado", null);
        }

        [HttpPost]
        public ActionResult EditarMaterialEvaluado(PEEDMaterial model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluado(model);
            return RedirectToAction("ObtenerMaterialesEvaluado", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult ObtenerMaterialesEvaluado(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMateriales(idPanel) : _repoPEED.ObtenerMateriales(idPanel, filtro);
            return PartialView("_Materiales_Evaluado", lista);
        }

        public ActionResult CargarSiguienteEditarMaterial(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnterior(idMaterial);
            return PartialView("_Editar_Material", material);
        }

        //Usuario Evaluador
        public JsonResult VerificarExisteMaterialSinResultado(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultados(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }

        //Usuario Evaluado
        public JsonResult VerificarExisteMaterialSinResultadoIngresado(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluado(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }

        #endregion
    }
}