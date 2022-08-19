using Rotativa;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Web.Mvc;
using System.Data;
using System.ComponentModel;
using ClosedXML.Excel;
using NetLab.Extensions.ActionResults;
using BusinessLayer;
using NetLab.Helpers;
using Rotativa.Options;

namespace NetLab.Controllers
{
    public class IndicadorController : ParentController
    {
        // GET: Indicador
        public ActionResult index(int param1)
        {
            //return View("~/Views/Shared/Redireccionar.cshtml");//ocultar menu consultas
            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            Session["idExamenAgrupado"] = param1;
            switch (param1)
            {
                case 5:
                    ViewBag.Examen = "COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RESISTENCIA A FLUOROQUINOLONAS, AMINOGLUCÓSIDOS / PÉPTIDOS CÍCLICOS [SUSCEPTIBILIDAD] ASOCIADA A GENES [PRESENCIA] POR ENSAYO DE SONDA LINEAL";
                    break;
                case 6:
                    ViewBag.Examen = "ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A RIFAMPICINA E ISONIACIDA DEL COMPLEJO MYCOBACTERIUM TUBERCULOSIS";
                    break;
                case 13:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 6800";
                    break;
                case 14:
                    ViewBag.Examen = "RECUENTO DE LINFOCITOS T CD4,CD8,CD3";
                    break;
                case 17:
                    ViewBag.Examen = "RT-PCR";
                    break;
                case 19:
                    ViewBag.Examen = "SARS COV19";
                    break;
                case 4:
                    ViewBag.Examen = "CULTIVO OGAWA";
                    break;
                case 21:
                    ViewBag.Examen = "Inmunoblot para Ac de VIH 1 y 2";
                    break;
                case 22:
                    ViewBag.Examen = "Inmunofluorescencia para Ac de VIH 1";
                    break;
                default:
                    break;
            }

            Session["nombreExamen"] = ViewBag.Examen;
            return index("1", ViewBag.fechaDesde, ViewBag.fechaHasta, ViewBag.Examen);
        }
        public ActionResult indexRechazos(int param1)
        {
            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            Session["idExamenAgrupado"] = param1;
            switch (param1)
            {
                case 5:
                    ViewBag.Examen = "COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RESISTENCIA A FLUOROQUINOLONAS, AMINOGLUCÓSIDOS / PÉPTIDOS CÍCLICOS [SUSCEPTIBILIDAD] ASOCIADA A GENES [PRESENCIA] POR ENSAYO DE SONDA LINEAL";
                    break;
                case 6:
                    ViewBag.Examen = "ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A RIFAMPICINA E ISONIACIDA DEL COMPLEJO MYCOBACTERIUM TUBERCULOSIS";
                    break;
                case 13:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 6800";
                    break;
                case 14:
                    ViewBag.Examen = "RECUENTO DE LINFOCITOS T CD4,CD8,CD3";
                    break;
                case 17:
                    ViewBag.Examen = "RT-PCR";
                    break;
                case 19:
                    ViewBag.Examen = "SARS COV19";
                    break;
                default:
                    break;
            }

            Session["nombreExamen"] = ViewBag.Examen;
            return indexRechazos(ViewBag.fechaDesde, ViewBag.fechaHasta, ViewBag.Examen);
        }
        public ActionResult indexRechazosLab(int param1)
        {
            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            Session["idExamenAgrupado"] = param1;
            switch (param1)
            {
                case 5:
                    ViewBag.Examen = "COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RESISTENCIA A FLUOROQUINOLONAS, AMINOGLUCÓSIDOS / PÉPTIDOS CÍCLICOS [SUSCEPTIBILIDAD] ASOCIADA A GENES [PRESENCIA] POR ENSAYO DE SONDA LINEAL";
                    break;
                case 6:
                    ViewBag.Examen = "ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A RIFAMPICINA E ISONIACIDA DEL COMPLEJO MYCOBACTERIUM TUBERCULOSIS";
                    break;
                case 13:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 6800";
                    break;
                case 14:
                    ViewBag.Examen = "RECUENTO DE LINFOCITOS T CD4,CD8,CD3";
                    break;
                case 17:
                    ViewBag.Examen = "RT-PCR";
                    break;
                case 19:
                    ViewBag.Examen = "SARS COV19";
                    break;
                default:
                    break;
            }

            Session["nombreExamen"] = ViewBag.Examen;
            return indexRechazosLab(ViewBag.fechaDesde, ViewBag.fechaHasta, ViewBag.Examen);
        }
        public ActionResult indexRechazoCodificacion(int param1)
        {
            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            Session["idExamenAgrupado"] = param1;
            switch (param1)
            {
                case 5:
                    ViewBag.Examen = "COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RESISTENCIA A FLUOROQUINOLONAS, AMINOGLUCÓSIDOS / PÉPTIDOS CÍCLICOS [SUSCEPTIBILIDAD] ASOCIADA A GENES [PRESENCIA] POR ENSAYO DE SONDA LINEAL";
                    break;
                case 6:
                    ViewBag.Examen = "ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A RIFAMPICINA E ISONIACIDA DEL COMPLEJO MYCOBACTERIUM TUBERCULOSIS";
                    break;
                case 13:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 6800";
                    break;
                case 14:
                    ViewBag.Examen = "RECUENTO DE LINFOCITOS T CD4,CD8,CD3";
                    break;
                case 17:
                    ViewBag.Examen = "RT-PCR";
                    break;
                case 19:
                    ViewBag.Examen = "SARS COV19";
                    break;
                default:
                    break;
            }

            Session["nombreExamen"] = ViewBag.Examen;
            return indexRechazoCodificacion(ViewBag.fechaDesde, ViewBag.fechaHasta, ViewBag.Examen);
        }

