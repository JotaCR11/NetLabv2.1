using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using DataLayer.DalConverter;
using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model.Entomologia;

namespace DataLayer
{
    public class EntomologiaDal : DaoBase
    {
        public EntomologiaDal(IDalSettings settings) : base(settings)
        {
        }
        public EntomologiaDal() : this(new NetlabSettings())
        {
        }
        public DatosGenerales DatosGenerales(int tipo)
        {
            var objCommand = GetSqlCommand("Entomologia.pNLS_DatoGeneral");
            InputParameterAdd.Int(objCommand, "tipo", tipo);
            DataTable dt = Execute(objCommand);
            DatosGenerales dg = new DatosGenerales();
            switch (tipo)
            {
                case 1:
                    dg.tipoVector = (from DataRow row in dt.Rows
                                     select new TipoVector
                                     {
                                         idTipoVector = Converter.GetInt(row, "idTipoVector"),
                                         descripcion = Converter.GetString(row, "descripcion")
                                     }).ToList();
                    break;
                case 2:
                    dg.tipoColeccion = (from DataRow row in dt.Rows
                                        select new TipoColeccion
                                        {
                                            idTipoColeccion = Converter.GetInt(row, "idTipoColeccion"),
                                            descripcion = Converter.GetString(row, "descripcion")
                                        }).ToList();
                    break;
                case 3:
                    dg.estadoVector = (from DataRow row in dt.Rows
                                       select new EstadoVector
                                       {
                                           idEstadoVector = Converter.GetInt(row, "idEstadoVector"),
                                           descripcion = Converter.GetString(row, "descripcion")
                                       }).ToList();
                    break;
                case 4:
                    dg.especie = (from DataRow row in dt.Rows
                                  select new Especie
                                  {
                                      idEspecie = Converter.GetInt(row, "idEspecie"),
                                      descripcion = Converter.GetString(row, "descripcion")
                                  }).ToList();
                    break;
                case 5:
                    dg.estado = (from DataRow row in dt.Rows
                                 select new Estado
                                 {
                                     idEstado = Converter.GetInt(row, "idEstado"),
                                     descripcion = Converter.GetString(row, "descripcion")
                                 }).ToList();
                    break;
                case 6:
                    dg.motivoRechazo = (from DataRow row in dt.Rows
                                        select new MotivoRechazo
                                        {
                                            idMotivoRechazo = Converter.GetInt(row, "idMotivoRechazo"),
                                            descripcion = Converter.GetString(row, "descripcion")
                                        }).ToList();
                    break;
                default:
                    break;
            }
            return dg;
        }
        public List<BandejaOrden> ListarOrdenes(string codigoOrden, string nroOficio, DateTime fechaInicio, DateTime fechaFin)
        {
            var objCommand = GetSqlCommand("Entomologia.ListarOrdenesEntomologia");
            InputParameterAdd.Varchar(objCommand, "codigoOrden", codigoOrden);
            //InputParameterAdd.Varchar(objCommand, "nroOficio", nroOficio);
            InputParameterAdd.DateTime(objCommand, "fechaIni", fechaInicio);
            InputParameterAdd.DateTime(objCommand, "fechaFin", fechaFin);
            InputParameterAdd.Int(objCommand, "Estado", 0);
            DataTable dt = Execute(objCommand);

            return (from DataRow row in dt.Rows
                    select new BandejaOrden
                    {
                        codigoOrden = Converter.GetString(row, "codigoOrden"),
                        nroOficio = Converter.GetString(row, "nroOficio"),
                        eessEnvio = Converter.GetString(row, "Establecimiento"),
                        fechaRegistro = Converter.GetString(row, "fechaRegistro"),
                        fechaIngresoINS = Converter.GetString(row, "fechaIngresoINS"),
                        fechaRecepcionINS = Converter.GetString(row, "fechaIngresoINS"),
                        totalVectores = Converter.GetString(row, "totalVectores"),
                        localidad = Converter.GetString(row,"Localidad"),
                        Estado = Converter.GetString(row, "EstadoRecepcion")
                    }).ToList();
        }

        public List<BandejaOrdenResultado> ListarOrdenResultado(string codigoOrden, string nroOficio, DateTime fechaInicio, DateTime fechaFin)
        {
            var objCommand = GetSqlCommand("Entomologia.ListarOrdenResultadoEntomologia");
            InputParameterAdd.Varchar(objCommand, "codigoOrden", codigoOrden);
            //InputParameterAdd.Varchar(objCommand, "nroOficio", nroOficio);
            InputParameterAdd.DateTime(objCommand, "fechaIni", fechaInicio);
            InputParameterAdd.DateTime(objCommand, "fechaFin", fechaFin);
            InputParameterAdd.Int(objCommand, "Estado", 0);
            DataTable dt = Execute(objCommand);

            return (from DataRow row in dt.Rows
                    select new BandejaOrdenResultado
                    {
                        codigoOrden = Converter.GetString(row, "codigoOrden"),
                        nroOficio = Converter.GetString(row, "nroOficio"),
                        eessEnvio = Converter.GetString(row, "Establecimiento"),
                        fechaRegistro = Converter.GetString(row, "fechaRegistro"),
                        fechaIngresoINS = Converter.GetString(row, "fechaIngresoINS"),
                        totalVectores = Converter.GetString(row, "totalVectores"),
                        Estado = Converter.GetString(row, "Estado")
                    }).ToList();
        }
    }
}
