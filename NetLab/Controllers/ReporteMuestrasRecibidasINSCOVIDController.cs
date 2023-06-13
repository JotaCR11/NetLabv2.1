using BusinessLayer;
using System.Collections.Generic;
using System.Web.Mvc;
using Model.ViewData;
using System.Data;
using System.ComponentModel;
using System;
using ClosedXML.Excel;
using NetLab.Extensions.ActionResults;
using System.Linq;
using NetLab.Helpers;
using Model;
using System.Globalization;

namespace NetLab.Controllers
{
    public class ReporteMuestrasRecibidasINSCOVIDController : ParentController
    {
        // GET: ReporteMuestrasRecibidasINSCOVID
        public ActionResult Index()
        {
            return View();
        }
        [HttpPost]
        public ActionResult Index(string cmbMes, string cmbAnio, string region, string cmbTipoBusqueda)
        {
            //, string Region, string cmbTipoBusqueda)
            var data = new ReporteBl().ReporteMuestrasCovidINSVd(cmbMes, cmbAnio, cmbTipoBusqueda, region);

            Session["resultado"] = data;
            return View(data);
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
                DataRow row = table.NewRow();
                foreach (PropertyDescriptor prop in properties)
                    row[prop.Name] = prop.GetValue(item) ?? DBNull.Value;
                table.Rows.Add(row);
            }
            return table;

        }

        public ActionResult ExportarExcel()
        {
            var Data = new MuestrasCovidINSVd();

            var listaMuestrasporEstado = new List<MuestrasporEstado>();
            var listaMuestrasporEESS = new List<MuestrasporEESS>();
            if (this.Session["resultado"] != null)
            {
                Data = (MuestrasCovidINSVd)this.Session["resultado"];

                listaMuestrasporEstado = Data.MuestrasporEstado;
                listaMuestrasporEESS = Data.MuestrasporEESS;
                var dtlista = new DataTable("dtlista");
                dtlista = ConvertToDataTable(listaMuestrasporEstado);
                dtlista.TableName = "TotalxEstado";
                dtlista.Columns[0].ColumnName = "id";
                dtlista.Columns[1].ColumnName = "Region";
                dtlista.Columns[2].ColumnName = "Diris";
                dtlista.Columns[3].ColumnName = "Dia";
                dtlista.Columns[4].ColumnName = "Mes";
                dtlista.Columns[5].ColumnName = "Resultado Pend. Finalizar";
                dtlista.Columns[6].ColumnName = "Resultado con Obs. del Verificador";
                dtlista.Columns[7].ColumnName = "Resultado Pendiente de Verificación";
                dtlista.Columns[8].ColumnName = "Resultado Verificados";
                dtlista.Columns[9].ColumnName = "Rechazo en Lab/Rom";
                dtlista.Columns[10].ColumnName = "Rechazo en Laboratorio";
                dtlista.Columns[11].ColumnName = "Rechazo en Rom";
                dtlista.Columns[12].ColumnName = "Resultado Pendiente";
                dtlista.Columns[13].ColumnName = "Pendiente de Recepcionar en Rom";
                dtlista.Columns[14].ColumnName = "Total";

                DataTable dtlista2 = new DataTable("dtlista2");
                dtlista2 = ConvertToDataTable(listaMuestrasporEESS);
                dtlista2.TableName = "TotalporDia";
                dtlista2.Columns[0].ColumnName = "Diris/Region";
                dtlista2.Columns[1].ColumnName = "Mes";
                dtlista2.Columns[2].ColumnName = "Dia 1";
                dtlista2.Columns[3].ColumnName = "Dia 2";
                dtlista2.Columns[4].ColumnName = "Dia 3";
                dtlista2.Columns[5].ColumnName = "Dia 4";
                dtlista2.Columns[6].ColumnName = "Dia 5";
                dtlista2.Columns[7].ColumnName = "Dia 6";
                dtlista2.Columns[8].ColumnName = "Dia 7";
                dtlista2.Columns[9].ColumnName = "Dia 8";
                dtlista2.Columns[10].ColumnName = "Dia 9";
                dtlista2.Columns[11].ColumnName = "Dia 10";
                dtlista2.Columns[12].ColumnName = "Dia 11";
                dtlista2.Columns[13].ColumnName = "Dia 12";
                dtlista2.Columns[14].ColumnName = "Dia 13";
                dtlista2.Columns[15].ColumnName = "Dia 14";
                dtlista2.Columns[16].ColumnName = "Dia 15";
                dtlista2.Columns[17].ColumnName = "Dia 16";
                dtlista2.Columns[18].ColumnName = "Dia 17";
                dtlista2.Columns[19].ColumnName = "Dia 18";
                dtlista2.Columns[20].ColumnName = "Dia 19";
                dtlista2.Columns[21].ColumnName = "Dia 20";
                dtlista2.Columns[22].ColumnName = "Dia 21";
                dtlista2.Columns[23].ColumnName = "Dia 22";
                dtlista2.Columns[24].ColumnName = "Dia 23";
                dtlista2.Columns[25].ColumnName = "Dia 24";
                dtlista2.Columns[26].ColumnName = "Dia 25";
                dtlista2.Columns[27].ColumnName = "Dia 26";
                dtlista2.Columns[28].ColumnName = "Dia 27";
                dtlista2.Columns[29].ColumnName = "Dia 28";
                dtlista2.Columns[30].ColumnName = "Dia 29";
                dtlista2.Columns[31].ColumnName = "Dia 30";
                dtlista2.Columns[32].ColumnName = "Dia 31";
                dtlista2.Columns[33].ColumnName = "Total";
                using (XLWorkbook wb = new XLWorkbook())
                {

                    wb.Worksheets.Add(dtlista, "Muestras Recibidas por Estado");
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;


                    wb.Worksheets.Add(dtlista2, "Totales por Dias");
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;


                    return new ExcelResult(wb, "Muestras Recibidas");
                }
            }
            else
            {
                return null;
            }
        }

