using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BusinessLayer;
using Model;
using NetLab.App_Code;
using Rotativa;
using Rotativa.Options;
using Size = Rotativa.Options.Size;

namespace NetLab.Controllers
{
    public class DashboardGenExpertController : ParentController
    {
        // GET: DashboardGenExpert
        public ActionResult Index(string Anio, string hddRegion, string hddMes, string hddEstablecimiento)
        {
            var indicadorBl = new IndicadorBl();
            var establecimientoGenExpert = StaticCache.CargarEstablecimientosGenExpert();
            int establecimientoUsuario = EstablecimientoSeleccionado.IdEstablecimiento;
            ReporteGenExpertTotal reporteGenExpertTotal = new ReporteGenExpertTotal();
            var ListaEstablecimientoPermitido = new List<Establecimiento>();
            var ListaDisa = new List<Establecimiento>();
            var ListaEstablecimiento = new List<Establecimiento>();
            var datoEESS = new List<cargaFiltroEstablecimientos>();
            var listaNacional = new List<ReporteGenExpertNacional>();
            string mesDesde = "1";
            string mesHasta = "12";
            if (!String.IsNullOrEmpty(hddMes))
            {
                var filtroMes = hddMes.Split(',');
                mesDesde = filtroMes[0].Trim();
                mesHasta = filtroMes[filtroMes.Count() - 1].Trim();
            }
            if (String.IsNullOrWhiteSpace(Anio))
            {
                Anio = "2022";
            }

            ViewBag.Anio = Anio;
            ViewBag.MesDesde = DevuelveNombreMes(int.Parse(mesDesde));
            ViewBag.MesHasta = DevuelveNombreMes(int.Parse(mesHasta));
            ViewBag.Region = string.IsNullOrWhiteSpace(hddRegion) ? "Todos" : hddRegion;
            ViewBag.Establecimientos = string.IsNullOrWhiteSpace(hddEstablecimiento) ? "Todos" : hddEstablecimiento;

            if (establecimientoUsuario == 983 || establecimientoUsuario == 24020)
            {
                ListaDisa = establecimientoGenExpert.GroupBy(p => p.NombreDisa).Select(g => g.First()).ToList();

                establecimientoGenExpert.ForEach(x =>
                {
                    datoEESS.Add(new cargaFiltroEstablecimientos()
                    {
                        establecimiento = x.Nombre,
                        disa = x.NombreDisa
                    });
                });
                reporteGenExpertTotal = indicadorBl.GetReporteGenExpert(Anio, mesDesde, mesHasta, hddRegion, hddEstablecimiento);
            }
            else
            {
                ListaEstablecimientoPermitido = establecimientoGenExpert.Where(x => x.IdEstablecimiento == establecimientoUsuario).ToList();
                ListaDisa = ListaEstablecimientoPermitido.GroupBy(p => p.NombreDisa).Select(g => g.First()).ToList();
                ListaEstablecimiento = ListaEstablecimientoPermitido.GroupBy(p => p.Nombre).Select(g => g.First()).ToList();
                reporteGenExpertTotal = indicadorBl.GetReporteGenExpert(Anio, mesDesde, mesHasta, ListaEstablecimiento.First().NombreDisa, ListaEstablecimiento.First().Nombre);
            }


            ViewBag.Disas = ListaDisa;
            ViewBag.Establecimiento = ListaEstablecimientoPermitido;
            var nDisas = reporteGenExpertTotal.ReporteGenExpertDisa
                                  .GroupBy(p => new { p.Disa })
                                  .Select(g => g.First())
                                  .ToList();
            var nEstablecimiento = reporteGenExpertTotal.ReporteGenExpertEESS
                                  .GroupBy(p => new { p.Establecimiento })
                                  .Select(g => g.First())
                                  .ToList();

            decimal totalTasaPositividad = 0;
            decimal totalResistencia = 0;
            decimal totalMuestrasProc = 0;
            decimal totalEficiencia = 0;

            Dictionary<string, Dictionary<string, string>> valores = new Dictionary<string, Dictionary<string, string>>();
            var cabecera = new List<string>();
            var props = new ReporteGenExpert().GetType().GetProperties();

            props.ToList().ForEach(prop =>
            {
                //valores.Add(
                //    prop.Name,
                //    new ReporteGenExpert().GetType().GetProperty(prop.Name).GetValue(new ReporteGenExpert(), null) as String);
                if (prop.Name.ToLower() != "id" &&
                    prop.Name.ToLower() != "disa" &&
                    prop.Name.ToLower() != "establecimiento" &&
                    prop.Name.ToLower() != "imes" &&
                    prop.Name.ToLower() != "departamento" &&
                    prop.Name.ToLower() != "mes")
                {
                    cabecera.Add(prop.Name);
                }
            });
            int TotalProcNacional = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalProcesado);
            decimal TasaPositividadMTB = 0;
            decimal TasaPruebaFalla = 0;
            decimal TasaResisRif = 0;
            decimal Efic = 0;

