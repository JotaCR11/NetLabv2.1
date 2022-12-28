using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using Core.Dominio.Interfaces;
using Core.Dominio.Repositorios;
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
            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.tipoDocumentoList = tipoDocumentoList;

            return View();
        }

        public ActionResult RegistrarConDNI(string nrodocumento, bool preferencial)
        {
            var idpaciente = _repo.ObtenerIdPacientePorNroDocumento(1, nrodocumento);
            if(idpaciente == Guid.Empty)
            {
                //registrar paciente

                //registrar cola
                _repo.RegistrarCola(idpaciente, preferencial);
            }
            else
            {
                //registrar cola
                _repo.RegistrarCola(idpaciente, preferencial);
            }

            return Json(1, JsonRequestBehavior.AllowGet);
        }

        public ActionResult RegistrarSinDNI(int tipodocumento, string nrodocumento, bool preferencial)
        {
            var idpaciente = _repo.ObtenerIdPacientePorNroDocumento(tipodocumento, nrodocumento);
            if (idpaciente == Guid.Empty)
            {
                //registrar paciente

                //registrar cola
                _repo.RegistrarCola(idpaciente, preferencial);
            }
            else
            {
                //registrar cola
                _repo.RegistrarCola(idpaciente, preferencial);
            }

            return Json(1, JsonRequestBehavior.AllowGet);
        }

        public ActionResult ActualizarColaEnAtencion(int idcola)
        {
            _repo.ActualizarCola(idcola, 2);

            return Json(1, JsonRequestBehavior.AllowGet);
        }

        public ActionResult ActualizarColaAtendidon(int idcola)
        {
            _repo.ActualizarCola(idcola, 3);

            return Json(1, JsonRequestBehavior.AllowGet);
        }

        public ActionResult ObtenerColaEnEspera()
        {
            var lista = _repo.ObtenerColaEnEspera();
            return Json(lista, JsonRequestBehavior.AllowGet);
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