        public ActionResult ReporteMuetrasINSTotal()
        {
            //var usuarioBl = new UsuarioBl();
            //if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 3))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ResultadoAnalisis-3-Index");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            //if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower().Contains("resultadosanalisis/index")))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ResultadosAnalisis-3-Index-SessionPermisos");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            ViewBag.IsSearch = true;
            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            return View();
        }
        [HttpPost]
        public ActionResult ReporteMuetrasINSTotal(string fechaDesde, string fechaHasta)
        {
            //var usuarioBl = new UsuarioBl();
            //if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 3))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ResultadoAnalisis-3-Index");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            //if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower().Contains("resultadosanalisis/index")))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ResultadosAnalisis-3-Index-SessionPermisos");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            ViewBag.IsSearch = true;

            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;


            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            var muestras = new ReporteBl().ReporteMuestrasINStotal(fechaDesdeA, fechaHastaA);
            if (muestras == null) return View("ReporteMuestrasINSTotal");

            Session["ReporteMuestrasINSTotal"] = muestras;
            return View(muestras);
        }

        public ActionResult MuestrasLaboratorioEstado(string Laboratorio)
        {
            var datosgenerales = (MuestrasInsGeneral)Session["ReporteMuestrasINSTotal"];

            var info = datosgenerales.ListaMuestrasLaboratorioExamenEstado.Where(x => x.Laboratorio == Laboratorio).ToList();

            return PartialView("_MuestrasLaboratorioExamenEstado", info);
        }
        public ActionResult MuestrasLaboratorioEstadoDetalle(string Laboratorio, string estado, string examen)
        {
            var datosgenerales = (MuestrasInsGeneral)Session["ReporteMuestrasINSTotal"];

            var info = datosgenerales.ListaMuestrasInsTotal.Where(x => x.Laboratorio == Laboratorio && x.EstatusResultado == estado && x.examen == examen).ToList();

            return PartialView("_MuestrasEstadoDetalle", info);
        }
    }
}