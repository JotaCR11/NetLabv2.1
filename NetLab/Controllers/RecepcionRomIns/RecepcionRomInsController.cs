using BusinessLayer;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using Core.Dominio.Interfaces;
using Core.Dominio.Repositorios;
using Core.Modelo;

using Enums;
using Model;
using NetLab.App_Code;
using NetLab.Models;
using NetLab.Models.Shared;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using static Core.Comun.Enums;
using static Core.Modelo.VMRecpecionRom;

namespace NetLab.Controllers.RecepcionRomIns
{
    public class RecepcionRomInsController : ParentController
    {
        private IRepositorioRecepcionRom _repoRom;
        //private IRepositorioPEED _repoPeed;
        public RecepcionRomInsController(IRepositorioRecepcionRom repoRom)
        {
            _repoRom = repoRom;
        }

        public RecepcionRomInsController()
        {
            _repoRom = new RepositorioRom();
        }
        public ActionResult RecepcionAdicional()
        {
            return View();
        }
        [HttpGet]
        public JsonResult SearchRecepcion(string codigo)
        {
            var datos = _repoRom.ObtenerRecepcionRomporCodigo(codigo);

            if (!string.IsNullOrWhiteSpace(datos.sindrome))
            {
                datos.enfermedad = "Varios";                
            }

            return Json(datos, JsonRequestBehavior.AllowGet);
        }
        [HttpGet]
        public JsonResult SearchRecepcionById(int id)
        {
            var dato = _repoRom.ObtenerRecepcionRomporCodigo(id);
            return Json(dato, JsonRequestBehavior.AllowGet);
        }

        // GET: RecepcionRomIns
        public ActionResult Index()
        {
            var listaSede = Enum.GetValues(typeof(Sede))
                                           .Cast<Sede>()
                                           .Select(e => new
                                           {
                                               Id = (int)e,   // Usamos el valor del enum como Id
                                               Codigo = e.ToString()  // Usamos el nombre del enum como Código
                                           }).ToList();

            var listaTipoMuestra = Enum.GetValues(typeof(TipoMuestraColeccion))
                                           .Cast<TipoMuestraColeccion>()
                                           .Select(e => new
                                           {
                                               Id = (int)e,   // Usamos el valor del enum como Id
                                               Codigo = e.ToString()  // Usamos el nombre del enum como Código
                                           }).ToList();

            var listaMotivoMuestra = Enum.GetValues(typeof(motivoMuestra))
                                            .Cast<motivoMuestra>()
                                            .Select(c => new
                                            {
                                                Id = (int)c,   // Usamos el valor del enum como Id
                                                Codigo = c.ToString()  // Usamos el nombre del enum como Código
                                            }).ToList();

            var listaTipoEmpaque = Enum.GetValues(typeof(tipoEmpaque))
                                            .Cast<tipoEmpaque>()
                                            .Select(r => new
                                            {
                                                Id = (int)r,   // Usamos el valor del enum como Id
                                                Codigo = r.ToString()  // Usamos el nombre del enum como Código
                                            }).ToList();
            var listaSiNo = Enum.GetValues(typeof(SeleccionSiNo))
                                            .Cast<SeleccionSiNo>()
                                            .Select(r => new
                                            {
                                                Id = (int)r,   // Usamos el valor del enum como Id
                                                Codigo = r.ToString()  // Usamos el nombre del enum como Código
                                            }).ToList();
            var listaCondicion = Enum.GetValues(typeof(Condicion))
                                           .Cast<Condicion>()
                                           .Select(r => new
                                           {
                                               Id = (int)r,   // Usamos el valor del enum como Id
                                               Codigo = r.ToString()  // Usamos el nombre del enum como Código
                                           }).ToList();
            //ViewBag.ListaEnfermedad = new SelectList(_repoRom.ListarEnfermedadDestinoSede(), "Id", "Enfermedad"); 

            ViewBag.listaSede = new SelectList(listaSede, "Id", "Codigo");
            ViewBag.listaTipoMuestra = new SelectList(listaTipoMuestra, "Id", "Codigo");
            ViewBag.listaMotivoMuestra = new SelectList(listaMotivoMuestra, "Id", "Codigo");
            ViewBag.listaTipoEmpaque = new SelectList(listaTipoEmpaque, "Id", "Codigo");
            ViewBag.listaSiNo = new SelectList(listaSiNo, "Id", "Codigo");
            ViewBag.listaCondicion = new SelectList(listaCondicion, "Id", "Codigo");

            ViewBag.listaTipoMuestraExamen = GetTipoMuestra("");
            ViewBag.usuario = (Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno);

            return View();
        }

