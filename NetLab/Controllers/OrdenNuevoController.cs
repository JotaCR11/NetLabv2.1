using BusinessLayer;
using BusinessLayer.Plantilla;
using DocumentFormat.OpenXml.EMMA;
using Enums;
using Model.Entidades;
using Model.ExcelDTO;
using Model.ViewModels;
using NetLab.App_Code;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Linq;
using System.Web.Mvc;
using Utilitario;
using NetLab.Helpers;

namespace NetLab.Controllers
{
    public partial class OrdenController : ParentController
    {
        public ActionResult Test()
        {
            var model = new CrearOrdenVM
            {
                Orden = new Orden
                {
                    IdPaciente = Guid.Parse("7A2F8913-154D-4F0F-9125-E64783FED729"),
                    CodigoOrden = string.Empty
                },
                TipoRegistro = TipoRegistroOrden.ORDEN_RECEPCION
            };

            var coreBl = new CoreBl();
            model.Paciente = coreBl.ObtenerPacientePorId(model.Orden.IdPaciente);

            CargarProyectos();
            CargarSeguroList();
            CargaUbigeoEstablecimiento();
            return View("Crear", model);
        }

        public ActionResult Crear(Guid idPaciente, string codigoOrden, TipoRegistroOrden tipoRegistro, int idPlantilla = 0)
        {
            Guid ordenId = Guid.Empty;
            var paciente = new Paciente();
            using (var coreBl = new CoreBl())
            {
                    ordenId = coreBl.CrearOrdenInicial(idPaciente, Logueado.idUsuario, tipoRegistro, EstablecimientoSeleccionado.IdEstablecimiento, idPlantilla);
            }

            return RedirectToAction("Procesar", new { ordenId, idPaciente });
        }

        public ActionResult Procesar(Guid ordenId, Guid idPaciente)
        {
            //Guid ordenId = Guid.Empty;
            var paciente = new Paciente();
            var orden = new Orden();
            using (var coreBl = new CoreBl())
            {
                paciente = coreBl.ObtenerPacientePorId(idPaciente);
                orden = coreBl.ObtenerOrdenPorId(ordenId);
            }

            var staticEstablecimientos = StaticCache.ObtenerLaboratoriosFiltrado();
            var ordenEnSesion = new CrearOrdenVM();
            var existeOrdenEnSesion = false;
            if(Session["OrdenNuevo_OrdenCreada"] != null)
            {
                ordenEnSesion = (CrearOrdenVM)Session["OrdenNuevo_OrdenCreada"];
                existeOrdenEnSesion = true;
            }

            ViewBag.ExisteOrdenEnSesion = existeOrdenEnSesion;
            ViewBag.EstablecimientoEnvioNombre = staticEstablecimientos.Any(x => x.IdEstablecimiento == ordenEnSesion.EstablecimientoEnvioId) ? staticEstablecimientos.First(x => x.IdEstablecimiento == ordenEnSesion.EstablecimientoEnvioId).Nombre : string.Empty;
            ViewBag.EstablecimientoOrigenNombre = staticEstablecimientos.Any(x => x.IdEstablecimiento == ordenEnSesion.EstablecimientoOrigenId) ? staticEstablecimientos.First(x => x.IdEstablecimiento == ordenEnSesion.EstablecimientoOrigenId).Nombre : string.Empty;
            var solicitanteBL = new SolicitanteBl();
            ViewBag.SolicitanteNombre = solicitanteBL.GetSolicitanteById(ordenEnSesion.SolicitanteId.ToString());

            var ordenvm = new CrearOrdenVM
            {
                Orden = orden,
                Paciente = paciente,
                TipoRegistro = orden.TipoRegistro,
                NroOficio = ordenEnSesion.NroOficio,
                EstablecimientoEnvioId = ordenEnSesion.EstablecimientoEnvioId,
                EstablecimientoOrigenId = ordenEnSesion.EstablecimientoOrigenId,
                SolicitanteId = ordenEnSesion.SolicitanteId
            };

            CargarProyectos();
            CargarSeguroList();
            CargaUbigeoEstablecimiento();
            return View("Crear", ordenvm);
        }

