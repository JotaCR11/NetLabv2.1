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
                fechaAsignaMTV = Converter.GetDateTimeNullable(row, "fechaRecojoMTV"),
                fechaEnvioSolicitudMTV = Converter.GetDateTimeNullable(row, "fechaEnvioSolicitudMTV"),
                cantidadSolicitadoMtv = Converter.GetInt(row, "cantidadSolicitudMTV"),
                idSolicitudMTV = Converter.GetGuid(row, "idSolicitudMTV"),
                confirmarFechaRecojo = Converter.GetString(row, "confirmarFechaRecojo"),
                fechaRecojoMtv = Converter.GetDateTimeNullable(row, "FechaRecojoMTV"),
                fechaRecojoDespacho = Converter.GetDateTimeNullable(row, "fechaRecojoDespacho"),
                institucionPersonalRecojo = Converter.GetString(row, "institucionPersonalRecojo"),
                datosPersonalRecojo = Converter.GetString(row, "datosPersonalRecojo"),
                nroDocumentoIdentidadPersonalRecojo = Converter.GetString(row, "nroDocumentoIdentidadPersonalRecojo")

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
        public List<BandejaDistribucionRecepcion> getDistribucionRecepcionMTV(int idEstablecimiento, string codigoSolicitudMTV)
        {
            var objCommand = GetSqlCommand("pNLS_getDistribucionPendienteMTV");

            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimiento);
            InputParameterAdd.Varchar(objCommand, "codigoSolicitud", codigoSolicitudMTV);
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
                idSolicitudMTV = Converter.GetGuid(row, "idSolicitudMTV"),
                fechaRecojoMTV = Converter.GetDateTimeNullable(row, "fechaRecojoMTV"),
                estadoFechaRecojoMTV = Converter.GetString(row, "estadoConfirmaFechaRecojo"),
                imgDocumentoIdentidadRecojo = Converter.GetBytes(row, "imgDocumentoIdentidadRecojo"),
                imgSolicitudRecojo = Converter.GetBytes(row, "imgSolicitudRecojo")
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
            InputParameterAdd.Guid(objCommand, "imgSolicitud2", oSolicitudMTV.imgSolicitud2);
            InputParameterAdd.Int(objCommand, "pecosa", oSolicitudMTV.Pecosa);
            InputParameterAdd.Varchar(objCommand, "rutaimgSolicitud2", oSolicitudMTV.rutaImg);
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
        public EnvioFechaRecojo ActualizarFechaRecojoMtv(string fechaRecojo, string idSolicitudMtv)
        {
            var objCommand = GetSqlCommand("pNLU_fechaRecojodistribucionMTV");
            InputParameterAdd.Guid(objCommand, "@idSolicitudMtv", Guid.Parse(idSolicitudMtv));
            InputParameterAdd.DateTime(objCommand, "fechaRecojoMTV", DateTime.Parse(fechaRecojo));
            return Execute(objCommand).AsEnumerable().Select(row => new EnvioFechaRecojo()
            {
                FechaAtencionMtv = Converter.GetDateTimeNullable(row, "FechaAtencionMtv"),
                UsuarioAtencion = Converter.GetString(row, "UsuarioAtencion"),
                NroMtvSolicitado = Converter.GetInt(row, "NroMtvSolicitado"),
                NroMtvAsignado = Converter.GetInt(row, "NroMtvAsignado"),
                fechaRecojoMtv = Converter.GetDateTimeNullable(row, "FechaRecojoMTV"),
                email = Converter.GetString(row, "email")
            }).SingleOrDefault();
        }
        public void ConfirmarFechaRecojoMtv(SolicitudMTV oSolicitudMTV)
        {
            var objCommand = GetSqlCommand("pNLU_ConfirmaFechaRecojoMTV");
            InputParameterAdd.Guid(objCommand, "idSolicitudMtv", oSolicitudMTV.idSolicitudMTV);
            InputParameterAdd.Varchar(objCommand, "institucionPersonalRecojo", oSolicitudMTV.institucionPersonalRecojo);
            InputParameterAdd.Varchar(objCommand, "nroDocumentoIdentidadPersonalRecojo", oSolicitudMTV.nroDocumentoIdentidadPersonalRecojo);
            InputParameterAdd.Varchar(objCommand, "datosPersonalRecojo", oSolicitudMTV.datosPersonalRecojo);
            try
            {
                ExecuteNonQuery(objCommand);
            }
            catch (Exception ex)
            {
                throw (ex);
            }
        }
        public void DespachoSolicitudMTV(DespachoMTV despachoMtv)
        {
            //nuevo SP para desapacho
            var objCommand = GetSqlCommand("pNLU_DespachoSolicitudMTVRecojo");

            InputParameterAdd.Guid(objCommand, "idSolicitudMtv", despachoMtv.idSolicitudMTV);
            InputParameterAdd.VarBinary(objCommand, "imgDocumentoIdentidadRecojo", despachoMtv.imgDocumentoIdentidadRecojo);
            InputParameterAdd.DateTime(objCommand, "fechaRecojo", DateTime.Parse(despachoMtv.fechaRecojo));
            InputParameterAdd.DateTime(objCommand, "fecVctoLote", DateTime.Parse(despachoMtv.fecVctoLote));
            InputParameterAdd.Varchar(objCommand, "nroOficio", despachoMtv.nroOficio);
            InputParameterAdd.Varchar(objCommand, "nroGuiaEnvio", despachoMtv.nroGuiaEnvio);
            InputParameterAdd.Varchar(objCommand, "nroOrdenCompra", despachoMtv.nroOrdenCompra);
            InputParameterAdd.Varchar(objCommand, "nroPecosa", despachoMtv.nroPecosa);
            InputParameterAdd.Varchar(objCommand, "nroLoteMTV", despachoMtv.nroLoteMTV);
            InputParameterAdd.Varchar(objCommand, "NroDocCourier", despachoMtv.NroDocCourier);
            
            try
            {
                ExecuteNonQuery(objCommand);
            }
            catch (Exception ex)
            {
                throw (ex);
            }
        }
        public string SeguimientoSolicitud(string NroSolicitud, int idEstablecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_SeguimientoMtv");
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimiento);
            InputParameterAdd.Varchar(objCommand, "codigoSolicitud", NroSolicitud);
            return objCommand.ExecuteScalar().ToString();
        }
        public List<EstablecimientoMTV> EstablecimientoMTV(string nombre)
        {
            var objCommand = GetSqlCommand("pNLS_getEstablecimientoMTV");

            InputParameterAdd.Varchar(objCommand, "nombre", nombre);
            return Execute(objCommand).AsEnumerable().Select(row => new EstablecimientoMTV()
            {
                data = Converter.GetInt(row, "idEstablecimiento"),
                value = Converter.GetString(row, "nombre")
            }).ToList();
        }
        public List<MonitoreoMTV> MonitoreoInventarioMTV(string Establecimiento, DateTime fechaDesde, DateTime fechaHasta)
        {
            var objCommand = GetSqlCommand("pNLS_MonitoreoInventarioMTV");

            InputParameterAdd.Varchar(objCommand, "Establecimiento", Establecimiento);
            InputParameterAdd.DateTime(objCommand, "fechaDesde", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechaHasta", fechaHasta);

            return Execute(objCommand).AsEnumerable().Select(row => new MonitoreoMTV()
            {
                Establecimiento = Converter.GetString(row, "Establecimiento"),
                Utilizado = Converter.GetInt(row, "Utilizado"),
                Enviado = Converter.GetInt(row, "Enviado"),
                Mes = Converter.GetString(row, "Mes"),
                Anio = Converter.GetString(row, "Anio")
            }).ToList();
        }
        public void RegistrarObservacionMTV(ObservacionMTV ObservacionMTV)
        {
            var objCommand = GetSqlCommand("pNLI_ObservacionMTV");
            InputParameterAdd.Guid(objCommand, "idSolicitudMtv", ObservacionMTV.idSolicitudMTV);
            InputParameterAdd.Varchar(objCommand, "glosa", ObservacionMTV.glosa);
            InputParameterAdd.Int(objCommand, "cantidadAfectadoMtv", ObservacionMTV.cantidadAfectadoMtv);
            InputParameterAdd.VarBinary(objCommand, "imgSustento", ObservacionMTV.imgSustento);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", ObservacionMTV.IdUsuarioRegistro);
            try
            {
                ExecuteNonQuery(objCommand);
            }
            catch (Exception ex)
            {
                throw (ex);
            }
        }
        public DespachoMTV FOR059_DespachoMTV(Guid idSolicitudMtv)
        {
            var objCommand = GetSqlCommand("pNLS_FOR059_DespachoMTV");

            InputParameterAdd.Guid(objCommand, "idSolicitudMtv", idSolicitudMtv);

            return Execute(objCommand).AsEnumerable().Select(row => new DespachoMTV()
            {
                cantidadSolicitadoMtv = Converter.GetString(row, "cantidadSolicitudMTV"),
                nroOficio = Converter.GetString(row, "nroOficio"),
                nroGuiaEnvio = Converter.GetString(row, "nroGuiaEnvio"),
                fecVctoLote = Converter.GetString(row, "fecVctoLote"),
                nroOrdenCompra = Converter.GetString(row, "nroOrdenCompra"),
                nroPecosa = Converter.GetString(row, "nroPecosa"),
                nroLoteMTV = Converter.GetString(row, "nroLoteMTV"),
                cantidadAsignadoMtv = Converter.GetString(row, "cantidadAsignadoMtv"),
                fechaRecojo = Converter.GetString(row, "fechaRecojo"),
                NroDocCourier = Converter.GetString(row, "NroDocCourier"),
                Establecimiento = Converter.GetString(row, "establecimiento"),
            }).ToList().FirstOrDefault();
        }
    }
}