        public List<TipoMuestradto> GetTipoMuestra(string prefix)
        {
            return _repoRom.ListarTipoMuestra(prefix);
        }
        public JsonResult GetLaboratoriosNew(string Prefix)
        {
            var laboratorioList = StaticCache.ObtenerLaboratoriosFiltrado();

            laboratorioList = string.IsNullOrWhiteSpace(Prefix) ? laboratorioList : laboratorioList.Where(x => x.Nombre.ToLower().Contains(Prefix.Trim().ToLower()) || x.CodigoUnico.ToLower().Contains(Prefix.Trim().ToLower())).ToList();

            return Json(laboratorioList, JsonRequestBehavior.AllowGet);
        }
        public ActionResult ShowPopupSolicitante()
        {
            var listaBl = new ListaBl();
            var profesiones = listaBl.GetListaByOpcion(OpcionLista.Profesion);
            var solicitantevm = new SolicitanteViewModels
            {
                Solicitante = new OrdenSolicitante
                {
                    idUbigeoReniec = 0,
                    UbigeoActual = new Model.Ubigeo() { Id = "      " },
                    UbigeoReniec = new Model.Ubigeo() { Id = "      " }
                },
                Profesion = new ListaDetalleViewModels { Data = profesiones.ListaDetalle }
            };

            return PartialView("_FormPopupSolicitante", solicitantevm);
        }