        [HttpPost]
        public ActionResult CrearOrdenExamen(CrearOrdenExamenVM model)
        {
            var watch = Stopwatch.StartNew();
            try
            {
                using (var bl = new CoreBl())
                {
                    model.UsuarioId = Logueado.idUsuario;
                    bl.CrearOrdenExamenCore(model);
                }

                //return PartialView();
                //return new EmptyResult();
                watch.Stop();
                new bsPage().LogCrearOrdenInfo("LogNetLab", "OrdenNuevo - CrearOrdenExamen - Info ", $" Info OrdenNuevo - CrearOrdenExamen - Tiempo transcurrido: {watch.ElapsedMilliseconds} ms");
                return RedirectToAction("ObtenerOrdenExamenList", new { idOrden = model.OrdenId, tipoRegistro = model.TipoRegistro });
            }
            catch (Exception ex)
            {
                watch.Stop();
                new bsPage().LogError(ex, "LogNetLab", "", $" OrdenNuevo - CrearOrdenExamen - Tiempo transcurrido: {watch.ElapsedMilliseconds} ms");
                throw ex;
            }
        }

        public ActionResult CargarNuevoExamen(Guid ordenId)
        {
            var model = new CrearOrdenExamenVM
            {
                OrdenId = ordenId
            };

            return PartialView("_Crear_AgregarExamen", model);
        }

        public ActionResult ObtenerOrdenExamenList(Guid idOrden, TipoRegistroOrden tipoRegistro)
        {
            var model = new List<CrearOrdenExamenTabla>();
            using (var bl = new CoreBl())
            {
                model = bl.ObtenerOrdenExamenesActivos(idOrden);
            }

            ViewBag.TipoRegistro = tipoRegistro;
            ViewBag.TienePR = model.Any(x => x.TienePR) ? 1 : 0;
            ViewBag.IdExamenList = string.Join(",", model.Select(x => x.IdExamen));
            return PartialView("_Crear_OrdenExamenes", model);
        }

        public ActionResult CargarDatosClinicos(Guid idOrden)
        {
            var datos = new List<EnfermedadDatos>();
            using (var bl = new CoreBl())
            {
                //enfermedadIds.Distinct().ToList().ForEach(enfermedadId =>
                //{
                //    datos.AddRange(bl.ObtenerDatosClinicosPorEnfermedad(enfermedadId, idExamen));
                //});
                datos.AddRange(bl.ObtenerDatosClinicosPorEnfermedad(idOrden));
            }

            return PartialView("_Crear_DatosClinicos", datos);
        }

        [HttpPost]
        public ActionResult EliminarOrdenExamen(Guid ordenId, Guid ordenExamenId, TipoRegistroOrden tipoRegistro)
        {
            try
            {
                using (var bl = new CoreBl())
                {
                    bl.EliminarOrdenExamen(ordenExamenId);
                }

                return RedirectToAction("ObtenerOrdenExamenList", new { idOrden = ordenId, tipoRegistro = tipoRegistro });
            }
            catch (Exception ex)
            {
                new bsPage().LogError(ex, "LogNetLab", "", " OrdenNuevoController - EliminarOrdenExamen ");
                throw ex;
            }
        }

