using Model;
using DataLayer;
using System;
using System.Collections.Generic;
using Model.ViewData;
namespace BusinessLayer
{
    public class IndicadorBl
    {
        public vdOportunidadLaboratorio GetOportunidadResultado(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            using (var Indicador = new IndicadorDal())
            {
               return Indicador.GetOportunidadResultado(tipoIdicador, fechaDesde, fechaHasta, idExamenAgrupado,idLaboratorio);
            }
        }
        public vdOportunidadLaboratorio GetOportunidadResultadoCovid(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetOportunidadResultadoCovid(tipoIdicador, fechaDesde, fechaHasta, idExamenAgrupado, idLaboratorio);
            }
        }
        public vdRechazoLaboratorio GetRechazosRom(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazosRom(fechaDesde, fechaHasta, idExamenAgrupado);
            }
        }
        public vdRechazoLaboratorio GetRechazosLab(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazosLab(fechaDesde, fechaHasta, idExamenAgrupado);
            }
        }
        public RechazoCodificacion GetRechazoCodificacion(DateTime fechaDesdeA, DateTime fechaHastaA, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazoCodificacion(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }
        }
        public RechazoCodificacion GetRechazoDatosSolicitud(DateTime fechaDesdeA, DateTime fechaHastaA, int idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetRechazoDatosSolicitud(fechaDesdeA, fechaHastaA, idExamenAgrupado);
            }
        }
        public vdOportunidadLaboratorio GetOportunidadResultadoxEstablecimiento(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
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
        public IndicadorDesempenioProductividadLPA GetReporteDesempenioProdutividadLPA(DateTime desde, DateTime hasta, int tipoExamen, int idEstablecimiento)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetReporteDesempenioProdutividadLPA(desde, hasta, tipoExamen, idEstablecimiento);
            }
        }
        public IndicadorDesempenioProductividadPanel GetReporteDesempenioProdutividadPanel(DateTime desde, DateTime hasta, int idEstablecimiento)
        {
            using (var Indicador = new IndicadorDal())
            {
                return Indicador.GetReporteDesempenioProdutividadPanel(desde, hasta,idEstablecimiento);
            }
        }
    }
}
