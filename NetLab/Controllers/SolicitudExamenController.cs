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
using Newtonsoft.Json;
using Model.Enums;

namespace NetLab.Controllers
{
    public class SolicitudExamenController : ParentController
    {
        // GET: SolicitudExamen
        public ActionResult Index(int? tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombre)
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
            ViewBag.nroDocumento = nroDocumento;

            if (tipoDocumento == null)
            {
                return View();
            }
            var tipoDocumentoCriteria = tipoDocumento ?? -1;
            apellidoPaterno = (string.IsNullOrEmpty(apellidoPaterno)) ? "" : apellidoPaterno;
            apellidoMaterno = (string.IsNullOrEmpty(apellidoMaterno)) ? "" : apellidoMaterno; 
            nombre = (string.IsNullOrEmpty(nombre)) ? "" : nombre; 

            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            List<Paciente> pacienteVihList = new List<Paciente>();
            nroDocumento = nroDocumento.Trim();
            
            //Busca al paciente en la base del netlab 2 
            pacienteList = pacienteBL.ConsultaPacienteSolicitudVIH(tipoDocumentoCriteria, nroDocumento, apellidoPaterno, apellidoMaterno, nombre);

            //Filtra a los pacientes con examenes de cv, cd4 y/o Pcr
            pacienteVihList = (pacienteList.Any()) ? pacienteList.Where(x => x.SolicitudVih > 0).ToList() : pacienteVihList;
            
            if (!pacienteVihList.Any() && tipoDocumento == 1 && nroDocumento.Length == 8)
            {
                //Buscar si existe el paciente en Netlab 1 con pruebas de cv y cd4
                if (pacienteBL.ConsultaExistePacienteVIH(nroDocumento))
                {
                    //pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuario(tipoDocumento, nroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
                    if (!pacienteList.Any())
                    {
                        var pacienteDal = new PacienteDal();
                        var reniec = pacienteDal.EstadoReniec();
                        if (reniec)
                        {
                            //buscar paciente por reniec
                            var reneicpaciente = pacienteBL.getReniec(new Paciente { NroDocumento = nroDocumento }, "SolicitudExamenController/Index");
                            if (reneicpaciente != null)
                            {
                                //registrar paciente
                                reneicpaciente.TipoDocumento = 1;//DNI
                                reneicpaciente.tipoSeguroSalud = 0;
                                reneicpaciente.estatus = 1;
                                reneicpaciente.IdUsuarioRegistro = Logueado.idUsuario;
                                reneicpaciente.UbigeoActual = reneicpaciente.UbigeoReniec;
                                reneicpaciente.idPais = 89; //país Perú
                                var nuevoPaciente = pacienteBL.InsertPaciente(reneicpaciente);
                                if (nuevoPaciente != Guid.Empty)
                                {
                                    //realizar nueva busqueda
                                    //pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuario(tipoDocumento, nroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
                                    pacienteVihList = new List<Paciente>
                                    {
                                        new Paciente
                                        {
                                            IdPaciente = nuevoPaciente,
                                            ApellidoPaterno = reneicpaciente.ApellidoPaterno,
                                            ApellidoMaterno = reneicpaciente.ApellidoMaterno,
                                            Nombres = reneicpaciente.Nombres,
                                            tipoDocumentoNombre = "DNI",
                                            NroDocumento = nroDocumento,
                                            FechaNacimiento = reneicpaciente.FechaNacimiento,
                                            SolicitudVih = 1
                                        }
                                    };
                                }
                            }
                        }
                    }
                    else
                    {
                        pacienteVihList = pacienteList;
                        pacienteVihList.ForEach(x => x.SolicitudVih = 1);
                    }
                }
            }
            return View(pacienteVihList);
        }

