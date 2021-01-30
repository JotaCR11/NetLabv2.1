using BusinessLayer;
using ClosedXML.Excel;
using NetLab.Extensions.ActionResults;
using NetLab.Models;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using static Model.ViewData.MuestraCodificacionVd;

namespace NetLab.Controllers
{
    public class MuestraCodificacionController : ParentController
    {
        // GET: MuestraCodificacion
        public ActionResult Index()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Generar(GenerarCodigos model)
        {
            var muestraBl = new MuestraBl();
            var codigosgenerados = muestraBl.GenerarCodigosMasivoRetorno(model.CantidadMuestras, model.IdEstablecimiento, Logueado.idUsuario);
            ViewBag.CodigosGenerados = JsonConvert.SerializeObject(codigosgenerados);
            return PartialView("_CodigosGenerados", codigosgenerados);
        }

        public ActionResult ExportarCodigosExcel(string codigosgeneradosjson)
        {
            List<CodigosGenerados> codigosgenerados = JsonConvert.DeserializeObject<List<CodigosGenerados>>(codigosgeneradosjson);

            try
            {
                using (XLWorkbook wb = new XLWorkbook())
                {
                    wb.Worksheets.Add(ConvertToDataTable(codigosgenerados));
                    wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                    wb.Style.Font.Bold = true;
                    return new ExcelResult(wb, "CodigosGenerados");
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public DataTable ConvertToDataTable<T>(IList<T> data)
        {
            PropertyDescriptorCollection properties = TypeDescriptor.GetProperties(typeof(T));
            DataTable table = new DataTable("codigos");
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

        public ActionResult ImprimirCodigosExcel(string codigosgeneradosjson)
        {
            List<CodigosGenerados> codigosgenerados = JsonConvert.DeserializeObject<List<CodigosGenerados>>(codigosgeneradosjson);
            List<PDFCodigoMuestraModel> lista = new List<PDFCodigoMuestraModel>();
            string urlTemp = string.Empty;
            foreach (var item in codigosgenerados)
            {
                lista.Add(new PDFCodigoMuestraModel()
                {
                    codigo = item.Codificacion,
                    url = Url.Content("~") + "QR/Images/" + item.Codificacion + ".png",
                    cantidad = 1,
                    Tipo = "B"
                });

                lista.Add(new PDFCodigoMuestraModel()
                {
                    codigo = item.Codificacion,
                    url = Url.Content("~") + "QR/Images/" + item.Codificacion + ".png",
                    cantidad = 1,
                    Tipo = "B"
                });

                urlTemp = Url.Content("~") + "QR/WFCodBar.aspx?barcode=" + item.CodigoLineal +
                    "&MODE=" + 1 +
                    "&PFMT=" + 0 +
                    "&IR=" + 20 +
                    "&X=" + "0.300" +
                    "&Left_Margin=" + "0.05" +
                    "&Top_Margin=" + "0.05" +
                    "&FORMAT=" + "GIF";
                lista.Add(new PDFCodigoMuestraModel()
                {
                    codigo = item.CodigoLineal,
                    url = urlTemp,
                    cantidad = 1,
                    Tipo = "Q"
                });
            }

            return View(lista);
        }
    }
}