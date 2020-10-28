using AutoMapper;
using Core.Dominio.Interfaces;
using Core.Dominio.Repositorios;
using Core.Modelo;
using System;
using System.Web.Mvc;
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
            return View();
        }

        #region Evaluacion

        public ActionResult Evaluacion()
        {
            return View();
        }

        public ActionResult ObtenerEvaluaciones(bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerEvaluaciones() : _repoPEED.ObtenerEvaluaciones(filtro);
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
        #endregion

        #region Panel
        public ActionResult Panel()
        {
            return View();
        }

        public ActionResult ObtenerPaneles(bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerPaneles() : _repoPEED.ObtenerPaneles(filtro);
            return PartialView("_Paneles", lista);
        }

        [HttpPost]
        public ActionResult CrearPanel(PEEDPanel model)
        {
            model.UsuarioRegistro = Logueado.idUsuario;
            _repoPEED.AgregarPanel(model);
            return RedirectToAction("ObtenerPaneles", new { inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarNuevoAgregarPanel()
        {
            return PartialView("_Crear_Panel", new PEEDPanel());
        }
        #endregion
    }
}