        public ActionResult SolicitudExamenVih(string idPaciente, int tipoSolicitud, int solicitudVih)
        {
            PacienteBl pacienteBl = new PacienteBl();
            SolicitudExamen solicitud = new SolicitudExamen();
            solicitud = pacienteBl.GetResultadoPacienteVIH(idPaciente);
            solicitud.Paciente.SolicitudVih = solicitudVih;
            var datoNetlab1 = pacienteBl.GetResultadoPacienteVIHNetLab1(solicitud.Paciente.tipoDocumentoNombre);
            if (datoNetlab1.Count > 0)
            {
                if (solicitud.datosSolicitudExamen != null)
                {
                    solicitud.datosSolicitudExamen = solicitud.datosSolicitudExamen.Concat(datoNetlab1).OrderByDescending(x => Convert.ToDateTime(x.fechaResultado)).ToList();
                }
                else
                {
                    solicitud.datosSolicitudExamen = datoNetlab1.OrderByDescending(x => Convert.ToDateTime(x.fechaResultado)).ToList();
                }
            }
            var listaCV = new List<DatosSolicitudExamen>();
            listaCV = solicitud.datosSolicitudExamen.Where(x => x.tipoExamenVih == 1).ToList();
            var listaCD4 = new DatosSolicitudExamen();
            listaCD4 = solicitud.datosSolicitudExamen.Where(x => x.tipoExamenVih == 2).FirstOrDefault();
            var listaPCR = new DatosSolicitudExamen();
            listaPCR = solicitud.datosSolicitudExamen.Where(x => x.tipoExamenVih == 3).FirstOrDefault();

            if (listaCV.Count > 1)
            {
                listaCV = listaCV.Take(2).ToList();
            }
            if (listaCD4 != null)
            {
                listaCV.Add(listaCD4);
            }
            if (listaPCR != null)
            {
                listaCV.Add(listaPCR);
            }
            solicitud.datosSolicitudExamen = listaCV;
            //if (Convert.ToDateTime(datoNetlab1.pFechaResultado) > Convert.ToDateTime(solicitud.pFechaResultado))
            //{
            //    solicitud.CodigoCV = datoNetlab1.CodigoCV;
            //    solicitud.pFechaResultado = datoNetlab1.pFechaResultado;
            //    solicitud.pResultado = datoNetlab1.pResultado;
            //    solicitud.tipoNetlab = 1;
            //}
            //if (Convert.ToDateTime(datoNetlab1.FechaResultadoCD4) > Convert.ToDateTime(solicitud.FechaResultadoCD4))
            //{
            //    solicitud.CodigoCD4 = datoNetlab1.CodigoCD4;
            //    solicitud.FechaResultadoCD4 = datoNetlab1.FechaResultadoCD4;
            //    solicitud.ResultadoCD4 = datoNetlab1.ResultadoCD4;
            //    solicitud.tipoNetlab = 1;
            //}
            solicitud.Establecimiento = new Establecimiento();
            solicitud.Establecimiento.IdEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento;
            solicitud.Establecimiento.Nombre = EstablecimientoSeleccionado.Nombre;
            solicitud.Solicitante = new OrdenSolicitante();
            solicitud.Solicitante.idSolicitante = Logueado.idUsuario;
            solicitud.Solicitante.Nombres = (Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno);
            solicitud.Solicitante.correo = Logueado.correo;
            solicitud.Solicitante.telefonoContacto = Logueado.telefono;
            solicitud.tipoSolicitud = tipoSolicitud;
            solicitud.validaDatos = pacienteBl.validaDatos();
            solicitud.validaDatosJson = JsonConvert.SerializeObject(solicitud.validaDatos);
            solicitud.datosSolicitudExamenJson = JsonConvert.SerializeObject(solicitud.datosSolicitudExamen);
            Session["solicitud"] = solicitud;
            return View(solicitud);
        }

