using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using BusinessLayer;
using System.Web.Mvc;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using DataLayer;
using Rotativa;
using Rotativa.Options;

namespace NetLab.Controllers
{
    public class SolicitudExamenController : ParentController
    {
        // GET: SolicitudExamen
        public ActionResult Index(int? page, int? tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombre)
        {
            var listaBl = new ListaBl();
            var tipoDocumentoList = new List<SelectListItem>();
            var tipoDocumentoCriteria = tipoDocumento ?? -1;
            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.tipoDocumentoList = tipoDocumentoList;
            PacienteBl paciente = new PacienteBl();
            List<Paciente> listPaciente = new List<Paciente>();
            listPaciente = paciente.ConsultaPacienteSolicitudVIH(tipoDocumentoCriteria, nroDocumento, apellidoPaterno, apellidoMaterno, nombre);
            return View(listPaciente);
        }

        public ActionResult SolicitudExamenVih(string idPaciente, int tipoSolicitud)
        {
            PacienteBl pacienteBl = new PacienteBl();
            SolicitudExamen solicitud = new SolicitudExamen();
            solicitud = pacienteBl.GetResultadoPacienteVIH(idPaciente, tipoSolicitud);
            solicitud.Establecimiento = new Establecimiento();
            solicitud.Establecimiento.IdEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento;
            solicitud.Establecimiento.Nombre = EstablecimientoSeleccionado.Nombre;
            solicitud.Solicitante = new OrdenSolicitante();
            solicitud.Solicitante.idSolicitante = Logueado.idUsuario;
            solicitud.Solicitante.Nombres = (Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno);
            solicitud.Solicitante.correo = Logueado.correo;
            solicitud.Solicitante.telefonoContacto = Logueado.telefono;
            solicitud.tipoSolicitud = tipoSolicitud;
            Session["solicitud"] = solicitud;
            return View(solicitud);
        }

        public ActionResult RegistroSolicitudGenotipificacion(string criterio, string CodigoOrden, string[] getDroga)
        {
            SolicitudExamen solicitud = (SolicitudExamen)Session["solicitud"];
            Session["solicitud"] = null;
            solicitud.fechaSolicitud = DateTime.Now.ToString();
            try
            {
                if (solicitud != null)
                {
                    var ListaDrogas = solicitud.ListaDrogas;
                    solicitud.drogas = new DrogaGeno();
                    solicitud.Criterio = Convert.ToInt16(criterio);
                    PacienteBl paciente = new PacienteBl();
                    for (int i = 0; i < ListaDrogas.Count; i++)
                    {
                        solicitud.ListaDrogas[i].valor = getDroga[i].ToString();
                        solicitud.drogas.idDroga = ListaDrogas[i].idDroga;
                        solicitud.drogas.valor = getDroga[i].ToString();
                        paciente.RegistroSolicitudGenotipificacion(solicitud);
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            //return View(solicitud);
            return new ViewAsPdf("RegistroSolicitudGenotipificacion", solicitud)
            {
                FileName = "Solicitud N-" + solicitud.numeroSolicitud + '-' + solicitud.Paciente.NroDocumento + ".pdf",
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(20, 20, 20, 20)//,
                //CustomSwitches = customSwitches
            };
        }

        public ActionResult RegistroSolicitudTropismo(string criterio, string CodigoOrden, string tipoSolicitud)
        {
            SolicitudExamen solicitud = (SolicitudExamen)Session["solicitud"];
            Session["solicitud"] = null;
            solicitud.fechaSolicitud = DateTime.Now.ToString();
            try
            {
                if (solicitud != null)
                {
                    PacienteBl paciente = new PacienteBl();
                    solicitud.Criterio = Convert.ToInt16(criterio);
                    solicitud.CodigoOrden = CodigoOrden;
                    solicitud.tipoSolicitud = Convert.ToInt16(tipoSolicitud);
                    paciente.RegistroSolicitudTropismo(solicitud);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            //return View(solicitud);
            return new ViewAsPdf("RegistroSolicitudTropismo", solicitud)
            {
                FileName = "Solicitud N-" + solicitud.numeroSolicitud + '-' + solicitud.Paciente.NroDocumento + ".pdf",
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(20, 20, 20, 20)//,
                //CustomSwitches = customSwitches
            };
        }

        public string ConsultaHistorialPacienteVIH(Guid idPaciente)
        {
            var dal = new PacienteDal();
            string histPaciente = dal.ConsultaHistorialPacienteVIH(idPaciente);
            return histPaciente;
        }
    }
}