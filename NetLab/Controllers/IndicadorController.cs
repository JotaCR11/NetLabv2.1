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
using Model.ViewData;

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
                case 130:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 5800";
                    break;
                case 14:
                    ViewBag.Examen = "RECUENTO DE LINFOCITOS T CD4,CD8,CD3 - Citometro BD FACSCanto II";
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
                case 11:
                    ViewBag.Examen = "PANEL DE SENSIBILIDAD A DROGAS ANTITUBERCULOSIS EN MEDIO DE CULTIVO LÍQUIDO CON INDICADOR DE CRECIMIENTO PARA MICOBACTERIAS";
                    break;

                case 26:
                    ViewBag.Examen = "COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RIFAMPICINA [SUSCEPTIBILIDAD] POR METODO DE AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN SIMULTÁNEA DE LA TUBERCULOSIS (GENEXPERT MTB/RIF)";
                    break;
                case 27:
                    ViewBag.Examen = "AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN DE LA RESISTENCIA A DROGAS ANTI-TUBERCULOSIS DE PRIMERA Y SEGUNDA LÍNEA (GENEXPERT MTB/XDR)";
                    break;
                case 23:
                    ViewBag.Examen = "Monkey Pox";
                    break;
                case 28:
                    ViewBag.Examen = "ELISA para detección de Rotavirus";
                    break;
                case 29:
                    ViewBag.Examen = "RT-PCR en tiempo real para Enterovirus";
                    break;
                case 30:
                    ViewBag.Examen = "PCR Multiplex para detección de los cuatro serotipos del virus Dengue";
                    break;
                case 131:
                    ViewBag.Examen = "RECUENTO DE LINFOCITOS T CD4,CD8,CD3";
                    break;
                case 31:
                    ViewBag.Examen = "PCR ADN Proviral para del Diagnóstico de VIH-1";
                    break;
                case 15:
                    ViewBag.Examen = "Genotipificación de Virus de Inmunodeficiencia Huamana (VIH)(SUCEPTIBILIDAD)";
                    break;
                case 200:
                    ViewBag.Examen = "PCR Multiplex en tiempo real para la detección del virus SARS-CoV-2";
                    break;
                case 33:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Rubéola";
                    break;
                case 34:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Rubéola";
                    break;
                case 35:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Rubéola";
                    break;
                case 36:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Sarampión";
                    break;
                case 37:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Sarampión";
                    break;
                case 38:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Sarampión";
                    break;
                case 39:
                    ViewBag.Examen = "PCR en tiempo real para el diagnóstico de Leptospirosis";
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
                case 130:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 5800";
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
                case 23:
                    ViewBag.Examen = "Monkey Pox";
                    break;
                case 30:
                    ViewBag.Examen = "PCR Multiplex para detección de los cuatro serotipos del virus Dengue";
                    break;
                case 31:
                    ViewBag.Examen = "PCR ADN Proviral para del Diagnóstico de VIH-1";
                    break;
                case 15:
                    ViewBag.Examen = "Genotipificación de Virus de Inmunodeficiencia Huamana (VIH)(SUCEPTIBILIDAD)";
                    break;
                case 200:
                    ViewBag.Examen = "PCR Multiplex en tiempo real para la detección del virus SARS-CoV-2";
                    break;
                case 33:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Rubéola";
                    break;
                case 34:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Rubéola";
                    break;
                case 35:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Rubéola";
                    break;
                case 36:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Sarampión";
                    break;
                case 37:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Sarampión";
                    break;
                case 38:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Sarampión";
                    break;
                case 39:
                    ViewBag.Examen = "PCR en tiempo real para el diagnóstico de Leptospirosis";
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
                case 130:
                    ViewBag.Examen = "CUANTIFICACIÓN DE CARGA VIRAL VIH-1 MEDIANTE PCR EN TIEMPO REAL - PLATAFORMA DE COBAS 5800";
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
                case 11:
                    ViewBag.Examen = "PANEL DE SENSIBILIDAD A DROGAS ANTITUBERCULOSIS EN MEDIO DE CULTIVO LÍQUIDO CON INDICADOR DE CRECIMIENTO PARA MICOBACTERIAS";
                    break;
                case 23:
                    ViewBag.Examen = "Monkey Pox";
                    break;
                case 30:
                    ViewBag.Examen = "PCR Multiplex para detección de los cuatro serotipos del virus Dengue";
                    break;
                case 31:
                    ViewBag.Examen = "PCR ADN Proviral para del Diagnóstico de VIH-1";
                    break;
                case 15:
                    ViewBag.Examen = "Genotipificación de Virus de Inmunodeficiencia Huamana (VIH)(SUCEPTIBILIDAD)";
                    break;
                case 200:
                    ViewBag.Examen = "PCR Multiplex en tiempo real para la detección del virus SARS-CoV-2";
                    break;
                case 33:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Rubéola";
                    break;
                case 34:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Rubéola";
                    break;
                case 35:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Rubéola";
                    break;
                case 36:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Sarampión";
                    break;
                case 37:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Sarampión";
                    break;
                case 38:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Sarampión";
                    break;
                case 39:
                    ViewBag.Examen = "PCR en tiempo real para el diagnóstico de Leptospirosis";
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
                case 23:
                    ViewBag.Examen = "Monkey Pox";
                    break;
                case 30:
                    ViewBag.Examen = "PCR Multiplex para detección de los cuatro serotipos del virus Dengue";
                    break;
                case 31:
                    ViewBag.Examen = "PCR ADN Proviral para del Diagnóstico de VIH-1";
                    break;
                case 15:
                    ViewBag.Examen = "Genotipificación de Virus de Inmunodeficiencia Huamana (VIH)(SUCEPTIBILIDAD)";
                    break;
                case 200:
                    ViewBag.Examen = "PCR Multiplex en tiempo real para la detección del virus SARS-CoV-2";
                    break;
                case 33:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Rubéola";
                    break;
                case 34:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Rubéola";
                    break;
                case 35:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Rubéola";
                    break;
                case 36:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Sarampión";
                    break;
                case 37:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Sarampión";
                    break;
                case 38:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Sarampión";
                    break;
                case 39:
                    ViewBag.Examen = "PCR en tiempo real para el diagnóstico de Leptospirosis";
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
                case 23:
                    ViewBag.Examen = "Monkey Pox";
                    break;
                case 30:
                    ViewBag.Examen = "PCR Multiplex para detección de los cuatro serotipos del virus Dengue";
                    break;
                case 31:
                    ViewBag.Examen = "PCR ADN Proviral para del Diagnóstico de VIH-1";
                    break;
                case 15:
                    ViewBag.Examen = "Genotipificación de Virus de Inmunodeficiencia Huamana (VIH)(SUCEPTIBILIDAD)";
                    break;
                case 200:
                    ViewBag.Examen = "PCR Multiplex en tiempo real para la detección del virus SARS-CoV-2";
                    break;
                case 33:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Rubéola";
                    break;
                case 34:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Rubéola";
                    break;
                case 35:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Rubéola";
                    break;
                case 36:
                    ViewBag.Examen = "PCR en tiempo real para la detección del virus Sarampión";
                    break;
                case 37:
                    ViewBag.Examen = "Elisa IgM para la detección del virus Sarampión";
                    break;
                case 38:
                    ViewBag.Examen = "Elisa IgG para la detección del virus Sarampión";
                    break;
                case 39:
                    ViewBag.Examen = "PCR en tiempo real para el diagnóstico de Leptospirosis";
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
            var resultado = new vdOportunidadLaboratorio();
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
            var resultado = new vdRechazoLaboratorio();
            {
                resultado = indicadorBl.GetRechazosRom(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }

            Session["resultado"] = resultado;
            ViewBag.Examen = (string)Session["nombreExamen"];
            return View("IndicadorRechazosRomLab", resultado);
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


            var resultado = new IndicadorBl().GetRechazosLab(fechaDesdeA, fechaHastaA, idExamenAgrupado);

            Session["resultado"] = resultado;
            ViewBag.Examen = (string)Session["nombreExamen"];
            return View("IndicadorRechazosLab", resultado);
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
            var resultado = new RechazoCodificacion();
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
            var resultado = new RechazoCodificacion();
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
            if (this.Session["resultado"] != null)
            {
                var Data = (vdOportunidadLaboratorio)this.Session["resultado"];

                var reporte = Data.ListaOportunidadResultado;
                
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
            var Data = new vdOportunidadLaboratorio();
            if (this.Session["resultado"] != null)
            {
                Data = (vdOportunidadLaboratorio)this.Session["resultado"];

                var listaDatos = Data.ListaOportunidadResultado;
                var listaDatosNominal = Data.ListaOportunidadLaboratorioNominal;


                var dtlista = new DataTable("dtlista");
                dtlista = ConvertToDataTable(listaDatos);
                dtlista.Columns.Remove("idIndicador");
                dtlista.TableName = "Porcentaje Oportunidad";
                dtlista.Columns[0].ColumnName = "Total Muestras";
                dtlista.Columns[1].ColumnName = "Año";
                dtlista.Columns[2].ColumnName = "Mes";
                dtlista.Columns[3].ColumnName = "Muestras Oportunas";
                dtlista.Columns[4].ColumnName = "Oportunidad (%)";

                DataTable dtlista2 = new DataTable("dtlista2");
                dtlista2 = ConvertToDataTable(listaDatosNominal);
                dtlista2.TableName = "Nominal";
                dtlista2.Columns[0].ColumnName = "codigoOrden";
                dtlista2.Columns[1].ColumnName = "Año";
                dtlista2.Columns[2].ColumnName = "nro Mes";
                dtlista2.Columns[3].ColumnName = "Mes";
                dtlista2.Columns[4].ColumnName = "oportuno";
                dtlista2.Columns[5].ColumnName = "establecimientoOrigen";
                dtlista2.Columns[6].ColumnName = "establecimientoEnvio";
                dtlista2.Columns[7].ColumnName = "codigoMuestra";
                dtlista2.Columns[8].ColumnName = "fechaAgregarExamen";
                dtlista2.Columns[9].ColumnName = "fechaRecepcionRom";
                dtlista2.Columns[10].ColumnName = "fechaVerificacion";

                using (XLWorkbook wb = new XLWorkbook())
                {
                    wb.Worksheets.Add(dtlista, "Porcentajes");
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;


                    wb.Worksheets.Add(dtlista2, "Detalle");
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;


                    return new ExcelResult(wb, "Oportunidad");
                }
            }
            else
            {
                return null;
            }
        }


        public ActionResult ExportarReportePDFRechazo(string FechaInicio, string FechaFin)
        {
            ViewBag.Examen = (string)Session["nombreExamen"];
            var x = ViewBag.fechaDesde;
            List<RechazosINS> reporte = new List<RechazosINS>();
            if (this.Session["resultado"] != null)
            {
                reporte = (List<RechazosINS>)this.Session["resultado"];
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
            var Data = new vdRechazoLaboratorio();

            var listaRechazos = new List<RechazosINS>();
            var listaRechazoNominal = new List<RechazoNominal>();
            if (this.Session["resultado"] != null)
            {
                Data = (vdRechazoLaboratorio)this.Session["resultado"];

                listaRechazos = Data.ListaRechazos;
                listaRechazoNominal = Data.ListaRechazosNominal;
                var dtlista = new DataTable("dtlista");
                dtlista = ConvertToDataTable(listaRechazos);
                dtlista.Columns.Remove("idIndicador");
                dtlista.TableName = "Porcentaje Rechazos";
                dtlista.Columns[0].ColumnName = "Total Muestras";
                dtlista.Columns[1].ColumnName = "Año";
                dtlista.Columns[2].ColumnName = "Mes";
                dtlista.Columns[3].ColumnName = "NroRechazos";
                dtlista.Columns[4].ColumnName = "Porcentaje";

                DataTable dtlista2 = new DataTable("dtlista2");
                dtlista2 = ConvertToDataTable(listaRechazoNominal);
                dtlista2.TableName = "Nominal";
                dtlista2.Columns[0].ColumnName = "Anio";
                dtlista2.Columns[1].ColumnName = "Mes";
                dtlista2.Columns[2].ColumnName = "codigoOrden";
                dtlista2.Columns[3].ColumnName = "codigoMuestra";
                dtlista2.Columns[4].ColumnName = "rechazo";
                dtlista2.Columns[5].ColumnName = "tipoMuestra";
                dtlista2.Columns[6].ColumnName = "establecimientoOrigen";
                dtlista2.Columns[7].ColumnName = "establecimientoEnvio";
                using (XLWorkbook wb = new XLWorkbook())
                {

                    wb.Worksheets.Add(dtlista, "Porcentajes");
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;


                    wb.Worksheets.Add(dtlista2, "Detalle");
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;


                    return new ExcelResult(wb, "Rechazos");
                }
            }
            else
            {
                return null;
            }
        }

        public ActionResult IndicadorOportunidadLaboratorioINS(string page, string fechaDesde, string fechaHasta, string idExamenAgrupado)
        {
            if (page != null)
            {
                var bl = new IndicadorBl();
                var oportunidad = bl.GetOportunidadResultadoLabINS(fechaDesde, fechaHasta, idExamenAgrupado);
                Session["resultado"] = oportunidad;
                return View(oportunidad);
            }
            else
            {
                return View();
            } 
        }

        public JsonResult GetEnfermedadExamenAgrupado()
        {
            var ExamenBl = new ExamenBl();
            var lista = ExamenBl.GetEnfermedadExamenAgrupado();
            return Json(lista, JsonRequestBehavior.AllowGet);
        }

        #region ExcelCodificacion
        public ActionResult ExportarExcelRechazoCodificacionIndicador()
        {
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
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
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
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
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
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
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoCodificacion"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoCodificacion"];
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
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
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
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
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
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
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
            RechazoCodificacion lista = new RechazoCodificacion();
            if (this.Session["IndicadorRechazoDatosSolicitud"] != null)
            {
                lista = (RechazoCodificacion)Session["IndicadorRechazoDatosSolicitud"];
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
