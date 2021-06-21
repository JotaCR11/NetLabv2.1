using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using BusinessLayer.GestionPersonal;
using Model.GestionPersonal;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers
{
    public class GestionPersonalController : ParentController
    {
        private readonly GestionPersonalBl _GestionPersonalBl;
        public GestionPersonalController(GestionPersonalBl gestionPersonalBl)
        {
            _GestionPersonalBl = gestionPersonalBl;
        }
        public GestionPersonalController() : this(new GestionPersonalBl())
        {
        }
        // GET: Personal
        public ActionResult Personal()
        {
            var listaBl = new ListaBl();
            var estadoCivilList = new List<SelectListItem>();

            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.estadoCivil).ListaDetalle)
                estadoCivilList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.estadoCivilList = estadoCivilList;

            var nacionalidadList = new List<SelectListItem>();

            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.Nacionalidad).ListaDetalle)
                nacionalidadList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.nacionalidadList = nacionalidadList; 

            return View(_GestionPersonalBl.getPersonalbyId(Logueado.idUsuario));
        }
    }
}