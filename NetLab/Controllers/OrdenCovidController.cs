using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BusinessLayer;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using Model;
using NetLab.Models;
using NetLab.Models.Shared;
using Model.Temp;
using Newtonsoft.Json;
using DataLayer;
using BusinessLayer.Interfaces;
using Core.Dominio.Interfaces;
using Core.Dominio.Repositorios;

namespace NetLab.Controllers
{
    public class OrdenCovidController : ParentController
    {
        private IRepositorioOrdenCovid _repo;
        public OrdenCovidController(IRepositorioOrdenCovid repo)
        {
            _repo = repo;
        }
        public OrdenCovidController()
        {
            _repo = new RepositorioOrdenCovid();
        }
        public ActionResult RegistroRapidoCovid()
        {
            var listaBl = new ListaBl();
            var tipoDocumentoList = new List<SelectListItem>();

            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            //ViewBag.tipoDocumentoList = tipoDocumentoList;
            ITipoMuestraBl tipoMuestraBl = new TipoMuestraBl();

            List<SelectListItem> tipoMuestraListTmp = new List<SelectListItem>();

            foreach (TipoMuestra tipoMuestra in tipoMuestraBl.GetTiposMuestraByIdExamen(Guid.Parse("C5F591F3-C858-42CA-8CC8-32B42972F13B")))
                tipoMuestraListTmp.Add(new SelectListItem { Text = tipoMuestra.nombre, Value = Convert.ToString(tipoMuestra.idTipoMuestra) });
            ViewBag.TipoMuestra = tipoMuestraListTmp;

            var prerecepcion = new MuestraPreRecepcion();
            prerecepcion.tipoDocumentoList = tipoDocumentoList;

            List<SelectListItem> generoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.generoList = generoList;

            List<SelectListItem> seguroList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
                seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.seguroList = seguroList;

            prerecepcion.UbigeoActual = new Model.Ubigeo();
            prerecepcion.UbigeoActual.Id = "      ";

            var pacienteDal = new PacienteDal();
            prerecepcion.EstadoReniec = pacienteDal.EstadoReniec();

            return View("CovidRespuestaRapida", prerecepcion);
        }
        // GET: OrdenCovid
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

            //ViewBag.tipoDocumentoList = tipoDocumentoList;
            ITipoMuestraBl tipoMuestraBl = new TipoMuestraBl();

            List<SelectListItem> tipoMuestraListTmp = new List<SelectListItem>();

            //foreach (TipoMuestra tipoMuestra in tipoMuestraBl.GetTiposMuestraByIdExamen(Guid.Parse("C5F591F3-C858-42CA-8CC8-32B42972F13B")).Where(x => x.idTipoMuestra == 217).ToList()))
            //    tipoMuestraListTmp.Add(new SelectListItem { Text = tipoMuestra.nombre, Value = Convert.ToString(tipoMuestra.idTipoMuestra) });
            //ViewBag.TipoMuestra = tipoMuestraListTmp;

            var prerecepcion = new MuestraPreRecepcion();
            prerecepcion.tipoDocumentoList = tipoDocumentoList;

            List<SelectListItem> generoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.generoList = generoList;

            List<SelectListItem> seguroList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
                seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.seguroList = seguroList;

            prerecepcion.UbigeoActual = new Model.Ubigeo();
            prerecepcion.UbigeoActual.Id = "      ";