        public ActionResult indexRechazoDatosSolicitud(int param1)
        {
            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            Session["idExamenAgrupado"] = param1;
            switch (param1)
            {
                case 5:
                    ViewBag.Examen = "COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RESISTENCIA A FLUOROQUINOLONAS, AMINOGLUCÓSIDOS / PÉPTIDOS CÍCLICOS [SUSCEPTIBILIDAD] ASOCIADA A GENES [PRESENCIA] POR ENSAYO DE SONDA LINEAL";
                    break;
                case 6:
                    ViewBag.Examen = "ENSAYO DE SONDA EN LÍNEA PARA LA IDENTIFICACIÓN Y DETECCIÓN DE RESISTENCIA A RIFAMPICINA E ISONIACIDA DEL COMPLEJO MYCOBACTERIUM TUBERCULOSIS";
                    break;
                case 13:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 6800";
                    break;
                case 14:
                    ViewBag.Examen = "RECUENTO DE LINFOCITOS T CD4,CD8,CD3";
                    break;
                case 17:
                    ViewBag.Examen = "RT-PCR";
                    break;
                case 19:
                    ViewBag.Examen = "SARS COV19";
                    break;
                default:
                    break;
            }

            Session["nombreExamen"] = ViewBag.Examen;
            return indexRechazoDatosSolicitud(ViewBag.fechaDesde, ViewBag.fechaHasta, ViewBag.Examen);
        }
        [HttpPost]
        public ActionResult index(string tipoIndicador, string fechaDesde, string fechaHasta, string examen)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var idExamenAgrupado = (int)(Session["idExamenAgrupado"]);

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            Session["fechaInicio"] = fechaDesde;
            Session["fechaFin"] = fechaHasta;
            Session["tipoIndicador"] = tipoIndicador;

            var indicadorBl = new IndicadorBl();
            var resultado = new List<Model.ViewData.OportunidadResultado>();
            switch (idExamenAgrupado)
            {
                case 19:
                    resultado = indicadorBl.GetOportunidadResultadoCovid("1", fechaDesdeA, fechaHastaA, idExamenAgrupado, EstablecimientoSeleccionado.IdEstablecimiento);
                    break;
                case 4:
                    resultado = indicadorBl.GetOportunidadResultadoxEstablecimiento(fechaDesdeA, fechaHastaA, idExamenAgrupado, EstablecimientoSeleccionado.IdEstablecimiento);
                    break;
                default:
                    resultado = indicadorBl.GetOportunidadResultado("1", fechaDesdeA, fechaHastaA, idExamenAgrupado, EstablecimientoSeleccionado.IdEstablecimiento);
                    break;
            }
            
            Session["resultado"] = resultado;
            ViewBag.Examen = (string)Session["nombreExamen"];
            return View(resultado);
        }
        [HttpPost]
        public ActionResult indexRechazos(string fechaDesde, string fechaHasta, string examen)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var idExamenAgrupado = (int)(Session["idExamenAgrupado"]);

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            Session["fechaInicio"] = fechaDesde;
            Session["fechaFin"] = fechaHasta;
            //Session["tipoIndicador"] = tipoIndicador;

            var indicadorBl = new IndicadorBl();
            var resultado = new List<Model.ViewData.RechazosINS>();
            {
                resultado = indicadorBl.GetRechazosRom(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }

            Session["resultado"] = resultado;
            ViewBag.Examen = (string)Session["nombreExamen"];
            return View("IndicadorRechazosRomLab",resultado);
        }
        [HttpPost]
        public ActionResult indexRechazosLab(string fechaDesde, string fechaHasta, string examen)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var idExamenAgrupado = (int)(Session["idExamenAgrupado"]);

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            Session["fechaInicio"] = fechaDesde;
            Session["fechaFin"] = fechaHasta;
            //Session["tipoIndicador"] = tipoIndicador;

