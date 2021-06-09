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
           return View(_GestionPersonalBl.getPersonalbyId(Logueado.idUsuario));
        }
    }
}