            var pacienteDal = new PacienteDal();
            prerecepcion.EstadoReniec = pacienteDal.EstadoReniec();
            return View(prerecepcion);
        }
        public JsonResult ValidarPersona(int tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombres, int reniec)
        //public string ValidarPersona(int tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombres, int reniec)
        {
            var pacienteBl = new PacienteBl();
            var paciente = new Paciente();
            int res = 0;
            paciente.NroDocumento = nroDocumento;
            List<Paciente> pacienteList = pacienteBl.GetPacientesByTipoNroDocumento(tipoDocumento, paciente.NroDocumento);
            if (!pacienteList.Any())
            {
                paciente.TipoDocumento = tipoDocumento;
                paciente.ApellidoPaterno = apellidoPaterno;
                paciente.ApellidoMaterno = apellidoMaterno;
                paciente.Nombres = nombres;

                if (paciente.TipoDocumento == 1 && reniec == 1)
                {
                    var reniecPaciente = pacienteBl.getReniec(paciente, "OrdenCovid/ValidarPersona");
                    if (reniecPaciente != null)//si existe en reniec
                    {
                        reniecPaciente.IdUsuarioRegistro = Logueado.idUsuario;
                        reniecPaciente.TipoDocumento = 1;
                        reniecPaciente.UbigeoActual = new Model.Ubigeo { Id = reniecPaciente.UbigeoReniec.Id };
                        reniecPaciente.IdPaciente = pacienteBl.InsertPaciente(reniecPaciente);
                        paciente = pacienteBl.getPacienteById(reniecPaciente.IdPaciente);
                        res = 1;
                    }
                }
            }
            else
            {
                paciente = pacienteBl.getPacienteById(pacienteList.FirstOrDefault().IdPaciente);
                res = 1;
            }
            var pacienteCovid = new PacienteCovid();
            if (res == 1)
            {
                pacienteCovid.IdPaciente = paciente.IdPaciente;
                pacienteCovid.ApellidoMaterno = paciente.ApellidoMaterno;
                pacienteCovid.ApellidoPaterno = paciente.ApellidoPaterno;
                pacienteCovid.Nombres = paciente.Nombres;
                pacienteCovid.FechaNacimiento = paciente.FechaNacimiento.Value.ToString("yyyy-MM-dd");
                pacienteCovid.UbigeoReniec = paciente.UbigeoReniec;
                pacienteCovid.Celular1 = String.IsNullOrWhiteSpace(paciente.Celular1) ? String.IsNullOrWhiteSpace(paciente.Celular2) ? "" : paciente.Celular2 : paciente.Celular1;
                pacienteCovid.DireccionReniec = paciente.DireccionReniec;
                pacienteCovid.tipoSeguro = paciente.tipoSeguro;
                pacienteCovid.generoNombre = paciente.generoNombre;
                pacienteCovid.Genero = paciente.Genero;
                pacienteCovid.tipoDocumentoNombre = paciente.tipoDocumentoNombre;
                pacienteCovid.otroSeguroSalud = paciente.otroSeguroSalud;
                pacienteCovid.idPais = paciente.idPais;
                pacienteCovid.NombrePais = paciente.NombrePais;
                pacienteCovid.cola = _repo.ExistePacienteColaEnEspera(paciente.IdPaciente);
            }
            //IEnumerable<Paciente> c = (IEnumerable<Paciente>)pacienteCovid;

            //var vReturn = String.Join(",", c.Select(x => x));
            return Json(pacienteCovid, JsonRequestBehavior.AllowGet);
            //return vReturn;
        }
        public string save(int idTipoMuestra, Guid idPaciente, string codificacion, string nroOficio, int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRom, string fechaIniSintomas, string fechaMuestra, string observacion, string Departamento, string Provincia, string Distrito, string nombres, string ApellidoPaterno, string ApellidoMaterno, string direccion, string idPais, string nroDocumento, string tipoDocumento, string seguro, string otroseguro, string celular, string fechaNacimiento, string genero, string fechasolicitud, string PersonalSalud, string ContactoCovid,
            string Tos, string MalGeneral, string Cefalea, string DolorPecho, string DolorGarganta, string DificultadResp, string IrritConfusion, string DolorArticular, string CongNasal, string DolorMuscular, string NauseasVomito, string Diarrea, string DolorAbdominal, string fiebre, string Solicitante, string lugarMuestra
            )
        {
            string valor = "";
            try
            {
                var paciente = new Paciente();
                if (idPaciente == Guid.Empty)
                {
                    paciente.Nombres = nombres;
                    paciente.ApellidoMaterno = ApellidoMaterno;
                    paciente.ApellidoPaterno = ApellidoPaterno;
                    paciente.UbigeoActual = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                    paciente.UbigeoReniec = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                    paciente.DireccionActual = direccion;
                    paciente.DireccionReniec = direccion;
                    paciente.idPais = int.Parse(idPais);
                    paciente.TipoDocumento = int.Parse(tipoDocumento);
                    paciente.FechaNacimiento = DateTime.Parse(fechaNacimiento);
                    paciente.tipoSeguroSalud = int.Parse(seguro);
                    paciente.otroSeguroSalud = otroseguro;
                    paciente.Celular1 = celular;
                    paciente.NroDocumento = nroDocumento;
                    paciente.Genero = int.Parse(genero);
                    paciente.IdUsuarioRegistro = int.Parse(Logueado.idUsuario.ToString());
                    idPaciente = new PacienteBl().InsertPaciente(paciente);
                    //
                }
                else
                {
                    paciente.IdPaciente = idPaciente;
                    if (!string.IsNullOrWhiteSpace(Departamento) && !string.IsNullOrWhiteSpace(Provincia) && !string.IsNullOrWhiteSpace(Distrito) && !string.IsNullOrWhiteSpace(direccion))
                    {
                        paciente.UbigeoActual = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                        paciente.DireccionActual = direccion;
                    }
                    paciente.idPais = int.Parse(idPais);
                    paciente.tipoSeguroSalud = string.IsNullOrWhiteSpace(seguro) ? 0 : int.Parse(seguro.ToString());
                    paciente.otroSeguroSalud = otroseguro;
                    paciente.Celular1 = celular;

                    new PacienteBl().UpdatePacienteCovid(paciente);

                }
                valor = new TempOrdenBl().InsertPreRecepcion(idTipoMuestra, idPaciente, codificacion, Logueado.idUsuario, nroOficio, observacion, EstablecimientoSeleccionado.IdEstablecimiento,
                    idEstablecimientoOrigen, fechaRecepcionRom, fechaIniSintomas, fechaMuestra, fechasolicitud, PersonalSalud, ContactoCovid, Tos, MalGeneral, Cefalea, DolorPecho, DolorGarganta, DificultadResp, IrritConfusion, DolorArticular, CongNasal, DolorMuscular, NauseasVomito, Diarrea, DolorAbdominal, fiebre, Solicitante, lugarMuestra);
            }
            catch (Exception ex)
            {
                valor = ex.Message;
            }
            return valor;
        }
        public string saveCovidINS(int idTipoMuestra, Guid idPaciente, string codificacion, string nroOficio, int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRom, string fechaIniSintomas, string fechaMuestra, string observacion, string Departamento, string Provincia, string Distrito, string nombres, string ApellidoPaterno, string ApellidoMaterno, string direccion, string idPais, string nroDocumento, string tipoDocumento, string seguro, string otroseguro, string celular, string fechaNacimiento, string genero, string fechasolicitud)
        {
            string valor = "";
            try
            {
                var paciente = new Paciente();
                if (idPaciente == Guid.Empty)
                {
                    paciente.Nombres = nombres;
                    paciente.ApellidoMaterno = ApellidoMaterno;
                    paciente.ApellidoPaterno = ApellidoPaterno;
                    paciente.UbigeoActual = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                    paciente.UbigeoReniec = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                    paciente.DireccionActual = direccion;
                    paciente.DireccionReniec = direccion;
                    paciente.idPais = int.Parse(idPais);
                    paciente.TipoDocumento = int.Parse(tipoDocumento);
                    paciente.FechaNacimiento = DateTime.Parse(fechaNacimiento);
                    paciente.tipoSeguroSalud = int.Parse(seguro);
                    paciente.otroSeguroSalud = otroseguro;
                    paciente.Celular1 = celular;
                    paciente.NroDocumento = nroDocumento;
                    paciente.Genero = int.Parse(genero);

                    idPaciente = new PacienteBl().InsertPaciente(paciente);
                    //
                }
                else
                {
                    paciente.IdPaciente = idPaciente;
                    if (!string.IsNullOrWhiteSpace(Departamento) && !string.IsNullOrWhiteSpace(Provincia) && !string.IsNullOrWhiteSpace(Distrito) && !string.IsNullOrWhiteSpace(direccion))
                    {
                        paciente.UbigeoActual = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                        paciente.DireccionActual = direccion;
                    }
                    paciente.idPais = int.Parse(idPais);
                    paciente.tipoSeguroSalud = string.IsNullOrWhiteSpace(seguro) ? -1 : int.Parse(seguro.ToString());
                    paciente.otroSeguroSalud = otroseguro;
                    paciente.Celular1 = celular;

                    new PacienteBl().UpdatePacienteCovid(paciente);

                }
                valor = new TempOrdenBl().InsertPreRecepcion(idTipoMuestra, idPaciente, codificacion, Logueado.idUsuario, nroOficio, observacion, idEstablecimientoEnvio, idEstablecimientoOrigen, fechaRecepcionRom, fechaIniSintomas, fechaMuestra, fechasolicitud);
            }
            catch (Exception ex)
            {
                valor = ex.Message;
            }
            return valor;
        }
        public ActionResult DengueRespuestaRapida()
        {
            var listaBl = new ListaBl();
            var tipoDocumentoList = new List<SelectListItem>();

            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            //ViewBag.tipoDocumentoList = tipoDocumentoList;
            ITipoMuestraBl tipoMuestraBl = new TipoMuestraBl();

            List<SelectListItem> tipoMuestraListTmp = new List<SelectListItem>();

            //foreach (TipoMuestra tipoMuestra in tipoMuestraBl.GetTiposMuestraByIdExamen(Guid.Parse("C5F591F3-C858-42CA-8CC8-32B42972F13B")).Where(x => x.idTipoMuestra == 217).ToList()))
            //    tipoMuestraListTmp.Add(new SelectListItem { Text = tipoMuestra.nombre, Value = Convert.ToString(tipoMuestra.idTipoMuestra) });
            //ViewBag.TipoMuestra = tipoMuestraListTmp;

            var prerecepcion = new MuestraPreRecepcion();
            prerecepcion.tipoDocumentoList = tipoDocumentoList;

            List<SelectListItem> generoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.generoList = generoList;

            List<SelectListItem> seguroList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
                seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.seguroList = seguroList;

            prerecepcion.UbigeoActual = new Model.Ubigeo();
            prerecepcion.UbigeoActual.Id = "      ";

            var pacienteDal = new PacienteDal();
            prerecepcion.EstadoReniec = pacienteDal.EstadoReniec();
            return View("DengueRespuestaRapida", prerecepcion);
        }
        public string SaveDengue(int idTipoMuestra, Guid idPaciente, string codificacion, string nroOficio, int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRom, 
                string fechaIniSintomas, string fechaMuestra, string observacion, string Departamento, string Provincia, string Distrito, string nombres, string ApellidoPaterno, string ApellidoMaterno,
                string direccion, string idPais, string nroDocumento, string tipoDocumento, string seguro, string otroseguro, string celular, string fechaNacimiento, string genero, string fechasolicitud, 
                string Gestante, 
                string EdadGestacional, 
                string EpisodioAnterior, 
                string fechaEpisodioAnterior, 
                string VacunaAntimalarica, 
                string FechaVacuna, 
                string Temperatura, 
                string Conjuntivitis,
                string Vomitos, string cefalea, string DolorLumbar, string DolorOcular, string DolorArticular, string ArtralgiaPies, string ArtralgiaManos, string Nauseas, string Mialgias, 
                string Hospitalizado, string Referido, string Fallecido, string Solicitante, string lugarMuestra)
        {
            string valor = "";
            try
            {
                var paciente = new Paciente();
                if (idPaciente == Guid.Empty)
                {
                    paciente.Nombres = nombres;
                    paciente.ApellidoMaterno = ApellidoMaterno;
                    paciente.ApellidoPaterno = ApellidoPaterno;
                    paciente.UbigeoActual = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                    paciente.UbigeoReniec = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                    paciente.DireccionActual = direccion;
                    paciente.DireccionReniec = direccion;
                    paciente.idPais = int.Parse(idPais);
                    paciente.TipoDocumento = int.Parse(tipoDocumento);
                    paciente.FechaNacimiento = DateTime.Parse(fechaNacimiento);
                    paciente.tipoSeguroSalud = int.Parse(seguro);
                    paciente.otroSeguroSalud = otroseguro;
                    paciente.Celular1 = celular;
                    paciente.NroDocumento = nroDocumento;
                    paciente.Genero = int.Parse(genero);
                    paciente.IdUsuarioRegistro = int.Parse(Logueado.idUsuario.ToString());
                    idPaciente = new PacienteBl().InsertPaciente(paciente);
                    //
                }
                else
                {
                    paciente.IdPaciente = idPaciente;
                    if (!string.IsNullOrWhiteSpace(Departamento) && !string.IsNullOrWhiteSpace(Provincia) && !string.IsNullOrWhiteSpace(Distrito) && !string.IsNullOrWhiteSpace(direccion))
                    {
                        paciente.UbigeoActual = new Model.Ubigeo() { Departamento = Departamento, Provincia = Provincia, Distrito = Distrito };
                        paciente.DireccionActual = direccion;
                    }
                    paciente.idPais = int.Parse(idPais);
                    paciente.tipoSeguroSalud = string.IsNullOrWhiteSpace(seguro) ? 0 : int.Parse(seguro.ToString());
                    paciente.otroSeguroSalud = otroseguro;
                    paciente.Celular1 = celular;

                    new PacienteBl().UpdatePacienteCovid(paciente);

                }
                valor = new TempOrdenBl().InsertPreRecepcionDengue(6, idPaciente, codificacion, int.Parse(Logueado.idUsuario.ToString()), nroOficio, observacion,
                EstablecimientoSeleccionado.IdEstablecimiento
                , idEstablecimientoOrigen, fechaRecepcionRom, fechaIniSintomas, fechaMuestra, fechasolicitud,
                 Gestante, EdadGestacional, EpisodioAnterior, fechaEpisodioAnterior, VacunaAntimalarica, FechaVacuna, Temperatura,
                 Conjuntivitis,
                 Vomitos, DolorOcular, cefalea, DolorLumbar, DolorArticular, Nauseas, ArtralgiaPies, ArtralgiaManos,
                 Hospitalizado, Referido, Fallecido,
                 Solicitante, lugarMuestra, Mialgias);
            }
            catch (Exception ex)
            {
                valor = ex.Message;
            }
            return valor;
        }
    }
}