            var indicadorBl = new IndicadorBl();
            var resultado = new List<Model.ViewData.RechazosINS>();
            {
                resultado = indicadorBl.GetRechazosLab(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }

            Session["resultado"] = resultado;
            ViewBag.Examen = (string)Session["nombreExamen"];
            return View("IndicadorRechazosLab",resultado);
        }
        [HttpPost]
        public ActionResult indexRechazoCodificacion(string fechaDesde, string fechaHasta, string examen)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var idExamenAgrupado = (int)(Session["idExamenAgrupado"]);

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            Session["fechaInicio"] = fechaDesde;
            Session["fechaFin"] = fechaHasta;
            //Session["tipoIndicador"] = tipoIndicador;

            var indicadorBl = new IndicadorBl();
            var resultado = new Model.ViewData.RechazoCodificacion();
            {
                resultado = indicadorBl.GetRechazoCodificacion(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }

            Session["IndicadorRechazoCodificacion"] = resultado;
            ViewBag.Examen = (string)Session["nombreExamen"];
            return View("IndicadorRechazoCodificacion", resultado);
        }

        [HttpPost]
        public ActionResult indexRechazoDatosSolicitud(string fechaDesde, string fechaHasta, string examen)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var idExamenAgrupado = (int)(Session["idExamenAgrupado"]);

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            Session["fechaInicio"] = fechaDesde;
            Session["fechaFin"] = fechaHasta;
            //Session["tipoIndicador"] = tipoIndicador;

