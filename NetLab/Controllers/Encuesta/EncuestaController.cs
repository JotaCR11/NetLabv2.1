using BusinessLayer.Encuesta;
using Model;
using Newtonsoft.Json;
using Rotativa;
using Rotativa.Options;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers.Encuesta
{
    public class EncuestaController : ParentController
    {
        // GET: Encuesta
        //public int GetEvalucionEdicion()
        //{
        //    var encuestaBl = new EncuestaBl();
        //    var EvaluaEdicion = encuestaBl.GetEvaluacionPorEditar(Logueado.idUsuario);
        //    Session["EvaluaEdicion"] = EvaluaEdicion;
        //    return EvaluaEdicion.IdEvaluacion;
        //}

        public ActionResult Index()
        {
            var encuestaBl = new EncuestaBl();
            var listaCategeriaPregunta = new List<EvaluacionCategoriaPregunta>();
            listaCategeriaPregunta = encuestaBl.GetListaCategoriaPregunta(Logueado.idUsuario);
            ViewBag.usuario = (Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno);
            string vista = "Index";
            if (listaCategeriaPregunta.Count() > 0)
            {
                if (listaCategeriaPregunta.FirstOrDefault().tipoConsulta == 2)
                {
                    vista = "EdicionEvaluacion";
                }
            }
            return View(vista,listaCategeriaPregunta);
        }

        //public ActionResult EdicionEvaluacion()
        //{
        //    var encuestaBl = new EncuestaBl();
        //    var listaCategeriaPregunta = new List<EvaluacionCategoriaPregunta>();
        //    listaCategeriaPregunta = encuestaBl.GetListaCategoriaPregunta();
        //    ViewBag.usuario = (Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno);
        //    ViewBag.edicion = (Evaluacion)Session["EvaluaEdicion"];
        //    Session["EvaluaEdicion"] = null;
        //    return View(listaCategeriaPregunta);
        //}

        public JsonResult GetListaLaboratorioReferencial(string Prefix)
        {
            var encuestaBl = new EncuestaBl();
            var establecimientoList = encuestaBl.GetListaLaboratorioReferencial();
            var laboratorioEnumerable = establecimientoList.Where(x => x.Nombre.ToLower().Contains(Prefix.Trim().ToLower()) || x.CodigoUnico.ToLower().Contains(Prefix.Trim().ToLower()));
            return Json(laboratorioEnumerable, JsonRequestBehavior.AllowGet);
        }

        [HttpPost]
        public int GrabarEvaluacionEncuesta(Evaluacion evalua)
        {
            evalua.IdUsuarioRegistro = Logueado.idUsuario;
            var encuestaBl = new EncuestaBl();
            evalua.IdEvaluacion = encuestaBl.InsertEncuestaEvaluacion(evalua);
            evalua.FechaRegistro = DateTime.Now;
            Session["encuesta"] = evalua;
            return evalua.IdEvaluacion;
        }

        //[HttpPost]
        public ActionResult EvaluacionEncuestaPDF(int? IdEvaluacion)
        {
            var encuestaBl = new EncuestaBl();
            Evaluacion evalua = null;
            int Id = 0;
            if (Session["encuesta"] != null)
            {
                evalua = (Evaluacion)Session["encuesta"];
                Id = evalua.IdEvaluacion;
                Session["encuesta"] = null;
                evalua = null;
                //evalua.usuario = (Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno);
            }
            else
            {
                Id = (int)IdEvaluacion;
            }
            //else
            //{
            //    evalua = encuestaBl.GetEvaluacionPorId((int)IdEvaluacion);
            //}
            //var listaCategeriaPregunta = new List<EvaluacionCategoriaPregunta>();
            //listaCategeriaPregunta = encuestaBl.GetListaCategoriaPregunta();
            evalua = encuestaBl.GetListaCategoriaPreguntasPorEvaluacion(Id);
            //ViewBag.listaCategeriaPregunta = listaCategeriaPregunta;
            //return View("EvaluacionEncuestaPDF", evalua);
            return new ViewAsPdf("EvaluacionEncuestaPDF", evalua)
            {
                FileName = "Evaluacion al " + evalua.Establecimiento + ".pdf",
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(20, 20, 20, 20)
            };
        }

        public ActionResult MonitoreoEvaluacion(string fechaDesde, string fechaHasta)
        {
            DateTime _fechaDesde = (fechaDesde == null) ? DateTime.Now.AddDays(-1) : Convert.ToDateTime(fechaDesde);
            DateTime _fechaHasta = (fechaHasta == null) ? DateTime.Now : Convert.ToDateTime(fechaHasta);
            var encuestaBl = new EncuestaBl();
            var listaEvaluaciones = new List<Evaluacion>();
            listaEvaluaciones = encuestaBl.GetListaEvaluaciones(_fechaDesde, _fechaHasta);
            return View(listaEvaluaciones);
        }

        public int SolicitarEdicion(string Id)
        {
            int IdEvaluacion = Convert.ToInt32(Id);
            var encuestaBl = new EncuestaBl();
            return encuestaBl.SolicitarEdicion(IdEvaluacion, Logueado.idUsuario);
        }

        //public ActionResult EvaluacionEncuestaMonitoreoPDF(int IdEvaluacion)
        //{
        //    var encuestaBl = new EncuestaBl();
        //    Evaluacion evalua = encuestaBl.GetEvaluacionPorId(IdEvaluacion);
        //    ViewBag.usuario = evalua.usuario;
        //    var listaCategeriaPregunta = new List<EvaluacionCategoriaPregunta>();
        //    listaCategeriaPregunta = encuestaBl.GetListaCategoriaPregunta();
        //    ViewBag.listaCategeriaPregunta = listaCategeriaPregunta;
        //    return new ViewAsPdf("EvaluacionEncuestaPDF", evalua)
        //    {
        //        FileName = "Evaluacion al " + evalua.Establecimiento + ".pdf",
        //        PageSize = Size.A4,
        //        PageOrientation = Orientation.Portrait,
        //        PageMargins = new Margins(20, 20, 20, 20)
        //    };
        //}

        [HttpPost]
        public int EditarEvaluacionEncuesta(Evaluacion evalua)
        {
            evalua.IdUsuarioEdicion = Logueado.idUsuario;
            var encuestaBl = new EncuestaBl();
            evalua.IdEvaluacion = encuestaBl.UpdateEncuestaEvaluacion(evalua);
            evalua.IdUsuarioEdicion = Logueado.idUsuario;
            Session["encuesta"] = evalua;
            return evalua.IdEvaluacion;
        }

        public ActionResult Programacion(string fechaDesde, string fechaHasta)
        {
            DateTime _fechaDesde = (fechaDesde == null) ? DateTime.Now.AddDays(-1) : Convert.ToDateTime(fechaDesde);
            DateTime _fechaHasta = (fechaHasta == null) ? DateTime.Now : Convert.ToDateTime(fechaHasta);
            var encuestaBl = new EncuestaBl();
            var listaProgramacion = new List<Programacion>();
            listaProgramacion = encuestaBl.ListaProgramacion(_fechaDesde, _fechaHasta);
            return View(listaProgramacion);
        }

        [HttpPost]
        public int GrabarProgramacion(Programacion prg)
        {
            var encuestaBl = new EncuestaBl();
            prg.IdUsuarioRegistro = Logueado.idUsuario;
            return encuestaBl.InsertEncuestaProgramacion(prg);
        }

        public ActionResult ProgramacionUsuario(int IdProgramacion, string Establecimiento)
        {
            var encuestaBl = new EncuestaBl();
            var listPrgUsuario = new List<ProgramacionUsuario>();
            listPrgUsuario = encuestaBl.ListaProgramacionUsuario(IdProgramacion);
            ViewBag.IdProgramacion = IdProgramacion;
            ViewBag.Establecimiento = Establecimiento;
            ViewBag.TotalPreguntas = encuestaBl.GetMaximaCantidadPreguntas();
            return View(listPrgUsuario);
        }

        [HttpPost]
        public int GrabarProgramacionUsuario(ProgramacionUsuario prgUser)
        {
            var encuestaBl = new EncuestaBl();
            prgUser.IdUsuarioRegistro = Logueado.idUsuario;
            return encuestaBl.InsertEncuestaProgramacionUsuario(prgUser);
        }

        public JsonResult GetListaUsuariosEncuesta(string Prefix)
        {
            var encuestaBl = new EncuestaBl();
            var usuarioList = encuestaBl.GetListaUsuariosEncuesta(Prefix);
            //var usuarioEnumerable = usuarioList.Where(x => x.Nombre.ToLower().Contains(Prefix.Trim().ToLower()) || x.CodigoUnico.ToLower().Contains(Prefix.Trim().ToLower()));
            return Json(usuarioList, JsonRequestBehavior.AllowGet);
        }
          
        public ActionResult ConfiguraPregunta(int IdProgramacion, int IdUsuarioResponsable, string Usuario)
        {
            var encuestaBl = new EncuestaBl();
            var listaPreguntas = new List<ProgramacionPregunta>();
            listaPreguntas = encuestaBl.GetListaitemPreguntaPorUsuario(IdProgramacion, IdUsuarioResponsable);
            ViewBag.usuario = Usuario;
            return View(listaPreguntas);
        }

        public int InactivarProgramacion(int IdProgramacion)
        {
            var encuestaBl = new EncuestaBl();
            return encuestaBl.InactivarProgramacion(IdProgramacion,Logueado.idUsuario);
        }

        public int EliminarProgramacionUsuario(int IdProgramacion, int IdUsuarioResponsable)
        {
            var encuestaBl = new EncuestaBl();
            return encuestaBl.EliminarProgramacionUsuario(IdProgramacion, IdUsuarioResponsable, Logueado.idUsuario);
        }

        [HttpPost]
        public ActionResult GrabarConfiguracionPregunta(List<ProgramacionPregunta> ProgramacionPregunta)
        {
            var encuestaBl = new EncuestaBl();
            encuestaBl.InsertEncuestaProgramacionPregunta(ProgramacionPregunta,Logueado.idUsuario);
            string Laboratorio = encuestaBl.EstablecimientoPorProgramacion(ProgramacionPregunta[0].IdProgramacion);
            return RedirectToAction("ProgramacionUsuario", new{ IdProgramacion= ProgramacionPregunta[0].IdProgramacion, Establecimiento=Laboratorio });
        }

        public bool ValidaTerminoEncuesta(int IdEvaluacion, int tipo)
        {
            var encuestaBl = new EncuestaBl();
            return encuestaBl.ValidaTerminoEncuesta(IdEvaluacion,tipo);
        }

        public void InsertEncuestaTMPEvaluacion(TmpEvaluacion TmpEval)
        {
            var encuestaBl = new EncuestaBl();
            TmpEval.IdUsuarioRegistro = Logueado.idUsuario;
            encuestaBl.InsertEncuestaTMPEvaluacion(TmpEval);
        }

        public ActionResult Reportes(int? page, string _IdProgramacion,
            string fechaDesde, string fechaHasta, string IdCategoria,string IdSubCagoria, string estado)
        {
            var ListaResumen = new List<EvaluacionGraficoEstadistico>();
            if (page != null)
            {
                int IdProgramacion = Convert.ToInt32(_IdProgramacion);
                var encuestaBl = new EncuestaBl();
                ListaResumen = encuestaBl.ResumenPorCategoria(Convert.ToDateTime(fechaDesde), Convert.ToDateTime(fechaHasta), 
                                         IdProgramacion, Convert.ToInt32(IdCategoria), IdSubCagoria, Convert.ToInt32(estado));

                if (Convert.ToInt32(IdCategoria) > 0)
                {
                    if (!string.IsNullOrEmpty(IdSubCagoria))
                    {
                        string[] uniqueChars = IdSubCagoria.Split(',');
                        //int[] arregloInt2 = uniqueChars.Select(x => Convert.ToInt32(x)).ToArray();
                        //ListaResumen = ListaResumen
                        //    .Where(idc => idc.IdSubCategoria.ToString()
                        //    .Select(arrayElement => arrayElement.ToString())
                        //    .Any(value => uniqueChars.Contains(value))).ToList();

                        ListaResumen = ListaResumen.Where(x => uniqueChars.Any(y => y == x.IdSubCategoria.ToString())).ToList();
                    }
                    else
                    {
                        if (Convert.ToInt32(IdCategoria) != 100)
                        {
                            ListaResumen = ListaResumen.Where(i => i.IdCategoria.ToString() == IdCategoria).ToList();
                        }     
                    }
                }
                
                if (Convert.ToInt32(estado) > 0)
                {
                    ListaResumen = (Convert.ToInt32(estado) == 1) ? ListaResumen.Where(x => x.Porcentaje > 50).ToList() :
                        ListaResumen.Where(x => x.Porcentaje <= 50).ToList();
                }
            }
            return View(ListaResumen);
        }

        public JsonResult ListaCodigoProgramacion(int IdEstablecimiento)
        {
            var encuestaBl = new EncuestaBl();
            var CodigoList = encuestaBl.ListaCodigoProgramacion(IdEstablecimiento);
            return Json(CodigoList, JsonRequestBehavior.AllowGet);
        }

        public JsonResult ListaGrupoRequisitos(int IdCategoria)
        {
            var encuestaBl = new EncuestaBl();
            var listaRequisitos = encuestaBl.ListaGrupoRequisitos(IdCategoria);
            return Json(listaRequisitos, JsonRequestBehavior.AllowGet);
        }
    }
}