using BusinessLayer;
using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers.PEED
{
    public class PeedMediosTBCController : ParentController
    {
        // GET: PeedMediosTBC
        [HttpGet]
        public ActionResult Index()
        {
            var oBlRonda = new PeedMediosTBCBl();
            ViewBag.RondasList = oBlRonda.obtenerRonda().OrderBy(x => x.nombre);
            return View(oBlRonda.obtenerLaboratorioPeedMediosTBC().OrderBy(x => x.NombreDisa).ToList());
        }
        public ActionResult ListarInvitacion()
        {
            return View("ListarInvitaciones", new PeedMediosTBCBl().obtenerInvitacionesPeedMediosTBCPorUsuario(Logueado.idUsuario, EstablecimientoSeleccionado.IdEstablecimiento).OrderBy(x => x.Ronda).ToList());
        }
        [HttpPost]
        public ActionResult RegistrarRonda (string nombreRonda, int tipoEval)
        {
            var res = new PeedMediosTBCBl().InsertarRonda(nombreRonda,tipoEval, Logueado.idUsuario);
            return RedirectToAction("Index");
        }
        [HttpPost]
        public string RegistrarInvitacion (string idEvaluacion, string idEstablecimiento, string fechaInvitacion)
        {
            var Establecimientos = idEstablecimiento.Split(new char[] { '|' }, StringSplitOptions.RemoveEmptyEntries);
            foreach (var item in Establecimientos)
            {
                if (!string.IsNullOrEmpty(item))
                {
                    new PeedMediosTBCBl().InsertarInvitacion(new PeedInvitacionMediosTBC()
                    {
                        idEvaluacionMediosTBC = Guid.Parse(idEvaluacion),
                        idInvitacionMediosTBC = Guid.NewGuid(),
                        idEstablecimiento = int.Parse(item),
                        fechaEnvioInvitacion = DateTime.Parse(fechaInvitacion),
                        IdUsuarioRegistro = Logueado.idUsuario,
                    });
                }                
            }

            //obtener uusarios de odos los establecimientos y enviar correo
            if (idEstablecimiento.EndsWith("|"))
            {
                idEstablecimiento = idEstablecimiento.Substring(0, idEstablecimiento.Length - 1);
            }

            var invitados = new PeedMediosTBCBl().ObtenerUsuariosParaInvitacionesPeedMediosTBC(idEstablecimiento);
            EnvioCorreo ec = new EnvioCorreo();
            invitados.ForEach(x =>
            {
                ec.EnviarCorreo(x.CorreoContacto, "Invitación Medios TBC", "Invitación");
            });

            return "ok";
        }
        [HttpGet]
        public ActionResult RegistrarMedios(string idInvitacionMediosTBC)
        {
            var a = new PeedEnvioMediosTBC()
            {
                idInvitacionMediosTBC = Guid.Parse(idInvitacionMediosTBC)
            };
            return PartialView("_RegistrarEnvioMedios", a ) ;
        }
        [HttpGet]
        public ActionResult CargarResponderInvitacion(Guid idInvitacion, string ronda)
        {
            ViewBag.idInvitacion = idInvitacion;
            ViewBag.Ronda = ronda;
            return PartialView("_ResponderInvitacion");
        }
        [HttpPost]
        public ActionResult GuardarRespuestaInvitacion(Guid idInvitacion, int aceptainvitacion, string comentario)
        {
            var objeto = new PeedInvitacionMediosTBC
            {
                idInvitacionMediosTBC = idInvitacion,
                Estado = aceptainvitacion,
                Comentario = comentario,
                IdUsuarioEdicion = Logueado.idUsuario
            };

            new PeedMediosTBCBl().ResponderInvitacion(objeto);
            return RedirectToAction("ListarInvitacion");
        }
    }
}