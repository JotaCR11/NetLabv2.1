using System;
using System.Collections.Generic;
using System.Globalization;
using System.Web.Mvc;
using BusinessLayer;
using Model;
using PagedList;
using BusinessLayer.Compartido;
using System.Linq;
using System.Web.WebPages;
using BusinessLayer.Compartido.Enums;
using Ubigeo = Model.Ubigeo;
using DataLayer;
using System.Configuration;
using NetLab.Extensions.Request;


namespace NetLab.Controllers
{
    public class PacienteController : ParentController
    {
        /// <summary>
        /// Descripción: Controlador para la busqueda de pacientes.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.   
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="page"></param>
        /// <param name="tipoDocumento"></param>
        /// <param name="nroDocumento"></param>
        /// <returns></returns>
        [HttpGet]
        public ActionResult SearchRecepcion(int? page, int? tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno, string mensajeregistro = "")
        {
            var usuarioBl = new UsuarioBl();
            if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 1))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "Paciente-1-SearchRecepcion");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower() == Request.Url.AbsolutePath.ToLower()))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "Paciente-1-SearchRecepcion-SessionPermisos");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            var fichaDal = new PacienteDal();
            var ficha = fichaDal.EstadoDescargaFicha();
            if (!ficha)
            {
                Session["orden2"] = null;
            }

            ViewBag.RegistroOrdenRecepcion = 1;
            var actionResult = Busqueda(page, tipoDocumento, nroDocumento, apellidoPaterno, apellidoMaterno);

            if (TempData["shortMessage"] != null)
            {
                ViewBag.textoRegistro = TempData["shortMessage"].ToString();
            }

            if (!string.IsNullOrWhiteSpace(mensajeregistro)) ViewBag.textoRegistro = mensajeregistro;

            //PRUEBAS - Mostrar nueva creacion orden
            var prod = GetSetting<bool>("useConnectionProd");
            var permitirTodos = GetSetting<bool>("permitirTodos");
            var ids = prod ? GetSetting<string>("usuariosProd") : GetSetting<string>("usuariosDev");
            //List<int> crearNuevaOrden = new List<int>(new int[] { 72, 190, 1143 });
            List<int> crearNuevaOrden = ids.Split(',').Select(Int32.Parse).ToList();
            ViewBag.CrearNuevaOrden = permitirTodos || (!permitirTodos && crearNuevaOrden.Any(x => x == Logueado.idUsuario));
            ViewBag.MostrarPlantillas = true;
            ViewBag.ficha = (ficha) ? "1" : "0";
            ViewBag.MostrarNuevaOrdenTB = EstablecimientoSeleccionado.IdEstablecimiento == 991;
            return actionResult;
        }
        /// <summary>
        /// Descripción: Controlador para la presentacion de la busqueda de pacientes.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="page"></param>
        /// <param name="tipoDocumento"></param>
        /// <param name="nroDocumento"></param> 
        /// <param name="tipoDocumento"></param>
        /// <param name="nroDocumento"></param>
        /// <returns></returns>
        [HttpGet]
        public ActionResult Index(int? page, int? tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno)
        {
            var usuarioBl = new UsuarioBl();
            if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 1))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "Paciente-1-Index");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            var permisos = (List<Menu>)Session["menuData"];
            if (!permisos.SelectMany(s => s.hijos).Any(x => x.URL.ToLower().Contains("paciente/index")) && !permisos.SelectMany(s => s.hijos).Any(x => x.URL.ToLower().Contains("paciente/searchrecepcion")))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "Paciente-1-Index-SessionPermisos");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            var fichaDal = new PacienteDal();
            var ficha = fichaDal.EstadoDescargaFicha();
            if (!ficha)
            {
                Session["orden2"] = null;
            }

            if (Session["RegistroOrdenRecepcion"] != null)
            {
                ViewBag.RegistroOrdenRecepcion = Session["RegistroOrdenRecepcion"];
            }
            else
            {
                ViewBag.RegistroOrdenRecepcion = 0;
            }

            //PRUEBAS - Mostrar nueva creacion orden
            var prod = GetSetting<bool>("useConnectionProd");
            var permitirTodos = GetSetting<bool>("permitirTodos");
            var ids = prod ? GetSetting<string>("usuariosProd") : GetSetting<string>("usuariosDev");
            //List<int> crearNuevaOrden = new List<int>(new int[] { 72, 190, 1143 });
            List<int> crearNuevaOrden = ids.Split(',').Select(Int32.Parse).ToList();
            ViewBag.CrearNuevaOrden = permitirTodos || (!permitirTodos && crearNuevaOrden.Any(x => x == Logueado.idUsuario));

            Session.Remove("RegistroOrdenRecepcion");
            var actionResult = Busqueda(page, tipoDocumento, nroDocumento, apellidoPaterno, apellidoMaterno);

            if (TempData["shortMessage"] != null)
            {
                ViewBag.textoRegistro = TempData["shortMessage"].ToString();
            }

            ViewBag.MostrarPlantillas = false;
            ViewBag.ficha = (ficha) ? "1" : "0";
            ViewBag.MostrarNuevaOrdenTB = false;
            return actionResult;
        }
        /// <summary>
        /// Descripción: Controlador para la presentacion de la busqueda del historial clinico de un paciente.
        /// Author: Juan Muga.
        /// Fecha Creacion: 11/10/2017
        /// Fecha Modificación:
        /// Modificación: 
        /// </summary>
        /// <param name="NroDocumento"></param>
        /// <returns></returns>
        public ActionResult ShowHistoriaClinicaPaciente(int? page, string NroDocumento, int? tipo)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.GetDatosPacienteByNroDocumento(NroDocumento, Logueado.idUsuario);
            var pageNumber = page ?? 1;
            var tipoPage = (tipo != 1) ? 0 : tipo;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return PartialView("_Busqueda", pageOfPacientes);
        }
        /// <summary>
        /// Descripción: Controlador para la realizacion de la busqueda de los
        /// pacientes en la bd local y por medio del servicio web de la reniec.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="page"></param>
        /// <param name="tipoDocumento"></param>
        /// <param name="nroDocumento"></param>
        /// <returns></returns>
        private ActionResult Busqueda(int? page, int? tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno)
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

            //if (nroDocumento.IsEmpty()) return View("Index");

            var pageNumber = page ?? 1;
            var tipoDocumentoCriteria = tipoDocumento ?? -1;
            var nroDocumentoCriteria = nroDocumento ?? string.Empty;
            //Juan Muga
            var apePaternoCriteria = apellidoPaterno;
            var apeMaternoCriteria = apellidoMaterno;
            //Fin
            const int numRegPorPagima = 10;
            bool bReniec = false;

            var pacienteBl = new PacienteBl();
            var paciente = new Paciente();
            var pacienteDal = new PacienteDal();
            Boolean reniec = pacienteDal.EstadoReniec();
            paciente.EstadoReniec = true;// reniec;

            //Juan Muga
            //var pacienteList = pacienteBl.getPacientes(pageNumber, numRegPorPagima, tipoDocumentoCriteria, nroDocumentoCriteria);
            var pacienteList = pacienteBl.getPacientes(pageNumber, numRegPorPagima, tipoDocumentoCriteria, nroDocumentoCriteria, apePaternoCriteria, apeMaternoCriteria, Logueado.idUsuario);
            //Fin

            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);

            //if (pacienteList.Count == 0 && !nroDocumentoCriteria.Equals(string.Empty) )
            if (pacienteList.Count == 0)
            {
                if (reniec)
                {
                    var seguroList = new List<SelectListItem>();

                    foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoSeguroSalud).ListaDetalle)
                        seguroList.Add(new SelectListItem
                        {
                            Text = itemDetalle.Glosa,
                            Value = Convert.ToString(itemDetalle.IdDetalleLista)
                        });

                    ViewBag.seguroList = seguroList;

                    //Si no se obtienen pacientes se busca en Reniec siempre y cuando sea DNI
                    if (tipoDocumentoCriteria == 1 && nroDocumentoCriteria.Trim().Length == 8)
                    {
                        paciente.NroDocumento = nroDocumentoCriteria;
                        paciente.IdUsuarioRegistro = Logueado.idUsuario;
                        paciente = pacienteBl.getReniec(paciente, "PacienteController/Busqueda");
                        if (paciente != null)
                        {
                            if (string.IsNullOrWhiteSpace(paciente.comentario))
                            {
                                //paciente.IdPaciente = Guid.Parse("d6e2684a-e6f4-49cf-ba2d-6a3c1993690e");
                                //Si paciente es distinto de null entonces se encontro en RENIEC
                                //Si se encontro en RENIEC le ponemos estatus 1 y no se pueden editar los datos de RENIEC
                                paciente = pacienteBl.getPacienteById(paciente.IdPaciente);
                                ViewBag.TipoDocumento = listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle.Where(x => x.IdDetalleLista == tipoDocumentoCriteria).First().Glosa;
                                ViewBag.Genero = listaBl.GetListaByOpcion(OpcionLista.GeneroPersona).ListaDetalle.Where(x => x.IdDetalleLista == paciente.Genero).First().Glosa;

                                paciente.UbigeoActual = new Ubigeo { Id = "      " };
                                paciente.estatus = 1;
                                paciente.TipoDocumento = Convert.ToInt32(tipoDocumentoCriteria);
                                paciente.Estado = 0;

                                bReniec = paciente.reniec;

                                return RedirectToAction("Edit", new
                                {
                                    idPaciente = paciente.IdPaciente.ToString(),
                                    RegistroOrdenRecepcion = EstablecimientoSeleccionado.IdEstablecimiento == 991 ? 1 : 0
                                });
                            }
                        }
                    }
                }
            }

            pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.tipoDocumento = tipoDocumento;
            ViewBag.nroDocumento = nroDocumento;
            ViewBag.notFound = "";

            //if (pacienteList.Count != 0 || nroDocumentoCriteria.IsEmpty()) return View("Index", pageOfPacientes);
            if (pacienteList.Count != 0) return View("Index", pageOfPacientes);

            ViewBag.notFound = paciente.comentario;

            if (tipoDocumento == 1)
                //ViewBag.notFound =
                //    "No se encontraron resultados y el servicio de RENIEC no responde en estos momentos, por favor revise el número de documento, si es válido puede crear un nuevo Paciente haciendo clic en el botón Nuevo.";
                ViewBag.notFound = paciente.comentario;

            ViewBag.reniec = paciente.reniec;
            return View("Index", pageOfPacientes);
        }

        /// <summary>
        /// Descripción: Controlador para validar los datos del paciente con el web service de la reniec.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="page"></param>
        /// <param name="fechaDesde"></param>
        /// <param name="fechaHasta"></param>
        /// <returns></returns>
        [HttpGet]
        public ActionResult ListaValidar(int? page, string fechaDesde, string fechaHasta)
        {
            ListaBl listaBl = new ListaBl();
            //Obtiene lista de documentos
            //Inicio
            //Se comentó codigo no necesario
            //List<SelectListItem> tipoDocumentoList = new List<SelectListItem>();
            //foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoDocumento).ListaDetalle)
            //    tipoDocumentoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            //ViewBag.tipoDocumentoList = tipoDocumentoList;
            //Fin

            var pageNumber = page ?? 1;

            DateTime dateFrom = DateTime.Now.AddDays(-1);
            DateTime dateTo = DateTime.Now;

            if (fechaDesde == null || fechaHasta == null || fechaDesde.Equals("") || fechaHasta.Equals(""))
            {
                fechaDesde = dateFrom.ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                fechaHasta = dateTo.ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
            }

            dateFrom = DateTime.ParseExact(fechaDesde, "dd/MM/yyyy", CultureInfo.InvariantCulture);
            dateTo = DateTime.ParseExact(fechaHasta, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            var numRegPorPagima = 10;

            var pacienteBl = new PacienteBl();

            var pacienteList = new List<Paciente>();
            pacienteList = pacienteBl.getPacientesSinValidar(pageNumber, numRegPorPagima, dateFrom, dateTo);

            var pageOfExamenes = pacienteList.ToPagedList(pageNumber, GetSetting<int>(PageSize));
            ViewBag.fechaDesde = fechaDesde;
            ViewBag.fechaHasta = fechaHasta;
            ViewBag.RegistroOrdenRecepcion = 0;
            ViewBag.SourceIsListaValidar = 1;
            return View(pageOfExamenes);
        }

        /// <summary>
        /// Descripción: Controlador para validar los input de cada campo por base de datos en el mantenedor del paciente.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idPaciente"></param>
        /// <param name="NroDocumento"></param>
        /// <returns></returns>
        public ActionResult Validar(Guid idPaciente, string NroDocumento)
        {
            Paciente paciente = new Paciente();
            paciente.IdPaciente = idPaciente;
            paciente.NroDocumento = NroDocumento;
            paciente.IdUsuarioEdicion = ((Usuario)Session["UsuarioLogin"]).idUsuario;
            PacienteBl pacienteBl = new PacienteBl();
            paciente = pacienteBl.ValidarDatosPaciente(paciente);
            return PartialView("Validar", paciente);
        }

        /// <summary>
        /// Descripción: Controlador para incializar los input de cada campo en el mantenedor del paciente.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="RegistroOrdenRecepcion"></param>
        /// <returns></returns>
        [HttpGet]
        public ActionResult New(int RegistroOrdenRecepcion, Boolean reniec)
        {
            ListaBl listaBl = new ListaBl();
            //Obtiene lista de documentos
            List<SelectListItem> tipoDocumentoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.tipoDocumentoList = tipoDocumentoList;

            List<SelectListItem> generoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.generoList = generoList;

            List<SelectListItem> seguroList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
                seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.seguroList = seguroList;

            Paciente paciente = new Paciente();
            paciente.UbigeoActual = new Ubigeo();
            paciente.UbigeoActual.Id = "      ";
            paciente.tipoSeguroSalud = null;
            paciente.EstadoReniec = reniec;
            ViewBag.RegistroOrdenRecepcion = RegistroOrdenRecepcion;

            ViewBag.notFound = "";
            return View(paciente);
        }

        /// <summary>
        /// Descripción: Controlador para cargar los input de cada campo y editar la informacion del paciente.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idPaciente"></param>
        /// <param name="RegistroOrdenRecepcion"></param>
        /// <param name="SourceIsListaValidar"></param>
        /// <returns></returns>
        [HttpGet]
        public ActionResult Edit(String idPaciente, int RegistroOrdenRecepcion, int SourceIsListaValidar = 0)
        {
            ViewBag.RegistroOrdenRecepcion = RegistroOrdenRecepcion;

            PacienteBl pacienteBl = new PacienteBl();
            Paciente paciente = pacienteBl.getPacienteById(Guid.Parse(idPaciente));

            ListaBl listaBl = new ListaBl();
            //Obtiene lista de documentos
            List<SelectListItem> tipoDocumentoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.tipoDocumentoList = tipoDocumentoList;


            List<SelectListItem> generoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.generoList = generoList;


            List<SelectListItem> seguroList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
                seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.seguroList = seguroList;

            //estatus 0 SIN VALIDAR RENIEC, 1 VALIDADO CON RENIEC
            //if (paciente.estatus != 0)
            //{
            ViewBag.TipoDocumento = listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoDocumento).ListaDetalle.Where(x => x.IdDetalleLista == paciente.TipoDocumento).First().Glosa;
            ViewBag.Genero = listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle.Where(x => x.IdDetalleLista == paciente.Genero).First().Glosa;
            //}

            ViewBag.SourceIsListaValidar = SourceIsListaValidar;

            return View("New", paciente);
        }

        ///Descripción: Recibe los datos del paciente del jquery New.js para utilizarlo en el ActionResult New.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 08/06/2018
        public void GetApellidos(String ApellidoPaterno, String ApellidoMaterno)
        {
            var t = new Paciente()
            {
                ApellidoPaterno = ApellidoPaterno,
                ApellidoMaterno = ApellidoMaterno
            };
            Session["GetApellidos"] = t;
        }

        /// <summary>
        /// Descripción: Controlador para Registrar los input de cada campo en el mantenedor del paciente.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="paciente"></param>
        /// <param name="ActualDepartamento"></param>
        /// <param name="ActualProvincia"></param>
        /// <param name="ActualDistrito"></param>
        /// <param name="chckDireccionActual"></param>
        /// <param name="RegistroOrdenRecepcion"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult New(Paciente paciente, String ActualDepartamento, String ActualProvincia, String ActualDistrito, String chckDireccionActual, int RegistroOrdenRecepcion, String chkSinDatosTutor)
        {
            //if (paciente.ApellidoPaterno == null && paciente.ApellidoMaterno == null)
            //{
            //    paciente.ApellidoPaterno = ((Paciente)Session["GetApellidos"]).ApellidoPaterno;
            //    paciente.ApellidoMaterno = ((Paciente)Session["GetApellidos"]).ApellidoMaterno;
            //}
            //Session.Remove("GetApellidos");
            ViewBag.RegistroOrdenRecepcion = RegistroOrdenRecepcion;

            PacienteBl pacienteBl = new PacienteBl();
            List<Paciente> pacienteList = pacienteBl.GetPacientesByTipoNroDocumento(paciente.TipoDocumento.Value, paciente.NroDocumento);
            if (chkSinDatosTutor != null) paciente.mcaDatoTutor = 1;
            //Si Reniec es distinto de null entonces se valida si es necesario 
            //los datos de direccion actual
            if (paciente.UbigeoReniec != null)
            {
                if (chckDireccionActual != null)
                {
                    ActualDepartamento = paciente.UbigeoReniec.Id.Substring(0, 2);
                    ActualProvincia = paciente.UbigeoReniec.Id.Substring(2, 2);
                    ActualDistrito = paciente.UbigeoReniec.Id.Substring(4, 2);
                    paciente.DireccionActual = paciente.DireccionReniec;
                }

            }
            paciente.UbigeoActual = new Ubigeo();
            paciente.UbigeoActual.Id = "      ";
            bool valido = validarPaciente(paciente, pacienteList, ActualDepartamento, ActualProvincia, ActualDistrito);

            if (!valido)
            {
                return View("New", paciente);
            }

            Ubigeo ubigeoActual = new Ubigeo();
            ubigeoActual.Id = ActualDepartamento + ActualProvincia + ActualDistrito;

            //if (paciente.estatus == 0)
            if (paciente.UbigeoReniec == null)
            {
                paciente.UbigeoReniec = ubigeoActual;
            }
            paciente.UbigeoActual = ubigeoActual;
            paciente.IdUsuarioRegistro = Logueado.idUsuario;

            if (paciente.TipoDocumento == 1 && paciente.reniec)
            {
                paciente = pacienteBl.getReniec(paciente, "PacienteController/New", false);
                paciente.idPais = 89;
            }
            ViewBag.MostrarNuevaOrdenTB = EstablecimientoSeleccionado.IdEstablecimiento == 991;

            paciente.IdUsuarioEdicion = ((Usuario)Session["UsuarioLogin"]).idUsuario;

            pacienteBl.ActualizarPaciente(paciente);


            paciente.IdPaciente = pacienteBl.InsertPaciente(paciente);

            // La lista de pacientes consultará al CDC por este paciente recién registrado
            TempData["PacienteNuevoCdc"] = new[]
            {
                paciente.IdPaciente.ToString(), paciente.TipoDocumento.ToString(), paciente.NroDocumento
            };

            Session["RegistroOrdenRecepcion"] = RegistroOrdenRecepcion;

            return RedirectToAction("Index", new { nroDocumento = paciente.NroDocumento, tipoDocumento = paciente.TipoDocumento });
            //return RedirectToAction("New", "Orden", new { idPaciente = paciente.IdPaciente, NroDocumento = paciente.NroDocumento, Nombre = paciente.Nombres + " " + paciente.ApellidoPaterno + " " + paciente.ApellidoMaterno, tipoRegistro = RegistroOrdenRecepcion });

        }

        /// <summary>
        /// Descripción: Controlador para ejecutar los cambios ingresado del paciente.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="paciente"></param>
        /// <param name="ActualDepartamento"></param>
        /// <param name="ActualProvincia"></param>
        /// <param name="ActualDistrito"></param>
        /// <param name="RegistroOrdenRecepcion"></param>
        /// <param name="sourceIsListaValidar"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult Edit(Paciente paciente, string ActualDepartamento, string ActualProvincia,
            string ActualDistrito, int RegistroOrdenRecepcion, int sourceIsListaValidar = 0)
        {
            ViewBag.RegistroOrdenRecepcion = RegistroOrdenRecepcion;
            ViewBag.MostrarNuevaOrdenTB = EstablecimientoSeleccionado.IdEstablecimiento == 991;
            PacienteBl pacienteBl = new PacienteBl();
            List<Paciente> pacienteList = pacienteBl.GetPacientesByTipoNroDocumento(paciente.TipoDocumento.Value, paciente.NroDocumento).Where(x => x.IdPaciente != paciente.IdPaciente).ToList();

            ViewBag.SourceIsListaValidar = sourceIsListaValidar;
            var ubigeoActual = new Ubigeo
            {
                Id = ActualDepartamento + ActualProvincia + ActualDistrito
            };

            paciente.UbigeoActual = ubigeoActual;
            bool valido = validarPaciente(paciente, pacienteList, ActualDepartamento, ActualProvincia, ActualDistrito);

            if (!valido)
            {
                return View("New", paciente);
            }

            //var pacienteBl = new PacienteBl();
            paciente.IdUsuarioEdicion = ((Usuario)Session["UsuarioLogin"]).idUsuario;
            pacienteBl.ActualizarPaciente(paciente);

            if (sourceIsListaValidar == 1)
                return RedirectToAction("ListaValidar", new { page = 1, fechaDesde = (string)null, fechaHasta = (string)null });

            Session["RegistroOrdenRecepcion"] = RegistroOrdenRecepcion;
            return RedirectToAction("Index", new { nroDocumento = paciente.NroDocumento, tipoDocumento = paciente.TipoDocumento });
        }

        /// <summary>
        /// Descripción: Metodo para validar la informacion del paciente.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="paciente"></param>
        /// <param name="pacienteList"></param>
        /// <param name="ActualDepartamento"></param>
        /// <param name="ActualProvincia"></param>
        /// <param name="ActualDistrito"></param>
        /// <returns></returns>
        private bool validarPaciente(Paciente paciente, List<Paciente> pacienteList, String ActualDepartamento, String ActualProvincia, String ActualDistrito)
        {
            bool valido = false;



            if (pacienteList.Count > 0)
            {
                ModelState.AddModelError(String.Empty, "El número de documento ya se encuentra registrado");
            }
            else if (paciente.TipoDocumento == 1 && paciente.NroDocumento.Length != 8)
            {
                ModelState.AddModelError(String.Empty, "DNI debe ser de 8 dígitos");
            }
            else if ((paciente.TipoDocumento == 2 || paciente.TipoDocumento == 3) && paciente.NroDocumento.Length > 12)
            {
                ModelState.AddModelError(String.Empty, "Nro de documento debe ser menor o igual a 12 dígitos");
            }
            else if (string.IsNullOrEmpty(paciente.mcaDatoTutor.ToString()))
            {
                if (paciente.TipoDocumento == 4 && paciente.NroDocumento.Length != 11)
                {
                    ModelState.AddModelError(String.Empty, "Nro de documento debe ser de 11 dígitos");
                }
                else if (paciente.TipoDocumento == 4 && (Convert.ToInt32(paciente.NroDocumento.Substring(0, 1)) < 1 || Convert.ToInt32(paciente.NroDocumento.Substring(0, 1)) > 4))
                {
                    ModelState.AddModelError(String.Empty, "Primer dígito del Nro de documento deber ser 1, 2, 3 o 4");
                }
                else if (paciente.TipoDocumento == 4 && Convert.ToInt32(paciente.NroDocumento.Substring(9, 2)) < 1)
                {
                    ModelState.AddModelError(String.Empty, "Últimos dos dígitos del Nro de documento debe ser un valor mayor a 0");
                }
            }

            else if (ActualDepartamento.Equals(""))
            {
                ModelState.AddModelError(String.Empty, "Seleccione el Departamento");
                paciente.UbigeoActual.Id = "      ";
            }
            else if (ActualProvincia.Equals(""))
            {
                ModelState.AddModelError(String.Empty, "Seleccione la Provincia");
                paciente.UbigeoActual.Id = ActualDepartamento + "    ";
            }
            else if (ActualDistrito.Equals(""))
            {
                ModelState.AddModelError(String.Empty, "Seleccione el Distrito");
                paciente.UbigeoActual.Id = ActualDepartamento + ActualProvincia + "  ";
            }
            else if (paciente.tipoSeguroSalud == 9 && (paciente.otroSeguroSalud == null || paciente.otroSeguroSalud.Trim().Length == 0))
            {
                ModelState.AddModelError(String.Empty, "Ingrese el Tipo de Seguro Salud");
            }
            else if (!FechaNacimientoValida(paciente.FechaNacimiento))
            {
                ModelState.AddModelError(String.Empty, "La fecha de nacimiento no puede ser mayor o igual a la fecha actual.");
            }
            else
            {
                valido = true;
            }

            if (!valido)
            {
                ListaBl listaBl = new ListaBl();
                List<SelectListItem> tipoDocumentoList = new List<SelectListItem>();
                foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoDocumento).ListaDetalle)
                    tipoDocumentoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
                ViewBag.tipoDocumentoList = tipoDocumentoList;

                List<SelectListItem> generoList = new List<SelectListItem>();
                foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                    generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
                ViewBag.generoList = generoList;

                List<SelectListItem> seguroList = new List<SelectListItem>();
                foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoSeguroSalud).ListaDetalle)
                    seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
                ViewBag.seguroList = seguroList;
            }


            return valido;
        }
        /// <summary>
        /// Descripción: Metodo para validar el campo Fecha de Nacimiento.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="value"></param>
        /// <returns></returns>
        private bool FechaNacimientoValida(DateTime? value)
        {
            DateTime fechaElegida;

            try
            {
                fechaElegida = Convert.ToDateTime(value);
            }
            catch (Exception)
            {
                fechaElegida = DateTime.Now;
            }

            if (DateTime.Compare(DateTime.Now.Date, fechaElegida.Date) < 0)
                return false;

            return true;
        }
        /// <summary>
        /// Descripción: Metodo para Mostrar informacion del paciente desde el netlab v1.0.
        /// Author: Juan Muga Rivera.
        /// Fecha Creacion: 08/20/2018
        /// </summary>
        /// <param name="page"></param>
        /// <param name="NroDocumento"></param>
        /// <returns></returns>
        public ActionResult ShowInformacionNetLabv1(int? page, string NroDocumento, string CodigoMuestra)
        {
            /*  Page = 1: Consulta historial de seguimiento y resto de formularios de consulta.
             *  Page = 2: Consulta historial de la solicitud de examen vih.*/
            List<Paciente> pacienteList = new List<Paciente>();
            if (String.IsNullOrEmpty(NroDocumento) && String.IsNullOrEmpty(CodigoMuestra)) return View();
            pacienteList = GetDataNetLab1(NroDocumento, CodigoMuestra);
            pacienteList = (page == 2) ? pacienteList.Where(x => x.cCodPrueba == 31 || x.cCodPrueba == 32).ToList() : pacienteList;
            var pageNumber = page ?? 1;
            var pageOfPacientes = pacienteList.ToPagedList(1, 100);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.NroDocumento = NroDocumento;
            Session["PacienteNetLab1"] = pacienteList;
            return PartialView("_PacienteNetLabv1", pageOfPacientes);
        }
        /// <summary>
        /// Descripción: Muestra detalle del paciente en NetLab v1.0.
        /// Author: Juan Muga.
        /// Fecha Creacion: 20/08/2018
        /// </summary>
        /// <param name="Prueba"></param>
        /// <returns></returns>
        public ActionResult DetallePacienteNetLab1(string Prueba, string Muestra)
        {
            var LstPaciente = new List<Paciente>();
            if (this.Session["PacienteNetLab1"] != null)
            {
                LstPaciente = (List<Paciente>)this.Session["PacienteNetLab1"];
            }
            return PartialView("_DetallePacienteNetLab1", LstPaciente.Where(x => x.Prueba == Prueba && x.cCodMuestra == Muestra).ToList());
        }
        [HttpGet]
        public ActionResult HistorialPacienteNetLab1(int? page, string nroDocumento)
        {
            return View();
        }
        /// <summary>
        /// Descripción: Lee datos del paciente en NetLab v1.0.
        /// Author: Juan Muga.
        /// Fecha Creacion: 20/08/2018
        /// </summary>
        /// <param name="nroDocumento"></param>
        /// <param name="CodigoMuestra"></param>
        /// <returns></returns>
        public List<Model.Paciente> GetDataNetLab1(string nroDocumento, string CodigoMuestra)
        {
            return new PacienteBl().GetDatosPacienteNetLab1(nroDocumento, CodigoMuestra).Distinct().ToList();
        }

        /// Descripción: Busca historial de los pacientes NetLab v2.0.
        /// Author: Yonatan Clemente
        /// Fecha Creacion: 08/05/2018
        public ActionResult ConsultaHistPaciente(int? page, int? tipoDocumento, string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombre)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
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
            List<Paciente> LisPaciente = new List<Paciente>();
            PacienteBl paciente = new PacienteBl();
            LisPaciente = paciente.ObtenerHistorialPacientePorUsuario(tipoDocumentoCriteria, nroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
            //LisPaciente = paciente.ObtenerHistorialPaciente(tipoDocumentoCriteria, nroDocumento, apellidoPaterno, apellidoMaterno, nombre);
            var pacienteDal = new PacienteDal();
            var reniec = pacienteDal.EstadoReniec();
            if (!string.IsNullOrWhiteSpace(nroDocumento) && !LisPaciente.Any() && reniec)
            {
                //Buscar si existe en tabla kobos
                if (paciente.BuscarPacientePorNroDocumentoEnPRK(nroDocumento))
                {
                    if (!string.IsNullOrWhiteSpace(nroDocumento) && nroDocumento.Length == 8)
                    {
                        //buscar paciente por reniec
                        var reneicpaciente = paciente.getReniec(new Paciente { NroDocumento = nroDocumento }, "PacienteController/ConsultaHistPaciente");
                        if (reneicpaciente != null)
                        {
                            //registrar paciente
                            reneicpaciente.TipoDocumento = 1;//DNI
                            reneicpaciente.tipoSeguroSalud = 0;
                            reneicpaciente.estatus = 1;
                            reneicpaciente.IdUsuarioRegistro = Logueado.idUsuario;
                            reneicpaciente.UbigeoActual = reneicpaciente.UbigeoReniec;
                            reneicpaciente.idPais = 89; // Pais Perú
                            var nuevoPaciente = paciente.InsertPaciente(reneicpaciente);
                            if (nuevoPaciente != Guid.Empty)
                            {
                                //realizar nueva busqueda
                                LisPaciente = paciente.ObtenerHistorialPacientePorUsuario(tipoDocumentoCriteria, nroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
                            }
                        }
                    }
                }
            }

            return View(LisPaciente);
        }
        /// <summary>
        /// Descripción: Lee datos del paciente y muetsra formulario para referencia
        /// Author: Jose Chavez.
        /// Fecha Creacion: 15/07/2019
        /// </summary>
        /// <param name="idPaciente"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult ReferenciarPaciente(string idPaciente)
        {
            return PartialView("_FormAddEstablecimientoReferencia", new PacienteBl().GetPacienteReferencia(idPaciente));
        }
        /// <summary>
        /// Descripción: Registra datos del paciente para la referencia
        /// Author: Jose Chavez.
        /// Fecha Creacion: 15/07/2019
        /// </summary>
        /// <param name="observaciones"></param>
        /// <param name="idPaciente"></param>
        /// <param name="idEstablecimiento"></param>
        /// <returns></returns>
        [HttpPost]
        public string ReferenciarPaciente2(string observaciones, string idPaciente, int idEstablecimiento)
        {
            return new PacienteBl().InsertPacienteReferencia(new Paciente() { IdPaciente = Guid.Parse(idPaciente), idEstablecimiento = idEstablecimiento, comentario = observaciones, IdUsuarioRegistro = Logueado.idUsuario }, EstablecimientoSeleccionado.IdEstablecimiento);
        }

        public ActionResult PacienteCoronavirus(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            //var tipoDocumentoList = new List<SelectListItem>();
            //tipoDocumentoList = ObtenerListaTipoDocumento();
            //ViewBag.tipoDocumentoList = tipoDocumentoList;
            if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
            {
                return View("PacienteCoronavirus");
            }

            //ViewBag.nombre = nombre;
            //ViewBag.NroDocumento = NroDocumento;
            //ViewBag.apellidoPaterno = apellidoPaterno;
            //ViewBag.apellidoMaterno = apellidoMaterno;
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            NroDocumento = NroDocumento.Trim();
            pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuario(tipoDocumento, NroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
            if (!pacienteList.Any() && tipoDocumento == 1 && NroDocumento.Length == 8)
            {
                //Buscar si existe en tabla kobos
                if (pacienteBL.BuscarPacientePorNroDocumentoEnPRK(NroDocumento))
                {
                    var pacienteDal = new PacienteDal();
                    var reniec = pacienteDal.EstadoReniec();
                    if (reniec)
                    {
                        //buscar paciente por reniec
                        var reneicpaciente = pacienteBL.getReniec(new Paciente { NroDocumento = NroDocumento }, "PacienteController/PacienteCoronavirus");
                        if (reneicpaciente != null)
                        {
                            //registrar paciente
                            reneicpaciente.TipoDocumento = 1;//DNI
                            reneicpaciente.tipoSeguroSalud = 0;
                            reneicpaciente.estatus = 1;
                            reneicpaciente.IdUsuarioRegistro = Logueado.idUsuario;
                            reneicpaciente.UbigeoActual = reneicpaciente.UbigeoReniec;
                            var nuevoPaciente = pacienteBL.InsertPaciente(reneicpaciente);
                            if (nuevoPaciente != Guid.Empty)
                            {
                                //realizar nueva busqueda
                                pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuario(tipoDocumento, NroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
                            }
                        }
                    }
                }
            }
            var pageNumber = page ?? 1;
            var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            //ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return View("PacienteCoronavirus", pageOfPacientes);
        }

        public ActionResult HistorialPacienteCoronavirus(int? page, Guid idPaciente, int? tipo)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.HistorialPacienteCoronavirus(idPaciente, Logueado.idUsuario);
            var pageNumber = page ?? 1;
            var tipoPage = (tipo != 1) ? 0 : tipo;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.tipo = tipoPage;
            return PartialView("_Busqueda", pageOfPacientes);
        }

        //public ActionResult PacienteCoronavirus(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        //{
        //    var tipoDocumentoList = new List<SelectListItem>();
        //    tipoDocumentoList = ObtenerListaTipoDocumento();
        //    ViewBag.tipoDocumentoList = tipoDocumentoList;
        //    if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
        //    {
        //        return View("PacienteCoronavirus");
        //    }

        //    ViewBag.nombre = nombre;
        //    ViewBag.NroDocumento = NroDocumento;
        //    ViewBag.apellidoPaterno = apellidoPaterno;
        //    ViewBag.apellidoMaterno = apellidoMaterno;
        //    PacienteBl pacienteBL = new PacienteBl();
        //    List<Paciente> pacienteList = new List<Paciente>();

        //    pacienteList = pacienteBL.GetDatosPacienteByNroDocumentoCoronavirus(NroDocumento, nombre, apellidoPaterno, apellidoMaterno, Logueado.idUsuario.ToString());
        //    var pageNumber = page ?? 1;
        //    var tipoPage = 1;
        //    const int numRegPorPagima = 1000;
        //    var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
        //    ViewBag.notFound = "No se encontraron resultados";
        //    ViewBag.NroDocumento = NroDocumento;
        //    ViewBag.tipo = tipoPage;
        //    return View("PacienteCoronavirus", pageOfPacientes);
        //}
        //Paciente/PacienteTbc - seguimiento de pacientes solo para enfermedad TBC
        public ActionResult PacienteTbc(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            var tipoDocumentoList = new List<SelectListItem>();
            tipoDocumentoList = ObtenerListaTipoDocumento();
            ViewBag.tipoDocumentoList = tipoDocumentoList;
            if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
            {
                return View("PacienteTbc");
            }

            ViewBag.nombre = nombre;
            ViewBag.NroDocumento = NroDocumento;
            ViewBag.apellidoPaterno = apellidoPaterno;
            ViewBag.apellidoMaterno = apellidoMaterno;
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();

            pacienteList = pacienteBL.GetDatosPacienteByNroDocumentoTbc(NroDocumento, nombre, apellidoPaterno, apellidoMaterno, Logueado.idUsuario.ToString());
            var pageNumber = page ?? 1;
            var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return View("PacienteTbc", pageOfPacientes);
        }
        //Paciente/PacienteVIH - seguimiento de pacientes solo para enfermedad VIH
        public ActionResult PacienteVIH(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            var tipoDocumentoList = new List<SelectListItem>();
            tipoDocumentoList = ObtenerListaTipoDocumento();
            ViewBag.tipoDocumentoList = tipoDocumentoList;
            if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
            {
                return View("PacienteVIH");
            }

            ViewBag.nombre = nombre;
            ViewBag.NroDocumento = NroDocumento;
            ViewBag.apellidoPaterno = apellidoPaterno;
            ViewBag.apellidoMaterno = apellidoMaterno;
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();

            pacienteList = pacienteBL.GetDatosPacienteByNroDocumentoVIH(NroDocumento, nombre, apellidoPaterno, apellidoMaterno, Logueado.idUsuario.ToString());
            var pageNumber = page ?? 1;
            var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return View("PacienteVIH", pageOfPacientes);
        }
        [HttpPost]
        public string BusquedaPacienteCovid(string TipoDocumento, string nroDocumento)
        {
            var pacienteBl = new PacienteBl();
            var paciente = new Paciente();
            var res = "";
            paciente.TipoDocumento = int.Parse(TipoDocumento);
            paciente.NroDocumento = nroDocumento;
            List<Paciente> pacienteList = pacienteBl.getPacientes2(1, 10, paciente.TipoDocumento.Value, paciente.NroDocumento);
            if (!pacienteList.Any())
            {
                if (paciente.TipoDocumento == 1)
                {
                    var reniecPaciente = pacienteBl.getReniec(paciente, "PacienteController/BusquedaPacienteCovid");
                    if (reniecPaciente != null)//si existe en reniec
                    {
                        reniecPaciente.IdUsuarioRegistro = Logueado.idUsuario;
                        reniecPaciente.TipoDocumento = 1;
                        reniecPaciente.UbigeoActual = new Ubigeo { Id = reniecPaciente.UbigeoReniec.Id };
                        reniecPaciente.IdPaciente = pacienteBl.InsertPaciente(reniecPaciente);
                        paciente = pacienteBl.getPacienteById(reniecPaciente.IdPaciente);
                        res = paciente.Nombres + " " + paciente.ApellidoPaterno + " " + paciente.ApellidoMaterno;
                    }
                }
                //else
                //{
                //    var ubigeo = new Ubigeo { Id = "" };
                //    paciente.IdUsuarioRegistro = idUsuarioRegistro;
                //    paciente.TipoDocumento = 2;
                //    paciente.UbigeoActual = ubigeo;
                //    paciente.UbigeoReniec = ubigeo;
                //    paciente.IdPaciente = pacienteBl.InsertPaciente(paciente);
                //}
            }
            else
            {
                paciente = pacienteList.FirstOrDefault();
                res = paciente.Nombres + " " + paciente.ApellidoPaterno + " " + paciente.ApellidoMaterno;
            }
            return res;
        }
        public ActionResult UpdateReniec()
        {
            try
            {
                PacienteBl p = new PacienteBl();
                var listaPaciente = p.xLstPaciente();
                PacienteDal pac = new PacienteDal();
                foreach (var item in listaPaciente)
                {
                    var x = p.getReniec(item, "PacienteController/UpdateReniec");
                    if (x != null)
                    {
                        x.IdPaciente = item.IdPaciente;
                        pac.UpdateReniec(x);
                    }

                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return View();
        }

        public ActionResult ConsultaOrdenResultadoPaciente()
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            return View();
        }

        public string BuscarPacienteLaboratorio(string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombre)
        {
            PacienteDal dal = new PacienteDal();
            string paciente = "";
            paciente = dal.BuscarPaciente(nroDocumento, apellidoPaterno, apellidoMaterno, nombre);
            return paciente;
        }

        public string ConsultaExternaPaciente(Guid idPaciente)
        {
            PacienteDal dal = new PacienteDal();
            string resultado = "";
            resultado = dal.ConsultaExternaPaciente(idPaciente, EstablecimientoSeleccionado.IdEstablecimiento, Logueado.idUsuario);
            return resultado;
        }

        public ActionResult PacienteCoronavirusExterno(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
            {
                return View("PacienteCoronavirusExterno");
            }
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
            ViewBag.nombre = nombre;
            ViewBag.NroDocumento = NroDocumento;
            ViewBag.apellidoPaterno = apellidoPaterno;
            ViewBag.apellidoMaterno = apellidoMaterno;
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();

            pacienteList = pacienteBL.GetDatosPacienteByNroDocumentoCoronavirusExterno(NroDocumento, nombre, apellidoPaterno, apellidoMaterno, Logueado.idUsuario.ToString());
            var pageNumber = page ?? 1;
            var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return View("PacienteCoronavirusExterno", pageOfPacientes);
        }


        public ActionResult MostrarPruebaRapidaSiscovidPaciente(string nroDocumento, int tipoPage = 1)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.ObtenerSiscovidPruebaRapidaPorNroDocumento(nroDocumento);
            var pageNumber = 1;
            //var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.NroDocumento = nroDocumento;
            ViewBag.tipo = tipoPage;
            return PartialView("_ResultadosPRSiscovidPorNrodocumento", pageOfPacientes);
        }

        /*Resultado Examen Paciente*/
        public ActionResult ConsultaExternaResultadoPaciente(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
            {
                return View();
            }

            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            NroDocumento = NroDocumento.Trim();
            pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuario(tipoDocumento, NroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
            if (!pacienteList.Any() && tipoDocumento == 1 && NroDocumento.Length == 8)
            {
                //Buscar si existe en tabla kobos
                if (pacienteBL.BuscarPacientePorNroDocumentoEnPRK(NroDocumento))
                {
                    var pacienteDal = new PacienteDal();
                    var reniec = pacienteDal.EstadoReniec();
                    if (reniec)
                    {
                        //buscar paciente por reniec
                        var reneicpaciente = pacienteBL.getReniec(new Paciente { NroDocumento = NroDocumento }, "PacienteController/ConsultaExternaResultadoPaciente");
                        if (reneicpaciente != null)
                        {
                            //registrar paciente
                            reneicpaciente.TipoDocumento = 1;//DNI
                            reneicpaciente.tipoSeguroSalud = 0;
                            reneicpaciente.estatus = 1;
                            reneicpaciente.IdUsuarioRegistro = Logueado.idUsuario;
                            reneicpaciente.UbigeoActual = reneicpaciente.UbigeoReniec;
                            reneicpaciente.idPais = 89; //pais Perú
                            var nuevoPaciente = pacienteBL.InsertPaciente(reneicpaciente);
                            if (nuevoPaciente != Guid.Empty)
                            {
                                //realizar nueva busqueda
                                //pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuario(tipoDocumento, NroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
                                pacienteList = new List<Paciente>
                                {
                                    new Paciente
                                    {
                                        IdPaciente = nuevoPaciente,
                                        ApellidoPaterno = reneicpaciente.ApellidoPaterno,
                                        ApellidoMaterno = reneicpaciente.ApellidoMaterno,
                                        Nombres = reneicpaciente.Nombres,
                                        tipoDocumentoNombre = "DNI",
                                        NroDocumento = NroDocumento,
                                        TienePruebaRapidaSiscovid = 1
                                    }
                                };
                            }
                        }
                    }
                }
            }
            var pageNumber = page ?? 1;
            var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            //ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return View(pageOfPacientes);
        }

        public ActionResult ResultadosConsultaExternaPaciente(int? page, Guid idPaciente, int? tipo)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.ResultadosConsultaExternaPaciente(idPaciente, Logueado.idUsuario);
            var pageNumber = page ?? 1;
            var tipoPage = (tipo != 1) ? 0 : tipo;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.tipo = tipoPage;
            return PartialView("_Busqueda", pageOfPacientes);
        }

        //public string ConsultaDatoPaciente(string nroDocumento, string apellidoPaterno, string apellidoMaterno, string nombre)
        //{
        //    PacienteDal dal = new PacienteDal();
        //    string paciente = "";
        //    paciente = dal.ConsultaDatoPaciente(nroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
        //    return paciente;
        //}

        //public string ResultadosConsultaExternaPaciente(Guid idPaciente)
        //{
        //    PacienteDal dal = new PacienteDal();
        //    string resultado = "";
        //    resultado = dal.ResultadosConsultaExternaPaciente(idPaciente);
        //    return resultado;
        //}

        public List<SelectListItem> ObtenerListaTipoDocumento()
        {
            List<ListaDetalle> opciones = new List<ListaDetalle>();
            if (Session["ListaTipoDocumento"] != null)
            {
                if (!((List<ListaDetalle>)Session["ListaTipoDocumento"]).Any())
                {
                    opciones = CargarListaTipoDocumento();
                }
                else
                {
                    opciones = (List<ListaDetalle>)Session["ListaTipoDocumento"];
                }
            }
            else
            {
                opciones = CargarListaTipoDocumento();
            }

            var tipoDocumentoList = new List<SelectListItem>();
            foreach (var itemDetalle in opciones)
            {
                tipoDocumentoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });
            }

            Session["ListaTipoDocumento"] = opciones;
            return tipoDocumentoList;
        }

        public List<ListaDetalle> CargarListaTipoDocumento()
        {
            var listaBl = new ListaBl();
            var resultado = listaBl.GetListaByOpcion(OpcionLista.TipoDocumento).ListaDetalle;
            return resultado;
        }

        public ActionResult ResultadosSeroPrevalencia(string esFechaRegistro, string fechaDesde, string fechaHasta)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            ViewBag.esFechaRegistro = (string.IsNullOrEmpty(esFechaRegistro)) ? "1" : esFechaRegistro;
            List<Paciente> listPaciente = null;
            if (!string.IsNullOrEmpty(fechaDesde))
            {
                DateTime _fechaDesde = Convert.ToDateTime(fechaDesde);
                DateTime _fechaHasta = Convert.ToDateTime(fechaHasta);
                int _esFechaRegistro = Convert.ToInt32(esFechaRegistro);
                var bl = new PacienteBl();
                listPaciente = bl.GetResultadosSeroPrevalencia(_esFechaRegistro, _fechaDesde, _fechaHasta);
            }
            return View(listPaciente);
        }

        public JsonResult GetPaisPaciente(string Prefix)
        {
            var bl = new PacienteBl();
            var ciudadList = new List<Ciudad>();
            ciudadList = bl.GetCiudadProcedencia(Prefix);
            return Json(ciudadList, JsonRequestBehavior.AllowGet);
        }

        public ActionResult ConsultaExternaResultadoPacienteEsSalud(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        {
            if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
            {
                return View("ConsultaResultadosEssalud");
            }

            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            NroDocumento = NroDocumento.Trim();
            pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuarioEsSaluld(tipoDocumento, NroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
            if (!pacienteList.Any() && tipoDocumento == 1 && NroDocumento.Length == 8)
            {
                //Buscar si existe en tabla kobos
                if (pacienteBL.BuscarPacientePorNroDocumentoEnPRK(NroDocumento))
                {
                    var pacienteDal = new PacienteDal();
                    var reniec = pacienteDal.EstadoReniec();
                    if (reniec)
                    {
                        //buscar paciente por reniec
                        var reneicpaciente = pacienteBL.getReniec(new Paciente { NroDocumento = NroDocumento }, "PacienteController/ConsultaExternaResultadoPacienteEsSalud");
                        if (reneicpaciente != null)
                        {
                            //registrar paciente
                            reneicpaciente.TipoDocumento = 1;//DNI
                            reneicpaciente.tipoSeguroSalud = 0;
                            reneicpaciente.estatus = 1;
                            reneicpaciente.IdUsuarioRegistro = Logueado.idUsuario;
                            reneicpaciente.UbigeoActual = reneicpaciente.UbigeoReniec;
                            var nuevoPaciente = pacienteBL.InsertPaciente(reneicpaciente);
                            if (nuevoPaciente != Guid.Empty)
                            {
                                //realizar nueva busqueda
                                pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuarioEsSaluld(tipoDocumento, NroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);
                            }
                        }
                    }
                }
            }
            var pageNumber = page ?? 1;
            var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            //ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return View("ConsultaResultadosEssalud", pageOfPacientes);
        }

        public ActionResult ResultadosConsultaExternaPacienteEsSalud(int? page, Guid idPaciente, int? tipo)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.ResultadosConsultaExternaPacienteEsSalud(idPaciente, Logueado.idUsuario);
            var pageNumber = page ?? 1;
            var tipoPage = (tipo != 1) ? 0 : tipo;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.tipo = tipoPage;
            return PartialView("_Busqueda", pageOfPacientes);
        }
        public ActionResult ResultadosConsultaExternaPacienteMINSA(int? page, Guid idPaciente, int? tipo)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.ResultadosConsultaExternaPacienteMINSA(idPaciente, Logueado.idUsuario);
            var pageNumber = page ?? 1;
            var tipoPage = (tipo != 1) ? 0 : tipo;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.tipo = tipoPage;
            return PartialView("_Busqueda", pageOfPacientes);
        }
        public ActionResult HistorialPacienteMonkeyPox(int? page, Guid idPaciente, int? tipo)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.HistorialPacienteMonkeyPox(idPaciente, Logueado.idUsuario);
            var pageNumber = page ?? 1;
            var tipoPage = (tipo != 1) ? 0 : tipo;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.tipo = tipoPage;
            return PartialView("_Busqueda", pageOfPacientes);
        }
        public ActionResult PacienteMonkeyPox(int? page, int? tipoDocumento, string NroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            //var tipoDocumentoList = new List<SelectListItem>();
            //tipoDocumentoList = ObtenerListaTipoDocumento();
            //ViewBag.tipoDocumentoList = tipoDocumentoList;
            if (string.IsNullOrWhiteSpace(NroDocumento) && string.IsNullOrWhiteSpace(nombre) && string.IsNullOrWhiteSpace(apellidoPaterno) && string.IsNullOrWhiteSpace(apellidoMaterno))
            {
                return View("PacienteMonkeyPox");
            }

            //ViewBag.nombre = nombre;
            //ViewBag.NroDocumento = NroDocumento;
            //ViewBag.apellidoPaterno = apellidoPaterno;
            //ViewBag.apellidoMaterno = apellidoMaterno;
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            NroDocumento = NroDocumento.Trim();
            pacienteList = pacienteBL.ObtenerHistorialPacientePorUsuario(tipoDocumento, NroDocumento, apellidoPaterno, apellidoMaterno, nombre, Logueado.idUsuario);

            var pageNumber = page ?? 1;
            var tipoPage = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            //ViewBag.NroDocumento = NroDocumento;
            ViewBag.tipo = tipoPage;
            return View("PacienteMonkeyPox", pageOfPacientes);
        }
        public ActionResult ShowHistoriaClinicaPacienteTuberculosis(string idOrden)
        {
            PacienteBl pacienteBL = new PacienteBl();
            List<Paciente> pacienteList = new List<Paciente>();
            pacienteList = pacienteBL.GetDatosPacienteByidOrdenTuberculosis(idOrden, Logueado.idUsuario);
            var pageNumber = 1;
            const int numRegPorPagima = 1000;
            var pageOfPacientes = pacienteList.ToPagedList(pageNumber, numRegPorPagima);
            ViewBag.notFound = "No se encontraron resultados";
            ViewBag.tipo = 1;
            return PartialView("_Busqueda", pageOfPacientes);
        }

        public ActionResult RecepcionDatoCDC(Paciente paciente)
        {
            return PartialView("_RecepcionCDC", paciente);
        }
        public class EnfermedadCatalogo
        {
            public string Nombre { get; set; }
            public string CodigoCieX { get; set; }
        }
        public static readonly List<EnfermedadCatalogo> Lista =
             new List<EnfermedadCatalogo>
         {
            new EnfermedadCatalogo { Nombre = "RUBEOLA", CodigoCieX = "B06" },
            new EnfermedadCatalogo { Nombre = "INFECCIONES RESPIRATORIAS", CodigoCieX = "IR_INS" },
            new EnfermedadCatalogo { Nombre = "FIEBRE AMARILLA", CodigoCieX = "A95.0" },
            new EnfermedadCatalogo { Nombre = "VIH", CodigoCieX = "B24_INS" },
            new EnfermedadCatalogo { Nombre = "INFECCION POR EL VIRUS DE LA HEPATITIS B", CodigoCieX = "B16" },
            new EnfermedadCatalogo { Nombre = "INFECCION POR EL VIRUS DE LA HEPATITIS C", CodigoCieX = "B17.1" },
            new EnfermedadCatalogo { Nombre = "INFECCION POR EL VIRUS DE LA HEPATITIS D", CodigoCieX = "B17.0" },
            new EnfermedadCatalogo { Nombre = "INFECCION POR VIRUELA DEL SIMIO", CodigoCieX = "B04" },
            new EnfermedadCatalogo { Nombre = "SIFILIS", CodigoCieX = "A53" },
            new EnfermedadCatalogo { Nombre = "INFECCION POR GONORREA Y CLAMIDIASIS", CodigoCieX = "A54" },
            new EnfermedadCatalogo { Nombre = "DENGUE", CodigoCieX = "A97.0" },
            new EnfermedadCatalogo { Nombre = "DENGUE", CodigoCieX = "A97.1" },
            new EnfermedadCatalogo { Nombre = "DENGUE", CodigoCieX = "A97.2" }
         };
        public List<PacienteCdcActualizado> DatoNotiWebNetlab2(RecepcionCdc recepcionCdc)
        {
            var ListaPacienteCdcActualizado = new List<PacienteCdcActualizado>();
           
            var codigosDengue = Lista
                                 .Where(x => x.Nombre == "DENGUE")
                                 .Select(x => x.CodigoCieX)
                                 .ToList();
            foreach (var item in codigosDengue)
            {
                var x = new DatoNotiwebInput()
                {
                    semana_diag = ObtenerSemanaEpidemiologica(DateTime.Parse(recepcionCdc.FechaNotificacion)).ToString(),
                    anio_diag = recepcionCdc.FechaNotificacion.Substring(0, 4),
                    cod_e_salud = recepcionCdc.CodigoUnico,
                    cod_diag = item,
                    cod_tipo_doc_pac = recepcionCdc.TipoDocumento.ToString(),
                    nro_doc_pac = recepcionCdc.NroDocumento
                };

                var result = new ResponseDatoNotiwebNetlab();

                result = new SendRquest().GetDatosFichaCDC(x, recepcionCdc, Logueado.idUsuario);
                if (result.statusCode == 200)
                {
                    var dato = result.data?.FirstOrDefault();
                    if (dato != null)
                    {
                        dato.cod_estab_salud_est = recepcionCdc.CodigoUnico;
                        dato.fecha_ini_sint = FormatoFechaCDC(dato.fecha_ini_sint);
                        dato.fecha_not = FormatoFechaCDC(dato.fecha_not);

                      //var r =  new ResultadosBl().RegistroDatoNotiwebNetlab(dato);
                    }
                    else
                    {
                        recepcionCdc.ApiResponseToken = new ApiResponseTokenCDC()
                        {
                            message = result.message
                        };
                    }
                }
                var n = new PacienteCdcActualizado()
                {

                };

                ListaPacienteCdcActualizado.Add(n);

            }




            return ListaPacienteCdcActualizado;
        }
        public JsonResult DatoNotiwebNetlab(RecepcionCdc recepcionCdc)
        {
            Session["recepcionCdc"] = recepcionCdc;
            if (recepcionCdc.origen == 1 || recepcionCdc.origen == 2)
            {
                return CargarDesdeBandejaCdc(recepcionCdc);
            }
            ResultadosBl resultado = new ResultadosBl();
            var datoNotiwebNetlab = new DatoNotiwebNetlab();
            datoNotiwebNetlab = resultado.GetDatoNotiwebNetlabs(recepcionCdc);
            if (string.IsNullOrEmpty(datoNotiwebNetlab.cod_tipo_doc_pac))
            {
                //consulta api, carga tabla y registra orden
                DatoNotiwebInput data = new DatoNotiwebInput()
                {
                    semana_diag = ObtenerSemanaEpidemiologica(DateTime.Parse(recepcionCdc.FechaNotificacion)).ToString(),
                    anio_diag = recepcionCdc.FechaNotificacion.Substring(0, 4),
                    cod_e_salud = recepcionCdc.CodigoUnico,
                    cod_diag = "A97.1",
                    cod_tipo_doc_pac = recepcionCdc.TipoDocumento.ToString(),
                    nro_doc_pac = recepcionCdc.NroDocumento
                };

                ResponseDatoNotiwebNetlab result = new ResponseDatoNotiwebNetlab();

                result = new SendRquest().GetDatosFichaCDC(data, recepcionCdc, Logueado.idUsuario);

                if (result.statusCode == 200)
                {
                    var dato = result.data?.FirstOrDefault();
                    if (dato != null)
                    {
                        dato.cod_estab_salud_est = recepcionCdc.CodigoUnico;
                        dato.fecha_ini_sint = FormatoFechaCDC(dato.fecha_ini_sint);
                        dato.fecha_not = FormatoFechaCDC(dato.fecha_not);

                        resultado.RegistroDatoNotiwebNetlab(dato);
                    }
                    else
                    {
                        recepcionCdc.ApiResponseToken = new ApiResponseTokenCDC()
                        {
                            message = result.message
                        };
                    }
                }
            }
            return Json(recepcionCdc, JsonRequestBehavior.AllowGet); ;
        }

        private JsonResult CargarDesdeBandejaCdc(RecepcionCdc recepcionCdc)
        {
            Session["recepcionCdc"] = null;
            if (EstablecimientoSeleccionado == null)
                return ErrorCdc("No hay un establecimiento seleccionado.");

            // origen 1: pendientes del establecimiento; origen 2: consulta por documento
            var pacBl = new PacienteBl();
            var lista = new List<PacienteCdcActualizado>();
            DatoNotiwebNetlab ficha = null;
            PacienteCdcActualizado item = null;
            if (recepcionCdc.origen == 2)
            {
                var fichas = Session["fichasCdc"] as List<DatoNotiwebNetlab>;
                var filas = Session["filasCdc"] as List<PacienteCdcActualizado>;
                if (fichas == null || filas == null || recepcionCdc.indice < 0 || recepcionCdc.indice >= filas.Count
                    || !Equals(Session["fichasCdcPaciente"], recepcionCdc.IdPaciente))
                    return ErrorCdc("La consulta venció. Vuelva a consultar.");
                ficha = fichas[recepcionCdc.indice];
                item = filas[recepcionCdc.indice];
            }
            else
            {
                item = pacBl.ObtenerActualizados(EstablecimientoSeleccionado.IdEstablecimiento)
                    .FirstOrDefault(d => string.Equals(d.IdPaciente, recepcionCdc.IdPaciente.ToString(), StringComparison.OrdinalIgnoreCase));
            }
            if (item == null)
                return ErrorCdc("El paciente ya no figura en la bandeja.");

            var detalle = pacBl.ObtenerDetalleActualizados().FirstOrDefault();
            Guid idExamen;
            if (detalle == null || !Guid.TryParse(detalle.idExamen, out idExamen))
                return ErrorCdc("No hay un examen configurado para procesar.");

            int idEnfermedad, idEstablecimiento;
            if (!int.TryParse(item.idEnfermedad, out idEnfermedad) || !int.TryParse(item.idEstablecimiento, out idEstablecimiento))
                return ErrorCdc("Falta la enfermedad o el establecimiento del paciente.");

            DateTime fechaNotificacion;
            if (!DateTime.TryParse(item.fecha_not, out fechaNotificacion))
                return ErrorCdc("El paciente no tiene una fecha de notificación válida.");

            decimal volumen;
            decimal.TryParse(detalle.volumen, NumberStyles.Number, CultureInfo.InvariantCulture, out volumen);

            recepcionCdc.TipoDocumento = item.TipoDocumento;
            recepcionCdc.NroDocumento = item.NumeroDocumento;
            recepcionCdc.IdEnfermedad = idEnfermedad;
            recepcionCdc.NombreEnfermedad = item.examen;
            recepcionCdc.IdExamen = idExamen;
            recepcionCdc.NombreExamen = detalle.nombreExamen;
            recepcionCdc.IdTipomuestra = detalle.idTIpoMuestra;
            recepcionCdc.TipoMuestra = detalle.nombreTipoMuestra;
            recepcionCdc.CodigoUnico = item.CodigoEstablecimiento;
            recepcionCdc.IdEstablecimiento = idEstablecimiento;
            recepcionCdc.Establecimiento = item.establecimiento;
            recepcionCdc.idMaterial = detalle.idMaterial;
            recepcionCdc.idPresentacion = detalle.idPresentacion;
            recepcionCdc.idReactivo = detalle.idReactivo;
            recepcionCdc.glosa = "";
            recepcionCdc.volumen = volumen;
            recepcionCdc.FechaInicioSintomas = item.fecha_ini_sint;
            recepcionCdc.FechaNotificacion = item.fecha_not;
            recepcionCdc.FechaFallecimiento = item.fecha_ini_def;
            recepcionCdc.FechaHospitalizacion = item.fecha_hosp;
            recepcionCdc.HistClinica = item.hist_clinica_pac;
            recepcionCdc.gestante = item.gestante_diag;

            if (ficha != null)
            {
                // Igual que la recepción CDC por paciente: la ficha elegida se guarda
                ficha.fecha_ini_sint = item.fecha_ini_sint;
                ficha.fecha_not = item.fecha_not;
                ficha.cod_estab_salud_est = item.CodigoEstablecimiento;

                new ResultadosBl().RegistroDatoNotiwebNetlab2(ficha);
            }

            Session["recepcionCdc"] = recepcionCdc;
            return Json(recepcionCdc, JsonRequestBehavior.AllowGet);
        }

        private JsonResult ErrorCdc(string mensaje)
        {
            return Json(new { error = mensaje }, JsonRequestBehavior.AllowGet);
        }

        public static int ObtenerSemanaEpidemiologica(DateTime fecha)
        {
            CultureInfo culturaInfo = CultureInfo.CurrentCulture;
            Calendar calendario = culturaInfo.DateTimeFormat.Calendar;

            // Configuración estándar para el conteo de semanas epidemiológicas
            return calendario.GetWeekOfYear(
                fecha,
                CalendarWeekRule.FirstFourDayWeek,
                DayOfWeek.Sunday
            );
        }

        public string FormatoFechaCDC(string fecha)
        {
            fecha = fecha.Substring(0, 10);
            DateTime fechaDateTime = DateTime.ParseExact(fecha, "MM/dd/yyyy", CultureInfo.InvariantCulture);
            return fechaDateTime.ToString("yyyy-MM-dd");
        }
    }
}