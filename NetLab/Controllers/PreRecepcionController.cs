using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BusinessLayer;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using DataLayer;
using Model;
using Ubigeo = Model.Ubigeo;
namespace NetLab.Controllers
{
    public class PreRecepcionController : ParentController
    {
        // GET: PreRecepcion
        public ActionResult Index()
        {
            var usuarioBl = new UsuarioBl();
            if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 1))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "PreRecepcion-1-Index");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower().Contains("prerecepcion/index")))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "PreRecepcion-1-Index-SessionPermisos");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            var listaBl = new ListaBl();
            var tipoDocumentoList = new List<SelectListItem>();

            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            //ViewBag.tipoDocumentoList = tipoDocumentoList;
            var prerecepcion = new MuestraPreRecepcion();
            prerecepcion.tipoDocumentoList = tipoDocumentoList;

            var listaCriterios = new List<SelectListItem>();
            var criteriosBl = new CriterioRechazoBl();

            foreach (var crItem in criteriosBl.GetCriteriosByTipoMuestra(144, 3))
            {
                listaCriterios.Add(new SelectListItem
                {
                    Text = crItem.Glosa,
                    Value = crItem.IdCriterioRechazo.ToString()
                });
            }

            List<SelectListItem> generoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.generoList = generoList;

            List<SelectListItem> seguroList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
                seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.seguroList = seguroList;

            prerecepcion.UbigeoActual = new Ubigeo();
            prerecepcion.UbigeoActual.Id = "      ";

            prerecepcion.ListRechazos = listaCriterios;
            var pacienteDal = new PacienteDal();
            prerecepcion.EstadoReniec = pacienteDal.EstadoReniec();
            return View(prerecepcion);
        }
        public string ValidarPersona(int tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombres, int reniec)
        {
            var pacienteBl = new PacienteBl();
            var paciente = new Paciente();
            var res = "";
            paciente.NroDocumento = nroDocumento;
            List<Paciente> pacienteList = pacienteBl.getPacientes(1, 1, tipoDocumento, paciente.NroDocumento, "", "",Logueado.idUsuario);
            if (!pacienteList.Any())
            {
                paciente.TipoDocumento = tipoDocumento;
                paciente.ApellidoPaterno = apellidoPaterno;
                paciente.ApellidoMaterno = apellidoMaterno;
                paciente.Nombres = nombres;

                if (paciente.TipoDocumento == 1 && reniec == 1)
                {
                    var reniecPaciente = pacienteBl.getReniec(paciente, "PreRecepcionController/ValidarPersona");
                    if (reniecPaciente != null)//si existe en reniec
                    {
                        reniecPaciente.IdUsuarioRegistro = Logueado.idUsuario;
                        reniecPaciente.TipoDocumento = 1;
                        reniecPaciente.UbigeoActual = new Model.Ubigeo { Id = reniecPaciente.UbigeoReniec.Id };
                        reniecPaciente.IdPaciente = pacienteBl.InsertPaciente(reniecPaciente);
                        paciente = pacienteBl.getPacienteById(reniecPaciente.IdPaciente);
                        res = paciente.Nombres + "/" + paciente.ApellidoPaterno + "/" + paciente.ApellidoMaterno + "/" + paciente.IdPaciente;
                    }
                }
                //else
                //{
                    //if (paciente != null)
                    //{
                    //    paciente.IdUsuarioRegistro = Logueado.idUsuario;
                        //paciente.UbigeoActual = new Model.Ubigeo();
                        //paciente.UbigeoActual.Id = "140134";
                        //paciente.UbigeoReniec = new Model.Ubigeo();
                        //paciente.UbigeoReniec.Id = "140134";
                        //paciente.Genero = 1;
                        //paciente.UbigeoReniec = new Model.Ubigeo();
                        //paciente.IdPaciente = pacienteBl.InsertPaciente(paciente);
                    //    res = paciente.Nombres + "/" + paciente.ApellidoPaterno + "/" + paciente.ApellidoMaterno + "/" + paciente.IdPaciente;
                    //}
                //}
            }
            else
            {
                paciente = pacienteList.FirstOrDefault();
                res = paciente.Nombres + "/" + paciente.ApellidoPaterno + "/" + paciente.ApellidoMaterno + "/" + paciente.IdPaciente + "/" + paciente.FechaNacimiento + "/" + "/" + paciente.Celular1 + "/" + paciente.UbigeoReniec.Departamento + "/" + paciente.UbigeoReniec.Provincia + "/" + paciente.UbigeoReniec.Distrito + "/" + paciente.tipoSeguro + "/" + paciente.generoNombre + "/";
            }
            return res;
        }
        public string save(int tipoValidacion, Guid idPaciente, string codificacion, string rechazo = null, string DrvLaboratorio = null)
        {
            string res = "Registro con Exito";
            string valor = "";
            try
            {
                //valor = new TempOrdenBl().InsertPreRecepcion(tipoValidacion, idPaciente, codificacion, Logueado.idUsuario, rechazo, DrvLaboratorio);
                res = (valor == "0") ? "No se pudo recepcionar la muestra, código de muestra ya fue utilizado en una orden." : res;
            }
            catch (Exception ex)
            {
                res = ex.Message;
            }
            return res;
        }
    }
}