using Model;
using DataLayer;
using System;
using System.Collections.Generic;
using System.Data;
namespace BusinessLayer
{
    public class IndicadorBl
    {
        public List<Model.ViewData.OportunidadResultado> GetOportunidadResultado(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            using (var Indicador = new IndicadorDal())
            {
               return Indicador.GetOportunidadResultado(tipoIdicador, fechaDesde, fechaHasta, idExamenAgrupado,idLaboratorio);
            }
        }
        public List<Model.ViewData.OportunidadResultado> GetOportunidadResultadoCovid(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetOportunidadResultadoCovid(tipoIdicador, fechaDesde, fechaHasta, idExamenAgrupado, idLaboratorio);
            }
        }
        public List<Model.ViewData.RechazosINS> GetRechazosRom(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazosRom(fechaDesde, fechaHasta, idExamenAgrupado);
            }
        }
        public List<Model.ViewData.RechazosINS> GetRechazosLab(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazosLab(fechaDesde, fechaHasta, idExamenAgrupado);
            }
        }
        public Model.ViewData.RechazoCodificacion GetRechazoCodificacion(DateTime fechaDesdeA, DateTime fechaHastaA, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazoCodificacion(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }
        }
        public Model.ViewData.RechazoCodificacion GetRechazoDatosSolicitud(DateTime fechaDesdeA, DateTime fechaHastaA, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazoDatosSolicitud(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }
        }
        public List<Model.ViewData.OportunidadResultado> GetOportunidadResultadoxEstablecimiento(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetOportunidadResultadoxEstablecimiento(fechaDesde, fechaHasta, idExamenAgrupado, idLaboratorio);
            }
        }
        public ReporteGenExpertTotal GetReporteGenExpert(string Anio, string mesInicio, string mesFin, string Region, string Establecimiento)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetReporteGenExpert(Anio, mesInicio, mesFin, Region, Establecimiento);
            }
        }
    }
}
