using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System;
using System.Collections.Generic;
using System.Data;
using Model;
using Model.ViewData;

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
        public vdOportunidadLaboratorio GetOportunidadResultado(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            //var objCommand = GetSqlCommand("pNLS_OportunidadResultadoLabINS");
            var objCommand = GetSqlCommand("pNLS_OportunidadResultadoLabOrquestador");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);


            var OportunidadResultadoList = new List<OportunidadResultado>();
            var OportunidadResultadoNominalList = new List<OportunidadLaboratorioNominal>();
            var OportunidadResultadoAnteriorList = new List<OportunidadResultado>();

            DataSet ds = ExecuteDataSet(objCommand);
            int totalTables = ds.Tables.Count;
            DataTable dt = ds.Tables[0];
            DataTable dt1 = ds.Tables[1];
            DataTable dt2 = null;
            foreach (DataRow row in dt.Rows)
            {
                OportunidadResultadoList.Add(new OportunidadResultado
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroOportuno = Converter.GetInt(row, "nroOportuno"),
                    porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                    tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                });
            }
            foreach (DataRow row in dt1.Rows)
            {
                OportunidadResultadoNominalList.Add(new OportunidadLaboratorioNominal
                {
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    anio = Converter.GetString(row, "Anio"),
                    nroMes = Converter.GetInt(row, "iMes"),
                    nombreMes = Converter.GetString(row, "Mes"),
                    oportuno = Converter.GetInt(row, "Oportuno"),
                    EstablecimientoOrigen = Converter.GetString(row, "EstablecimientoOrigen"),
                    EstablecimientoDestino = Converter.GetString(row, "EstablecimientoDestino"),
                    codigoMuestra = Converter.GetString(row, "codigoMuestra"),
                    fechaAgregarExamen = Converter.GetString(row, "FechaAgregarExamen"),
                    fechaRecepcionRom = Converter.GetString(row, "FechaRecepcionRom"),
                    fechaVerificacion = Converter.GetString(row, "FechaVerificacion")
                });
            }

            if (totalTables == 3)
            {
                dt2 = ds.Tables[2];
                foreach (DataRow row in dt2.Rows)
                {
                    OportunidadResultadoAnteriorList.Add(new OportunidadResultado
                    {
                        total = Converter.GetInt(row, "Total"),
                        anio = Converter.GetInt(row, "Anio"),
                        mes = Converter.GetString(row, "Mes"),
                        nroOportuno = Converter.GetInt(row, "NroOportuno"),
                        porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                        tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                    });
                }
            }

            if (totalTables == 6)
            {
                foreach (DataRow row in ds.Tables[5].Rows)
                {
                    OportunidadResultadoAnteriorList.Add(new OportunidadResultado
                    {
                        total = Converter.GetInt(row, "Total"),
                        anio = Converter.GetInt(row, "Anio"),
                        mes = Converter.GetString(row, "Mes"),
                        nroOportuno = Converter.GetInt(row, "NroOportuno"),
                        porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                        tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                    });
                }
            }

            if (totalTables == 4)
            {
                DataTable dtDx = ds.Tables[2];
                foreach (DataRow row in dtDx.Rows)
                {
                    OportunidadResultadoList.Add(new OportunidadResultado
                    {
                        total = Converter.GetInt(row, "Total"),
                        anio = Converter.GetInt(row, "Anio"),
                        mes = Converter.GetString(row, "Mes"),
                        nroOportuno = Converter.GetInt(row, "NroOportuno"),
                        porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                        tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                    });
                } 
            }
            return new vdOportunidadLaboratorio() { ListaOportunidadResultado = OportunidadResultadoList, ListaOportunidadLaboratorioNominal = OportunidadResultadoNominalList, ListaOportunidadResultadoAnterior = OportunidadResultadoAnteriorList };
        }
        public vdOportunidadLaboratorio GetOportunidadResultadoCovid(string tipoIdicador, DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLS_OportunidadResultadoCovid19");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            InputParameterAdd.Int(objCommand, "idLaboratorio", idLaboratorio);


            var OportunidadResultadoList = new List<OportunidadResultado>();
            var OportunidadResultadoNominalList = new List<OportunidadLaboratorioNominal>();

            DataSet ds = ExecuteDataSet(objCommand);
            DataTable dt = ds.Tables[0];
            DataTable dt1 = ds.Tables[1];

            foreach (DataRow row in dt.Rows)
            {
                OportunidadResultadoList.Add(new OportunidadResultado
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroOportuno = Converter.GetInt(row, "nroOportuno"),
                    porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                    tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo"),
                    tipo = Converter.GetString(row, "tipo")
                });
            }
            foreach (DataRow row in dt1.Rows)
            {
                OportunidadResultadoNominalList.Add(new OportunidadLaboratorioNominal
                {
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    anio = Converter.GetString(row, "Anio"),
                    nroMes = Converter.GetInt(row, "iMes"),
                    nombreMes = Converter.GetString(row, "Mes"),
                    oportuno = Converter.GetInt(row, "Oportuno"),
                    EstablecimientoOrigen = Converter.GetString(row, "EstablecimientoOrigen"),
                    EstablecimientoDestino = Converter.GetString(row, "EstablecimientoDestino"),
                    codigoMuestra = Converter.GetString(row, "codigoMuestra"),
                    fechaAgregarExamen = Converter.GetString(row, "FechaAgregarExamen"),
                    fechaRecepcionRom = Converter.GetString(row, "FechaRecepcionRom"),
                    fechaVerificacion = Converter.GetString(row, "FechaVerificacion")
                });
            }

            return new vdOportunidadLaboratorio() { ListaOportunidadResultado = OportunidadResultadoList, ListaOportunidadLaboratorioNominal = OportunidadResultadoNominalList };
        }
        public vdRechazoLaboratorio GetRechazosRom(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            var objCommand = GetSqlCommand("pNLS_RechazoROMINS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            //DataTable dataTable = Execute(objCommand);
            DataSet ds = ExecuteDataSet(objCommand);
            DataTable dt = ds.Tables[0];
            DataTable dt1 = ds.Tables[1];


            List<RechazosINS> LstRechazosINS = new List<Model.ViewData.RechazosINS>();
            List<RechazoNominal> LstRechazoNominal = new List<Model.ViewData.RechazoNominal>();
           

            foreach (DataRow row in dt.Rows)
            {
                LstRechazoNominal.Add(new RechazoNominal
                {
                    Anio = Converter.GetString(row, "Anio"),
                    Mes = Converter.GetString(row, "Mes"),
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    codigoMuestra = Converter.GetString(row, "codificacion"),
                    rechazo = Converter.GetString(row, "Rechazo"),
                    tipoMuestra = Converter.GetString(row, "TipoMuestra"),
                    establecimientoOrigen = Converter.GetString(row, "EstablecimientoOrigen"),
                    establecimientoEnvio = Converter.GetString(row, "EstablecimientoEnvio")
                });
            }
            foreach (DataRow row in dt1.Rows)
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
            return new vdRechazoLaboratorio() { ListaRechazos = LstRechazosINS, ListaRechazosNominal = LstRechazoNominal };
        }
        public vdRechazoLaboratorio GetRechazosLab(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            var objCommand = GetSqlCommand("pNLS_RechazoLABINS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);

            List<RechazosINS> LstRechazosINS = new List<Model.ViewData.RechazosINS>();
            List<RechazoNominal> LstRechazoNominal = new List<Model.ViewData.RechazoNominal>();
            DataSet ds = ExecuteDataSet(objCommand);
            DataTable dt = ds.Tables[0];
            DataTable dt1 = ds.Tables[1];

            foreach (DataRow row in dt1.Rows)
            {
                LstRechazosINS.Add(new RechazosINS
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroRechazo = Converter.GetInt(row, "NroRechazo"),
                    porcRechazo = Converter.GetString(row, "porcRechazosLab")
                });
            }
            foreach (DataRow row in dt.Rows)
            {
                LstRechazoNominal.Add(new RechazoNominal
                {
                    Anio = Converter.GetString(row, "Anio"),
                    Mes = Converter.GetString(row, "Mes"),
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    codigoMuestra = Converter.GetString(row, "codificacion"),
                    rechazo = Converter.GetString(row, "Rechazo"),
                    tipoMuestra = Converter.GetString(row, "TipoMuestra"),
                    establecimientoOrigen = Converter.GetString(row, "EstablecimientoOrigen"),
                    establecimientoEnvio = Converter.GetString(row, "EstablecimientoEnvio")
                });
            }
            return new vdRechazoLaboratorio() { ListaRechazos = LstRechazosINS, ListaRechazosNominal = LstRechazoNominal };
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
        public vdOportunidadLaboratorio GetOportunidadResultadoxEstablecimiento(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado, int idLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLS_OportunidadResultadobyEESS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idLaboratorio);
            var OportunidadResultadoList = new List<OportunidadResultado>();
            var OportunidadResultadoNominalList = new List<OportunidadLaboratorioNominal>();

            DataSet ds = ExecuteDataSet(objCommand);
            DataTable dt = ds.Tables[0];
            DataTable dt1 = ds.Tables[1];

            foreach (DataRow row in dt.Rows)
            {
                OportunidadResultadoList.Add(new OportunidadResultado
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroOportuno = Converter.GetInt(row, "nroOportuno"),
                    porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                    tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                });
            }
            foreach (DataRow row in dt.Rows)
            {
                OportunidadResultadoNominalList.Add(new OportunidadLaboratorioNominal
                {
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    anio = Converter.GetString(row, "Anio"),
                    nroMes = Converter.GetInt(row, "iMes"),
                    nombreMes = Converter.GetString(row, "Mes"),
                    oportuno = Converter.GetInt(row, "Oportuno"),
                    EstablecimientoOrigen = Converter.GetString(row, "EstablecimientoOrigen"),
                    EstablecimientoDestino = Converter.GetString(row, "EstablecimientoDestino"),
                    codigoMuestra = Converter.GetString(row, "codigoMuestra"),
                    fechaAgregarExamen = Converter.GetString(row, "FechaAgregarExamen"),
                    fechaRecepcionRom = Converter.GetString(row, "FechaRecepcionRom"),
                    fechaVerificacion = Converter.GetString(row, "FechaVerificacion")
                });
            }
            foreach (DataRow row in dt1.Rows)
            {
                var OportunidadResultado = new OportunidadResultado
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



            return new vdOportunidadLaboratorio() { ListaOportunidadResultado = OportunidadResultadoList, ListaOportunidadLaboratorioNominal = OportunidadResultadoNominalList };
        }
        public ReporteGenExpertTotal GetReporteGenExpert(string Anio, string mesInicio, string mesFin, string Region, string Establecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_TBCGenExpertIndicadorGeneral");
            InputParameterAdd.Varchar(objCommand, "Anio", Anio);
            InputParameterAdd.Varchar(objCommand, "MesInicio", mesInicio);
            InputParameterAdd.Varchar(objCommand, "MesFin", mesFin);
            InputParameterAdd.Varchar(objCommand, "Region", Region);
            InputParameterAdd.Varchar(objCommand, "Establecimiento", Establecimiento);
            DataSet dataSet = ExecuteDataSet(objCommand);


            DataTable dataTable = dataSet.Tables[0];
            DataTable reporteDisa = dataSet.Tables[1];
            DataTable reporteEESS = dataSet.Tables[2];
            DataTable reporteEficiencia = dataSet.Tables[3];

            var GetReporteGenExpert = new ReporteGenExpertTotal();
            List<ReporteGenExpert> GetReporteGenExpertList = new List<ReporteGenExpert>();

            foreach (DataRow row in dataTable.Rows)
            {
                ReporteGenExpert xReporteGenExpert = new ReporteGenExpert
                {
                    id = Converter.GetInt(row, "id"),
                    Departamento = Converter.GetString(row, "Departamento"),
                    Disa = Converter.GetString(row, "Disa"),
                    Establecimiento = Converter.GetString(row, "Establecimiento"),
                    Mes = Converter.GetString(row, "Mes"),
                    iMes = Converter.GetInt(row, "iMes"),
                    totalProcesado = Converter.GetInt(row, "totalProcesado"),
                    totalRifDetectada = Converter.GetInt(row, "totalRifDetectada"),
                    RifDetectada = Converter.GetString(row, "RifDetectada"),
                    totalRifNoDet = Converter.GetInt(row, "totalRifNoDet"),
                    RifNoDetectada = Converter.GetString(row, "RifNoDetectada"),
                    totalRifIndet = Converter.GetInt(row, "totalRifIndet"),
                    RifIndeterminada = Converter.GetString(row, "RifIndeterminada"),
                    totalMTBNoDetec = Converter.GetInt(row, "totalMTBNoDetec"),
                    MtbNoDetectado = Converter.GetString(row, "MtbNoDetectado"),
                    totalError = Converter.GetInt(row, "totalError"),
                    Error = Converter.GetString(row, "Error"),
                    totalInvalido = Converter.GetInt(row, "totalInvalido"),
                    Invalido = Converter.GetString(row, "Invalido"),
                    totalSinRes = Converter.GetInt(row, "totalSinRes"),
                    SinResultado = Converter.GetString(row, "SinResultado"),
                    TasaPositividadMTB = Converter.GetString(row, "TasaPositividadMTB"),
                    TasaResisRif = Converter.GetString(row, "TasaResisRif"),
                    TasaPruebaFalla = Converter.GetString(row, "TasaPruebaFalla"),
                    Eficiencia = Converter.GetString(row, "eficiencia"),
                    nroPruebasEquipo = Converter.GetInt(row, "nroPruebasEquipo")
                };
                GetReporteGenExpertList.Add(xReporteGenExpert);
            }

            List<ReporteGenExpertDisa> GetReporteGenExperDisatList = new List<ReporteGenExpertDisa>();

            foreach (DataRow row in reporteDisa.Rows)
            {
                ReporteGenExpertDisa xReporteGenExpertDisa = new ReporteGenExpertDisa
                {
                    Disa = Converter.GetString(row, "Disa"),
                    Mes = Converter.GetString(row, "Mes"),
                    iMes = Converter.GetInt(row, "iMes"),
                    totalProcesado = Converter.GetInt(row, "Total")
                };
                GetReporteGenExperDisatList.Add(xReporteGenExpertDisa);
            }

            List<ReporteGenExpertEstablecimiento> GetReporteGenExperEESSList = new List<ReporteGenExpertEstablecimiento>();

            foreach (DataRow row in reporteEESS.Rows)
            {
                ReporteGenExpertEstablecimiento xReporteGenExpertEESS = new ReporteGenExpertEstablecimiento
                {
                    Establecimiento = Converter.GetString(row, "Establecimiento"),
                    Mes = Converter.GetString(row, "Mes"),
                    iMes = Converter.GetInt(row, "iMes"),
                    totalProcesado = Converter.GetInt(row, "Total")
                };
                GetReporteGenExperEESSList.Add(xReporteGenExpertEESS);
            }

            List<ReporteGenExpertEficiencia> GetReporteGenExpertEficienciaList = new List<ReporteGenExpertEficiencia>();
            foreach (DataRow row in reporteEficiencia.Rows)
            {
                ReporteGenExpertEficiencia xReporteGenExpertEficiencia = new ReporteGenExpertEficiencia
                {
                    Disa = Converter.GetString(row, "disa"),
                    Establecimiento = Converter.GetString(row, "Establecimiento"),
                    anio = Converter.GetInt(row, "Anio"),
                    Enero = Converter.GetString(row, "Enero"),
                    Febrero = Converter.GetString(row, "Febrero"),
                    Marzo = Converter.GetString(row, "Marzo"),
                    Abril = Converter.GetString(row, "Abril"),
                    Mayo = Converter.GetString(row, "Mayo"),
                    Junio = Converter.GetString(row, "Junio"),
                    Julio = Converter.GetString(row, "Julio"),
                    Agosto = Converter.GetString(row, "Agosto"),
                    Septiembre = Converter.GetString(row, "Septiembre"),
                    Octubre = Converter.GetString(row, "Octubre"),
                    Noviembre = Converter.GetString(row, "Noviembre"),
                    Diciembre = Converter.GetString(row, "Diciembre")
                };
                GetReporteGenExpertEficienciaList.Add(xReporteGenExpertEficiencia);
            }
            GetReporteGenExpert.ReporteGenExpert = GetReporteGenExpertList;
            GetReporteGenExpert.ReporteGenExpertDisa = GetReporteGenExperDisatList;
            GetReporteGenExpert.ReporteGenExpertEESS = GetReporteGenExperEESSList;
            GetReporteGenExpert.ReporteGenExpertEficiencia = GetReporteGenExpertEficienciaList;

            return GetReporteGenExpert;
        }

        public IndicadorDesempenioProductividadLPA GetReporteDesempenioProdutividadLPA(DateTime desde, DateTime hasta, int tipoExamen, int idEstablecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_ReporteDesepeñoLPA");

            InputParameterAdd.DateTime(objCommand, "fechaini", desde);
            InputParameterAdd.DateTime(objCommand, "fechafin", hasta);
            InputParameterAdd.Int(objCommand, "idTipoExamen", tipoExamen);
            InputParameterAdd.Int(objCommand, "idLabDestino", idEstablecimiento);
            DataSet dataSet = ExecuteDataSet(objCommand);

            DataTable dtRespuesta = dataSet.Tables[0];
            DataTable dtIndeterminado = dataSet.Tables[1];
            DataTable dtRechazoEsputo = dataSet.Tables[2];
            DataTable dtRechazoCultivo = dataSet.Tables[3];
            DataTable dtCultivoNegativo = dataSet.Tables[4];
            DataTable dtContaminiacion = dataSet.Tables[5];
            DataTable dtResumen = dataSet.Tables[6];


            var ListOportunidadRespuesta = new List<IndicadorPorcentaje>();

            foreach (DataRow row in dtRespuesta.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["NroOportuno"]),
                    porcOportunidad = Convert.ToString(row["porcOportunidad"]),
                    tiempoCatalogo = Convert.ToInt32(row["tiempoCatalogo"])
                };
                ListOportunidadRespuesta.Add(xIndicadorPorcentaje);
            }

            List<IndicadorPorcentaje> OportunidadResultadoIndeterminado = new List<IndicadorPorcentaje>();

            foreach (DataRow row in dtIndeterminado.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["nroMuestrasIndeterminados"]),
                    porcOportunidad = Convert.ToString(row["porcIndeterminados"])
                };
                OportunidadResultadoIndeterminado.Add(xIndicadorPorcentaje);
            }

            List<IndicadorPorcentaje> RechazoEsputo = new List<IndicadorPorcentaje>();

            foreach (DataRow row in dtRechazoEsputo.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["NroRechazo"]),
                    porcOportunidad = Convert.ToString(row["porcRechazosLab"])
                };
                RechazoEsputo.Add(xIndicadorPorcentaje);
            }

            List<IndicadorPorcentaje> RechazoCultivo = new List<IndicadorPorcentaje>();
            foreach (DataRow row in dtRechazoCultivo.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["NroRechazo"]),
                    porcOportunidad = Convert.ToString(row["porcRechazosLab"])
                };
                RechazoCultivo.Add(xIndicadorPorcentaje);
            }

            List<IndicadorPorcentaje> esputoCultivoNegativo = new List<IndicadorPorcentaje>();
            foreach (DataRow row in dtCultivoNegativo.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["totalCultioNeg"]),
                    porcOportunidad = Convert.ToString(row["porcTotalCultivo"])
                };
                esputoCultivoNegativo.Add(xIndicadorPorcentaje);
            }
            List<IndicadorPorcentaje> CultivoContaminado = new List<IndicadorPorcentaje>();
            foreach (DataRow row in dtContaminiacion.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["totalCultioConta"]),
                    porcOportunidad = Convert.ToString(row["porcTotalCultivoConta"])
                };
                CultivoContaminado.Add(xIndicadorPorcentaje);
            }
            List<ResumenIndicadorDesempenioProductividad> resumen = new List<ResumenIndicadorDesempenioProductividad>();
            foreach (DataRow row in dtResumen.Rows)
            {
                ResumenIndicadorDesempenioProductividad xIndicadorPorcentaje = new ResumenIndicadorDesempenioProductividad
                {
                    Nro = Convert.ToInt32(row["Nro"]),
                    Periodo = Convert.ToString(row["Periodo"]),
                    Laboratorio = Convert.ToString(row["Laboratorio"]),
                    TiempoRespuesta = Convert.ToString(row["Tiempo_Respuesta"]),
                    Indeterminado = Convert.ToString(row["Indeterminados"]),
                    RechazoEsputo = Convert.ToString(row["Rechazo_Esputos"]),
                    RechazoCultivo = Convert.ToString(row["Rechazo_Cultivos"]),
                    ResultadoCultivoNegativo = Convert.ToString(row["Esputos_LPA_cultivo_negativo"]),
                    ResultadoCultivoContaminado = Convert.ToString(row["Porcentaje_Contaminados"])
                };
                resumen.Add(xIndicadorPorcentaje);
            }
            IndicadorDesempenioProductividadLPA xIndicadorDesempenioProductividadLPA = new IndicadorDesempenioProductividadLPA()
            {
                OportunidadRespuesta = ListOportunidadRespuesta,
                OportunidadResultadoIndeterminado = OportunidadResultadoIndeterminado,
                RechazoEsputo = RechazoEsputo,
                RechazoCultivo = RechazoCultivo,
                ResultadoCultivoNegativo = esputoCultivoNegativo,
                ResultadoCultivoContaminado = CultivoContaminado,
                Resumen = resumen
            };

            return xIndicadorDesempenioProductividadLPA;
        }
        public IndicadorDesempenioProductividadPanel GetReporteDesempenioProdutividadPanel(DateTime desde, DateTime hasta, int idEstablecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_ReporteDesepeñoPanel");

            InputParameterAdd.DateTime(objCommand, "fechaini", desde);
            InputParameterAdd.DateTime(objCommand, "fechafin", hasta);            
            InputParameterAdd.Int(objCommand, "idLabDestino", idEstablecimiento);
            DataSet dataSet = ExecuteDataSet(objCommand);

            DataTable dtRespuesta = dataSet.Tables[0];
            DataTable dtIndeterminado = dataSet.Tables[1];
            DataTable dtRechazoEsputo = dataSet.Tables[2];
            DataTable dtRechazoCultivo = dataSet.Tables[3];
            DataTable dtContaminiacion = dataSet.Tables[4];
            DataTable dtResumen = dataSet.Tables[5];


            var ListOportunidadRespuesta = new List<IndicadorPorcentaje>();

            foreach (DataRow row in dtRespuesta.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["NroOportuno"]),
                    porcOportunidad = Convert.ToString(row["porcOportunidad"]),
                    tiempoCatalogo = Convert.ToInt32(row["tiempoCatalogo"])
                };
                ListOportunidadRespuesta.Add(xIndicadorPorcentaje);
            }

            List<IndicadorPorcentaje> OportunidadResultadoIndeterminado = new List<IndicadorPorcentaje>();

            foreach (DataRow row in dtIndeterminado.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["nroMuestrasIndeterminados"]),
                    porcOportunidad = Convert.ToString(row["porcIndeterminados"])
                };
                OportunidadResultadoIndeterminado.Add(xIndicadorPorcentaje);
            }

            List<IndicadorPorcentaje> RechazoEsputo = new List<IndicadorPorcentaje>();

            foreach (DataRow row in dtRechazoEsputo.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["NroRechazo"]),
                    porcOportunidad = Convert.ToString(row["porcRechazosLab"])
                };
                RechazoEsputo.Add(xIndicadorPorcentaje);
            }

            List<IndicadorPorcentaje> RechazoCultivo = new List<IndicadorPorcentaje>();
            foreach (DataRow row in dtRechazoCultivo.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["NroRechazo"]),
                    porcOportunidad = Convert.ToString(row["porcRechazosLab"])
                };
                RechazoCultivo.Add(xIndicadorPorcentaje);
            }
           
            List<IndicadorPorcentaje> CultivoContaminado = new List<IndicadorPorcentaje>();
            foreach (DataRow row in dtContaminiacion.Rows)
            {
                IndicadorPorcentaje xIndicadorPorcentaje = new IndicadorPorcentaje
                {
                    idIndicador = Convert.ToInt32(row["idIndicador"]),
                    anio = Convert.ToInt32(row["Anio"]),
                    total = Convert.ToInt32(row["Total"]),
                    mes = Convert.ToString(row["Mes"]),
                    nroOportuno = Convert.ToInt32(row["totalCultioConta"]),
                    porcOportunidad = Convert.ToString(row["porcTotalCultivoConta"])
                };
                CultivoContaminado.Add(xIndicadorPorcentaje);
            }
            List<ResumenIndicadorDesempenioProductividad> resumen = new List<ResumenIndicadorDesempenioProductividad>();
            foreach (DataRow row in dtResumen.Rows)
            {
                ResumenIndicadorDesempenioProductividad xIndicadorPorcentaje = new ResumenIndicadorDesempenioProductividad
                {
                    Nro = Convert.ToInt32(row["Nro"]),
                    Periodo = Convert.ToString(row["Periodo"]),
                    Laboratorio = Convert.ToString(row["Laboratorio"]),
                    TiempoRespuesta = Convert.ToString(row["Tiempo_Respuesta"]),
                    Indeterminado = Convert.ToString(row["Indeterminados_NoDesarrollo"]),
                    RechazoEsputo = Convert.ToString(row["Rechazo_Cultivos_Solido"]),
                    RechazoCultivo = Convert.ToString(row["Rechazo_Cultivos_Liquido"]),
                    ResultadoCultivoContaminado = Convert.ToString(row["Porcentaje_Contaminados"])
                };
                resumen.Add(xIndicadorPorcentaje);
            }
            IndicadorDesempenioProductividadPanel xIndicadorDesempenioProductividadPanel = new IndicadorDesempenioProductividadPanel()
            {
                OportunidadRespuesta = ListOportunidadRespuesta,
                OportunidadResultadoIndeterminado = OportunidadResultadoIndeterminado,
                RechazoCultivoSolido = RechazoEsputo,
                RechazoCultivoLiquido = RechazoCultivo,                
                ResultadoCultivoContaminado = CultivoContaminado,
                Resumen = resumen
            };

            return xIndicadorDesempenioProductividadPanel;
        }

        public vdOportunidadLaboratorio GetOportunidadResultadoLabINS(DateTime fechaDesde, DateTime fechaHasta, int idExamenAgrupado)
        {
            var objCommand = GetSqlCommand("pNLS_IndicadorOportunidadResultadoLabINS");
            InputParameterAdd.DateTime(objCommand, "fechaini", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechafin", fechaHasta);
            InputParameterAdd.Int(objCommand, "idExamenAgrupado", idExamenAgrupado);

            var OportunidadResultadoList = new List<OportunidadResultado>();
            var OportunidadResultadoNominalList = new List<OportunidadLaboratorioNominal>();

            DataSet ds = ExecuteDataSet(objCommand);
            int totalTables = ds.Tables.Count;
            DataTable dt = ds.Tables[0];
            DataTable dt1 = ds.Tables[1];
            //DataTable dt2 = null;
            foreach (DataRow row in dt.Rows)
            {
                OportunidadResultadoList.Add(new OportunidadResultado
                {
                    total = Converter.GetInt(row, "total"),
                    anio = Converter.GetInt(row, "anio"),
                    mes = Converter.GetString(row, "mes"),
                    nroOportuno = Converter.GetInt(row, "nroOportuno"),
                    porcOportunidad = Converter.GetString(row, "porcOportunidad"),
                    tiempoCatalogo = Converter.GetString(row, "tiempoCatalogo")
                });
            }
            foreach (DataRow row in dt1.Rows)
            {
                OportunidadResultadoNominalList.Add(new OportunidadLaboratorioNominal
                {
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    anio = Converter.GetString(row, "Anio"),
                    nroMes = Converter.GetInt(row, "iMes"),
                    nombreMes = Converter.GetString(row, "Mes"),
                    oportuno = Converter.GetInt(row, "Oportuno"),
                    EstablecimientoOrigen = Converter.GetString(row, "EstablecimientoOrigen"),
                    EstablecimientoDestino = Converter.GetString(row, "EstablecimientoDestino"),
                    codigoMuestra = Converter.GetString(row, "codigoMuestra"),
                    fechaAgregarExamen = Converter.GetString(row, "FechaAgregarExamen"),
                    fechaRecepcionRom = Converter.GetString(row, "FechaRecepcionRom"),
                    fechaVerificacion = Converter.GetString(row, "FechaVerificacion")
                });
            }
            return new vdOportunidadLaboratorio() 
            { 
                ListaOportunidadResultado = OportunidadResultadoList, 
                ListaOportunidadLaboratorioNominal = OportunidadResultadoNominalList 
            };
        }
    }
}