        public int AddSolicitante(String DNI, String codigoColegio, String ApePat,
                                    String ApeMat, String Nombre, String Correo,
                                    int profesion, String laboratorio, String telefono)
        {
            int valor = 0;
            var Solicitante = new OrdenSolicitante
            {
                apellidoMaterno = ApeMat,
                apellidoPaterno = ApePat,
                Nombres = Nombre,
                codigoColegio = int.Parse(codigoColegio),
                idProfesion = profesion,
                CodigoUnico = laboratorio,
                telefonoContacto = telefono,
                correo = Correo,
                Dni = DNI,
                idUsuarioRegistro = Logueado.idUsuario
            };
            SolicitanteBl oSolicitanteBl = new SolicitanteBl();
            try
            {
                valor = oSolicitanteBl.InsertSolicitante(Solicitante);
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return valor;
        }
        public string GetSolicitantes()
        {
            var data = Request.Params["data[q]"];

            List<OrdenSolicitante> solicitantes = new List<OrdenSolicitante>();
            SolicitanteBl solicitanteBL = new SolicitanteBl();
            solicitantes = solicitanteBL.GetListaSolicitante(data);

            var resultado = "{\"q\":\"" + data + "\",\"results\":[";

            var existeDatos = false;

            foreach (var s in solicitantes)
            {
                var text = string.Format("{0} - {1} {2} {3}", s.codigoColegio, s.apellidoPaterno, s.apellidoMaterno, s.Nombres);

                resultado += "{\"id\":\"" + s.idSolicitante + "\",\"text\":\"" + text + "\"},";
                existeDatos = true;
            }

            if (existeDatos)
                resultado = resultado.Substring(0, resultado.Length - 1) + "]}";
            else
                resultado = resultado.Substring(0, resultado.Length) + "]}";

            return resultado;
        }
        private void LoadNombreSolicitante(string solicitante)
        {
            SolicitanteBl solicitanteBL = new SolicitanteBl();
            ViewBag.SolicitanteNombre = solicitanteBL.GetSolicitanteById(solicitante);
        }
        public PartialViewResult LoadSolicitante()
        {
            return PartialView("_Solicitante");
        }

        public bool ValidarCodigoColegio(string codigoColegio, int profesion, int idEstablecimiento)
        {
            return new SolicitanteBl().GetCodigoSolicitantePorCodigo(codigoColegio, profesion, idEstablecimiento);
        }
        public JsonResult GetListaUsuariosRomIns(string prefix)
        {
            var usuario = _repoRom.ListarUsuarios(prefix);

            return Json(usuario.Where(x => x.login.Contains(prefix.ToLower()) || x.Nombres.Contains(prefix.ToUpper())).ToList(), JsonRequestBehavior.AllowGet);
        }
        public JsonResult GetListaEnfermedad(string prefix, int idSede)
        {
            return Json(_repoRom.ListarEnfermedadDestinoSede(prefix, idSede), JsonRequestBehavior.AllowGet);
        }
        public int Search(string codigo)
        {
            int Existe = 0;
            if (_repoRom.ExisteCodigoRecepcion(codigo))
            {
                Existe = 1;
            }
            return Existe;
        }
        // GET: RecepcionRomIns/Details/5
        public ActionResult Details(int id)
        {
            return View();
        }

        // GET: RecepcionRomIns/Create
        public ActionResult Create()
        {
            return View();
        }

        // POST: RecepcionRomIns/Create
        [HttpPost]
        public ActionResult Create(RecepcionRequest collection)
        {
            try
            {
                // TODO: Add insert logic here
                // falta asignar las variables a la entidad del npoco Core.Modelo.RecepcionRomIns
                Core.Modelo.RecepcionRomIns x = new Core.Modelo.RecepcionRomIns()
                {
                    codigoRecepcion = collection.codigoRecepcion,
                    sede = int.Parse(collection.Sede),
                    idEstablecimientoOrigen = int.Parse(collection.HddProcedencia),
                    laboratorio = collection.Laboratorio,
                    origenMuestra = int.Parse(collection.Sede),
                    idUsuarioRecepcion = int.Parse(collection.UsuarioRecepcion),
                    enfermedad = collection.HddEnfermedad,
                    sindrome = collection.EnfermedadSindrome,
                    fechaSolicitud = collection.FechaSolicitud,
                    tipoIngreso = int.Parse(collection.TipoPago),
                    nroOficio = collection.NroOficio,
                    idMotivo = int.Parse(collection.MotivoMuestra),
                    idTipoMuestra = int.Parse(collection.TipoMuestra),
                    idSolicitante = collection.solicitante,
                    conservacion = collection.CondicionEmpaque,
                    totalFichas = collection.TotalPacientes,
                    totalMuestras = collection.TotalMuestras,
                    fechaRecepcion = collection.FechaRecepcion,
                    horaRecepcion = collection.HoraRecepcion,
                    comentarios = collection.Comentarios,
                    temperatura = collection.Temperatura,
                    TipoEmpaque = collection.TipoEmpaque,
                    tripleEmbalaje = collection.TripleEmbalaje,
                    dejaEmpaque = int.Parse(collection.DejaEmpaque),
                    idUsuarioRegistro = Logueado.idUsuario,
                    fechaRegistro = DateTime.Now
                };
                _repoRom.RegistrarRecepcion(x);
                return RedirectToAction("Index");
            }
            catch (Exception ex)
            {
                return View();
            }
        }
        public void AsignarSessionSolicitanteIngresado(string idSolicitante)
        {
            SolicitanteBl solicitanteBL = new SolicitanteBl();
            string solicitantenombres = solicitanteBL.GetSolicitanteById(idSolicitante);
          
            Session["SolicitanteSeleccionadoId"] = idSolicitante;
            Session["SolicitanteSeleccionadoNombre"] = solicitantenombres;
        }
        // GET: RecepcionRomIns/Edit/5
        public ActionResult Edit(int id)
        {
            return View();
        }

        // POST: RecepcionRomIns/Edit/5
        [HttpPost]
        public void Edit(RecepcionRequest collection)
        {
            try
            {
                Core.Modelo.RecepcionRomIns x = new Core.Modelo.RecepcionRomIns()
                {
                    codigoRecepcion = collection.codigoRecepcion,
                    sede = int.Parse(collection.Sede),
                    idEstablecimientoOrigen = int.Parse(collection.HddProcedencia),
                    laboratorio = collection.Laboratorio,
                    origenMuestra = int.Parse(collection.Sede),
                    idUsuarioRecepcion = int.Parse(collection.UsuarioRecepcion),
                    enfermedad = collection.HddEnfermedad,
                    sindrome = collection.EnfermedadSindrome,
                    fechaSolicitud = collection.FechaSolicitud,
                    tipoIngreso = int.Parse(collection.TipoPago),
                    nroOficio = collection.NroOficio,
                    idMotivo = int.Parse(collection.MotivoMuestra),
                    idTipoMuestra = int.Parse(collection.TipoMuestra),
                    idSolicitante = collection.solicitante,
                    conservacion = collection.CondicionEmpaque,
                    totalFichas = collection.TotalPacientes,
                    totalMuestras = collection.TotalMuestras,
                    fechaRecepcion = collection.FechaRecepcion,
                    horaRecepcion = collection.HoraRecepcion,
                    comentarios = collection.Comentarios,
                    temperatura = collection.Temperatura,
                    TipoEmpaque = collection.TipoEmpaque,
                    tripleEmbalaje = collection.TripleEmbalaje,
                    dejaEmpaque = int.Parse(collection.DejaEmpaque),
                    idUsuarioRegistro = Logueado.idUsuario,
                    fechaRegistro = DateTime.Now,

                };
                _repoRom.ModificarRecepcion(x);
            }
            catch
            {
               
            }
        }

        // GET: RecepcionRomIns/Delete/5
        public ActionResult Delete(int id)
        {
            return View();
        }

        // POST: RecepcionRomIns/Delete/5
        [HttpPost]
        public ActionResult Delete(int id, FormCollection collection)
        {
            try
            {
                // TODO: Add delete logic here

                return RedirectToAction("Index");
            }
            catch
            {
                return View();
            }
        }
    }
}
