using BusinessLayer;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using Core.Dominio.Interfaces;
using Core.Dominio.Repositorios;
using Core.Modelo;
using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers
{
    public class RegistroPacienteController : ParentController
    {
        private IRepositorioOrdenCovid _repo;
        public RegistroPacienteController(IRepositorioOrdenCovid repo)
        {
            _repo = repo;
        }
        public RegistroPacienteController()
        {
            _repo = new RepositorioOrdenCovid();
        }
        // GET: RegistroPaciente
        public ActionResult Index()
        {
            var listaBl = new ListaBl();
            var tipoDocumentoList = new List<SelectListItem>();
            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle.Where(a => a.IdDetalleLista == 2 || a.IdDetalleLista == 3 || a.IdDetalleLista == 8 || a.IdDetalleLista == 9 || a.IdDetalleLista == 10 || a.IdDetalleLista == 11))
                tipoDocumentoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.tipoDocumentoList = tipoDocumentoList;

            return View();
        }

        public string RegistrarConDNI(string nrodocumento, int preferencial)
        {
            var idpaciente = _repo.ObtenerIdPacientePorNroDocumento(1, nrodocumento);
            var paciente = new Model.Paciente();
            var bpreferencial = preferencial == 1 ? true : false;
            var respuesta = "";
            if (idpaciente == Guid.Empty)
            {
                //registrar paciente
                paciente.NroDocumento = nrodocumento;
                var reniecPaciente = new PacienteBl().getReniec(paciente, "RegistroPacienteController/RegistrarConDNI");
                if (reniecPaciente != null)//si existe en reniec
                {
                    reniecPaciente.IdUsuarioRegistro = Logueado.idUsuario;
                    reniecPaciente.TipoDocumento = 1;
                    reniecPaciente.UbigeoActual = new Model.Ubigeo { Id = reniecPaciente.UbigeoReniec.Id };
                    reniecPaciente.IdPaciente = new PacienteBl().InsertPaciente(reniecPaciente);
                    //registrar cola
                    var nuevaCola = new ColaAtencion
                    {
                        IdPaciente = reniecPaciente.IdPaciente,
                        Preferencial = bpreferencial,
                        Estado = 1,
                        FechaCreacion = DateTime.Now,
                        nroDocumento = nrodocumento,
                        tipoDocumento = "DNI"
                    };
                    _repo.RegistrarCola(nuevaCola);
                }
                else
                {
                    respuesta = "Sin Respuesta de RENIEC, por favor volver a intentar.";
                }
            }
            else
            {
                //registrar cola
                var nuevaCola = new ColaAtencion
                {
                    IdPaciente = idpaciente,
                    Preferencial = bpreferencial,
                    Estado = 1,
                    FechaCreacion = DateTime.Now,
                    nroDocumento = nrodocumento,
                    tipoDocumento = "DNI"
                };
                _repo.RegistrarCola(nuevaCola);
                respuesta = "Registro Exitoso.";
            }

            return respuesta;
        }

        public string RegistrarSinDNI(int tipodocumento, string nrodocumento, int preferencial, string tipoDocumentodesc, string tipoDocumentoSinDNI)
        {
            var idpaciente = _repo.ObtenerIdPacientePorNroDocumento(tipodocumento, nrodocumento);
            var bpreferencial = preferencial == 1 ? true : false;
            var xPaciente = new Model.Paciente();
            var respuesta = "";
            if (idpaciente == Guid.Empty)
            {
                //registrar paciente
                xPaciente.IdUsuarioRegistro = Logueado.idUsuario;
                xPaciente.TipoDocumento = tipodocumento;
                xPaciente.NroDocumento = nrodocumento;

                xPaciente.UbigeoActual = new Model.Ubigeo { Id = "150101" };
                xPaciente.UbigeoReniec = new Model.Ubigeo { Id = "150101" };

                xPaciente.IdPaciente = new PacienteBl().InsertPaciente(xPaciente);
                //devolver idPaciente
            }

            //registrar cola
            if (xPaciente.IdPaciente == Guid.Empty)
            {
                respuesta = "Error al registrar los datos del paciente, por favor volver a intentar o comunicarse con el area de soporte.";
            }
            else
            {
                var nuevaCola = new ColaAtencion
                {
                    IdPaciente = xPaciente.IdPaciente,
                    Preferencial = bpreferencial,
                    Estado = 1,
                    FechaCreacion = DateTime.Now,
                    nroDocumento = nrodocumento,
                    tipoDocumento = tipoDocumentodesc
                };
                _repo.RegistrarCola(nuevaCola);
                respuesta = "Registro Exitoso.";
            }
            

            return respuesta;
        }

        //public ActionResult ActualizarColaEnAtencion(int idcola)
        //{
        //    _repo.ActualizarCola(idcola, 2);

        //    return Json(1, JsonRequestBehavior.AllowGet);
        //}

        public ActionResult ActualizarColaAtendido(int idcola)
        {
            _repo.ActualizarCola(idcola, 2);

            //return Json(1, JsonRequestBehavior.AllowGet);
            return RedirectToAction("ObtenerColaEnEspera");
        }

        public ActionResult ObtenerColaEnEspera()
        {
            var lista = _repo.ObtenerColaEnEspera();
            return View("BandejaCola",lista);
            //return Json(lista, JsonRequestBehavior.AllowGet);
        }

        public ActionResult ObtenerSiguienteEnCola()
        {
            var siguiente = _repo.ObtenerSiguiente();
            return Json(siguiente, JsonRequestBehavior.AllowGet);
        }

        // GET: RegistroPaciente/Details/5
        public ActionResult Details(int id)
        {
            return View();
        }

        // GET: RegistroPaciente/Create
        public ActionResult Create()
        {
            return View();
        }

        // POST: RegistroPaciente/Create
        [HttpPost]
        public ActionResult Create(FormCollection collection)
        {
            try
            {
                // TODO: Add insert logic here

                return RedirectToAction("Index");
            }
            catch
            {
                return View();
            }
        }

        // GET: RegistroPaciente/Edit/5
        public ActionResult Edit(int id)
        {
            return View();
        }

        // POST: RegistroPaciente/Edit/5
        [HttpPost]
        public ActionResult Edit(int id, FormCollection collection)
        {
            try
            {
                // TODO: Add update logic here

                return RedirectToAction("Index");
            }
            catch
            {
                return View();
            }
        }

        // GET: RegistroPaciente/Delete/5
        public ActionResult Delete(int id)
        {
            return View();
        }

        // POST: RegistroPaciente/Delete/5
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
