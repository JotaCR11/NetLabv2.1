using Antlr.Runtime;
using AutoMapper;
using Core.Dominio.Interfaces;
using Core.Dominio.Repositorios;
using Core.Modelo;
using NetLab.App_Code;
using Newtonsoft.Json;
using Rotativa;
using Rotativa.Options;
using Size = Rotativa.Options.Size;

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Runtime.InteropServices.ComTypes;
using System.Security.Principal;
using System.Text;
using System.Threading.Tasks;
using System.Web;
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
        Helpers.FileServer fileServer = new Helpers.FileServer();
        string userName = new Helpers.FileServer().ObtenerUsuario().userName;
        string password = new Helpers.FileServer().ObtenerUsuario().password;
        string dominio = new Helpers.FileServer().ObtenerUsuario().dominio;
        //    static string[] colores = new string[] {
        //    "FF0000", "00FF00", "0000FF", "FFFF00", "FF00FF", "00FFFF", "000000",
        //    "800000", "008000", "000080", "808000", "800080", "008080", "808080",
        //    "C00000", "00C000", "0000C0", "C0C000", "C000C0", "00C0C0", "C0C0C0",
        //    "400000", "004000", "000040", "404000", "400040", "004040", "404040",
        //    "200000", "002000", "000020", "202000", "200020", "002020", "202020",
        //    "600000", "006000", "000060", "606000", "600060", "006060", "606060",
        //    "A00000", "00A000", "0000A0", "A0A000", "A000A0", "00A0A0", "A0A0A0",
        //    "E00000", "00E000", "0000E0", "E0E000", "E000E0", "00E0E0", "E0E0E0",
        //};
        static string[] colores = new string[]
        {
            "rgba(39, 151, 232, 0.9)","rgba(126, 31, 31, 0.8)","rgba(248, 113, 5, 0.8)","rgba(8, 191, 132, 0.3)","rgba(60, 19, 69, 0.8)",
            "rgba(219, 203, 45, 0.2)","rgba(24, 99, 86, 0.5)","rgba(24, 99, 86, 0.5)","rgba(4, 189, 53, 1)","rgba(56, 124, 43, 0.1)",
            "rgba(71, 196, 180, 0.2)","rgba(209, 27, 61, 0.9)","rgba(147, 203, 101, 0.1)","rgba(235, 147, 148, 0.4)","rgba(162, 6, 64, 0.1)",
            "rgba(74, 119, 91, 0.5)","rgba(135, 18, 208, 0.5)","rgba(132, 49, 163, 0.1)","rgba(185, 235, 60, 0.4)","rgba(160, 219, 126, 0.2)",
            "rgba(168, 187, 250, 0.8)","rgba(28, 36, 83, 0.3)","rgba(207, 25, 71, 0.2)","rgba(56, 168, 100, 0.9)","rgba(152, 13, 69, 0.4)",
            "rgba(244, 197, 147, 0.7)","rgba(213, 132, 82, 0.9)","rgba(208, 161, 85, 0.9)","rgba(75, 175, 43, 0.2)","rgba(75, 175, 43, 0.2)",
            "rgba(239, 156, 175, 0.1)","rgba(166, 205, 109, 0.4)","rgba(109, 161, 183, 0.2)","rgba(5, 140, 17, 0.8)","rgba(25, 122, 104, 0.1)",
            "rgba(255, 216, 21, 0.4)","rgba(116, 78, 93, 0.4)","rgba(56, 161, 98, 0.5)","rgba(213, 145, 24, 0.8)","rgba(13, 165, 86, 0.2)",
            "rgba(87, 201, 100, 0.9)","rgba(109, 0, 221, 0.8)","rgba(9, 145, 153, 0.6)","rgba(17, 188, 127, 0.5)","rgba(123, 187, 133, 0.4)",
            "rgba(37, 177, 110, 0.8)","rgba(66, 0, 137, 0.8)","rgba(57, 207, 159, 0.6)","rgba(153, 143, 138, 0.4)","rgba(59, 117, 3, 0.1)",
            "rgba(35, 73, 86, 0.6)","rgba(213, 95, 36, 0.8)","rgba(88, 184, 194, 0.2)","rgba(51, 57, 143, 0.3)","rgba(21, 26, 15, 0.7)",
            "rgba(129, 153, 62, 0.3)","rgba(61, 198, 100, 0.5)","rgba(231, 116, 156, 0.3)","rgba(252, 5, 32, 0.7)","rgba(28, 156, 253, 0.9)",
        };

        bool nuevaversion = string.IsNullOrWhiteSpace(ConfigurationManager.AppSettings["peedmalarianuevaversion"]) ? false : bool.Parse(ConfigurationManager.AppSettings["peedmalarianuevaversion"]);
        int versionactual = string.IsNullOrWhiteSpace(ConfigurationManager.AppSettings["peedmalariaversionactual"]) ? 0 : int.Parse(ConfigurationManager.AppSettings["peedmalariaversionactual"]);
        //lista de evaluaciones internacionales que tienen al INS (Perú) como lab evaluador
        string evaluacionesinternacionales = ConfigurationManager.AppSettings["evaluacionesinternacionales"].ToString();
        string nombreEESSMalaria = ConfigurationManager.AppSettings["peedmalarianombreinsmalaria"].ToString();
        string nombreEESSMalariaEN = ConfigurationManager.AppSettings["peedmalarianombreinsmalariaEN"].ToString();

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

        public ActionResult Evaluacion(int? param1)
        {
            ViewBag.tipoPeed = (param1 != null) ? param1 : 0;
            return View();
        }

        public ActionResult ObtenerEvaluaciones(bool inicial, string filtro)
        {
            int idEstablecimientoUsuario = EstablecimientoSeleccionado.IdEstablecimiento;

            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerEvaluaciones(idEstablecimientoUsuario) : _repoPEED.ObtenerEvaluaciones(filtro, idEstablecimientoUsuario);
            return PartialView("_Evaluaciones", lista);
        }

        [HttpPost]
        public ActionResult CrearEvaluacion(PEEDEvaluacion model)
        {
            model.UsuarioRegistro = Logueado.idUsuario;
            model.Version = versionactual;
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

        /// <summary>
        /// Registrador - Ingreso de Resultados
        /// </summary>
        /// <param name="param1">
        /// malaria: 0
        /// covid:1
        /// Bioquimica:2
        /// RAM: 3
        /// Baciloscopia: 5
        /// Dengue: 6
        /// Lepto: 7
        /// Genexpert Rif: 8
        /// CHIK : 9</param>
        /// <returns></returns>
        public ActionResult RegistroEvaluacion(int param1)
        {
            ViewBag.covid = param1;
            return View();
        }

        /// <summary>
        /// Obtiene lista de PanelLaboratorio con los filtros: Establecimiento y PanelLaboratorio.Panel.EstadEvaluacion = finalizado
        /// </summary>
        /// <param name="inicial"></param>
        /// <param name="filtro"></param>
        /// <returns></returns>
        public ActionResult ObtenerEvaluacionesRegistradas(bool inicial, string filtro)
        {
            //var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerEvaluacionesFinalizadas() : _repoPEED.ObtenerEvaluaciones(filtro);
            var lista = _repoPEED.ObtenerEvaluacionesParaEvaluado(EstablecimientoSeleccionado.IdEstablecimiento);//, filtro);
            string view = string.Empty;
            switch (filtro)
            {
                case "1":
                    view = "_Evaluaciones_Registradas_Covid";
                    break;
                case "2":
                    view = "_Evaluaciones_Registradas_Bioquimica";
                    lista = lista.Where(x => x.Panel.Evaluacion.EstablecimientoEvaluador.CodigoUnico == "INSPACLI").ToList();
                    break;
                case "3":
                    view = "_Evaluaciones_Registradas";
                    //view = "_Evaluaciones_Registradas_RAM";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005699).ToList();
                    break;
                case "5":
                    view = "_Evaluaciones_Registradas_Baciloscopia";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005634).ToList();
                    break;
                case "6":
                    view = "_Evaluaciones_Registradas_Dengue";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005632).ToList();
                    break;
                case "7":
                    view = "_Evaluaciones_Registradas_Leptospirosis";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005668).ToList();
                    break;
                case "8":
                    view = "_Evaluaciones_Registradas_GenexpertRif";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005634).ToList();
                    break;
                case "9":
                    view = "_Evaluaciones_Registradas_GenexpertXDR";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005634).ToList();
					break;
                case "10":
                    view = "_Evaluaciones_Registradas_CargaViralVih";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005635).ToList();
                    break;
                case "11":
                    view = "_Evaluaciones_Registradas_Chikungunya";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005627).ToList();
                    break;
                default://Malaria
                    view = "_Evaluaciones_Registradas";
                    lista = lista.Where(x => x.Panel.Evaluacion.Enfermedad.IdEnfermedad == 1005682).ToList();
                    break;
            }

            return PartialView(view, lista);
        }

        public ActionResult IngresarResultados(int idPanelLaboratorio)
        {
            //var evaluacion = _repoPEED.ObtenerEvaluacionPorId(idEvaluacion);
            //var panelLab = _repoPEED.ObtenerPanelesEvaluado(idEvaluacion, EstablecimientoSeleccionado.IdEstablecimiento).FirstOrDefault();
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaFinalizacion = panelLab.FechaFinalizacion;
            ViewBag.Version = panelLab.Panel.Version;

            if (panelLab.Panel.Evaluacion.IdEnfermedad == 1005699)
            {
                return View("IngresarResultadosRam");
            }

            return View();
        }

        #endregion

        #region Panel
        [Route("PEED/Panel/{idEvaluacion}")]
        public ActionResult Panel(int idEvaluacion, int? idEstablecimientoEvaluador, int? tipoPeed)
        {
            ViewBag.IdEvaluacion = idEvaluacion;
            ViewBag.NombreEvaluacion = _repoPEED.ObtenerNombreEvaluacion(idEvaluacion);
            ViewBag.IdEstablecimientoUsuario = EstablecimientoSeleccionado.IdEstablecimiento;
            ViewBag.tipoPeed = (tipoPeed != null) ? tipoPeed : 0;
            return View();
        }

        public ActionResult ObtenerPaneles(int idEvaluacion, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerPaneles(idEvaluacion) : _repoPEED.ObtenerPaneles(idEvaluacion, filtro);
            ViewBag.idEstablecimientoUsuario = EstablecimientoSeleccionado.IdEstablecimiento;
            //ViewBag.Enfermedad = _repoPEED.ObtenerEnfermedadPorEvaluacion(idEvaluacion);
            return PartialView("_Paneles", lista);
        }

        public ActionResult ObtenerPanelesSoloLectura(int idEvaluacion, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerPaneles(idEvaluacion) : _repoPEED.ObtenerPaneles(idEvaluacion, filtro);
            return PartialView("_Paneles_SoloLectura", lista);
        }

        public ActionResult FinalizarPanel(int idPanel)
        {
            _repoPEED.FinalizarPanel(idPanel, Logueado.idUsuario);
            return RedirectToAction("Evaluacion");
        }

        public ActionResult FinalizarPanelEvaluado(int IdPanelLaboratorio, string fecharecepcionpanel1)
        {
            DateTime fecharecepcionpanel = Convert.ToDateTime(fecharecepcionpanel1);
            _repoPEED.FinalizarPanelEvaluado(IdPanelLaboratorio, Logueado.idUsuario, new VMPEED.PEEDCOVIDOtrosDatos(), string.Empty, string.Empty, string.Empty, fecharecepcionpanel);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 0 });
        }

        public JsonResult VerificarExistePanel(int idEvaluacion, int ordenamiento, string nroCodigo)
        {
            var existePanel = _repoPEED.VerificarPanel(idEvaluacion, ordenamiento, nroCodigo);
            return Json(existePanel, JsonRequestBehavior.AllowGet);
        }

        [HttpPost]
        public ActionResult CrearPanel(PEEDPanel model)
        {
            model.UsuarioRegistro = Logueado.idUsuario;
            model.EstadoEvaluacion = EstadoEvaluacion.Registrado;
            _repoPEED.AgregarPanel(model, EstablecimientoSeleccionado.IdEstablecimiento, versionactual);
            return RedirectToAction("ObtenerPaneles", new { idEvaluacion = model.IdEvaluacion, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarNuevoAgregarPanel(int idEvaluacion)
        {
            return PartialView("_Crear_Panel", new PEEDPanel { IdEvaluacion = idEvaluacion });
        }

        public ActionResult CargarNuevoAgregarPanelLaboratorio(int idPanel)
        {
            var panel = _repoPEED.ObtenerPanelPorId(idPanel);
            ViewBag.Ordenamiento = panel.OrdenamientoString;
            return PartialView("_Crear_PanelLab", new PEEDPanelLaboratorio { IdPanel = idPanel });
        }

        //[HttpPost]
        //public ActionResult AsignarLaboratorioAPanel(VMPEED.PEEDPanelLaboratorioVM panelLab)
        //{
        //    _repoPEED.AsignarLaboratorioAPanel(panelLab);
        //    return RedirectToAction("ObtenerLaboratoriosPorPanel", new { idPanel = panelLab.IdPanel });
        //}
        public ActionResult ObtenerLaboratoriosPorPanel(int idPanel)
        {
            var establecimientos = _repoPEED.ObtenerLaboratoriosEvaluadosPorPanel(idPanel);
            establecimientos.ForEach(x =>
            {
                if (x.LaboratorioEvaluado.IdEstablecimiento == 977)
                {
                    x.LaboratorioEvaluado.Nombre = nombreEESSMalaria;
                }
            });

            ViewBag.IdPanel = idPanel;
            return PartialView("_Panel_Laboratorios", establecimientos);
        }
        public ActionResult EliminarAsignacionPanelLab(int idPanelLaboratorio, int idPanel, int tipopeec)
        {
            _repoPEED.EliminarAsignacionPanelLab(idPanelLaboratorio);
            return RedirectToAction("ObtenerTodosPanelLaboratorio", new { tipopeec });
        }

        public ActionResult PanelLaboratorio(int param1)
        {
            var ordenamientoSelectListItem = Enum.GetValues(typeof(Ordenamiento)).Cast<Ordenamiento>().Select(v => new SelectListItem
            {
                Text = v.ToString(),
                Value = ((int)v).ToString()
            }).ToList();

            ViewBag.Ordenamiento = ordenamientoSelectListItem;
            ViewBag.TipoPeec = param1;//malaria: 1,bioquimica: 2, covid: 3, RAM: 4, Baciloscipia: 5, Genexpert Rif: 8, Genexpert XDR: 9
            return View();
        }
        [HttpPost]
        public ActionResult CrearPanelLaboratorio(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            panelLab.UsuarioRegistro = Logueado.idUsuario;
            panelLab.FechaRegistro = DateTime.Now;
            //_repoPEED.AsignarLaboratorioAPanel(panelLab);
            //return RedirectToAction("ObtenerTodosPanelLaboratorio");
            var tipopeec = 1;// malaria: 1, covid: 3, bioquimica: 2, RAM: 4
            switch (EstablecimientoSeleccionado.IdEstablecimiento)
            {
                case 995: //QA y Prod 
                case 23928: //QA Inmuno
                    _repoPEED.AsignarLaboratorioAPanelCovid(panelLab);
                    tipopeec = 3;
                    break;
                case 977:
                case 23817:
                    panelLab.Version = versionactual;
                    _repoPEED.AsignarLaboratorioAPanel(panelLab);
                    tipopeec = 1;
                    break;
                case 23893:
                    _repoPEED.AsignarLaboratorioAPanelBioquimica(panelLab);
                    tipopeec = 2;
                    break;
                case 24129://QA 24092:
                    _repoPEED.AsignarLaboratorioAPanelRam(panelLab);
                    tipopeec = 4;
                    break;
                case 24020:
                    panelLab.Version = versionactual;
                    if (panelLab.IdLaboratorioEvaluado != 0)
                    {
                        if (_repoPEED.RetornaIdEstablecimientoAgrupado(panelLab.IdLaboratorioEvaluado)) //Registra Id en EstablecimientoAgrupado
                        {
                            if (panelLab.tipoPeed == 8)
                            {
                                _repoPEED.AsignarLaboratorioAPanelGenexpertRif(panelLab);
                                tipopeec = panelLab.tipoPeed;
                            }
                            else if (panelLab.tipoPeed == 9)
                            {
                                _repoPEED.AsignarLaboratorioAPanelGenexpertXDR(panelLab);
                                tipopeec = panelLab.tipoPeed;
                            }
                            else
                            {
                                _repoPEED.AsignarLaboratorioAPanelBaciloscopia(panelLab);
                                tipopeec = 5;
                            }
                        }
                    }
                    break;
                case 24022:
                    panelLab.Version = versionactual;
                    _repoPEED.AsignarLaboratorioAPanelDengue(panelLab);
                    tipopeec = 6;
                    break;
                case 23456:
                    panelLab.Version = versionactual;
                    _repoPEED.AsignarLaboratorioAPanelLeptospirosis(panelLab);
                    tipopeec = 7;
                    break;
                case 24021:
                    if (panelLab.IdLaboratorioEvaluado != 0)
                    {
                        if (_repoPEED.RetornaIdEstablecimientoAgrupado(panelLab.IdLaboratorioEvaluado)) //Registra Id en EstablecimientoAgrupado
                        {
                            if (panelLab.tipoPeed == 10)
                            {
                                _repoPEED.AsignarLaboratorioAPanelCargaViralVih(panelLab);
                                tipopeec = panelLab.tipoPeed;
                            }
                        }
                    }
                    break;
                default:
                    break;
            }
            return RedirectToAction("ObtenerTodosPanelLaboratorio", new { tipopeec = tipopeec });

        }
        public ActionResult ObtenerTodosPanelLaboratorio(int tipopeec)
        {
            //EstablecimientoSeleccionado.IdEstablecimiento
            var usuariointernacionales = GetSetting<string>("peedmalariausuariointernacional");
            List<int> idsUsuariointernacionales = usuariointernacionales.Split(',').Select(Int32.Parse).ToList();
            ViewBag.UsuarioSoloInternacional = idsUsuariointernacionales.Any(x => x == Logueado.idUsuario);// Logueado.idUsuario == 3725 || Logueado.idUsuario == 3724 || Logueado.idUsuario == 5642 || Logueado.idUsuario == 5643;
            var permisos = (List<Model.UsuarioEESSPEEC>)Session["permisosUsuarioEESSPEEC"];
            var items = _repoPEED.ObtenerTodosPanelLaboratorio(Logueado.idUsuario, EstablecimientoSeleccionado.IdEstablecimiento, tipopeec, permisos);
            if (Logueado.idUsuario == 3669)//
            {
                ViewBag.MostrarOPS = true;
                var itemsOPS = _repoPEED.ObtenerPanelLaboratorioOPS();
                itemsOPS.ForEach(i =>
                {
                    if (i.IdLaboratorioEvaluado == 977)
                    {
                        i.LaboratorioEvaluado.Nombre = nombreEESSMalaria;
                    }
                });

                ViewBag.ItemsOPS = itemsOPS;

                var itemsHonduras = _repoPEED.ObtenerPanelLaboratorioHonduras();
                itemsHonduras.ForEach(i =>
                {
                    if (i.IdLaboratorioEvaluado == 977)
                    {
                        i.LaboratorioEvaluado.Nombre = nombreEESSMalaria;
                    }
                });

                ViewBag.ItemsHonduras = itemsHonduras;
            }

            //Cambiar nombre para ins - malaria
            items.ForEach(i =>
            {
                if (i.IdLaboratorioEvaluado == 977)
                {
                    i.LaboratorioEvaluado.Nombre = nombreEESSMalaria;
                }
            });

            ViewBag.idEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento;//(PEEDEnfermedad)EstablecimientoSeleccionado.IdEstablecimiento;
            ViewBag.TipoPeec = tipopeec;//malaria: 1, covid: 3, bioquimica: 2, RAM: 4, Baciloscopia: 5, Dengue: 6, Lepto: 7
            //Para diferenciar si es peec covid 
            ViewBag.PEECCovid = EstablecimientoSeleccionado.IdEstablecimiento == 995 || EstablecimientoSeleccionado.IdEstablecimiento == 23928;
            return PartialView("_PanelLaboratorio_Todos", items);
        }


        [HttpPost]
        public ActionResult EliminarAsignacionPanelLaboratorio(int idPanelLaboratorio, int idPanel, int tipopeec)
        {
            _repoPEED.EliminarAsignacionPanelLaboratorioPorId(idPanelLaboratorio);
            return RedirectToAction("ObtenerTodosPanelLaboratorio", new { tipopeec });
        }
        #endregion

        #region Material
        public ActionResult Material(int idPanel)
        {
            var panel = _repoPEED.ObtenerPanelPorId(idPanel);
            ViewBag.IdPanel = panel.IdPanel;
            ViewBag.NombrePanel = panel.NroCodigo;
            ViewBag.Ordenamiento = panel.OrdenamientoString;
            ViewBag.IdEvaluacion = panel.IdEvaluacion;
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            ViewBag.IdEstablecimientoUsuario = EstablecimientoSeleccionado.IdEstablecimiento;
            ViewBag.Version = panel.Version;
            var evaluacion = _repoPEED.ObtenerEvaluacionPorId(panel.IdEvaluacion);
            ViewBag.MostrarImportacion = evaluacion.IdEnfermedad == 1005682;//solo para malaria por ahora
            ViewBag.NuevaVersion = panel.Version == versionactual;
            ViewBag.tipoPeed = evaluacion.tipoPeed;
            return View();
        }

        public ActionResult ObtenerMateriales(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMateriales(idPanel) : _repoPEED.ObtenerMateriales(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_Materiales", lista);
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

        public ActionResult CargarEditarMaterial(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialPorId(idMaterial);
            material.Version = version;
            return PartialView("_Editar_Material", material);
        }

        [HttpPost]
        public ActionResult EditarMaterial(PEEDMaterial model)
        {
            _repoPEED.EditarMaterial(model);
            return RedirectToAction("ObtenerMateriales", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarEditarMaterialEvaluado(int idPanelLaboratorioMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoPorId(idPanelLaboratorioMaterial);
            material.Version = version;
            return PartialView("_Editar_Material_Evaluado", material);
        }

        [HttpPost]
        public ActionResult EditarMaterialEvaluado(PEEDPanelLaboratorioMaterial model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluado(model);
            return RedirectToAction("ObtenerMaterialesEvaluado", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }

        public ActionResult ObtenerMaterialesEvaluado(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluado(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluado(IdPanelLaboratorio, filtro);
            return PartialView("_Materiales_Evaluado", lista);
        }

        public ActionResult CargarSiguienteEditarMaterial(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnterior(idMaterial);

            if (material.IdMaterial == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            material.Version = version;
            return PartialView("_Editar_Material", material);
        }

        //Usuario Evaluador
        public JsonResult VerificarExisteMaterialSinResultado(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultados(idPanel);
            var materiales = new Dictionary<string, string>();
            string stringMateriales = string.Empty;
            if (!resultado)
            {
                materiales = _repoPEED.ObtenerMaterialesMalariaeOvale(idPanel);
                StringBuilder sb = new StringBuilder();
                sb.Append("¿Se ha seleccionado la especie: ");
                foreach (var item in materiales)
                {
                    sb.AppendFormat("{0} en la lámina N° {1}", item.Value, item.Key);
                }

                sb.Append(", desea confirmar y continuar?");
                stringMateriales = sb.ToString();
            }

            return Json(new { resultado = resultado, resulmateriales = materiales.Any(), materiales = stringMateriales }, JsonRequestBehavior.AllowGet);
        }

        //Usuario Evaluado
        public JsonResult VerificarExisteMaterialSinResultadoIngresado(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluado(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }

        #endregion

        public ActionResult VerReporteResultado(int idPanel, bool internacional = false)
        {
            //var resultado = _repoPEED.ObtenerResultadosDePanel(idPanel);
            var resultado = _repoPEED.ObtenerResultados(idPanel, nuevaversion);
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabInternacional = panelLab.Panel.Evaluacion.EsInternacional;//.EstablecimientoEvaluador.Peec == 2 || evaluacionIdList.Any(x => x == panelLab.Panel.IdEvaluacion);
            string cr = resultado.Item1ResultadoCR;
            string ce = resultado.Item1EspecieCE;
            string cet = resultado.Item1EstadioCET;
            string cd = resultado.Item1DensidadCD;

            var datos = new[] { cr, ce, cet, cd };
            ViewBag.Datos = datos;// JsonConvert.SerializeObject(datos);
            //ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV, resultado.ConcordanciaM, resultado.ConcordanciaX };
            if (resultado.Version == 2)
            {
                List<string> dc = new List<string>();
                dc.Add(resultado.ConcordanciaF);
                dc.Add(resultado.ConcordanciaV);
                if (resultado.ConcordanciaM != "Ocultar") dc.Add(resultado.ConcordanciaM);
                if (resultado.ConcordanciaX != "Ocultar") dc.Add(resultado.ConcordanciaX);

                ViewBag.DatosConcordancia = dc.ToArray();
                //ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV, resultado.ConcordanciaM, resultado.ConcordanciaX };
            }
            else
            {
                ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV };
            }

            if (resultado.LaboratorioEvaluadoCodigo == "10000004")
            {
                resultado.LaboratorioEvaluado = nombreEESSMalaria;
            }

            return View("ReporteResultado", resultado);
        }
        public ActionResult DescargarReporte(int idPanel, bool internacional = false)
        {
            if (EstablecimientoSeleccionado.IdEstablecimiento == 995 || EstablecimientoSeleccionado.IdEstablecimiento == 23928)
            {
                return RedirectToAction("DescargarReporteCovid", new { idPanel = idPanel });
            }
            //var resultado = _repoPEED.ObtenerResultadosDePanel(idPanel);
            var resultado = _repoPEED.ObtenerResultados(idPanel, nuevaversion);

            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);

            ViewBag.LabInternacional = panelLab.Panel.Evaluacion.EsInternacional;//.EstablecimientoEvaluador.Peec == 2 || evaluacionIdList.Any(x => x == panelLab.Panel.IdEvaluacion);
            string cr = resultado.Item1ResultadoCR;//string.Format("{0:0.##}", resultado.Item1.Resultado * 100).Replace(",", ".");
            string ce = resultado.Item1EspecieCE;//string.Format("{0:0.##}", resultado.Item1.Especie * 100).Replace(",", ".");
            string cet = resultado.Item1EstadioCET; //string.Format("{0:0.##}", resultado.Item1.Estadio * 100).Replace(",", ".");
            string cd = resultado.Item1DensidadCD;//string.Format("{0:0.##}", resultado.Item1.Densidad * 100).Replace(",", ".");

            var datos = new[] { cr, ce, cet, cd };
            ViewBag.Datos = datos;//JsonConvert.SerializeObject(datos);
            if (resultado.Version == 2)
            {
                List<string> dc = new List<string>();
                dc.Add(resultado.ConcordanciaF);
                dc.Add(resultado.ConcordanciaV);
                if (resultado.ConcordanciaM != "Ocultar") dc.Add(resultado.ConcordanciaM);
                if (resultado.ConcordanciaX != "Ocultar") dc.Add(resultado.ConcordanciaX);

                ViewBag.DatosConcordancia = dc.ToArray();
                //ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV, resultado.ConcordanciaM, resultado.ConcordanciaX };
            }
            else
            {
                ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV };
            }

            if (resultado.LaboratorioEvaluadoCodigo == "10000004")
            {
                resultado.LaboratorioEvaluado = nombreEESSMalaria;
            }

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");

            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);

            return new ViewAsPdf("_ReporteResultado", resultado)
            {
                FileName = string.Format("Reporte-PEEC-Malaria-{0}-{1}.pdf", resultado.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(2, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        public ActionResult DescargarConstancia(int idPanel, bool internacional = false)
        {
            if (EstablecimientoSeleccionado.IdEstablecimiento == 995 || EstablecimientoSeleccionado.IdEstablecimiento == 23928)
            {
                return RedirectToAction("DescargarConstanciaCovid", new { idPanel = idPanel });
            }

            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            var fecha = panelLab.FechaFinalizacion.HasValue ? panelLab.FechaFinalizacion.Value : panelLab.FechaFinRegistro.Value;

            if (panelLab.LaboratorioEvaluado.IdEstablecimiento == 977)
            {
                panelLab.LaboratorioEvaluado.Nombre = nombreEESSMalaria;
            }

            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            ViewBag.LabInternacional = panelLab.Panel.Evaluacion.EsInternacional;//.EstablecimientoEvaluador.Peec == 2 || evaluacionIdList.Any(x => x == panelLab.Panel.IdEvaluacion);
            CultureInfo ci = new CultureInfo("en-US");
            ViewBag.FechaIngles = string.Format("{0} of {1}", fecha.ToString("MMMM", ci), fecha.Year);
            ViewBag.Fecha = string.Format("{0} de {1}", fecha.ToString("MMMM"), fecha.Year);
            ViewBag.EvaluacionNombre = panelLab.Panel.Evaluacion.Nombre;

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);

            return new ViewAsPdf("_ReporteConstancia")
            {
                FileName = string.Format("Constancia-PEEC-Malaria-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }

        public ActionResult SeeResultsReport(int idPanel, bool internacional = false)
        {
            var resultado = _repoPEED.ObtenerResultados(idPanel, nuevaversion);
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabInternacional = panelLab.Panel.Evaluacion.EsInternacional;//.EstablecimientoEvaluador.Peec == 2 || evaluacionIdList.Any(x=> x == panelLab.Panel.IdEvaluacion);
            string cr = resultado.Item1ResultadoCR;//string.Format("{0:0.##}", resultado.Item1.Resultado * 100).Replace(",", ".");
            string ce = resultado.Item1EspecieCE;//string.Format("{0:0.##}", resultado.Item1.Especie * 100).Replace(",", ".");
            string cet = resultado.Item1EstadioCET; //string.Format("{0:0.##}", resultado.Item1.Estadio * 100).Replace(",", ".");
            string cd = resultado.Item1DensidadCD;//string.Format("{0:0.##}", resultado.Item1.Densidad * 100).Replace(",", ".");

            var datos = new[] { cr, ce, cet, cd };
            ViewBag.Datos = datos;// JsonConvert.SerializeObject(datos);
            //ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV, resultado.ConcordanciaM, resultado.ConcordanciaX };
            if (resultado.Version == 2)
            {
                List<string> dc = new List<string>();
                dc.Add(resultado.ConcordanciaF);
                dc.Add(resultado.ConcordanciaV);
                if (resultado.ConcordanciaM != "Ocultar") dc.Add(resultado.ConcordanciaM);
                if (resultado.ConcordanciaX != "Ocultar") dc.Add(resultado.ConcordanciaX);

                ViewBag.DatosConcordancia = dc.ToArray();
                //ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV, resultado.ConcordanciaM, resultado.ConcordanciaX };
            }
            else
            {
                ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV };
            }

            if (resultado.LaboratorioEvaluadoCodigo == "10000004")
            {
                resultado.LaboratorioEvaluado = nombreEESSMalariaEN;
            }

            return View("ReporteResultadoEN", resultado);
        }
        public ActionResult DownloadResultsReport(int idPanel, bool internacional = false)
        {
            var resultado = _repoPEED.ObtenerResultados(idPanel, nuevaversion);
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabInternacional = panelLab.Panel.Evaluacion.EsInternacional;//.EstablecimientoEvaluador.Peec == 2 || evaluacionIdList.Any(x => x == panelLab.Panel.IdEvaluacion);
            string cr = resultado.Item1ResultadoCR;//string.Format("{0:0.##}", resultado.Item1.Resultado * 100).Replace(",", ".");
            string ce = resultado.Item1EspecieCE;//string.Format("{0:0.##}", resultado.Item1.Especie * 100).Replace(",", ".");
            string cet = resultado.Item1EstadioCET; //string.Format("{0:0.##}", resultado.Item1.Estadio * 100).Replace(",", ".");
            string cd = resultado.Item1DensidadCD;//string.Format("{0:0.##}", resultado.Item1.Densidad * 100).Replace(",", ".");

            var datos = new[] { cr, ce, cet, cd };
            ViewBag.Datos = datos;//JsonConvert.SerializeObject(datos);
            //ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV, resultado.ConcordanciaM, resultado.ConcordanciaX };
            if (resultado.Version == 2)
            {
                List<string> dc = new List<string>();
                dc.Add(resultado.ConcordanciaF);
                dc.Add(resultado.ConcordanciaV);
                if (resultado.ConcordanciaM != "Ocultar") dc.Add(resultado.ConcordanciaM);
                if (resultado.ConcordanciaX != "Ocultar") dc.Add(resultado.ConcordanciaX);

                ViewBag.DatosConcordancia = dc.ToArray();
                //ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV, resultado.ConcordanciaM, resultado.ConcordanciaX };
            }
            else
            {
                ViewBag.DatosConcordancia = new[] { resultado.ConcordanciaF, resultado.ConcordanciaV };
            }

            if (resultado.LaboratorioEvaluadoCodigo == "10000004")
            {
                resultado.LaboratorioEvaluado = nombreEESSMalariaEN;
            }

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooterEN.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);

            return new ViewAsPdf("_ReporteResultadoEN", resultado)
            {
                FileName = string.Format("Results-Report-EQAP-Malaria-{0}-{1}.pdf", resultado.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(2, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        public ActionResult DownloadCertificate(int idPanel, bool internacional = false)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            var fecha = panelLab.FechaFinalizacion.HasValue ? panelLab.FechaFinalizacion.Value : panelLab.FechaFinRegistro.Value;
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            ViewBag.LabInternacional = panelLab.Panel.Evaluacion.EsInternacional;//.EstablecimientoEvaluador.Peec == 2 || evaluacionIdList.Any(x => x == panelLab.Panel.IdEvaluacion);
            CultureInfo ci = new CultureInfo("en-US");
            ViewBag.FechaIngles = string.Format("{0} of {1}", fecha.ToString("MMMM", ci), fecha.Year);
            ViewBag.Fecha = string.Format("{0} de {1}", fecha.ToString("MMMM"), fecha.Year);
            ViewBag.EvaluacionNombre = panelLab.Panel.Evaluacion.NombreIngles;

            if (panelLab.LaboratorioEvaluado.IdEstablecimiento == 977)
            {
                panelLab.LaboratorioEvaluado.Nombre = nombreEESSMalariaEN;
            }

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooterEN.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("_ReporteConstanciaEN")
            {
                FileName = string.Format("Certificate-EQAP-Malaria-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        public ActionResult VerConstancia(int idPanel)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            var fecha = panelLab.FechaFinalizacion.HasValue ? panelLab.FechaFinalizacion.Value : panelLab.FechaFinRegistro.Value;
            ViewBag.LabInternacional = panelLab.Panel.Evaluacion.EsInternacional;//.EstablecimientoEvaluador.Peec == 2 || evaluacionIdList.Any(x => x == panelLab.Panel.IdEvaluacion);
            CultureInfo ci = new CultureInfo("en-US");
            ViewBag.FechaIngles = string.Format("{0} of {1}", fecha.ToString("MMMM", ci), fecha.Year);
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            ViewBag.Fecha = string.Format("{0} de {1}", fecha.ToString("MMMM"), fecha.Year);
            ViewBag.EvaluacionNombre = panelLab.Panel.Evaluacion.Nombre;
            if (panelLab.LaboratorioEvaluado.IdEstablecimiento == 977)
            {
                panelLab.LaboratorioEvaluado.Nombre = nombreEESSMalariaEN;
            }

            return View();
        }
        public JsonResult ObtenerTodosPaneles(string nrocodigo)
        {
            var paneles = _repoPEED.ObtenerTodosPaneles(EstablecimientoSeleccionado.IdEstablecimiento, nrocodigo);
            //var test = JsonConvert.SerializeObject(paneles);
            var test = paneles.Select(x => new { id = x.Item1, text = x.Item2, nrocodigo = x.Item3 }).ToList();
            return Json(test, JsonRequestBehavior.AllowGet);
        }
        public JsonResult VerificarAsignarPanelLaboratorio(VMPEED.PEEDPanel panel)
        {
            var existePanel = _repoPEED.VerificarAsignarPanelLab(panel.IdPanel, panel.NroCodigo, panel.LaboratorioEvaluado, panel.Ordenamiento);

            return Json(existePanel, JsonRequestBehavior.AllowGet);
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluado(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorEvaluado(idMaterial);
            if (material.IdPanelLaboratorioMaterial == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            material.Version = version;
            return PartialView("_Editar_Material_Evaluado", material);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluado(int idPanelLaboratorio, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluado(idPanelLaboratorio);
            material.Version = version;
            return PartialView("_Editar_Material_Evaluado", material);
        }
        public ActionResult CargarPrimerEditarMaterial(int idPanel, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterial(idPanel);
            material.Version = version;
            return PartialView("_Editar_Material", material);
        }
        public JsonResult GetEstablecimientosMalaria(string nombre)
        {
            var establecimientoList = new List<Establecimiento>();
            var laboratorioList = StaticCache.ObtenerLaboratoriosFiltrado();
            if (laboratorioList.Any())
            {
                //clasificacion == "PEECNACIONAL" = 1
                //clasificacion == "PEECINTERNACIONAL" = 2
                //clasificacion == "LAB INS" = 3
                var laboratorioEnumerable = laboratorioList.Where(x => x.Peec.HasValue || x.IdEstablecimiento == 995 || x.IdEstablecimiento == 23928);
                laboratorioEnumerable = laboratorioEnumerable.Where(x => x.NombreEstablecimiento.ToLower().Contains(nombre.Trim().ToLower()) || x.CodigoUnico.ToLower().Contains(nombre.Trim().ToLower()));

                var d = "";
                foreach (var item in laboratorioList)
                {
                    d = item.NombreEstablecimiento == "LABORATORIO DE SALUD PUBLICA TACNA" ? item.NombreEstablecimiento : "NO";
                }

                laboratorioList = laboratorioEnumerable.ToList();
                laboratorioList.ForEach(l =>
                {
                    if (l.IdEstablecimiento == 977)
                    {
                        l.NombreEstablecimiento = nombreEESSMalaria;
                    }

                    establecimientoList.Add(new Establecimiento
                    {
                        IdEstablecimiento = l.IdEstablecimiento,
                        Nombre = l.NombreEstablecimiento
                    });
                });
            }

            return Json(establecimientoList, JsonRequestBehavior.AllowGet);
        }
        public JsonResult GetEstablecimientosEvaluadorMalaria(string nombre)
        {
            var establecimientoList = new List<Establecimiento>();
            var laboratorioList = StaticCache.ObtenerLaboratoriosFiltrado();
            if (laboratorioList.Any())
            {
                var key = GetSetting<string>("labevaluadores");
                List<int> labEvaluadores = key.Split(',').Select(Int32.Parse).ToList();

                //labEvaluadores.Add(EstablecimientoSeleccionado.IdEstablecimiento);//Peed RAM -LABORATORIO DE REFERENCIA NACIONAL DE BACTERIOLOGIA CLINICA                

                var laboratorioEnumerable = laboratorioList.Where(x => labEvaluadores.Any(y => y == x.IdEstablecimiento)).ToList();
                laboratorioEnumerable = laboratorioEnumerable.Where(x => x.NombreEstablecimiento.ToLower().Contains(nombre.Trim().ToLower()) || x.CodigoUnico.ToLower().Contains(nombre.Trim().ToLower())).ToList();

                laboratorioList = laboratorioEnumerable.ToList();
                laboratorioList.ForEach(l =>
                {
                    if (l.IdEstablecimiento == 977)
                    {
                        l.NombreEstablecimiento = nombreEESSMalaria;
                    }

                    establecimientoList.Add(new Establecimiento
                    {
                        IdEstablecimiento = l.IdEstablecimiento,
                        Nombre = l.NombreEstablecimiento
                    });
                });
            }

            return Json(establecimientoList, JsonRequestBehavior.AllowGet);
        }

        public ActionResult ObtenerMaterialesCovid(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesCovid(idPanel) : _repoPEED.ObtenerMaterialesCovid(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_MaterialesCOVID", lista);
        }

        public ActionResult ObtenerMaterialesCovidSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesCovid(idPanel) : _repoPEED.ObtenerMaterialesCovid(idPanel, filtro);
            return PartialView("_MaterialCOVID_SoloLectura", lista);
        }
        public ActionResult CargarSiguienteEditarMaterialCovid(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorCovid(idMaterial);
            return PartialView("_Editar_MaterialCovid", material);
        }
        public ActionResult CargarEditarMaterialCovid(int idMaterial)
        {
            var material = _repoPEED.ObtenerMaterialPorIdCovid(idMaterial);
            return PartialView("_Editar_MaterialCovid", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialCovid(PEEDMaterialCovid model)
        {
            _repoPEED.EditarMaterialCovid(model);
            return RedirectToAction("ObtenerMaterialesCovid", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarPrimerEditarMaterialCovid(int idPanel)
        {
            var material = _repoPEED.ObtenerPrimerMaterialCovid(idPanel);
            return PartialView("_Editar_MaterialCovid", material);
        }

        public ActionResult CargarEditarMaterialEvaluadoCovid(int idPanelLaboratorioMaterial)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoCovidPorId(idPanelLaboratorioMaterial);
            return PartialView("_Editar_Material_Evaluado_Covid", material);
        }

        public ActionResult IngresarResultadosCovid(int idPanelLaboratorio)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaRecepcion = panelLab.FechaRecepcion;

            return View();
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluadoCovid(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorEvaluadoCovid(idMaterial);
            return PartialView("_Editar_Material_Evaluado_Covid", material);
        }
        public ActionResult ObtenerMaterialesEvaluadoCovid(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluadoCovid(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluadoCovid(IdPanelLaboratorio, filtro);
            return PartialView("_Materiales_Evaluado_Covid", lista);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluadoCovid(int idPanelLaboratorio)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluadoCovid(idPanelLaboratorio);
            return PartialView("_Editar_Material_Evaluado_Covid", material);
        }

        public JsonResult VerificarExisteMaterialSinResultadoIngresadoCovid(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluadoCovid(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        [HttpPost]
        public ActionResult EditarMaterialEvaluadoCovid(PEEDPanelLaboratorioMaterialCovid model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluadoCovid(model);
            return RedirectToAction("ObtenerMaterialesEvaluadoCovid", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        public ActionResult FinalizarPanelEvaluadoCovid(int IdPanelLaboratorio, string fecharecepcionpanel1, string valoresotrosdatos, string analista, string resp1, string resp2)
        {
            // DateTime fecharecepcionpanel = Convert.ToDateTime(fecharecepcionpanel1);
            var otrosdatos = JsonConvert.DeserializeObject<VMPEED.PEEDCOVIDOtrosDatos>(valoresotrosdatos);
            _repoPEED.FinalizarPanelEvaluado(IdPanelLaboratorio, Logueado.idUsuario, otrosdatos, analista, resp1, resp2);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 1 });

        }
        public ActionResult DescargarReporteCovid(int idPanel)
        {
            var resultado = _repoPEED.ObtenerResultadosDePanelCovid(idPanel);

            //string cr = string.Format("{0:0.##}", resultado.Item1.Resultado * 100).Replace(",", ".");
            //string ce = string.Format("{0:0.##}", resultado.Item1.Especie * 100).Replace(",", ".");
            //string cet = string.Format("{0:0.##}", resultado.Item1.Estadio * 100).Replace(",", ".");
            //string cd = string.Format("{0:0.##}", resultado.Item1.Densidad * 100).Replace(",", ".");

            //var datos = new[] { cr, ce, cet, cd };
            //ViewBag.Datos = datos;//JsonConvert.SerializeObject(datos);
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);

            return new ViewAsPdf("ReporteResultadoCovid", resultado)
            {
                FileName = string.Format("Reporte-PEEC-Covid-{0}-{1}.pdf", resultado.Item1.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(2, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        public ActionResult DescargarConstanciaCovid(int idPanel)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            //ViewBag.Fecha = string.Format("{0} de {1}", DateTime.Now.ToString("MMMM"), DateTime.Now.Year);
            if (panelLab.FechaFinalizacion.HasValue)
            {
                ViewBag.Fecha = string.Format("{0} de {1}", panelLab.FechaFinalizacion.Value.ToString("MMMM"), panelLab.FechaFinalizacion.Value.Year);
            }
            else
            {
                ViewBag.Fecha = string.Empty;
            }

            ViewBag.Evaluacion = panelLab.Panel.Evaluacion.Nombre;
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("_ReporteConstanciaCovid")
            {
                FileName = string.Format("Constancia-PEEC-Covid-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }

        public ActionResult CargarPanelExcel(FormCollection form)
        {
            string panelId = form["excelpanelid"];
            string rutaArchivo = string.Empty;
            foreach (string inputTagName in Request.Files)
            {
                HttpPostedFileBase file = Request.Files[inputTagName];
                if (file.ContentLength > 0)
                {
                    string fileName = string.Format("tmp_{0}.xls", DateTime.Now.ToFileTimeUtc());
                    rutaArchivo = Path.Combine(HttpContext.Request.MapPath("~/CargarPanel"), fileName);
                    file.SaveAs(rutaArchivo);
                }
            }

            _repoPEED.CargarPanelDesdeExcel(Convert.ToInt32(panelId), rutaArchivo, Logueado.idUsuario);

            return RedirectToAction("Material", new { idPanel = Convert.ToInt32(panelId) });
        }

        public ActionResult VerPaneles(int param1)
        {
            ViewBag.TipoPeec = param1;
            return View();
        }

        public ActionResult CargarOtrosDatosPanelEvaluado()
        {
            return PartialView("_OtrosDatosPanelEvaluado");
        }

        public ActionResult CargarGenOpcionesPartial(string nombre, int gen1, int? gen2 = null)
        {
            int preseleccion = 4;
            var seleccionados = new List<int>();
            if (gen1 > -1) seleccionados.Add(gen1);

            if (gen2.HasValue && gen2.Value > -1) seleccionados.Add(gen2.Value);

            ViewBag.genes = seleccionados;
            ViewData["nombre"] = nombre;
            var values = Enum.GetValues(typeof(GenOpciones)).Cast<int>().ToList();
            preseleccion = values.FirstOrDefault(x => !seleccionados.Any(y => y == x));// && x != 0);
            return PartialView("_GenOpciones", preseleccion);
        }

        public ActionResult RecepcionarPanelCovid(int idPanelLaboratorio)
        {
            var panellab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            var panellabRecepcion = new PEEDPanelLaboratorioRecepcion
            {
                PanelLaboratorio = panellab
            };

            return View(panellabRecepcion);
        }

        [HttpPost]
        public ActionResult RecepcionarPanelCovid(PEEDPanelLaboratorioRecepcion panellabrecepcion)
        {
            panellabrecepcion.IdUsuarioRecepcion = Logueado.idUsuario;
            panellabrecepcion.IdUsuarioRegistro = Logueado.idUsuario;
            _repoPEED.RecepcionarPanelCovid(panellabrecepcion);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 1 });
        }
        public ActionResult ObtenerEvaluacionesAnteriores()
        {
            return PartialView("_ResultadosAnteriores", new Helpers.FileServer().retornaRutaMalaria(EstablecimientoSeleccionado.IdEstablecimiento));
        }

        public ActionResult DescargarArchivoResultadoAnterior(string ruta, string file)
        {
            string rutaServidor = new Helpers.FileServer().rutaPEED;
            string rutaDescarga = "";
            if (impersonateValidUser(userName, dominio, password))
            {
                rutaDescarga = Path.Combine(rutaServidor,ruta,file);
            }
            return File(System.IO.File.ReadAllBytes(rutaDescarga), System.Net.Mime.MediaTypeNames.Application.Octet, file);
        }

        public ActionResult ObtenerResultadosPorPanel(int idevaluacion, bool internacional = false)
        {
            var resultados = _repoPEED.ObtenerResultadosPorEvaluacion(idevaluacion);
            ResultadoEvaluacionVM resultado = new ResultadoEvaluacionVM();
            resultado.Internacional = internacional;//resultados.Any() ? resultados.First().LabInternacional : false;
            resultado.Laboratorios = resultados.Select(x => x.LaboratorioEvaluado).ToArray();
            resultado.LaboratoriosCodigoEess = resultados.Select(x => x.LaboratorioEvaluadoCodigoEess).ToArray();
            Dictionary<string, string> labAbreviaturas = new Dictionary<string, string>();
            resultados.ForEach(x =>
            {
                if (!string.IsNullOrWhiteSpace(x.LaboratorioEvaluadoCodigoEess))
                {
                    if (!labAbreviaturas.Any(y => y.Key == x.LaboratorioEvaluadoCodigoEess))
                    {
                        labAbreviaturas.Add(x.LaboratorioEvaluadoCodigoEess, x.LaboratorioEvaluado);
                    }
                }
                else
                {

                }
            });

            resultado.LabAbreviaturas = labAbreviaturas;
            resultado.Colores = colores.Take(resultados.Count).ToArray();
            resultado.Filas = resultados.Count;
            resultado.Resultados = resultados.Select(x => x.ConcordanciaResultado.Replace("%", string.Empty)).ToArray();
            resultado.Especie = resultados.Select(x => x.ConcordanciaEspecie.Replace("%", string.Empty)).ToArray();
            resultado.Estadio = resultados.Select(x => x.ConcordanciaEstadio.Replace("%", string.Empty)).ToArray();
            resultado.Densidad = resultados.Select(x => x.ConcordanciaDensidad.Replace("%", string.Empty)).ToArray();
            //return View("ResultadosPorEvaluacion", resultado);
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format(
                                                "--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                "--footer-html \"{0}\" " +
                                                "--footer-spacing \"10\" " +
                                                "--footer-line  " +
                                                "--footer-font-size \"10\" ", footer);

            return new ViewAsPdf("ResultadosPorEvaluacion", resultado)
            {
                FileName = string.Format("Resultados-PEEC-Malaria-{0}.pdf", DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(2, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }

        private List<int> CargarListaEvaluacionesInternacionales()
        {
            if (!string.IsNullOrWhiteSpace(evaluacionesinternacionales))
            {
                return evaluacionesinternacionales.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries).Select(int.Parse).ToList();
            }

            return new List<int>();
        }

        #region Impersonate
        public const int LOGON32_LOGON_INTERACTIVE = 2;
        public const int LOGON32_PROVIDER_DEFAULT = 0;
        WindowsImpersonationContext impersonationContext;

        [DllImport("advapi32.dll")]
        public static extern int LogonUserA(String lpszUserName,
            String lpszDomain,
            String lpszPassword,
            int dwLogonType,
            int dwLogonProvider,
            ref IntPtr phToken);
        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        public static extern int DuplicateToken(IntPtr hToken,
            int impersonationLevel,
            ref IntPtr hNewToken);

        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        public static extern bool RevertToSelf();

        [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
        public static extern bool CloseHandle(IntPtr handle);
        public bool impersonateValidUser(String userName, String domain, String password)
        {
            WindowsIdentity tempWindowsIdentity;
            IntPtr token = IntPtr.Zero;
            IntPtr tokenDuplicate = IntPtr.Zero;

            if (RevertToSelf())
            {
                if (LogonUserA(userName, domain, password, LOGON32_LOGON_INTERACTIVE,
                    LOGON32_PROVIDER_DEFAULT, ref token) != 0)
                {
                    if (DuplicateToken(token, 2, ref tokenDuplicate) != 0)
                    {
                        tempWindowsIdentity = new WindowsIdentity(tokenDuplicate);
                        impersonationContext = tempWindowsIdentity.Impersonate();
                        if (impersonationContext != null)
                        {
                            CloseHandle(token);
                            CloseHandle(tokenDuplicate);
                            return true;
                        }
                    }
                }
            }
            if (token != IntPtr.Zero)
                CloseHandle(token);
            if (tokenDuplicate != IntPtr.Zero)
                CloseHandle(tokenDuplicate);
            return false;
        }
        #endregion

        #region Bioquimica
        public ActionResult ObtenerMaterialesBioquimica(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesBioquimica(idPanel) : _repoPEED.ObtenerMaterialesBioquimica(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_MaterialesBioquimica", lista);
        }
        public ActionResult CargarSiguienteEditarMaterialBioquimica(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorBioquimica(idMaterial);
            return PartialView("_Editar_MaterialBioquimica", material);
        }
        public ActionResult CargarEditarMaterialBioquimica(int idMaterial)
        {
            var material = _repoPEED.ObtenerMaterialPorIdBioquimica(idMaterial);
            return PartialView("_Editar_MaterialBioquimica", material);
        }
        public ActionResult CargarPrimerEditarMaterialBioquimica(int idPanel)
        {
            var material = _repoPEED.ObtenerPrimerMaterialBioquimica(idPanel);
            return PartialView("_Editar_MaterialBioquimica", material);
        }
        [HttpPost]
        public ActionResult RecepcionarPanelBioquimica(PEEDPanelLaboratorioRecepcion panellabrecepcion)
        {
            panellabrecepcion.IdUsuarioRecepcion = Logueado.idUsuario;
            panellabrecepcion.IdUsuarioRegistro = Logueado.idUsuario;
            _repoPEED.RecepcionarPanelCovid(panellabrecepcion);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 2 });
        }
        public ActionResult RecepcionarPanelBioquimica(int idPanelLaboratorio)
        {
            var panellab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            var panellabRecepcion = new PEEDPanelLaboratorioRecepcion
            {
                PanelLaboratorio = panellab
            };

            return View(panellabRecepcion);
        }
        public ActionResult ObtenerMaterialesEvaluadoBioquimica(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluadoBioquimica(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluadoBioquimica(IdPanelLaboratorio, filtro);


            return PartialView("_Materiales_Evaluado_Bioquimica", lista);
        }

        public ActionResult IngresarResultadosBioquimica(int idPanelLaboratorio)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaRecepcion = panelLab.FechaRecepcion;
            return View();
        }
        public ActionResult FinalizarPanelEvaluadoBioquimica(int IdPanelLaboratorio, string fecharecepcionpanel1, string valoresotrosdatos, string analista, string resp1, string resp2)
        {
            _repoPEED.FinalizarPanelEvaluadoBioquimica(IdPanelLaboratorio, Logueado.idUsuario, analista, resp1, resp2);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 2 });

        }
        public JsonResult VerificarExisteMaterialSinResultadoIngresadoBioq(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluadoBioq(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluadoBioquimica(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorEvaluadoBioquimica(idMaterial);
            return PartialView("_Editar_Material_Evaluado_Bioquimica", material);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluadoBioquimica(int idPanelLaboratorio)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluadoBioq(idPanelLaboratorio);
            return PartialView("_Editar_Material_Evaluado_Bioquimica", material);
        }
        public ActionResult CargarEditarMaterialEvaluadoBioquimica(int idPanelLaboratorioMaterial)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoBioqPorId(idPanelLaboratorioMaterial);
            return PartialView("_Editar_Material_Evaluado_Bioquimica", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialEvaluadoBioquimica(PEEDPanelLaboratorioMaterialBioquimica model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluadoBiquimica(model);
            return RedirectToAction("ObtenerMaterialesEvaluadoBioquimica", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        public JsonResult GetEquipos(string Prefix, string tipo)
        {
            //tipo: 1 Semiautomatizado
            //tipo: 2 Automatizado
            try
            {
                var equipoList = new List<PEEDEquipo>();
                var equipobyTipo = _repoPEED.GetEquipos().Where(x => x.tipoEquipo == int.Parse(tipo)).ToList();
                if (equipobyTipo.Any())
                {

                    if (!string.IsNullOrWhiteSpace(Prefix))
                    {
                        equipobyTipo = equipobyTipo.Where(x => x.nombreEquipo.ToLower().Contains(Prefix.Trim().ToLower())).ToList();
                    }
                    equipoList.Clear();
                    equipobyTipo.ForEach(l =>
                    {
                        equipoList.Add(new PEEDEquipo
                        {
                            idEquipo = l.idEquipo,
                            nombreEquipo = l.nombreEquipo
                        });
                    });
                }

                return Json(equipoList, JsonRequestBehavior.AllowGet);
            }
            catch (Exception ex)
            {
                return Json(new List<PEEDEquipo>(), JsonRequestBehavior.AllowGet);
            }
        }
        /// <summary>
        /// Metodo para cargar el combo Metodo
        /// </summary>
        /// <param name="Prefix"></param>
        /// <param name="idAnalito"></param>
        /// <param name="idAnalizador"></param>
        /// <param name="idReactivo"></param>
        /// <returns></returns>
        public JsonResult GetAnalizador(string Prefix, int idAnalito)
        {
            try
            {
                var analizadorList = new List<VMPEED.PEEDAnalizadorVM>();
                var analizadorbyTipo = _repoPEED.GetAnalizador(idAnalito).ToList();
                if (analizadorbyTipo.Any())
                {

                    if (!string.IsNullOrWhiteSpace(Prefix))
                    {
                        analizadorbyTipo = analizadorbyTipo.Where(x => x.nombreAnalizador.ToLower().Contains(Prefix.Trim().ToLower())).ToList();
                    }
                    analizadorList.Clear();
                    foreach (var item in analizadorbyTipo)
                    {
                        if (analizadorList.Where(x => x.idAnalizador == item.idAnalizador).Count() == 0)
                        {
                            analizadorList.Add(new VMPEED.PEEDAnalizadorVM
                            {
                                idAnalizador = item.idAnalizador,
                                nombreAnalizador = item.nombreAnalizador
                            });
                        }
                    }
                }

                return Json(analizadorList, JsonRequestBehavior.AllowGet);
            }
            catch (Exception ex)
            {
                return Json(new List<VMPEED.PEEDAnalizadorVM>(), JsonRequestBehavior.AllowGet);
            }
        }
        public JsonResult GetReactivo(string Prefix, int idAnalito, int idAnalizador)
        {
            try
            {
                var reactivoList = new List<VMPEED.PEEDReactivoVM>();
                var reactivobyTipo = _repoPEED.GetReactivo(idAnalito, idAnalizador).ToList();
                if (reactivobyTipo.Any())
                {

                    if (!string.IsNullOrWhiteSpace(Prefix))
                    {
                        reactivobyTipo = reactivobyTipo.Where(x => x.nombreReactivo.ToLower().Contains(Prefix.Trim().ToLower())).ToList();
                    }
                    reactivoList.Clear();
                    foreach (var item in reactivobyTipo)
                    {
                        if (reactivoList.Where(x => x.idReactivo == item.idReactivo).Count() == 0)
                        {
                            reactivoList.Add(new VMPEED.PEEDReactivoVM
                            {
                                idReactivo = item.idReactivo,
                                nombreReactivo = item.nombreReactivo
                            });
                        }
                    }
                }

                return Json(reactivoList, JsonRequestBehavior.AllowGet);
            }
            catch (Exception ex)
            {
                return Json(new List<VMPEED.PEEDReactivoVM>(), JsonRequestBehavior.AllowGet);
            }
        }
        public JsonResult GetMetodo(string Prefix, int idAnalito, int idAnalizador, int idReactivo)
        {
            try
            {
                var metodoList = new List<VMPEED.PEEDMetodoVM>();
                var metodobyTipo = _repoPEED.GetMetodo(idAnalito, idAnalizador, idReactivo).ToList();
                if (metodobyTipo.Any())
                {

                    if (!string.IsNullOrWhiteSpace(Prefix))
                    {
                        metodobyTipo = metodobyTipo.Where(x => x.nombreMetodo.ToLower().Contains(Prefix.Trim().ToLower())).ToList();
                    }
                    metodoList.Clear();
                    foreach (var item in metodobyTipo)
                    {
                        if (metodoList.Where(x => x.idMetodo == item.idMetodo).Count() == 0)
                        {
                            metodoList.Add(new VMPEED.PEEDMetodoVM
                            {
                                idMetodo = item.idMetodo,
                                nombreMetodo = item.nombreMetodo
                            });
                        }
                    }
                }

                return Json(metodoList, JsonRequestBehavior.AllowGet);
            }
            catch (Exception ex)
            {
                return Json(new List<VMPEED.PEEDMetodoVM>(), JsonRequestBehavior.AllowGet);
            }
        }
        public ActionResult DescargarReporteBioquimica(int idPanel)
        {
            var resultado = _repoPEED.ObtenerResultadosDePanelBioquimica(idPanel);
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);

            return new ViewAsPdf("ReporteResultadoBioquimica", resultado)
            {
                FileName = string.Format("Reporte-{0}-{1}.pdf", resultado.Item1.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(2, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        [HttpPost]
        public async Task<ActionResult> uploadFilePanel(HttpPostedFileBase archivoPanel)
        {
            //if (impersonateValidUser(userName, dominio, password))
            //{

            //}
            var fileName = Path.GetFileName(archivoPanel.FileName);
            var path = Path.Combine(@"D:\\PEEDPanel_Bioquimica", fileName);
            using (var fileStream = new FileStream(path, FileMode.Create))
            {
                await archivoPanel.InputStream.CopyToAsync(fileStream);
            }
            return Json(new { success = path, fileName = fileName });
        }

        [HttpPost]
        public ActionResult RetirarEvaluacion(string txtSustento, string hddIdPanelLaboratorio)
        {
            PEEDPanelLaboratorioRecepcion panellabrecepcion = new PEEDPanelLaboratorioRecepcion();
            panellabrecepcion.IdUsuarioRegistro = Logueado.idUsuario;
            panellabrecepcion.NoParticipacion = txtSustento.ToString();
            panellabrecepcion.IdPanelLaboratorio = int.Parse(hddIdPanelLaboratorio.ToString());
            _repoPEED.RetirarPanelBioquimica(panellabrecepcion);
            return RedirectToAction("RetiroEvaluacion", new { param1 = 2 });
        }
        public ActionResult RetirarEvaluacion(int idPanelLaboratorio)
        {
            var panellab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            var panellabRecepcion = new PEEDPanelLaboratorioRecepcion
            {
                PanelLaboratorio = panellab
            };

            return View("RetiroEvaluacion", panellabRecepcion);
        }
        public ActionResult DownloadFile(string rutaArchivo)
        {

            //string fileName = rutaArchivo.;
            var fileBytes = System.IO.File.ReadAllBytes(rutaArchivo);
            return File(fileBytes, "application/octet-stream", "");
        }
        #endregion
        
        #region RAM
        public ActionResult ObtenerMaterialesRam(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesRam(idPanel) : _repoPEED.ObtenerMaterialesRam(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);

            ViewBag.Generos = _repoPEED.ObtenerGenero();

            var listaVM = new List<VMPEED.PEEDMaterialRamVM>();

            List<IdentificacionBioquimica> listaIdentificaciones = Enum.GetValues(typeof(IdentificacionBioquimica))
                                                                  .Cast<IdentificacionBioquimica>()
                                                                  .ToList();

            lista.ForEach(x =>
            {
                IdentificacionBioquimica valor = (IdentificacionBioquimica)int.Parse(x.identificacionBioquimica);
                var m = new VMPEED.PEEDMaterialRamVM()
                {

                    idMaterialRam = x.IdMaterialRam,
                    idPanel = x.IdPanel,
                    NroCodigo = x.NroCodigo,
                    antibiotico = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(x.Antibiotico),
                    mecanismoResistencia = x.mecanismoResistencia,
                    tipoIdentificacion = x.tipoIdentificacion,
                    especie = x.especie,
                    genero = x.genero,
                    mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(x.mecanismoResistencia),
                    resumen = x.resumen,
                    observaciones = x.observaciones,
                    identificacionBioquimica = valor.ToString(),
                    EspecieGenero = retornaEspecioGenero(x.especie, x.genero)
                };
                listaVM.Add(m);
            });


            return PartialView("_MaterialesRam", listaVM);
        }
        private string retornaEspecioGenero(string idEspecie, string idGenero)
        {
            string dato = "";
            var genero = string.IsNullOrWhiteSpace(idGenero) ? "" : _repoPEED.ObtenerGenero(int.Parse(idGenero)).FirstOrDefault().Codigo;
            var especie = string.IsNullOrWhiteSpace(idEspecie) ? "" : string.IsNullOrWhiteSpace(idGenero) ? "" : _repoPEED.ObtenerGeneroEspecie(int.Parse(idEspecie), int.Parse(idGenero)).FirstOrDefault().Codigo;
            dato = genero + "-" + especie;

            return dato;
        }
        public ActionResult CargarPrimerEditarMaterialRam(int idPanel)
        {
            var material = _repoPEED.ObtenerPrimerMaterialRam(idPanel);

            ViewBag.Generos = _repoPEED.ObtenerGenero();
            ViewBag.LabEvaluador = EstablecimientoSeleccionado.CodigoUnico;
            var m = new VMPEED.PEEDMaterialRamVM()
            {
                idMaterialRam = material.IdMaterialRam,
                idPanel = material.IdPanel,
                NroCodigo = material.NroCodigo,
                antibiotico = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.Antibiotico),
                mecanismoResistencia = material.mecanismoResistencia,
                tipoIdentificacion = material.tipoIdentificacion,
                tipoIdentificacionAutomatizada = int.Parse(material.identificacionBioquimica),
                especie = material.especie,
                genero = material.genero,
                mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.mecanismoResistencia),
                resumen = material.resumen,
                observaciones = material.observaciones,
                identificacionBioquimica = material.identificacionBioquimica,
                EspecieGenero = retornaEspecioGenero(material.especie, material.genero),
                otros = material.otroTipoIdentiicacion
            };

            return PartialView("_Editar_MaterialRam", m);
        }
        [HttpPost]
        public ActionResult EditarMaterialRam(PEEDMaterialRam model)
        {
            _repoPEED.EditarMaterialRam(model);

            //ViewBag.Generos = _repoPEED.ObtenerGenero();

            return RedirectToAction("ObtenerMaterialesRam", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }
        public ActionResult CargarSiguienteEditarMaterialRam(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorRam(idMaterial);

            ViewBag.Generos = _repoPEED.ObtenerGenero();

            if (material.IdMaterialRam == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }
            var m = new VMPEED.PEEDMaterialRamVM()
            {
                idMaterialRam = material.IdMaterialRam,
                idPanel = material.IdPanel,
                NroCodigo = material.NroCodigo,
                antibiotico = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.Antibiotico),
                mecanismoResistencia = material.mecanismoResistencia,
                tipoIdentificacion = material.tipoIdentificacion,
                especie = material.especie,
                genero = material.genero,
                mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.mecanismoResistencia),
                resumen = material.resumen,
                observaciones = material.observaciones,
                identificacionBioquimica = material.identificacionBioquimica,
                EspecieGenero = retornaEspecioGenero(material.especie, material.genero),
                tipoIdentificacionAutomatizada = int.Parse(material.identificacionBioquimica),
                otros = material.otroTipoIdentiicacion
            };
            //material.Version = version;
            return PartialView("_Editar_MaterialRam", m);
        }
        public ActionResult CargarEditarMaterialRam(int idMaterial)
        {
            var material = _repoPEED.ObtenerMaterialPorIdRam(idMaterial);
            //material.Version = version;
            ViewBag.LabEvaluador = EstablecimientoSeleccionado.CodigoUnico;

            ViewBag.Generos = _repoPEED.ObtenerGenero();

            var m = new VMPEED.PEEDMaterialRamVM()
            {
                idMaterialRam = material.IdMaterialRam,
                idPanel = material.IdPanel,
                NroCodigo = material.NroCodigo,
                antibiotico = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.Antibiotico),
                mecanismoResistencia = material.mecanismoResistencia,
                tipoIdentificacion = material.tipoIdentificacion,
                tipoIdentificacionAutomatizada = int.Parse(material.identificacionBioquimica),
                especie = material.especie,
                genero = material.genero,
                mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.mecanismoResistencia),
                resumen = material.resumen,
                observaciones = material.observaciones,
                identificacionBioquimica = material.identificacionBioquimica,
                EspecieGenero = retornaEspecioGenero(material.especie, material.genero),
                otros = material.otroTipoIdentiicacion
            };
            return PartialView("_Editar_MaterialRam", m);
        }
        public ActionResult ObtenerMaterialesRamSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesRam(idPanel) : _repoPEED.ObtenerMaterialesRam(idPanel, filtro);
            var listaVM = new List<VMPEED.PEEDMaterialRamVM>();

            lista.ForEach(x =>
            {
                var m = new VMPEED.PEEDMaterialRamVM()
                {
                    idMaterialRam = x.IdMaterialRam,
                    idPanel = x.IdPanel,
                    nroPanel = x.Panel.NroCodigo,
                    NroCodigo = x.NroCodigo,
                    antibiotico = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(x.Antibiotico),
                    mecanismoResistencia = x.mecanismoResistencia,
                    tipoIdentificacion = x.tipoIdentificacion,
                    especie = x.especie,
                    genero = x.genero,
                    mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(x.mecanismoResistencia),
                    resumen = x.resumen,
                    observaciones = x.observaciones,
                    identificacionBioquimica = x.identificacionBioquimica,
                    EspecieGenero = retornaEspecioGenero(x.especie, x.genero)
                };
                listaVM.Add(m);
            });
            return PartialView("_MaterialRam_SoloLectura", listaVM);
        }
        public ActionResult CargarSiguienteEditarMaterialRamEvaluado(int idMaterial)
        {
            ViewBag.LabEvaluador = EstablecimientoSeleccionado.CodigoUnico;
            var material = _repoPEED.ObtenerSiguienteMaterialRamPorIdAnteriorEvaluado(idMaterial);

            ViewBag.Generos = _repoPEED.ObtenerGenero();
            if (material.IdPanelLaboratorioMaterialRam == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }
            ViewBag.ListaAntibioticos = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.Antibiotico);
            ViewBag.Mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.mecanismoResistenciajs);
            var listaEnum = Enum.GetValues(typeof(IdentificacionBioquimica))
                                                                  .Cast<IdentificacionBioquimica>()
                                                                  .Select(e => new
                                                                  {
                                                                      Id = (int)e,   // Usamos el valor del enum como Id
                                                                      Codigo = e.ToString()  // Usamos el nombre del enum como Código
                                                                  }).ToList();
            ViewBag.ListaIdentificaciones = new SelectList(listaEnum, "Id", "Codigo");

            material.resumen = _repoPEED.ObtenerResumenMaterial(material.IdMaterialRam);
            return PartialView("_Editar_MaterialRam_Evaluado", material);
        }
        public ActionResult CargarPrimerEditarMaterialRamEvaluado(int idPanelLaboratorio)
        {
            ViewBag.LabEvaluador = EstablecimientoSeleccionado.CodigoUnico;
            var material = _repoPEED.ObtenerPrimerMaterialRamEvaluado(idPanelLaboratorio);
            ViewBag.ListaAntibioticos = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.Antibiotico);
            ViewBag.Mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.mecanismoResistenciajs);
            
            var listaEnum= Enum.GetValues(typeof(IdentificacionBioquimica))
                                                                  .Cast<IdentificacionBioquimica>()
                                                                  .Select(e => new
                                                                  {
                                                                      Id = (int)e,   // Usamos el valor del enum como Id
                                                                      Codigo = e.ToString()  // Usamos el nombre del enum como Código
                                                                  }).ToList();
            ViewBag.ListaIdentificaciones = new SelectList(listaEnum, "Id", "Codigo");
            ViewBag.Generos = _repoPEED.ObtenerGenero();

            material.resumen = _repoPEED.ObtenerResumenMaterial(material.IdMaterialRam);
            return PartialView("_Editar_MaterialRam_Evaluado", material);
        }

        public ActionResult ObtenerMaterialesRamEvaluado(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesRamEvaluado(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesRamEvaluado(IdPanelLaboratorio, filtro);

            var listaVM = new List<VMPEED.PEEDPanelLaboratorioMaterialRamVM>();

            ViewBag.Generos = _repoPEED.ObtenerGenero();
            ViewBag.LabEvaluador = EstablecimientoSeleccionado.CodigoUnico;

            lista.ForEach(x =>
            {
                IdentificacionBioquimica valor = (IdentificacionBioquimica)x.tipoIdentificacionAutomatizada;
                var m = new VMPEED.PEEDPanelLaboratorioMaterialRamVM()
                {
                    IdPanelLaboratorioMaterialRam = x.IdPanelLaboratorioMaterialRam,
                    idMaterialRam = x.IdMaterialRam,
                    IdPanelLaboratorio = x.IdPanelLaboratorio,
                    nroPanel = x.NroCodigo,
                    NroCodigo = x.NroCodigo,
                    resumen = _repoPEED.ObtenerResumenMaterial(x.IdMaterialRam),
                    antibiotico = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(x.Antibiotico),
                    mecanismoResistencia = string.IsNullOrWhiteSpace(x.mecanismoResistenciajs) ? null : JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(x.mecanismoResistenciajs),
                    tipoIdentificacion = x.tipoIdentificacion,
                    EspecieGenero = retornaEspecioGenero(x.especie == "-1" ? "" : x.especie, x.genero == "-1" ? "" : x.genero),
                    IdentificacionBiquimica = valor.ToString()
                };
                listaVM.Add(m);
            });

            //enviar el vm
            return PartialView("_MaterialesRam_Evaluado", listaVM);
        }
        public ActionResult CargarEditarMaterialRamEvaluado(int idPanelLaboratorioMaterial)
        {
            ViewBag.LabEvaluador = EstablecimientoSeleccionado.CodigoUnico;
            var material = _repoPEED.ObtenerMaterialRamEvaluadoPorId(idPanelLaboratorioMaterial);
            ViewBag.ListaAntibioticos = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.Antibiotico);

            ViewBag.Mecanismos = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.mecanismoResistenciajs);
            var listaEnum = Enum.GetValues(typeof(IdentificacionBioquimica))
                                                                 .Cast<IdentificacionBioquimica>()
                                                                 .Select(e => new
                                                                 {
                                                                     Id = (int)e,   // Usamos el valor del enum como Id
                                                                      Codigo = e.ToString()  // Usamos el nombre del enum como Código
                                                                  }).ToList();
            ViewBag.ListaIdentificaciones = new SelectList(listaEnum, "Id", "Codigo");
            ViewBag.Generos = _repoPEED.ObtenerGenero();
            material.resumen = _repoPEED.ObtenerResumenMaterial(material.IdMaterialRam);
            return PartialView("_Editar_MaterialRam_Evaluado", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialRamEvaluado(PEEDPanelLaboratorioMaterialRam model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialRamEvaluado(model);

            return RedirectToAction("ObtenerMaterialesRamEvaluado", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        public JsonResult VerificarExisteMaterialRamSinResultadoIngresado(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosRamEvaluado(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        public ActionResult FinalizarPanelEvaluadoRam(int IdPanelLaboratorio, string fecharecepcionpanel1)
        {
            _repoPEED.FinalizarPanelEvaluadoRam(IdPanelLaboratorio, Logueado.idUsuario, DateTime.Parse(fecharecepcionpanel1));
            return RedirectToAction("RegistroEvaluacion", new { param1 = 3 });

        }
        public ActionResult DescargarReporteRam(int idPanel)
        {
            var resultado = _repoPEED.ObtenerResultadosRam(idPanel);

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string header = Server.MapPath("~/Views/PEED/RAM/Header.html");

            string customSwitches1 = string.Format(
                                             "--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                             "--header-html \"{0}\" " +
                                             "--header-spacing \"2\" " +
                                             "--margin-bottom \"30mm\" " +
                                             "--footer-html \"{1}\" " +
                                             "--footer-spacing \"10\" " +
                                             "--footer-line  " +
                                             "--footer-font-size \"10\" ", header,footer);


            string customSwitches = string.Format("--header - html  \"{0}\" " +
                              "--header-spacing \"2\" " +
                              "--margin-bottom \"30mm\" " +
                              "--footer-html \"{1}\" " +
                              "--footer-spacing \"10\" " +
                              "--footer-font-size \"10\" " + //get paging in center of footer
                              "--header-font-size \"10\" ", header, footer);

            return new ViewAsPdf("ReporteResultadoRam", resultado)
            {
                //                FileName = string.Format("Reporte-{0}-{1}.pdf", resultado.Item1.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                FileName = string.Format("{0}.pdf", resultado.LaboratorioEvaluadoCodigo),
                //PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(30, 5, 5, 30),
                CustomSwitches = customSwitches1
            };
        }

        public JsonResult GetEspeciesByGenero(int generoId)
        {
            return Json(_repoPEED.ObtenerGeneroEspecie(generoId), JsonRequestBehavior.AllowGet);
        }

        public JsonResult GetEspeciesByGeneroEspecie(int generoId, int especieId)
        {
            return Json(_repoPEED.ObtenerGeneroEspecie(especieId, generoId), JsonRequestBehavior.AllowGet);
        }
        //
        #endregion

        public ActionResult PEEDResultadoCabeceraRam()
        {
            var listaPEEDResultadoCabeceraRam = new List<PEEDResultadoCabeceraRam>();
            listaPEEDResultadoCabeceraRam = _repoPEED.ObtenerPEEDResultadoCabeceraRam();
            return View(listaPEEDResultadoCabeceraRam);
        }

        #region Baciloscopia
        public ActionResult ObtenerMaterialesBaciloscopia(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesBaciloscopia(idPanel) : _repoPEED.ObtenerMaterialesBaciloscopia(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_MaterialesBaciloscopia", lista);
        }

        public ActionResult CargarPrimerEditarMaterialBaciloscopia(int idPanel, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialBaciloscopia(idPanel);
            material.Version = version;
            return PartialView("_Editar_Material_Baciloscopia", material);
        }

        [HttpPost]
        public ActionResult EditarMaterialBaciloscopia(PEEDMaterialBaciloscopia model)
        {
            _repoPEED.EditarMaterialBaciloscopia(model);
            return RedirectToAction("ObtenerMaterialesBaciloscopia", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarEditarMaterialBaciloscopia(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialBaciloscopiaPorId(idMaterial);
            material.Version = version;
            return PartialView("_Editar_Material_Baciloscopia", material);
        }

        public ActionResult CargarSiguienteEditarMaterialBaciloscopia(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialBaciloscopiaPorIdAnterior(idMaterial);

            if (material.IdMaterialBk == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            material.Version = version;
            return PartialView("_Editar_Material_Baciloscopia", material);
        }
        public ActionResult IngresarResultadosBaciloscopia(int idPanelLaboratorio)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaRecepcion = panelLab.FechaRecepcion;
            return View();
        }
        public ActionResult ObtenerMaterialesEvaluadoBaciloscopia(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluadoBaciloscopia(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluadoBaciloscopia(IdPanelLaboratorio, filtro);
            return PartialView("_Materiales_Evaluado_Baciloscopia", lista);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluadoBaciloscopia(int idPanelLaboratorio, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluadoBaciloscopia(idPanelLaboratorio);
            return PartialView("_Editar_Material_Evaluado_Baciloscopia", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialEvaluadoBaciloscopia(PEEDPanelLaboratorioMaterialBaciloscopia model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluadoBaciloscopia(model);
            return RedirectToAction("ObtenerMaterialesEvaluadoBaciloscopia", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        public ActionResult CargarEditarMaterialEvaluadoBaciloscopia(int idPanelLaboratorioMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoBaciloscopiaPorId(idPanelLaboratorioMaterial);
            return PartialView("_Editar_Material_Evaluado_Baciloscopia", material);
        }
        public JsonResult VerificarExisteMaterialSinResultadoIngresadoBaciloscopia(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluadoBaciloscopia(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluadoBaciloscopia(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialBaciloscopiaPorIdAnteriorEvaluado(idMaterial);
            if (material.IdPanelLaboratorioMaterialBk == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            //material.Version = version;
            return PartialView("_Editar_Material_Evaluado_Baciloscopia", material);
        }
        public ActionResult FinalizarPanelEvaluadoBaciloscopia(int IdPanelLaboratorio, string fecharecepcionpanel1)
        {
            DateTime fecharecepcionpanel = Convert.ToDateTime(fecharecepcionpanel1);
            _repoPEED.FinalizarPanelEvaluadoBaciloscopia(IdPanelLaboratorio, Logueado.idUsuario, string.Empty, string.Empty, string.Empty, fecharecepcionpanel);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 5 });
        }
        public ActionResult DescargarReporteBaciloscopia(int idPanel)
        {
            var resultado = _repoPEED.ObtenerResultadosBaciloscopia(idPanel);

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string header = Server.MapPath("~/Views/PEED/Baciloscopia/Header.html");

            string customSwitches = string.Format(
                                             "--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                             "--header-html \"{0}\" " +
                                             "--header-spacing \"2\" " +
                                             "--margin-bottom \"30mm\" " +
                                             "--footer-html \"{1}\" " +
                                             "--footer-spacing \"10\" " +
                                             "--footer-line  " +
                                             "--footer-font-size \"10\" ", header, footer);

            return new ViewAsPdf("ReporteResultadoBaciloscopia", resultado)
            {
                FileName = string.Format("Reporte-PEED-BK-{0}-{1}.pdf", resultado.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                //FileName = string.Format("Reporte-{0}-{1}.pdf", "2024-01", DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(30, 5, 5, 30),
                CustomSwitches = customSwitches
            };
        }
        public ActionResult ObtenerMaterialesbaciloscopiaSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesBaciloscopia(idPanel) : _repoPEED.ObtenerMaterialesBaciloscopia(idPanel, filtro);
            return PartialView("_MaterialBaciloscopia_SoloLectura", lista);
        }

        public ActionResult DescargarConstanciaBaciloscopia(int idPanel)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            if (panelLab.FechaFinalizacion.HasValue)
            {
                ViewBag.Fecha = string.Format("{0} de {1}", panelLab.FechaFinalizacion.Value.ToString("MMMM"), panelLab.FechaFinalizacion.Value.Year);
            }
            else
            {
                ViewBag.Fecha = string.Empty;
            }

            ViewBag.Evaluacion = panelLab.Panel.Evaluacion.Nombre;
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("_ReporteConstanciaBaciloscopia")
            {
                FileName = string.Format("Constancia-PEED-Bk-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }

        #endregion

        #region Dengue
        public ActionResult RecepcionarPanelDengue(int idPanelLaboratorio)
        {
            var panellab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            var panellabRecepcion = new PEEDPanelLaboratorioRecepcion
            {
                PanelLaboratorio = panellab
            };

            return View(panellabRecepcion);
        }
        [HttpPost]
        public ActionResult RecepcionarPanelDengue(PEEDPanelLaboratorioRecepcion panellabrecepcion)
        {
            panellabrecepcion.IdUsuarioRecepcion = Logueado.idUsuario;
            panellabrecepcion.IdUsuarioRegistro = Logueado.idUsuario;
            _repoPEED.RecepcionarPanelDengue(panellabrecepcion);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 6 });
        }

        public ActionResult FinalizarPanelEvaluadoDengue(int IdPanelLaboratorio, string fecharecepcionpanel1, string valoresotrosdatos, string analista, string resp1, string resp2)
        {
            _repoPEED.FinalizarPanelEvaluadoDengue(IdPanelLaboratorio, Logueado.idUsuario, analista, resp1, resp2);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 6 });
        }

        public ActionResult ObtenerMaterialesDengue(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesDengue(idPanel) : _repoPEED.ObtenerMaterialesDengue(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_MaterialesDengue", lista);
        }

        public ActionResult ObtenerMaterialesDengueSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesDengue(idPanel) : _repoPEED.ObtenerMaterialesDengue(idPanel, filtro);
            return PartialView("_MaterialDengue_SoloLectura", lista);
        }
        public ActionResult CargarSiguienteEditarMaterialDengue(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorDengue(idMaterial);
            return PartialView("_Editar_MaterialDengue", material);
        }
        public ActionResult CargarEditarMaterialDengue(int idMaterial)
        {
            var material = _repoPEED.ObtenerMaterialPorIdDengue(idMaterial);
            return PartialView("_Editar_MaterialDengue", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialDengue(PEEDMaterialDengue model)
        {
            _repoPEED.EditarMaterialDengue(model);
            return RedirectToAction("ObtenerMaterialesDengue", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarPrimerEditarMaterialDengue(int idPanel)
        {
            var material = _repoPEED.ObtenerPrimerMaterialDengue(idPanel);
            return PartialView("_Editar_MaterialDengue", material);
        }

        public ActionResult CargarEditarMaterialEvaluadoDengue(int idPanelLaboratorioMaterial)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoDenguePorId(idPanelLaboratorioMaterial);
            return PartialView("_Editar_Material_Evaluado_Dengue", material);
        }

        public ActionResult IngresarResultadosDengue(int idPanelLaboratorio)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaRecepcion = panelLab.FechaRecepcion;

            return View();
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluadoDengue(int idMaterial)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialPorIdAnteriorEvaluadoDengue(idMaterial);
            return PartialView("_Editar_Material_Evaluado_Dengue", material);
        }
        public ActionResult ObtenerMaterialesEvaluadoDengue(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluadoDengue(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluadoDengue(IdPanelLaboratorio, filtro);
            return PartialView("_Materiales_Evaluado_Dengue", lista);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluadoDengue(int idPanelLaboratorio)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluadoDengue(idPanelLaboratorio);
            return PartialView("_Editar_Material_Evaluado_Dengue", material);
        }

        public JsonResult VerificarExisteMaterialSinResultadoIngresadoDengue(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluadoDengue(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        [HttpPost]
        public ActionResult EditarMaterialEvaluadoDengue(PEEDPanelLaboratorioMaterialDengue model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluadoDengue(model);
            return RedirectToAction("ObtenerMaterialesEvaluadoDengue", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        //public ActionResult DescargarReporteDengue(int idPanel)
        //{
        //    var resultado = _repoPEED.ObtenerResultadosDePanelDengue(idPanel);
        //    string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
        //    string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
        //                                                "--footer-html \"{0}\" " +
        //                                               "--footer-spacing \"10\" " +
        //                                               "--footer-line  " +
        //                                               "--footer-font-size \"10\" ", footer);

        //    return new ViewAsPdf("ReporteResultadoDengue", resultado)
        //    {
        //        FileName = string.Format("Reporte-PEEC-Dengue-{0}-{1}.pdf", resultado.Item1.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
        //        PageSize = Size.A4,
        //        PageOrientation = Orientation.Landscape,
        //        PageMargins = new Margins(2, 10, 30, 10),
        //        CustomSwitches = customSwitches
        //    };
        //}
        public ActionResult DescargarConstanciaDengue(int idPanel)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            if (panelLab.FechaFinalizacion.HasValue)
            {
                ViewBag.Fecha = string.Format("{0} de {1}", panelLab.FechaFinalizacion.Value.ToString("MMMM"), panelLab.FechaFinalizacion.Value.Year);
            }
            else
            {
                ViewBag.Fecha = string.Empty;
            }

            ViewBag.Evaluacion = panelLab.Panel.Evaluacion.Nombre;
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("_ReporteConstanciaDengue")
            {
                FileName = string.Format("Constancia-PEEC-Dengue-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }

        #endregion

        #region GenexpertRif
        public ActionResult ObtenerMaterialesGenexpertRif(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesGenexpertRif(idPanel) : _repoPEED.ObtenerMaterialesGenexpertRif(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_MaterialesGenexpertRif", lista);
        }

        public ActionResult CargarPrimerEditarMaterialGenexpertRif(int idPanel, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialGenexpertRif(idPanel);
            material.Version = version;
            return PartialView("_Editar_Material_GenexpertRif", material);
        }

        [HttpPost]
        public ActionResult EditarMaterialGenexpertRif(PEEDMaterialGenexpertRif model)
        {
            _repoPEED.EditarMaterialGenexpertRif(model);
            return RedirectToAction("ObtenerMaterialesGenexpertRif", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarEditarMaterialGenexpertRif(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialGenexpertRifPorId(idMaterial);
            material.Version = version;
            return PartialView("_Editar_Material_GenexpertRif", material);
        }

        public ActionResult CargarSiguienteEditarMaterialGenexpertRif(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialGenexpertRifPorIdAnterior(idMaterial);

            if (material.IdMaterialGenexpertRif == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            material.Version = version;
            return PartialView("_Editar_Material_GenexpertRif", material);
        }
        public ActionResult IngresarResultadosGenexpertRif(int idPanelLaboratorio)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaRecepcion = panelLab.FechaRecepcion;
            return View();
        }
        public ActionResult ObtenerMaterialesEvaluadoGenexpertRif(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluadoGenexpertRif(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluadoGenexpertRif(IdPanelLaboratorio, filtro);
            return PartialView("_Materiales_Evaluado_GenexpertRif", lista);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluadoGenexpertRif(int idPanelLaboratorio, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluadoGenexpertRif(idPanelLaboratorio);
            return PartialView("_Editar_Material_Evaluado_GenexpertRif", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialEvaluadoGenexpertRif(PEEDPanelLaboratorioMaterialGenexpertRif model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluadoGenexpertRif(model);
            return RedirectToAction("ObtenerMaterialesEvaluadoGenexpertRif", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        public ActionResult CargarEditarMaterialEvaluadoGenexpertRif(int idPanelLaboratorioMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoGenexpertRifPorId(idPanelLaboratorioMaterial);
            return PartialView("_Editar_Material_Evaluado_GenexpertRif", material);
        }
        public JsonResult VerificarExisteMaterialSinResultadoIngresadoGenexpertRif(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluadoGenexpertRif(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluadoGenexpertRif(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialGenexpertRifPorIdAnteriorEvaluado(idMaterial);
            if (material.IdPanelLaboratorioMaterialGenexpertRif == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            //material.Version = version;
            return PartialView("_Editar_Material_Evaluado_GenexpertRif", material);
        }
        public ActionResult FinalizarPanelEvaluadoGenexpertRif(int IdPanelLaboratorio, string fecharecepcionpanel1)
        {
            DateTime fecharecepcionpanel = Convert.ToDateTime(fecharecepcionpanel1);
            _repoPEED.FinalizarPanelEvaluadoGenexpertRif(IdPanelLaboratorio, Logueado.idUsuario, string.Empty, string.Empty, string.Empty, fecharecepcionpanel);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 8 });
        }
        public ActionResult DescargarReporteGenexpertRif(int idPanel)
        {
            var resultado = _repoPEED.ObtenerResultadosGenexpertRif(idPanel);

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string header = Server.MapPath("~/Views/PEED/GenexpertRIF/Header.html");

            string customSwitches = string.Format(
                                             "--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                             "--header-html \"{0}\" " +
                                             "--header-spacing \"2\" " +
                                             "--margin-bottom \"30mm\" " +
                                             "--footer-html \"{1}\" " +
                                             "--footer-spacing \"10\" " +
                                             "--footer-line  " +
                                             "--footer-font-size \"10\" ", header, footer);

            return new ViewAsPdf("ReporteResultadoGenexpertRif", resultado)
            {
                FileName = string.Format("Reporte-PEED-GE-{0}-{1}.pdf", resultado.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                //FileName = string.Format("Reporte-{0}-{1}.pdf", "2024-01", DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(30, 5, 5, 30),
                CustomSwitches = customSwitches
            };
        }
        public ActionResult ObtenerMaterialesGenexpertRifSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesGenexpertRif(idPanel) : _repoPEED.ObtenerMaterialesGenexpertRif(idPanel, filtro);
            return PartialView("_MaterialGenexpertRif_SoloLectura", lista);
        }

        public ActionResult DescargarConstanciaGenexpertRif(int idPanel)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            if (panelLab.FechaFinalizacion.HasValue)
            {
                ViewBag.Fecha = string.Format("{0} de {1}", panelLab.FechaFinalizacion.Value.ToString("MMMM"), panelLab.FechaFinalizacion.Value.Year);
            }
            else
            {
                ViewBag.Fecha = string.Empty;
            }

            ViewBag.Evaluacion = panelLab.Panel.Evaluacion.Nombre;
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("_ReporteConstanciaGenexpertRif")
            {
                FileName = string.Format("Constancia-PEED-GE-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        #endregion

        #region GenexpertXDR
        public ActionResult ObtenerMaterialesGenexpertXDR(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesGenexpertXDR(idPanel) : _repoPEED.ObtenerMaterialesGenexpertXDR(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_MaterialesGenexpertXDR", lista);
        }

        public ActionResult CargarPrimerEditarMaterialGenexpertXDR(int idPanel, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialGenexpertXDR(idPanel);
            material.Version = version;
            return PartialView("_Editar_Material_GenexpertXDR", material);
        }

        [HttpPost]
        public ActionResult EditarMaterialGenexpertXDR(PEEDMaterialGenexpertXDR model)
        {
            _repoPEED.EditarMaterialGenexpertXDR(model);
            return RedirectToAction("ObtenerMaterialesGenexpertXDR", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarEditarMaterialGenexpertXDR(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialGenexpertXDRPorId(idMaterial);
            material.Version = version;
            return PartialView("_Editar_Material_GenexpertXDR", material);
        }

        public ActionResult CargarSiguienteEditarMaterialGenexpertXDR(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialGenexpertXDRPorIdAnterior(idMaterial);

            if (material.IdMaterialGenexpertXDR == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            material.Version = version;
            return PartialView("_Editar_Material_GenexpertXDR", material);
        }
        public ActionResult IngresarResultadosGenexpertXDR(int idPanelLaboratorio)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaRecepcion = panelLab.FechaRecepcion;
            return View();
        }
        public ActionResult ObtenerMaterialesEvaluadoGenexpertXDR(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluadoGenexpertXDR(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluadoGenexpertXDR(IdPanelLaboratorio, filtro);
            return PartialView("_Materiales_Evaluado_GenexpertXDR", lista);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluadoGenexpertXDR(int idPanelLaboratorio, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluadoGenexpertXDR(idPanelLaboratorio);
            return PartialView("_Editar_Material_Evaluado_GenexpertXDR", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialEvaluadoGenexpertXDR(PEEDPanelLaboratorioMaterialGenexpertXDR model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluadoGenexpertXDR(model);
            return RedirectToAction("ObtenerMaterialesEvaluadoGenexpertXDR", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        public ActionResult CargarEditarMaterialEvaluadoGenexpertXDR(int idPanelLaboratorioMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoGenexpertXDRPorId(idPanelLaboratorioMaterial);
            return PartialView("_Editar_Material_Evaluado_GenexpertXDR", material);
        }
        public JsonResult VerificarExisteMaterialSinResultadoIngresadoGenexpertXDR(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluadoGenexpertXDR(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluadoGenexpertXDR(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialGenexpertXDRPorIdAnteriorEvaluado(idMaterial);
            if (material.IdPanelLaboratorioMaterialGenexpertXDR == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            //material.Version = version;
            return PartialView("_Editar_Material_Evaluado_GenexpertXDR", material);
        }
        public ActionResult FinalizarPanelEvaluadoGenexpertXDR(int IdPanelLaboratorio, string fecharecepcionpanel1)
        {
            DateTime fecharecepcionpanel = Convert.ToDateTime(fecharecepcionpanel1);
            _repoPEED.FinalizarPanelEvaluadoGenexpertXDR(IdPanelLaboratorio, Logueado.idUsuario, string.Empty, string.Empty, string.Empty, fecharecepcionpanel);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 9 });
        }
        //public ActionResult DescargarReporteGenexpertXDR(int idPanel)
        //{
        //    var resultado = _repoPEED.ObtenerResultadosGenexpertXDR(idPanel);

        //    string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
        //    string header = Server.MapPath("~/Views/PEED/GenexpertXDR/Header.html");

        //    string customSwitches = string.Format(
        //                                     "--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
        //                                     "--header-html \"{0}\" " +
        //                                     "--header-spacing \"2\" " +
        //                                     "--margin-bottom \"30mm\" " +
        //                                     "--footer-html \"{1}\" " +
        //                                     "--footer-spacing \"10\" " +
        //                                     "--footer-line  " +
        //                                     "--footer-font-size \"10\" ", header, footer);

        //    return new ViewAsPdf("ReporteResultadoGenexpertXDR", resultado)
        //    {
        //        FileName = string.Format("Reporte-PEED-GE-{0}-{1}.pdf", resultado.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
        //        //FileName = string.Format("Reporte-{0}-{1}.pdf", "2024-01", DateTime.Now.Ticks),
        //        PageSize = Size.A4,
        //        PageOrientation = Orientation.Portrait,
        //        PageMargins = new Margins(30, 5, 5, 30),
        //        CustomSwitches = customSwitches
        //    };
        //}
        public ActionResult ObtenerMaterialesGenexpertXDRSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesGenexpertXDR(idPanel) : _repoPEED.ObtenerMaterialesGenexpertXDR(idPanel, filtro);
            return PartialView("_MaterialGenexpertXDR_SoloLectura", lista);
        }

        public ActionResult DescargarConstanciaGenexpertXDR(int idPanel)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            if (panelLab.FechaFinalizacion.HasValue)
            {
                ViewBag.Fecha = string.Format("{0} de {1}", panelLab.FechaFinalizacion.Value.ToString("MMMM"), panelLab.FechaFinalizacion.Value.Year);
            }
            else
            {
                ViewBag.Fecha = string.Empty;
            }

            ViewBag.Evaluacion = panelLab.Panel.Evaluacion.Nombre;
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("_ReporteConstanciaGenexpertXDR")
            {
                FileName = string.Format("Constancia-PEED-GE-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        #endregion

        #region CargaViralVih
        public ActionResult ObtenerMaterialesCargaViralVih(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesCargaViralVih(idPanel) : _repoPEED.ObtenerMaterialesCargaViralVih(idPanel, filtro);
            ViewBag.Finalizado = _repoPEED.VerificarPanelLaboratorioFinalizado(idPanel);
            return PartialView("_MaterialesCargaViralVih", lista);
        }

        public ActionResult CargarPrimerEditarMaterialCargaViralVih(int idPanel, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialCargaViralVih(idPanel);
            material.Version = version;
            return PartialView("_Editar_Material_CargaViralVih", material);
        }

        [HttpPost]
        public ActionResult EditarMaterialCargaViralVih(PEEDMaterialCargaViralVih model)
        {
            _repoPEED.EditarMaterialCargaViralVih(model);
            return RedirectToAction("ObtenerMaterialesCargaViralVih", new { idPanel = model.IdPanel, inicial = true, filtro = string.Empty });
        }

        public ActionResult CargarEditarMaterialCargaViralVih(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialCargaViralVihPorId(idMaterial);
            material.Version = version;
            return PartialView("_Editar_Material_CargaViralVih", material);
        }

        public ActionResult CargarSiguienteEditarMaterialCargaViralVih(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialCargaViralVihPorIdAnterior(idMaterial);

            if (material.IdMaterialCargaViralVih == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            material.Version = version;
            return PartialView("_Editar_Material_CargaViralVih", material);
        }
        public ActionResult IngresarResultadosCargaViralVih(int idPanelLaboratorio)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanelLaboratorio);
            ViewBag.PanelLabFinalizado = panelLab.EstadoEvaluacion == EstadoEvaluacion.Finalizado;
            ViewBag.NombreEvaluacion = panelLab.Panel.Evaluacion.Nombre;
            ViewBag.IdPanelLaboratorio = panelLab.IdPanelLaboratorio;
            ViewBag.IdPanel = panelLab.IdPanel;
            ViewBag.NombrePanel = panelLab.Panel.NroCodigo;
            ViewBag.IdEvaluacion = panelLab.Panel.IdEvaluacion;
            ViewBag.EstadoEvaluacion = panelLab.EstadoEvaluacion;
            ViewBag.FechaRecepcion = panelLab.FechaRecepcion;
            return View();
        }
        public ActionResult ObtenerMaterialesEvaluadoCargaViralVih(int IdPanelLaboratorio, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesEvaluadoCargaViralVih(IdPanelLaboratorio) : _repoPEED.ObtenerMaterialesEvaluadoCargaViralVih(IdPanelLaboratorio, filtro);
            return PartialView("_Materiales_Evaluado_CargaViralVih", lista);
        }
        public ActionResult CargarPrimerEditarMaterialEvaluadoCargaViralVih(int idPanelLaboratorio, int version)
        {
            var material = _repoPEED.ObtenerPrimerMaterialEvaluadoCargaViralVih(idPanelLaboratorio);
            return PartialView("_Editar_Material_Evaluado_CargaViralVih", material);
        }
        [HttpPost]
        public ActionResult EditarMaterialEvaluadoCargaViralVih(PEEDPanelLaboratorioMaterialCargaViralVih model)
        {
            model.UsuarioRegistroEvaluado = Logueado.idUsuario;
            model.FechaRegistroEvaluado = DateTime.Now;
            _repoPEED.EditarMaterialEvaluadoCargaViralVih(model);
            return RedirectToAction("ObtenerMaterialesEvaluadoCargaViralVih", new { IdPanelLaboratorio = model.IdPanelLaboratorio, inicial = true, filtro = string.Empty });
        }
        public ActionResult CargarEditarMaterialEvaluadoCargaViralVih(int idPanelLaboratorioMaterial, int version)
        {
            var material = _repoPEED.ObtenerMaterialEvaluadoCargaViralVihPorId(idPanelLaboratorioMaterial);
            return PartialView("_Editar_Material_Evaluado_CargaViralVih", material);
        }
        public JsonResult VerificarExisteMaterialSinResultadoIngresadoCargaViralVih(int idPanel)
        {
            var resultado = _repoPEED.VerificarIngresoResultadosEvaluadoCargaViralVih(idPanel);
            return Json(resultado, JsonRequestBehavior.AllowGet);
        }
        public ActionResult CargarSiguienteEditarMaterialEvaluadoCargaViralVih(int idMaterial, int version)
        {
            var material = _repoPEED.ObtenerSiguienteMaterialCargaViralVihPorIdAnteriorEvaluado(idMaterial);
            if (material.IdPanelLaboratorioMaterialCargaViralVih == 0)
            {
                return Json(0, JsonRequestBehavior.AllowGet);
            }

            //material.Version = version;
            return PartialView("_Editar_Material_Evaluado_CargaViralVih", material);
        }
        public ActionResult FinalizarPanelEvaluadoCargaViralVih(int IdPanelLaboratorio, string fecharecepcionpanel1)
        {
            DateTime fecharecepcionpanel = Convert.ToDateTime(fecharecepcionpanel1);
            _repoPEED.FinalizarPanelEvaluadoCargaViralVih(IdPanelLaboratorio, Logueado.idUsuario, string.Empty, string.Empty, string.Empty, fecharecepcionpanel);
            return RedirectToAction("RegistroEvaluacion", new { param1 = 10 });
        }
        public ActionResult DescargarReporteCargaViralVih(int idPanel)
        {
            var resultado = _repoPEED.ObtenerResultadosCargaViralVih(idPanel);

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string header = Server.MapPath("~/Views/PEED/CargaViralVih/Header.html");

            string customSwitches = string.Format(
                                             "--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                             "--header-html \"{0}\" " +
                                             "--header-spacing \"2\" " +
                                             "--margin-bottom \"30mm\" " +
                                             "--footer-html \"{1}\" " +
                                             "--footer-spacing \"10\" " +
                                             "--footer-line  " +
                                             "--footer-font-size \"10\" ", header, footer);

            return new ViewAsPdf("ReporteResultadoCargaViralVih", resultado)
            {
                FileName = string.Format("Reporte-PEED-CV-{0}-{1}.pdf", resultado.LaboratorioEvaluadoCodigo, DateTime.Now.Ticks),
                //FileName = string.Format("Reporte-{0}-{1}.pdf", "2024-01", DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(30, 5, 5, 30),
                CustomSwitches = customSwitches
            };
        }
        public ActionResult ObtenerMaterialesCargaViralVihSoloLectura(int idPanel, bool inicial, string filtro)
        {
            var lista = inicial || string.IsNullOrWhiteSpace(filtro) ? _repoPEED.ObtenerMaterialesCargaViralVih(idPanel) : _repoPEED.ObtenerMaterialesCargaViralVih(idPanel, filtro);
            return PartialView("_MaterialCargaViralVih_SoloLectura", lista);
        }

        public ActionResult DescargarConstanciaCargaViralVih(int idPanel)
        {
            var panelLab = _repoPEED.ObtenerPanelLaboratorioPorId(idPanel);
            ViewBag.LabEvaluado = panelLab.LaboratorioEvaluado.Nombre;
            if (panelLab.FechaFinalizacion.HasValue)
            {
                ViewBag.Fecha = string.Format("{0} de {1}", panelLab.FechaFinalizacion.Value.ToString("MMMM"), panelLab.FechaFinalizacion.Value.Year);
            }
            else
            {
                ViewBag.Fecha = string.Empty;
            }

            ViewBag.Evaluacion = panelLab.Panel.Evaluacion.Nombre;
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--debug-javascript --javascript-delay 1000 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("_ReporteConstanciaCargaViralVih")
            {
                FileName = string.Format("Constancia-PEED-GE-{0}-{1}.pdf", panelLab.LaboratorioEvaluado.CodigoUnico, DateTime.Now.Ticks),
                PageSize = Size.A4,
                PageOrientation = Orientation.Landscape,
                PageMargins = new Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
        #endregion
    }
}