        public ActionResult Guardar(CrearOrdenVM model)
        {
            var watch = Stopwatch.StartNew();
            string mensajeResultado = string.Empty;
            try
            {
                var datosclinicos = model.OrdenDatosClinicos.Where(x => !string.IsNullOrWhiteSpace(x.Valor)).ToList();
                datosclinicos.ForEach(dc => { dc.IdUsuarioRegistro = Logueado.idUsuario; });

                model.OrdenExamenes.ForEach(oe => { oe.ProyectoId = model.ProyectoId; });
                foreach(var items in model.OrdenExamenes.GroupBy(x=> x.IdTipoMuestra))
                {
                   var item= items.FirstOrDefault(x => !string.IsNullOrWhiteSpace(x.CodigoMuestra));
                    items.ToList().ForEach(i =>
                    {
                        i.CodigoMuestra = item.CodigoMuestra;
                    });
                }

                using (var bl = new CoreBl())
                {
                    var watch2 = Stopwatch.StartNew();
                    bl.CrearOrdenDatosClinicos(datosclinicos, model.OrdenExamenes);
                    watch2.Stop();
                    new bsPage().LogCrearOrdenInfo("LogNetLab", "Guardar - CrearOrdenDatosClinicos ", $" Info Guardar {datosclinicos.Count} datos clinicos - Tiempo transcurrido: {watch2.ElapsedMilliseconds} ms");
                    mensajeResultado = bl.FinalizarCreacionOrden(model);
                }

                var recepcionbl = new RecepcionBl();
                //rechazar
                foreach (var item in model.OrdenExamenes.Where(x => x.MotivoRechazo.Any()))
                {
                    item.IdUsuario = Logueado.idUsuario;
                    recepcionbl.RechazarMuestra(new OrdenMuestraRecepcionados
                    {
                        IdOrdenMuestraRecepcion = item.IdOrdenMuestraRecepcion,
                        IdUsuario = item.IdUsuario,
                        MotivoRechazo = item.MotivoRechazo
                    });
                }

                watch.Stop();
                new bsPage().LogCrearOrdenInfo("LogNetLab", "OrdenNuevo - Guardar - Info ", $" Info OrdenNuevo - Guardar - Tiempo transcurrido: {watch.ElapsedMilliseconds} ms");

                if(!string.IsNullOrWhiteSpace(mensajeResultado)) ViewBag.textoRegistro = mensajeResultado;

                //Limpiar listas para guardar datos de orden en sesion
                model.OrdenDatosClinicos = new List<OrdenDatoClinicoCore>();
                model.OrdenExamenes = new List<CrearOrdenExamenTabla>();
                model.NuevoOrdenExamen = new CrearOrdenExamenVM();
                Session["OrdenNuevo_OrdenCreada"] = model;
                return RedirectToAction("SearchRecepcion", "Paciente", new { mensajeregistro = mensajeResultado });
            }
            catch (Exception ex)
            {
                watch.Stop();
                new bsPage().LogError(ex, "LogNetLab", "", $" OrdenNuevo - Guardar - Tiempo transcurrido: {watch.ElapsedMilliseconds} ms");
                throw ex;
            }
        }
        
        public JsonResult ValidarExamen(Guid idPaciente, int idLaboratorio, Guid idExamen, string fechaColeccion)
        {
            string existeExamen = string.Empty;
            var ordenBL = new OrdenBl();
            var pacBL = new PacienteBl();
            var fecha = fechaColeccion.Split('/');
            var dt = new DateTime(Convert.ToInt32(fecha[2]), Convert.ToInt32(fecha[1]), Convert.ToInt32(fecha[0]));
            
            existeExamen = ordenBL.ValidaRegistroExamenPaciente(idPaciente, idLaboratorio, idExamen, dt);
            List<Model.Paciente> ListaPacienteHepatitis = new List<Model.Paciente>();
            
            if (existeExamen == "4")
            {                
                ListaPacienteHepatitis = pacBL.GetDatosPacienteNetLab1(pacBL.getPacienteById(idPaciente).NroDocumento, "");
                //126 ELISA HBsAg
                //389 PRUEBA RAPIDA HBSAG
                foreach (var item in ListaPacienteHepatitis.Where(x => x.cCodPrueba == 126 || x.cCodPrueba == 389))
                {
                    if (item.sResultado.Trim().ToUpper() == "REACTIVO" || item.sResultado.Trim().ToUpper() == "POSITIVO")
                    {
                        int dias = (Convert.ToDateTime(fechaColeccion) - item.dFechaObtencionMuestra).Days;
                        if (dias <= 365)
                        {
                            existeExamen = "";
                        }  
                    }
                }
            }
            
            if (existeExamen == "6")
            {
                //127 ELISA Anti HBc Total
                //133 LIA PRUEBA CONFIRMATORIA HCV
                //132 ELISA ANTI HCV
                ListaPacienteHepatitis = pacBL.GetDatosPacienteNetLab1(pacBL.getPacienteById(idPaciente).NroDocumento, "");
                foreach (var item in ListaPacienteHepatitis.Where(x => x.cCodPrueba == 127 || x.cCodPrueba == 133 || x.cCodPrueba == 132))
                {
                    if (item.sResultado.Trim().ToUpper() == "REACTIVO" || item.sResultado.Trim().ToUpper() == "POSITIVO")
                    {
                        int dias = (Convert.ToDateTime(fechaColeccion) - item.dFechaObtencionMuestra).Days;
                        if (dias <= 180)
                        {
                            existeExamen = "";
                        }
                    }
                }
            }
            return Json(existeExamen, JsonRequestBehavior.AllowGet);
            //if (ordenBL.ValidarFechasOrdenesValidadasCovid(idPaciente))
            //{
            //    existeExamen = "99";
            //}
            //existeExamen = ordenBL.VerificarExisteExamenPorPaciente(idPaciente, idLaboratorio, idExamen, dt);
            //if (DateTime.Today.AddHours(-48) > dt && new ExamenBl().GetExamenById(idExamen).idExamenAgrupado == 19)
            //{
            //    existeExamen = "99";//
            //}
            //else
            //{
            //}
            //if (existeExamen == "4")
            //{
            //    Session["HepatitisBObligatorio"] = "s";
            //}
            //if (existeExamen == "6")
            //{
            //    Session["HepatitisCObligatorio"] = "s";
            //}
        }

