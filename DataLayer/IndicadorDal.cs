using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System;
using System.Collections.Generic;
using System.Data;
using Model;

namespace DataLayer
{
    public class IndicadorDal : DaoBase
    {
        public IndicadorDal(IDalSettings settings) : base(settings)
        {
        }

        public IndicadorDal() : this(new NetlabSettings())
        {
        }
        public List<Model.ViewData.OportunidadResultado> GetOportunidadResultado(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLS_OportunidadResultadoLabINS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            DataTable dataTable = Execute(objCommand);
            List<Model.ViewData.OportunidadResultado> OportunidadResultadoList = new List<Model.ViewData.OportunidadResultado>();

            foreach (DataRow row in dataTable.Rows)
            {
                Model.ViewData.OportunidadResultado OportunidadResultado = new Model.ViewData.OportunidadResultado
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroOportuno = Converter.GetInt(row, "nroOportuno"),
                    porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                    tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                };
                OportunidadResultadoList.Add(OportunidadResultado);
            }
            return OportunidadResultadoList;
        }
        public List<Model.ViewData.OportunidadResultado> GetOportunidadResultadoCovid(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLS_OportunidadResultadoCovid19");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            InputParameterAdd.Int(objCommand, "idLaboratorio", idLaboratorio);
            DataTable dataTable = Execute(objCommand);
            List<Model.ViewData.OportunidadResultado> OportunidadResultadoList = new List<Model.ViewData.OportunidadResultado>();

            foreach (DataRow row in dataTable.Rows)
            {
                Model.ViewData.OportunidadResultado OportunidadResultado = new Model.ViewData.OportunidadResultado
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroOportuno = Converter.GetInt(row, "nroOportuno"),
                    porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                    tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                };
                OportunidadResultadoList.Add(OportunidadResultado);
            }
            return OportunidadResultadoList;
        }
        public List<Model.ViewData.RechazosINS> GetRechazosRom(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            var objCommand = GetSqlCommand("pNLS_RechazoROMINS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            DataTable dataTable = Execute(objCommand);
            List<Model.ViewData.RechazosINS> LstRechazosINS = new List<Model.ViewData.RechazosINS>();

            foreach (DataRow row in dataTable.Rows)
            {
                Model.ViewData.RechazosINS RechazosINS = new Model.ViewData.RechazosINS
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroRechazo = Converter.GetInt(row, "NroRechazo"),
                    porcRechazo = Converter.GetString(row, "porcRechazos")
                };
                LstRechazosINS.Add(RechazosINS);
            }
            return LstRechazosINS;
        }
        public List<Model.ViewData.RechazosINS> GetRechazosLab(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            var objCommand = GetSqlCommand("pNLS_RechazoLABINS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            DataTable dataTable = Execute(objCommand);
            List<Model.ViewData.RechazosINS> LstRechazosINS = new List<Model.ViewData.RechazosINS>();

            foreach (DataRow row in dataTable.Rows)
            {
                Model.ViewData.RechazosINS RechazosINS = new Model.ViewData.RechazosINS
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroRechazo = Converter.GetInt(row, "NroRechazo"),
                    porcRechazo = Converter.GetString(row, "porcRechazosLab")
                };
                LstRechazosINS.Add(RechazosINS);
            }
            return LstRechazosINS;
        }
        public Model.ViewData.RechazoCodificacion GetRechazoCodificacion(DateTime fechaDesdeA, DateTime fechaHastaA, int idExamenAgrupado)
        {
            var objCommand = GetSqlCommand("pNLS_RechazoCodificacion");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesdeA);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHastaA);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            DataSet dataSet = ExecuteDataSet(objCommand);
            Model.ViewData.RechazoCodificacion RechazoCodificacionINS = new Model.ViewData.RechazoCodificacion();

            DataTable IndicadorRechazo = dataSet.Tables[0];
            DataTable ListaRechazoTotal = dataSet.Tables[1];
            DataTable ListaRechazoxEstablecimiento = dataSet.Tables[2];
            DataTable ListaRechazoRanking = dataSet.Tables[3];

            var RechazoCodificacion = new Model.ViewData.RechazoCodificacion();

            var lis1 = new List<Model.ViewData.RechazoCodificacionIndicador>(); 
            var lis2 = new List<Model.ViewData.RechazoCodificacionTotal>();
            var lis3 = new List<Model.ViewData.RechazoCodificacionEstablecimientoOrigen>();
            var lis4 = new List<Model.ViewData.RechazoCodificacionRanking>();
            foreach (DataRow item in IndicadorRechazo.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionIndicador
                {
                    total = Converter.GetInt(item, "total"),
                    anio = Converter.GetInt(item, "anio"),
                    mes = Converter.GetString(item, "mes"),
                    nroRechazo = Converter.GetInt(item, "NroRechazo"),
                    porcRechazo = Converter.GetString(item, "porcRechazos")
                };
                lis1.Add(xIndicador);
            }
            RechazoCodificacion.RechazoCodificacionIndicador = lis1;
            foreach (DataRow item in ListaRechazoTotal.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionTotal
                {
                    EstablecimientoOrigen = Converter.GetString(item, "EstablecimientoOrigen"),
                    Anio = Converter.GetInt(item, "Anio"),
                    MesNombre = Converter.GetString(item, "MesNombre"),
                    Usuario = Converter.GetString(item, "Usuario"),
                    Rechazo = Converter.GetString(item, "Rechazo")
                };                
                lis2.Add(xIndicador);
            }
            RechazoCodificacion.ListaRechazoTotal = lis2;

            foreach (DataRow item in ListaRechazoxEstablecimiento.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionEstablecimientoOrigen
                {
                    EstablecimientoOrigen = Converter.GetString(item, "EstablecimientoOrigen"),
                    Anio = Converter.GetInt(item, "Anio"),
                    MesNombre = Converter.GetString(item, "MesNombre"),
                    NroRechazos = Converter.GetInt(item, "TotalRechazos")
                };
                lis3.Add(xIndicador);
            }
            RechazoCodificacion.ListaRechazoxEstablecimiento = lis3;

            foreach (DataRow item in ListaRechazoRanking.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionRanking
                {
                    Usuario = Converter.GetString(item, "Usuario"),
                    Anio = Converter.GetInt(item, "Anio"),
                    MesNombre = Converter.GetString(item, "MesNombre"),
                    NroRechazos = Converter.GetInt(item, "r"),
                    Ranking = Converter.GetInt(item, "usuario_rank"),
                };
                lis4.Add(xIndicador);
            }
            RechazoCodificacion.ListaRechazoRanking = lis4;
            return RechazoCodificacion;
        }

        public Model.ViewData.RechazoCodificacion GetRechazoDatosSolicitud(DateTime fechaDesdeA, DateTime fechaHastaA, int idExamenAgrupado)
        {
            var objCommand = GetSqlCommand("pNLS_RechazoIngresoDatos");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesdeA);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHastaA);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            DataSet dataSet = ExecuteDataSet(objCommand);
            Model.ViewData.RechazoCodificacion RechazoCodificacionINS = new Model.ViewData.RechazoCodificacion();

            DataTable IndicadorRechazo = dataSet.Tables[0];
            DataTable ListaRechazoTotal = dataSet.Tables[1];
            DataTable ListaRechazoxEstablecimiento = dataSet.Tables[2];
            DataTable ListaRechazoRanking = dataSet.Tables[3];

            var RechazoCodificacion = new Model.ViewData.RechazoCodificacion();

            var lis1 = new List<Model.ViewData.RechazoCodificacionIndicador>();
            var lis2 = new List<Model.ViewData.RechazoCodificacionTotal>();
            var lis3 = new List<Model.ViewData.RechazoCodificacionEstablecimientoOrigen>();
            var lis4 = new List<Model.ViewData.RechazoCodificacionRanking>();
            foreach (DataRow item in IndicadorRechazo.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionIndicador
                {
                    total = Converter.GetInt(item, "total"),
                    anio = Converter.GetInt(item, "anio"),
                    mes = Converter.GetString(item, "mes"),
                    nroRechazo = Converter.GetInt(item, "NroRechazo"),
                    porcRechazo = Converter.GetString(item, "porcRechazos")
                };
                lis1.Add(xIndicador);
            }
            RechazoCodificacion.RechazoCodificacionIndicador = lis1;
            foreach (DataRow item in ListaRechazoTotal.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionTotal
                {
                    EstablecimientoOrigen = Converter.GetString(item, "EstablecimientoOrigen"),
                    Anio = Converter.GetInt(item, "Anio"),
                    MesNombre = Converter.GetString(item, "MesNombre"),
                    Usuario = Converter.GetString(item, "Usuario"),
                    Rechazo = Converter.GetString(item, "Rechazo")
                };
                lis2.Add(xIndicador);
            }
            RechazoCodificacion.ListaRechazoTotal = lis2;

            foreach (DataRow item in ListaRechazoxEstablecimiento.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionEstablecimientoOrigen
                {
                    EstablecimientoOrigen = Converter.GetString(item, "EstablecimientoOrigen"),
                    Anio = Converter.GetInt(item, "Anio"),
                    MesNombre = Converter.GetString(item, "MesNombre"),
                    NroRechazos = Converter.GetInt(item, "TotalRechazos")
                };
                lis3.Add(xIndicador);
            }
            RechazoCodificacion.ListaRechazoxEstablecimiento = lis3;

            foreach (DataRow item in ListaRechazoRanking.Rows)
            {
                var xIndicador = new Model.ViewData.RechazoCodificacionRanking
                {
                    Usuario = Converter.GetString(item, "Usuario"),
                    Anio = Converter.GetInt(item, "Anio"),
                    MesNombre = Converter.GetString(item, "MesNombre"),
                    NroRechazos = Converter.GetInt(item, "r"),
                    Ranking = Converter.GetInt(item, "usuario_rank"),
                };
                lis4.Add(xIndicador);
            }
            RechazoCodificacion.ListaRechazoRanking = lis4;
            return RechazoCodificacion;
        }
        public List<Model.ViewData.OportunidadResultado> GetOportunidadResultadoxEstablecimiento(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLS_OportunidadResultadobyEESS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idLaboratorio);
            DataTable dataTable = Execute(objCommand);
            List<Model.ViewData.OportunidadResultado> OportunidadResultadoList = new List<Model.ViewData.OportunidadResultado>();

            foreach (DataRow row in dataTable.Rows)
            {
                Model.ViewData.OportunidadResultado OportunidadResultado = new Model.ViewData.OportunidadResultado
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroOportuno = Converter.GetInt(row, "nroOportuno"),
                    porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                    tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                };
                OportunidadResultadoList.Add(OportunidadResultado);
            }
            return OportunidadResultadoList;
        }
    }
}