            reporteGenExpertTotal.ReporteGenExpert.ForEach(a =>
            {
                var PosiMTB = string.IsNullOrEmpty(a.TasaPositividadMTB) ? 0 : decimal.Parse(a.TasaPositividadMTB);
                TasaPositividadMTB = TasaPositividadMTB + PosiMTB;

                var falla = string.IsNullOrEmpty(a.TasaPruebaFalla) ? 0 : decimal.Parse(a.TasaPruebaFalla);
                TasaPruebaFalla = TasaPruebaFalla + falla;

                var ResisRifa = string.IsNullOrEmpty(a.TasaResisRif) ? 0 : decimal.Parse(a.TasaResisRif);
                TasaResisRif = TasaResisRif + ResisRifa;

                var Eficiencia = string.IsNullOrEmpty(a.Eficiencia) ? 0 : decimal.Parse(a.Eficiencia);
                Efic = Efic + Eficiencia;
            });
            listaNacional.Add(new ReporteGenExpertNacional()
            {
                totalProcesado = TotalProcNacional,
                totalRifDetectada = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalRifDetectada),
                RifDetectada = Math.Round(decimal.Parse(reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalRifDetectada).ToString()) * 100 / decimal.Parse(TotalProcNacional.ToString()), 2).ToString(),
                totalRifNoDet = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalRifNoDet),
                RifNoDetectada = Math.Round(decimal.Parse(reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalRifNoDet).ToString()) * 100 / decimal.Parse(TotalProcNacional.ToString()), 2).ToString(),
                totalRifIndet = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalRifIndet),
                RifIndeterminada = Math.Round(decimal.Parse(reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalRifIndet).ToString()) * 100 / decimal.Parse(TotalProcNacional.ToString()), 2).ToString(),
                totalMTBNoDetec = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalMTBNoDetec),
                MtbNoDetectado = Math.Round(decimal.Parse(reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalMTBNoDetec).ToString()) * 100 / decimal.Parse(TotalProcNacional.ToString()), 2).ToString(),
                totalError = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalError),
                Error = Math.Round(decimal.Parse(reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalError).ToString()) * 100 / decimal.Parse(TotalProcNacional.ToString()), 2).ToString(),
                totalInvalido = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalInvalido),
                Invalido = Math.Round(decimal.Parse(reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalInvalido).ToString()) * 100 / decimal.Parse(TotalProcNacional.ToString()), 2).ToString(),
                totalSinRes = reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalSinRes),
                SinResultado = Math.Round(decimal.Parse(reporteGenExpertTotal.ReporteGenExpert.Sum(x => x.totalSinRes).ToString()) * 100 / decimal.Parse(TotalProcNacional.ToString()), 2).ToString(),

                TasaPositividadMTB = Math.Round(TasaPositividadMTB / 12, 2).ToString(),
                TasaPruebaFalla = Math.Round(TasaPruebaFalla / 12, 2).ToString(),
                TasaResisRif = Math.Round(TasaResisRif / 12, 2).ToString(),
                Eficiencia = Math.Round(Efic / 12, 2).ToString()
            });

            reporteGenExpertTotal.ReporteGenExpertNacional = listaNacional;

            foreach (var item in nEstablecimiento)
            {
                var grupo = reporteGenExpertTotal.ReporteGenExpert.Where(x => x.Establecimiento == item.Establecimiento).ToList();
                Dictionary<string, string> dict = new Dictionary<string, string>();
                decimal totalproc = 0;
                decimal sumaPorc = 0;
                int nroPruebas = grupo.FirstOrDefault().nroPruebasEquipo;
                int nroMes = grupo.LastOrDefault().iMes;
                foreach (var citem in cabecera)
                {
                    string sRow = "";
                    var suma = grupo.Select(x => x.GetType().GetProperty(citem).GetValue(x)).ToList();
                    var sumatotal = suma.Sum(x => string.IsNullOrWhiteSpace(x.ToString()) ? 0 : Convert.ToDecimal(x));

                    if (citem == "totalProcesado")
                    {
                        totalproc = ((decimal)sumatotal);
                        sRow = "Total de Muestras Procesadas";
                    }

                    // calcular el % de cada concepto
                    if (citem == "RifDetectada")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalRifDetectada").Value) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Porc. Rif. Detectada";
                    }
                    if (citem == "RifNoDetectada")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalRifNoDet").Value) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Porc. Rif. No Detectada";
                    }
                    if (citem == "RifIndeterminada")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalRifIndet").Value) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Porc. Rif. Indeterimada";
                    }
                    if (citem == "MtbNoDetectado")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalMTBNoDetec").Value) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Porc. MTB No Detectada";
                    }
                    if (citem == "Error")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalError").Value) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Porc. Error";
                    }
                    if (citem == "Invalido")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalInvalido").Value) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Porc. Inválido";
                    }
                    if (citem == "SinResultado")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalSinRes").Value) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Porc. Sin Resultado";
                    }
                    if (citem == "TasaPositividadMTB")
                    {
                        sumaPorc = ((decimal.Parse(dict.First(d => d.Key == "totalRifDetectada").Value) + decimal.Parse(dict.First(d => d.Key == "totalRifNoDet").Value)) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Tasa Positividad MTB";
                    }
                    if (citem == "TasaResisRif")
                    {
                        sumaPorc = (decimal.Parse(dict.First(d => d.Key == "totalRifDetectada").Value) / (decimal.Parse(dict.First(d => d.Key == "totalRifDetectada").Value) + decimal.Parse(dict.First(d => d.Key == "totalRifNoDet").Value))) * 100;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Tasa Resistencia Rifampicina";
                    }

                    if (citem == "TasaPruebaFalla")
                    {
                        sumaPorc = ((decimal.Parse(dict.First(d => d.Key == "totalError").Value) + decimal.Parse(dict.First(d => d.Key == "totalInvalido").Value) + decimal.Parse(dict.First(d => d.Key == "totalSinRes").Value)) * 100) / totalproc;
                        sumatotal = Math.Round(sumaPorc, 1);
                        sRow = "Tasa Prueba Falla";
                    }
                    if (citem == "nroPruebasEquipo")
                    {
                        sumatotal = nroPruebas;
                        sRow = "Nro de Pruebas";
                    }
                    if (citem == "Eficiencia" && nroPruebas > 0)
                    {
                        //
                        sumatotal = Math.Round(sumatotal / nroMes, 2);
                    }
                    //
                    dict.Add(string.IsNullOrWhiteSpace(sRow) ? citem : sRow, sumatotal.ToString());
                }

                valores.Add(item.Establecimiento, dict);
            }

            ViewBag.DatoValores = valores;
            Session["DatosValores"] = valores;
            foreach (var item in reporteGenExpertTotal.ReporteGenExpert)
            {
                if (!string.IsNullOrEmpty(item.TasaPositividadMTB))
                {
                    totalTasaPositividad += decimal.Parse(item.TasaPositividadMTB);
                }
                if (!string.IsNullOrEmpty(item.TasaResisRif))
                {
                    totalResistencia += decimal.Parse(item.TasaResisRif);
                }
                if (!string.IsNullOrEmpty(item.Eficiencia))
                {
                    totalEficiencia += decimal.Parse(item.Eficiencia);
                }
                totalMuestrasProc += item.totalProcesado;
            }
            ViewBag.MuestrasProcesadas = totalMuestrasProc;
            ViewBag.PositividadMTB = totalTasaPositividad / reporteGenExpertTotal.ReporteGenExpert.Count();
            ViewBag.Resistencia = totalResistencia / reporteGenExpertTotal.ReporteGenExpert.Count();
            ViewBag.Eficiencia = totalEficiencia / reporteGenExpertTotal.ReporteGenExpert.Count();

            var listDisa = new List<datoDisa>();
            foreach (var item in nDisas)
            {
                var list = new List<string>();
                for (int i = 1; i <= 12; i++)
                {
                    string a = "0";
                    if (reporteGenExpertTotal.ReporteGenExpertDisa.Where(q => q.Disa == item.Disa && q.iMes == i).Any())
                    {
                        a = reporteGenExpertTotal.ReporteGenExpertDisa.Where(x => x.Disa == item.Disa && x.iMes == i).FirstOrDefault().totalProcesado.ToString();
                    }
                    list.Add(a);
                }

                var xdisa = new datoDisa()
                {
                    Disa = item.Disa,
                    Valor = list
                };

                listDisa.Add(xdisa);
            }
            var listEESS = new List<datoEESS>();
            foreach (var item in nEstablecimiento)
            {
                var listEESS1 = new List<string>();
                for (int i = 1; i <= 12; i++)
                {
                    string a = "0";
                    if (reporteGenExpertTotal.ReporteGenExpertEESS.Where(q => q.Establecimiento == item.Establecimiento && q.iMes == i).Any())
                    {
                        a = reporteGenExpertTotal.ReporteGenExpertEESS.Where(x => x.Establecimiento == item.Establecimiento && x.iMes == i).FirstOrDefault().totalProcesado.ToString();
                    }
                    listEESS1.Add(a);
                }

                var xEESS = new datoEESS()
                {
                    Establecimiento = item.Establecimiento,
                    Valor = listEESS1
                };

                listEESS.Add(xEESS);
            }

            ViewBag.DatoDisa = ListaDisa;
            ViewBag.DatoEESS = datoEESS;

            ViewBag.DatoDisaGrafico = listDisa;
            ViewBag.DatoEESSGrafico = listEESS;


            Session["Anio"] = Anio;
            Session["MesDesde"] = DevuelveNombreMes(int.Parse(mesDesde));
            Session["MesHasta"] = DevuelveNombreMes(int.Parse(mesHasta));
            Session["sRegion"] = string.IsNullOrWhiteSpace(hddRegion) ? "Todos" : hddRegion;
            Session["Establecimientos"] = string.IsNullOrWhiteSpace(hddEstablecimiento) ? "Todos" : hddEstablecimiento;
            return View(reporteGenExpertTotal);
        }
        string DevuelveNombreMes(int nroMes)
        {
            DateTime date = new DateTime(2020, nroMes, 1);

            return date.ToString("MMMM").ToUpper();
        }
        public ActionResult ExportarReportePDF(string orientacionReporte)
        {
            // 
            ViewBag.Examen = "COMPLEJO MYCOBACTERIUM TUBERCULOSIS [IDENTIFICACIÓN] Y RIFAMPICINA [SUSCEPTIBILIDAD] POR METODO DE AMPLIFICACIÓN AUTOMATIZADA DEL ÁCIDO NUCLEICO EN TIEMPO REAL PARA LA DETECCIÓN SIMULTÁNEA DE LA TUBERCULOSIS";


            ViewBag.Anio = Session["Anio"];
            ViewBag.MesDesde = Session["MesDesde"];
            ViewBag.MesHasta = Session["MesHasta"];
            ViewBag.Region = Session["sRegion"];
            ViewBag.Establecimientos = Session["Establecimientos"];
            if (this.Session["DatosValores"] != null)
            {
                ViewBag.DatoValores = this.Session["DatosValores"];
                //string header = Url.Action("HeaderPDF", "DashboardGenExpert", null, "https");
                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
                string header = Server.MapPath("~/Views/DashboardGenExpert/CabHeader.html");



                if (orientacionReporte == "1")
                {
                    string customSwitches1 = string.Format("--header-html  \"{0}\" " +
                               "--header-spacing \"2\" " +
                               "--margin-bottom \"30mm\" " +
                               "--footer-html \"{1}\" " +
                               "--footer-spacing \"10\" " +
                               "--footer-font-size \"10\" " + //get paging in center of footer
                               "--header-font-size \"10\" ", header, footer);
                    return new ViewAsPdf("ReporteGenExpert", null)
                    {
                        //FileName = "ReporteGenExpert.pdf",
                        //PageSize = Size.A4,
                        PageOrientation = Orientation.Portrait,
                        PageMargins = new Margins { Bottom = 30, Left = 5, Right = 5, Top = 30 },
                        CustomSwitches = customSwitches1
                    };
                }

                if (orientacionReporte == "2")
                {
                    string customSwitches2 = string.Format("--header-html  \"{0}\" " +
                               "--header-spacing \"2\" " +
                               "--margin-bottom \"20mm\" " +
                               "--footer-html \"{1}\" " +
                               "--footer-spacing \"10\" " +
                               "--footer-font-size \"10\" " + //get paging in center of footer
                               "--header-font-size \"10\" ", header, footer);
                    return new ViewAsPdf("ReporteGenExpert", null)
                    {
                        //FileName = "ReporteGenExpert.pdf",
                        //PageSize = Size.A4,
                        PageOrientation = Orientation.Landscape,
                        PageMargins = new Margins { Bottom = 30, Left = 5, Right = 5, Top = 30 },
                        CustomSwitches = customSwitches2
                    };
                }

                return null;
            }
            else
            {
                return null;
            }
        }

        public ActionResult HeaderPDF()
        {
            return View("HeaderPDF");
        }
    }
}