        [HttpPost]
        public ActionResult ValidarCodigoMuestra(List<ExamenCodigoMuestraVM> datos)
        {
            bool codigosValidos = true;
            var cargaviral = Guid.Parse(ConfigurationManager.AppSettings["CargaViral"]);
            var cd4 = Guid.Parse(ConfigurationManager.AppSettings["Cd4"]);
            var covid19 = Guid.Parse(ConfigurationManager.AppSettings["Covid19"]);
            List<string> codigosingresados = new List<string>();
            if (datos != null && datos.Any())
            {
                int idEstablecimiento = datos.First().IdEstablecimiento;
                foreach (var x in datos)
                {
                    var bl = new MuestraBl();
                    var muestraCodificacion = bl.CodificacionByCodigo(x.CodigoMuestra, idEstablecimiento);
                    if (muestraCodificacion != null)
                    {
                        if (x.IdExamen == cargaviral ||
                            x.IdExamen == cd4 ||
                            x.IdExamen == covid19
                            )
                        {
                            //codigosValidos = !string.IsNullOrWhiteSpace(muestraCodificacion.codificacionLineal);
                            if (string.IsNullOrWhiteSpace(muestraCodificacion.codificacionLineal))
                            {
                                //codigosingresados.Add(x.CodigoMuestra);
                                codigosValidos = false;
                                break;
                            }
                            else
                            {
                                if (muestraCodificacion.Estado == 1)
                                {
                                    codigosValidos = false;
                                    break;
                                }
                            }
                        }
                        else
                        {
                            if (muestraCodificacion.Estado == 1)
                            {
                                codigosValidos = false;
                                break;
                            }
                        }
                    }
                    else
                    {
                        codigosValidos = false;
                        break;
                    }
                }
            }

            return Json(codigosValidos, JsonRequestBehavior.AllowGet);
        }

        #region Plantillas
        public ActionResult MostrarPlantillas(string idPaciente, string codigoOrden, int? tipoRegistro)
        {
            ViewBag.idPaciente = idPaciente;
            ViewBag.codigoOrden = codigoOrden;
            ViewBag.tipoRegistro = tipoRegistro;

            var plantillaList = new List<Model.Plantilla>();
            var plantillaBl = new PlantillaBl();

            if (EstablecimientoSeleccionado == null)
                return PartialView("_Crear_MostrarPlantillas", plantillaList);

            plantillaList = plantillaBl.GetPlantillaByEstablecimiento(EstablecimientoSeleccionado.IdEstablecimiento);
            return PartialView("_Crear_MostrarPlantillas", plantillaList);
        }
        #endregion

