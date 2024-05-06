using BusinessLayer;
using NetLab.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using PagedList;
using Model;

namespace NetLab.Controllers
{
    public class SolicitanteController : ParentController
    {
        // GET: Solicitante
        public ActionResult Index()
        {
            return View();
        }

        public ActionResult BuscarSolicitante(string CodigoColegio, string Nombre, string ApePat, string ApeMat)
        {
            SolicitanteBl result = new SolicitanteBl();
            List<OrdenSolicitante> solicitante = result.BuscarSolicitante(CodigoColegio, Nombre, ApePat, ApeMat);
            return View("Index", solicitante);
        }

        public ActionResult ShowPopupSolicitante()
        {
            var listaBl = new BusinessLayer.Compartido.ListaBl();
            var profesiones = listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.Profesion);
            var solicitantevm = new SolicitanteViewModels
            {
                Solicitante = new OrdenSolicitante
                {
                    idUbigeoReniec = 0,
                    UbigeoActual = new Ubigeo() { Id = "      " },
                    UbigeoReniec = new Ubigeo() { Id = "      " }
                },
                Profesion = new Models.Shared.ListaDetalleViewModels { Data = profesiones.ListaDetalle }
            };

            return PartialView("_FormPopupSolicitante", solicitantevm);
        }

        public ActionResult Edit(int idSolicitante)
        {
            var listaBl = new BusinessLayer.Compartido.ListaBl();
            var profesiones = listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.Profesion);
            SolicitanteBl result = new SolicitanteBl();
            OrdenSolicitante sol = result.ListarSolicitante(idSolicitante);
            var solicitantevm = new SolicitanteViewModels
            {
                Solicitante = sol,
                Profesion = new Models.Shared.ListaDetalleViewModels { Data = profesiones.ListaDetalle }
            };
            return PartialView("_FormEditarSolicitante", solicitantevm);
        }

        public void UpdateSolicitante(int id,string codigoColegio,string Nombre,string ApePat,string ApeMat,string Correo,string dni,string telefono, int profesion, string idEstablecimiento, string NewIdEstablecimiento, int estado)
        {
            try
            {
                SolicitanteBl result = new SolicitanteBl();
                result.UpdateSolicitante(id,codigoColegio,Nombre,ApePat,ApeMat,Correo,dni,telefono,profesion,Convert.ToInt32(idEstablecimiento), Convert.ToInt32(NewIdEstablecimiento), Logueado.idUsuario,estado);
                //return RedirectToAction("Index");
            }
            catch (Exception ex)
            {
                throw ex;
            }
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

        public JsonResult GetSolicitantes2(string Prefix, string idEstablecimientoOrigen = "")
        {
            //var data = Request.Params["data[q]"];

            List<OrdenSolicitante> solicitantes = new List<OrdenSolicitante>();
            SolicitanteBl solicitanteBL = new SolicitanteBl();
            var dato = idEstablecimientoOrigen;

            if (EstablecimientoSeleccionado.IdEstablecimiento == 991)
            {
                solicitantes = solicitanteBL.GetListaSolicitante(Prefix, String.IsNullOrEmpty(dato)? 0: int.Parse(dato));
            }
            else
            {
                solicitantes = solicitanteBL.GetListaSolicitante(Prefix, 0);
            }
            

            //var resultado = "{\"q\":\"" + data + "\",\"results\":[";

            //var existeDatos = false;

            //foreach (var s in solicitantes)
            //{
            //    var text = string.Format("{0} - {1} {2} {3}", s.codigoColegio, s.apellidoPaterno, s.apellidoMaterno, s.Nombres);

            //    resultado += "{\"id\":\"" + s.idSolicitante + "\",\"text\":\"" + text + "\"},";
            //    existeDatos = true;
            //}

            //if (existeDatos)
            //    resultado = resultado.Substring(0, resultado.Length - 1) + "]}";
            //else
            //    resultado = resultado.Substring(0, resultado.Length) + "]}";
            var resultado = solicitantes.Select(x => new { id = x.idSolicitante, text = string.Format("{0} - {1} {2} {3} - {4}", x.codigoColegio, x.apellidoPaterno, x.apellidoMaterno, x.Nombres, x.Establecimiento) }).ToList();

            return Json(resultado, JsonRequestBehavior.AllowGet);
        }

        public PartialViewResult LoadSolicitante()
        {
            return PartialView("_Solicitante");
        }

        public int AgregarSolicitante(int codigoColegio, string Nombre, string ApePat, string ApeMat,
            string Correo, string Dni, string telefono, int profesion, int laboratorio)
        {
            int valor = 0;
            SolicitanteBl result = new SolicitanteBl();
            valor = result.AgregarSolicitante(codigoColegio, Nombre, ApePat, ApeMat, Correo, Dni, telefono, profesion, laboratorio, Logueado.idUsuario);
            return valor;
        }
    }
}