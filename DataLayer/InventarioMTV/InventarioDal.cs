using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System;
using System.Collections.Generic;
using System.Data;
using DataLayer.DalConverter;
using Model.InventarioMTV;
using System.Linq;


namespace DataLayer.InventarioMTV
{
    public class InventarioDal : DaoBase
    {
        public InventarioDal(IDalSettings settings) : base(settings) { }
        public InventarioDal() : this(new NetlabSettings()) { }
        /////////////////////////////////////////////////////////////////////
        ///
        public List<BandejaDistribucion> getDistribucionMTV()
        {
            var objCommand = GetSqlCommand("pNLS_getDistribucionMTV");

            return Execute(objCommand).AsEnumerable().Select(row => new BandejaDistribucion()
            {
                idDistribucionMTV = Converter.GetGuid(row, "idDistribucionMTV"),
                cantidadAsignadoMtv = Converter.GetInt(row, "cantidadAsignadoMtv"),
                codigoSolicitudMTV = Converter.GetString(row, "codigoSolicitudMTV"),
                establecimiento = Converter.GetString(row, "establecimiento"),
                estadoSolicitud = Converter.GetString(row, "estadoSolicitud"),
                fechaAsignaMTV = Converter.GetDateTimeNullable(row, "fechaAsignaMTV"),
                fechaEnvioSolicitudMTV = Converter.GetDateTimeNullable(row, "fechaEnvioSolicitudMTV"),
                cantidadSolicitadoMtv = Converter.GetInt(row, "cantidadSolicitudMTV"),
                idSolicitudMTV = Converter.GetGuid(row, "idSolicitudMTV")

            }).ToList();
        }
        public SolicitudMTV getSolicitudMTV(Guid idSolicitudMTV)
        {
            var objCommand = GetSqlCommand("pNLS_getSolicitudMTV");
            InputParameterAdd.Guid(objCommand, "idSolicitudMTV", idSolicitudMTV);

            return InventarioMTVConvertTo.SolicitudMTV(Execute(objCommand));
        }
        public string RecepcionarSolicitudMTV(DistribucionMTV oDistribucionMTV)
        {
            string respuesta = string.Empty;
            var objCommand = GetSqlCommand("pNLU_distribucionmtv");
            InputParameterAdd.Guid(objCommand, "idSolicitudMTV", oDistribucionMTV.idSolicitudMTV);
            InputParameterAdd.Varchar(objCommand, "nrloteMTV", oDistribucionMTV.nroLoteMTV);
            InputParameterAdd.Int(objCommand, "cantidadAsignadoMtv", oDistribucionMTV.cantidadAsignadoMtv);
            InputParameterAdd.Int(objCommand, "idUsuarioAsignaMTV", oDistribucionMTV.IdUsuarioEdicion);
            try
            {
                ExecuteNonQuery(objCommand);
            }
            catch (Exception ex)
            {
                respuesta = ex.Message;
            }
            return respuesta;
        }
        public List<BandejaDistribucionRecepcion> getDistribucionRecepcionMTV(int idEstablecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_getDistribucionPendienteMTV");

            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimiento);
            return Execute(objCommand).AsEnumerable().Select(row => new BandejaDistribucionRecepcion()
            {
                idDistribucionMTV = Converter.GetGuid(row, "idDistribucionMTV"),
                cantidadAsignadoMtv = Converter.GetInt(row, "cantidadAsignadoMtv"),
                codigoSolicitudMTV = Converter.GetString(row, "codigoSolicitudMTV"),
                estadoSolicitud = Converter.GetString(row, "estadoSolicitud"),
                estadoRecepcionMTV = Converter.GetString(row, "estadoRecepcionMTV"),
                fechaAsignaMTV = Converter.GetDateTimeNullable(row, "fechaAsignaMTV"),
                fechaEnvioSolicitudMTV = Converter.GetDateTimeNullable(row, "fechaEnvioSolicitudMTV"),
                fechaRecepcionMTV = Converter.GetDateTimeNullable(row, "fechaRecepcionMTV"),
                idSolicitudMTV = Converter.GetGuid(row, "idSolicitudMTV")
            }).ToList();
        }
        public string RegistrarSolicitudMTV(SolicitudMTV oSolicitudMTV)
        {
            string respuesta = string.Empty;
            var objCommand = GetSqlCommand("pNLI_SolicitudMTV");
            InputParameterAdd.Int(objCommand, "cantidadSolicitudMTV", oSolicitudMTV.cantidadSolicitadoMtv);
            InputParameterAdd.Varchar(objCommand, "codigoSolicitudMTV", oSolicitudMTV.codigoSolicitudMTV);
            InputParameterAdd.Int(objCommand, "idUsuario", oSolicitudMTV.IdUsuarioRegistro);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", oSolicitudMTV.idEstablecimiento);
            try
            {
                ExecuteNonQuery(objCommand);
            }
            catch (Exception ex)
            {
                respuesta = ex.Message;
            }
            return respuesta;
        }
        public string RecepcionarMTV(string idDistribucionMTV, int idUsuario)
        {
            string respuesta = string.Empty;
            var objCommand = GetSqlCommand("pNLU_DistribucionRecepcionMTV");
            InputParameterAdd.Guid(objCommand, "idDistribucionMTV", Guid.Parse(idDistribucionMTV));
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            try
            {
                ExecuteNonQuery(objCommand);
            }
            catch (Exception ex)
            {
                respuesta = ex.Message;
            }
            return respuesta;
        }
    }
}
