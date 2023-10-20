using BusinessLayer;
using NetLab.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Model;
using System.Globalization;
using ClosedXML.Excel;
using Model.ViewData;
using NetLab.Extensions.ActionResults;
using Utilitario;
using System.Data;
using System.ComponentModel;

namespace NetLab.Controllers
{
    public class FormularioTBC617Controller : ParentController
    {
        // GET: FormularioTBC617
        public ActionResult Index()
        {
            var usuarioBl = new UsuarioBl();

            //Habilitar luego de la creacion del menu
            //if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 2))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ResultadoAnalisis-2-BusquedaMuestraRecepcionar");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            //if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower() == Request.Url.AbsolutePath.ToLower()))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ValidacionResultados-2-BusquedaMuestraRecepcionar-SessionPermisos-post");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();

            ViewBag.ListaTipoMuestra = new DatoAdicional().ListaTipoMuestra().ToList();
            return View(GetOrdenTuberculosisFor617s(DateTime.Now, DateTime.Now, "", "", "",""));
        }

        [HttpPost]
        public ActionResult Index(string fechaDesde, string fechaHasta, string codigoMuestra, string codigoOrden, string nroOficio, string tipoMuestra)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();

            
            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            ViewBag.codigoMuestra = codigoMuestra;
            ViewBag.codigoOrden = codigoOrden;
            ViewBag.nroOficio = nroOficio;
            ViewBag.ListaTipoMuestra = new DatoAdicional().ListaTipoMuestra().ToList();
            return View(GetOrdenTuberculosisFor617s(fechaDesdeA, fechaHastaA, codigoMuestra, codigoOrden,nroOficio, tipoMuestra));
        }

        public List<ordenTuberculosisFor617> GetOrdenTuberculosisFor617s(DateTime fechaDesde, DateTime fechaHasta, string codigoMuestra, string codigoOrden, string nroOficio, string tipoMuestra)
        {
            var data = new FormularioTBC617Bl().GetordenTuberculosisFor617(codigoOrden, codigoMuestra, nroOficio, tipoMuestra);
            Session["Datos"] = data;
            ViewBag.ListaTipoMuestra = new DatoAdicional().ListaTipoMuestra().ToList();
            return data;
        }
        public ActionResult NuevoRegistro(string codigoMuestra)
        {
            //Lanzar busqueda con el codigod muetra ingresado.
            var listDato = new DatoAdicional();
            var data = new FormularioTBC617Bl().GetordenTuberculosisFor617byCodigoMuestra(codigoMuestra);

            ViewBag.perfilResisitencia = listDato.ListaResistencia().ToList();
            ViewBag.LstcriterioRechazo = listDato.ListaCriterioRechazo().ToList();
            ViewBag.LstresultadoEvaluacion = listDato.ListaResultadoEvaluacion().ToList();
            ViewBag.ListaExamen = listDato.ListaExamen().ToList();
            return PartialView("_RegistroFOR617", data);
        }

        [HttpPost]
        public ActionResult RegistroTbc617(ordenTuberculosisFor617 xordenTuberculosisFor617)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();

            var fechaDesdeCriteria = string.Empty;
            var fechaHastaCriteria = string.Empty;
            var listDato = new DatoAdicional();
            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            xordenTuberculosisFor617.IdUsuarioRegistro = Logueado.idUsuario;
            xordenTuberculosisFor617.responsableEvaluacion = Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno;

            new FormularioTBC617Bl().RegistrarFOR617(xordenTuberculosisFor617);

            return View("Index", GetOrdenTuberculosisFor617s(fechaDesdeA, fechaHastaA, xordenTuberculosisFor617.codigoMuestra, "", "",""));
        }
        public ActionResult VerHistorialMuestra(string codigoMuestra)
        {
            return PartialView("_HistorialMuestra", new FormularioTBC617Bl().GetordenTuberculosisFor617Historial(codigoMuestra));
        }
        public ActionResult VerRegistro(string codigoMuestra)
        {
            var listDato = new DatoAdicional();
            var data = new FormularioTBC617Bl().GetordenTuberculosisFor617byCodigoMuestra(codigoMuestra);

            return PartialView("_VerFOR617", data);
        }
        public DataTable ConvertToDataTable<T>(IList<T> data)
        {
            PropertyDescriptorCollection properties =
               TypeDescriptor.GetProperties(typeof(T));
            DataTable table = new DataTable();
            foreach (PropertyDescriptor prop in properties)
                table.Columns.Add(prop.Name, Nullable.GetUnderlyingType(prop.PropertyType) ?? prop.PropertyType);
            foreach (T item in data)
            {
                System.Data.DataRow row = table.NewRow();
                foreach (PropertyDescriptor prop in properties)
                    row[prop.Name] = prop.GetValue(item) ?? DBNull.Value;
                table.Rows.Add(row);
            }
            return table;

        }
        public ActionResult ExportExcel()
        {
            try
            {
                if (this.Session["Datos"] == null) return View();

                List<ordenTuberculosisFor617> datos = new List<ordenTuberculosisFor617>();

                if (this.Session["Datos"] != null)
                {
                    datos = (List<ordenTuberculosisFor617>)this.Session["Datos"];
                }

                DataTable dtExportData = new DataTable("dtExportData");
                dtExportData = ConvertToDataTable(datos);

                dtExportData.Columns.Remove("idOrdenTuberculosis");
                dtExportData.Columns.Remove("strfechaRecepcionRom");
                dtExportData.Columns.Remove("strfechaEvaluacionINS");
                dtExportData.Columns.Remove("strfechaObtencion");
                dtExportData.Columns.Remove("idOrden");
                dtExportData.Columns.Remove("strfechaEntregaRomLab");

                dtExportData.Columns.Remove("Estado");
                dtExportData.Columns.Remove("FechaRegistro");
                dtExportData.Columns.Remove("IdUsuarioRegistro");
                dtExportData.Columns.Remove("FechaEdicion");
                dtExportData.Columns.Remove("IdUsuarioEdicion");
                dtExportData.Columns.Remove("UsuarioRegistro");
                dtExportData.Columns.Remove("EstadoDesc");
                dtExportData.Columns.Remove("EstadoCheck");



                dtExportData.TableName = "Registros";
                dtExportData.Columns[0].ColumnName = "Fecha de solicitud de la muestra";
                dtExportData.Columns[1].ColumnName = "Fecha de obtencion de la muestra";
                dtExportData.Columns[2].ColumnName = "Establecimiento de Origen";
                dtExportData.Columns[3].ColumnName = "Institucion que procesa la muestra - institucion de destino";
                dtExportData.Columns[4].ColumnName = "Tipo de Muestra";
                dtExportData.Columns[5].ColumnName = "Tipo de Examen";
                dtExportData.Columns[6].ColumnName = "Fecha de recepción de muestra";
                dtExportData.Columns[7].ColumnName = "Codigo de la Muestra";
                dtExportData.Columns[8].ColumnName = "Fecha de recepción  laboratorio";
                dtExportData.Columns[9].ColumnName = "Fecha de verificación";
                dtExportData.Columns[10].ColumnName = "RESULTADO MUESTRA /RECHAZO";
                dtExportData.Columns[11].ColumnName = "Edad";
                using (XLWorkbook wb = new XLWorkbook())
                {
                    wb.Worksheets.Add(dtExportData);
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;

                    return new ExcelResult(wb, "DatosNominalesCovid19");
                }
            }
            catch (Exception ex)
            {
                new bsPage().LogError(ex, "LogNetLab", "", " COnsultaResultadosController - ExportExcelNominalesCovid ");
                throw ex;
            }
        }

    }
}