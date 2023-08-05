using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Model;
//using NetLab.App_Code;
//using System.Linq.Dynamic.Core;

namespace NetLab.Helpers
{
    public class Validaciones
    {
        public List<string> ValidarFechas(List<OrdenExamen> ordenexamenList, DateTime fechahoraIngreso, Guid idExamen)
        {
            var mensajesValidacion = new List<string>();
            //var validaciones = StaticCache.ObtenerValidaciones().Where(x=> x.IdExamen == idExamen).ToList();
            //ordenexamenList.Where(x => (x.FechaEdicion - x.FechaRegistro).TotalHours >= 10);
            //validaciones.ForEach(v =>
            //{
            //    StringBuilder sb = new StringBuilder();
            //    sb.AppendFormat("({0} - {1}).TotalHours {2} {3}", v.ColumnaComparacion01, v.ColumnaComparacion02, v.SignoComparacion, v.HorasComparacion);
            //    var result = ordenexamenList.AsQueryable().Where(sb.ToString());
            //});

            return mensajesValidacion;
        }
    }
}