            var indicadorBl = new IndicadorBl();
            var resultado = new Model.ViewData.RechazoCodificacion();
            {
                resultado = indicadorBl.GetRechazoDatosSolicitud(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }

            Session["IndicadorRechazoDatosSolicitud"] = resultado;
            ViewBag.Examen = (string)Session["nombreExamen"];
            return View("IndicadorRechazoDatosSolicitud", resultado);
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

        public ActionResult ExportarReportePDF(string FechaInicio, string FechaFin)
        {           
            ViewBag.Examen = (string)Session["nombreExamen"];
            var x = ViewBag.fechaDesde;
            List<Model.ViewData.OportunidadResultado> reporte = new List<Model.ViewData.OportunidadResultado>();
            if (this.Session["resultado"] != null)
            {
                reporte = (List<Model.ViewData.OportunidadResultado>)this.Session["resultado"];
                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");

                string customSwitches = string.Format("--debug-javascript --javascript-delay 500 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
                return new ViewAsPdf("OportunidadPDF", reporte)
                {
                    FileName = "Oportunidad-" + ViewBag.Examen + ".pdf",
                    PageSize = Size.A4,
                    PageOrientation = Orientation.Portrait,
                    PageMargins = new Margins(10, 10, 30, 10),
                    CustomSwitches = customSwitches
                };
            }
            else
            {
                return null;
            }
        }

        public ActionResult ExportarExcel()
        {
            List<Model.ViewData.OportunidadResultado> lista = new List<Model.ViewData.OportunidadResultado>();
            if (this.Session["resultado"] != null)
            {
                lista = (List<Model.ViewData.OportunidadResultado>)this.Session["resultado"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista);
            dtlista.Columns.Remove("idIndicador");
            dtlista.TableName = "Porcentaje Rechazos";
            dtlista.Columns[0].ColumnName = "Total Muestras";
            dtlista.Columns[1].ColumnName = "Año";
            dtlista.Columns[2].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "Rechazos (%)";

            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }


        public ActionResult ExportarReportePDFRechazo(string FechaInicio, string FechaFin)
        {
            ViewBag.Examen = (string)Session["nombreExamen"];
            var x = ViewBag.fechaDesde;
            List<Model.ViewData.RechazosINS> reporte = new List<Model.ViewData.RechazosINS>();
            if (this.Session["resultado"] != null)
            {
                reporte = (List<Model.ViewData.RechazosINS>)this.Session["resultado"];
                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");

                string customSwitches = string.Format("--debug-javascript --javascript-delay 500 --enable-javascript --no-stop-slow-scripts  " +
                                                        "--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);
                return new ViewAsPdf("RechazoPDF", reporte)
                {
                    FileName = "Rechazo-" + ViewBag.Examen + ".pdf",
                    PageSize = Size.A4,
                    PageOrientation = Orientation.Portrait,
                    PageMargins = new Margins(10, 10, 30, 10),
                    CustomSwitches = customSwitches
                };
            }
            else
            {
                return null;
            }
        }

        public ActionResult ExportarExcelRechazo()
        {
            List<Model.ViewData.RechazosINS> lista = new List<Model.ViewData.RechazosINS>();
            if (this.Session["resultado"] != null)
            {
                lista = (List<Model.ViewData.RechazosINS>)this.Session["resultado"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista);
            dtlista.Columns.Remove("idIndicador");
            dtlista.TableName = "Porcentaje Rechazos";
            dtlista.Columns[0].ColumnName = "Total Muestras";
            dtlista.Columns[1].ColumnName = "Año";
            dtlista.Columns[2].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "NroRechazos";
            dtlista.Columns[4].ColumnName = "Porcentaje";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }
        #region ExcelCodificacion
        public ActionResult ExportarExcelRechazoCodificacionIndicador()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.RechazoCodificacionIndicador);
            dtlista.Columns.Remove("idIndicador");
            dtlista.TableName = "Porcentaje Rechazos";
            dtlista.Columns[0].ColumnName = "Total Muestras";
            dtlista.Columns[1].ColumnName = "Año";
            dtlista.Columns[2].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "NroRechazos";
            dtlista.Columns[4].ColumnName = "Porcentaje";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }

        public ActionResult ExportarExcelRechazoCodificacionRanking()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.ListaRechazoRanking);
            dtlista.Columns.Remove("NroMes");
            dtlista.TableName = "Ranking Rechazos";
            dtlista.Columns[0].ColumnName = "Ranking";
            dtlista.Columns[1].ColumnName = "Año";
            dtlista.Columns[2].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "Usuario";
            dtlista.Columns[4].ColumnName = "NroRechazos";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }

        public ActionResult ExportarExcelRechazoCodificacionEstablecimiento()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.ListaRechazoxEstablecimiento);
            dtlista.Columns.Remove("NroMes");
            dtlista.TableName = "Establecimiento Rechazos";
            dtlista.Columns[0].ColumnName = "Año";
            dtlista.Columns[1].ColumnName = "Mes";
            dtlista.Columns[2].ColumnName = "NroRechazos";
            dtlista.Columns[3].ColumnName = "EstablecimientoOrigen";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }

        public ActionResult ExportarExcelRechazoCodificacionEstablecimientoTotal()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.ListaRechazoTotal);
            dtlista.TableName = "Establecimiento Rechazos";
            dtlista.Columns[0].ColumnName = "EstablecimientoOrigen";
            dtlista.Columns[1].ColumnName = "Fecha";
            dtlista.Columns[2].ColumnName = "Anio";
            dtlista.Columns[3].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "Rechazo";
            dtlista.Columns[3].ColumnName = "Usuario";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }
        #endregion

        #region ExcelErrorDatos
        public ActionResult ExportarExcelErrorDatosIndicador()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.RechazoCodificacionIndicador);
            dtlista.Columns.Remove("idIndicador");
            dtlista.TableName = "Porcentaje Rechazos";
            dtlista.Columns[0].ColumnName = "Total Muestras";
            dtlista.Columns[1].ColumnName = "Año";
            dtlista.Columns[2].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "NroRechazos";
            dtlista.Columns[4].ColumnName = "Porcentaje";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }

        public ActionResult ExportarExcelErrorDatosRanking()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.ListaRechazoRanking);
            dtlista.Columns.Remove("NroMes");
            dtlista.TableName = "Ranking Rechazos";
            dtlista.Columns[0].ColumnName = "Ranking";
            dtlista.Columns[1].ColumnName = "Año";
            dtlista.Columns[2].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "Usuario";
            dtlista.Columns[4].ColumnName = "NroRechazos";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }

        public ActionResult ExportarExcelErrorDatosEstablecimiento()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.ListaRechazoxEstablecimiento);
            dtlista.Columns.Remove("NroMes");
            dtlista.TableName = "Establecimiento Rechazos";
            dtlista.Columns[0].ColumnName = "Año";
            dtlista.Columns[1].ColumnName = "Mes";
            dtlista.Columns[2].ColumnName = "NroRechazos";
            dtlista.Columns[3].ColumnName = "EstablecimientoOrigen";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }

        public ActionResult ExportarExcelErrorDatosEstablecimientoTotal()
        {
            Model.ViewData.RechazoCodificacion lista = new Model.ViewData.RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (Model.ViewData.RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista.ListaRechazoTotal);
            dtlista.TableName = "Establecimiento Rechazos";
            dtlista.Columns[0].ColumnName = "EstablecimientoOrigen";
            dtlista.Columns[1].ColumnName = "Fecha";
            dtlista.Columns[2].ColumnName = "Anio";
            dtlista.Columns[3].ColumnName = "Mes";
            dtlista.Columns[3].ColumnName = "Rechazo";
            dtlista.Columns[3].ColumnName = "Usuario";


            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Rechazos");
            }
        }

        #endregion
    }
}
