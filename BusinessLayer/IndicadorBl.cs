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
        public vdOportunidadLaboratorio GetOportunidadResultadoLabINS(string fechaDesde, string fechaHasta, string idExamenAgrupado)
        {
            using (var Indicador = new IndicadorDal())
            {
                DateTime _FechaDesde = Convert.ToDateTime(fechaDesde);
                DateTime _FechaHasta = Convert.ToDateTime(fechaHasta);
                int _IdExamenAgrupado = Convert.ToInt32(idExamenAgrupado);

                if (_IdExamenAgrupado == 4)
                {
                    return Indicador.GetOportunidadResultadoxEstablecimiento(_FechaDesde, _FechaHasta, _IdExamenAgrupado, 24020);
                }
                else if (_IdExamenAgrupado == 19)
                {
                    return Indicador.GetOportunidadResultadoCovid("1", _FechaDesde, _FechaHasta, _IdExamenAgrupado, 24023);
                }
                else if (_IdExamenAgrupado == 5 &&
                    _IdExamenAgrupado == 6 &&
                    _IdExamenAgrupado == 11 &&
                    _IdExamenAgrupado == 13 &&
                    _IdExamenAgrupado == 14 &&
                    _IdExamenAgrupado == 17 &&
                    _IdExamenAgrupado == 21 &&
                    _IdExamenAgrupado == 22 &&
                    _IdExamenAgrupado == 26 &&
                    _IdExamenAgrupado == 27)
                {
                    return Indicador.GetOportunidadResultado("1", _FechaDesde, _FechaHasta, _IdExamenAgrupado, 0);
                }
                else
                {
                    return Indicador.GetOportunidadResultadoLabINS(_FechaDesde, _FechaHasta, _IdExamenAgrupado);
                }
            }
        }
    }
}
