using Framework.DAL;
using System.Collections.Generic;
using System.Data;
using Model.InventarioMTV;

namespace DataLayer
{
    public class InventarioMTVConvertTo : Converter
    {
        public static SolicitudMTV SolicitudMTV(DataTable dataTable)
        {
            if (dataTable.Rows.Count == 0)
                return null;

            var row = dataTable.Rows[0];

            return new SolicitudMTV
            {
                idSolicitudMTV = Converter.GetGuid(row, "idSolicitudMTV"),
                codigoSolicitudMTV = Converter.GetString(row, "codigoSolicitudMTV"),
                cantidadSolicitadoMtv = Converter.GetInt(row, "cantidadSolicitudMTV"),
                fechaEnvioSolicitudMTV = Converter.GetDateTime(row, "fechaEnvioSolicitudMTV"),
                estatusR = Converter.GetInt(row, "estatusR"),
                idEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                Establecimiento = Converter.GetString(row, "establecimiento"),
                Usuario = Converter.GetString(row, "Usuario")
            };
        }
    }
}