        public ActionResult RegistroSolicitudGenotipificacion(string criterio, string drogasarray, string Gestante, string FechaInicioTar)
        {
            var drogasSeleccionadas = JsonConvert.DeserializeObject<List<DrogaGeno>>(drogasarray);
            SolicitudExamen solicitud = (SolicitudExamen)Session["solicitud"];
            if (!string.IsNullOrEmpty(Gestante))
            {
                solicitud.Gestante = Gestante;
            }
            Session["solicitud"] = null;
            solicitud.fechaSolicitud = DateTime.Now.ToString();
            try
            {
                if (solicitud != null)
                {
                    var ListaDrogas = solicitud.ListaDrogas;
                    //solicitud.drogas = new DrogaGeno();
                    solicitud.Criterio = Convert.ToInt16(criterio);
                    solicitud.page = 0;
                    solicitud.fechaInicioTar = FechaInicioTar;
                    PacienteBl pacientebl = new PacienteBl();
                    //for (int i = 0; i < ListaDrogas.Count; i++)
                    //{
                    //    solicitud.ListaDrogas[i].valor = getDroga[i].ToString();
                    //    solicitud.drogas.idDroga = ListaDrogas[i].idDroga;
                    //    solicitud.drogas.valor = getDroga[i].ToString();
                    //    paciente.RegistroSolicitudGenotipificacion(solicitud);
                    //}

                    ListaDrogas.ForEach(item =>
                    {
                        solicitud.drogas = new DrogaGeno
                        {
                            idDroga = item.idDroga,
                            valor = drogasSeleccionadas.Any(x => x.idDroga == item.idDroga) ? drogasSeleccionadas.First(x => x.idDroga == item.idDroga).valor : Model.Enums.ConsumoDroga.SinSeleccion
                        };

                        pacientebl.RegistroSolicitudGenotipificacion(solicitud);
                    });

                    foreach (var item in solicitud.ListaDrogas)
                    {
                        item.valor = drogasSeleccionadas.Any(x => x.idDroga == item.idDroga) ? drogasSeleccionadas.First(x => x.idDroga == item.idDroga).valor : Model.Enums.ConsumoDroga.SinSeleccion;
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

        public ActionResult RegistroSolicitudTropismo(string criterio, string CodigoOrden, string tipoSolicitud, string Gestante)
        {
            SolicitudExamen solicitud = (SolicitudExamen)Session["solicitud"];
            Session["solicitud"] = null;
            if (!string.IsNullOrEmpty(Gestante))
            {
                solicitud.Gestante = Gestante;
            }
            solicitud.fechaSolicitud = DateTime.Now.ToString();
            try
            {
                if (solicitud != null)
                {
                    PacienteBl paciente = new PacienteBl();
                    solicitud.Criterio = Convert.ToInt16(criterio);
                    solicitud.CodigoCD4 = CodigoOrden;
                    solicitud.tipoSolicitud = Convert.ToInt16(tipoSolicitud);
                    paciente.RegistroSolicitudTropismo(solicitud);
                    solicitud.page = 0;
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

        public ActionResult ImprimirSolicitudExamen(Guid idPaciente, Guid idExamen, int numeroSolicitud, string codigo)
        {
            string vista = "RegistroSolicitudTropismo";
            SolicitudExamen solicitud = new SolicitudExamen();
            var bl = new PacienteBl();
            string datos = bl.GetDatoSolicitudExamenVIH(idPaciente, idExamen, numeroSolicitud);
            string[] fila = datos.Split('$');
            string[] paciente = fila[0].Split('|');
            solicitud.Paciente = new Paciente();
            solicitud.Paciente.Nombres = paciente[0].ToString();
            solicitud.Paciente.NroDocumento = paciente[1].ToString();
            solicitud.Paciente.FechaNacimiento = Convert.ToDateTime(paciente[2]);
            solicitud.Paciente.edadAnios = Convert.ToInt32(paciente[3]);
            solicitud.Paciente.generoNombre = paciente[4].ToString();
            solicitud.Paciente.UbigeoActual = new Model.Ubigeo();
            solicitud.Paciente.UbigeoActual.Departamento = paciente[5].ToString();
            solicitud.Paciente.UbigeoActual.Provincia = paciente[6].ToString();
            solicitud.Paciente.UbigeoActual.Distrito = paciente[7].ToString();
            solicitud.Solicitante = new OrdenSolicitante();
            solicitud.Solicitante.Nombres = paciente[8].ToString();
            solicitud.Solicitante.correo = paciente[9].ToString();
            solicitud.Solicitante.telefonoContacto = paciente[10].ToString();
            solicitud.Establecimiento = new Establecimiento();
            solicitud.Establecimiento.Nombre = paciente[11].ToString();
            solicitud.numeroSolicitud = Convert.ToInt32(paciente[12]);
            solicitud.Criterio = Convert.ToInt32(paciente[13]);
            solicitud.tipoSolicitud = Convert.ToInt32(paciente[14]);
            solicitud.CodigoCV = paciente[15].ToString();
            //solicitud.Resultado = new ExamenResultadoDetalle();
            solicitud.pResultado = paciente[16].ToString();
            solicitud.pFechaResultado = paciente[17].ToString();
            solicitud.fechaSolicitud = paciente[18].ToString();
            solicitud.Gestante = paciente[19].ToString();
            solicitud.fechaInicioTar = paciente[20].ToString();
            solicitud.CodigoCD4 = solicitud.CodigoCV;
            solicitud.ResultadoCD4 = solicitud.pResultado;
            solicitud.FechaResultadoCD4 = solicitud.pFechaResultado;
            solicitud.codificacion = codigo;      
            solicitud.ListaDrogas = new List<DrogaGeno>();
            solicitud.page = 1;
            if (fila.Length > 2)
            {
                vista = "RegistroSolicitudGenotipificacion";
                for (int i = 1; i < fila.Length; i++)
                {
                    solicitud.drogas = new DrogaGeno();
                    string[] dr = fila[i].Split('|');
                    solicitud.drogas.idDroga = Convert.ToInt32(dr[0]);
                    solicitud.drogas.nombreDroga = dr[1].ToString();
                    solicitud.drogas.valor = (ConsumoDroga)Convert.ToInt32(dr[2]);
                    solicitud.ListaDrogas.Add(solicitud.drogas);
                }
            }
            
            return new ViewAsPdf(vista, solicitud)
            {
                FileName = "Solicitud N-" + solicitud.numeroSolicitud + '-' + solicitud.Paciente.NroDocumento + ".pdf",
                PageSize = Size.A4,
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(20, 20, 20, 20)//,
                //CustomSwitches = customSwitches
            };
        }

        public string ValidaResultadoVih(Guid idPaciente)
        {
            var bl = new PacienteBl();
            string valor = bl.ValidaResultadoVih(idPaciente);
            return valor;
        }

        public ActionResult ValidarSolicitudExamen(string fechaDesde, string fechaHasta)
        {
            if (string.IsNullOrEmpty(fechaDesde) || string.IsNullOrEmpty(fechaHasta))
            {
                return View();
            }
            var bl = new PacienteBl();
            DateTime _fechaDesde = Convert.ToDateTime(fechaDesde);
            DateTime _fechaHasta = Convert.ToDateTime(fechaHasta);
            var listaSolicitudes = bl.ListaSolicitudExamen(_fechaDesde, _fechaHasta);
            return View(listaSolicitudes);
        }

        public int ValidarSolicitudExamenMasivo(string[] listaSolicitud)
        {
            int resul = 0;
            string valor = "";
            string x = "";
            var bl = new PacienteBl();
            if (listaSolicitud.Length > 0)
            {
                x = string.Join(",", listaSolicitud);
                valor = bl.ValidarSolicitudExamenMasivo(x);
                resul = 1;
            }
            return resul;
        }

        //public ActionResult New(Boolean reniec)
        //{
        //    ListaBl listaBl = new ListaBl();
        //    //Obtiene lista de documentos
        //    List<SelectListItem> tipoDocumentoList = new List<SelectListItem>();
        //    foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoDocumento).ListaDetalle)
        //        tipoDocumentoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });

        //    ViewBag.tipoDocumentoList = tipoDocumentoList.Where(x=>x.Value != "7").ToList();

        //    List<SelectListItem> generoList = new List<SelectListItem>();
        //    foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
        //        generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
        //    ViewBag.generoList = generoList;

        //    List<SelectListItem> seguroList = new List<SelectListItem>();
        //    foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
        //        seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
        //    ViewBag.seguroList = seguroList;

        //    Paciente paciente = new Paciente();
        //    paciente.UbigeoActual = new Model.Ubigeo();
        //    paciente.UbigeoActual.Id = "      ";
        //    paciente.tipoSeguroSalud = null;
        //    paciente.EstadoReniec = reniec;
        //    return View("NuevoPaciente", paciente);
        //}
    }
}