        public JsonResult ValidarFechas(Guid idpaciente, int tipoRegistro, string fechaIngresoINS, string horaIngresoINS)
        {
            string validacion = string.Empty;
            DateTime ahora = DateTime.Now;
            DateTime dtIngresoINS = DateTime.Today;
            if ((Enums.TipoRegistroOrden)tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION && !string.IsNullOrWhiteSpace(fechaIngresoINS) && !string.IsNullOrWhiteSpace(horaIngresoINS))
            {
                var fecha = fechaIngresoINS.Split('/');
                var hora = horaIngresoINS.Split(':');
                dtIngresoINS = new DateTime(Convert.ToInt32(fecha[2]), Convert.ToInt32(fecha[1]), Convert.ToInt32(fecha[0]), Convert.ToInt32(hora[0]), Convert.ToInt32(hora[1]), 0);
            }

            List<Model.OrdenExamen> ordenExamenListAgregados = new List<Model.OrdenExamen>();
            if (this.Session["ordenExamenListAgregados"] != null)
            {
                ordenExamenListAgregados = (List<Model.OrdenExamen>)this.Session["ordenExamenListAgregados"];
            }

            bool validacion1 = false;//validar fecha obtencion de cada OrdenExamen vs fecha actual
            bool validacion2 = false;//validar fecha obtencion de cada OrdenExamen vs fechaIngresoINS
            bool validacion3 = false;//validar fecha fechaIngresoINS  vs fecha actual
            bool validacion4 = false;//validar fecha fechaIngresoINS  vs fecha actual, no debe ser mayor
            //bool validacion5 = false;//validar fechavalidada segun resultado(positivo/negativo) vs fecha ingreso rom
            bool validacion6 = false;//validar fecha fechaIngresoINS  vs fecha actual, no debe ser mayor
            ordenExamenListAgregados.ToList().ForEach(oe =>
             {
                 if (oe.Examen.idExamenAgrupado == 19)//coronavirus
                 {
                     oe.ordenMuestraList.ForEach(x =>
                     {
                         //if (!validacion1)
                         //{
                         //    validacion1 = (DateTime.Today - x.horaColeccion).TotalHours > 48;
                         //}

                         if ((Enums.TipoRegistroOrden)tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION)
                         {
                             if (!validacion2)
                             {
                                 if (x.horaColeccion > dtIngresoINS)
                                 {
                                     validacion2 = (x.horaColeccion - dtIngresoINS).TotalHours > 24;
                                 }
                                 else
                                 {
                                     validacion2 = (dtIngresoINS - x.horaColeccion).TotalHours > 24;
                                 }
                             }
                         }
                     });

                     if (!validacion3 && (Enums.TipoRegistroOrden)tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION)
                     {
                         validacion3 = (DateTime.Today - dtIngresoINS).TotalHours > 24;
                     }         
                 }
                 else
                 {
                     if (!validacion6 && (Enums.TipoRegistroOrden)tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION)
                     {
                         validacion6 = (DateTime.Today - dtIngresoINS).TotalHours > 168; // maximo 7 dias para cualquier muestra recepcionada en el ROM INS
                     }
                 }
             });

            if ((Enums.TipoRegistroOrden)tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION && !string.IsNullOrWhiteSpace(fechaIngresoINS) && !string.IsNullOrWhiteSpace(horaIngresoINS))
            {
                validacion4 = dtIngresoINS > ahora;
            }

            return Json(new { val1 = validacion1, val2 = validacion2, val3 = validacion3, val4 = validacion4, val6 = validacion6 }, JsonRequestBehavior.AllowGet);
        }

        public JsonResult ValidarFechasAlertas(Guid idpaciente, int tipoRegistro, string fechaIngresoINS, string horaIngresoINS, string codigos)
        {
            DateTime dtIngresoINS = DateTime.Today;
            if ((Enums.TipoRegistroOrden)tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION && !string.IsNullOrWhiteSpace(fechaIngresoINS) && !string.IsNullOrWhiteSpace(horaIngresoINS))
            {
                var fecha = fechaIngresoINS.Split('/');
                var hora = horaIngresoINS.Split(':');
                dtIngresoINS = new DateTime(Convert.ToInt32(fecha[2]), Convert.ToInt32(fecha[1]), Convert.ToInt32(fecha[0]), Convert.ToInt32(hora[0]), Convert.ToInt32(hora[1]), 0);
            }

            int validacion5 = 0;//validar fechavalidada segun resultado(positivo/negativo) vs fecha ingreso rom
            if ((Enums.TipoRegistroOrden)tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION && !string.IsNullOrWhiteSpace(fechaIngresoINS) && !string.IsNullOrWhiteSpace(horaIngresoINS))
            {
                validacion5 = new OrdenBl().ObtenerFechasOrdenesValidadasCovid(idpaciente, dtIngresoINS.ToShortDateString());

            }
            string xCodigo = new OrdenBl().GetCodigoMuestraLineal(codigos);

            return Json(new { val5 = validacion5, cod = xCodigo }, JsonRequestBehavior.AllowGet);
        }
        public JsonResult ValidarFichasINS(string codigos)
        {
            int respuesta = 0;
            Dictionary<string, int> Drespuesta = new Dictionary<string, int>();
            if (EstablecimientoSeleccionado.IdEstablecimiento == 991)
            {
                foreach (var item in codigos.Split('|'))
                {
                    if (new FileServer().ExisteFicha(item))
                    {
                        Drespuesta.Add(item, respuesta += 1);
                    }
                    else
                    {
                        Drespuesta.Add(item, 0);
                    }
                }
            }
            return Json(Drespuesta, JsonRequestBehavior.AllowGet);
        }
    }
}