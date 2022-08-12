using System;
using System.Collections.Generic;
using System.Data;
using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;

namespace DataLayer
{
    public class AdministrarFichasDal : DaoBase
    {
        public AdministrarFichasDal(IDalSettings settings) : base(settings)
        {
        }

        public AdministrarFichasDal() : this(new NetlabSettings())
        {
        }
        public List<AdministrarFichas> GetAdministrarFichas(int tipo,int idUsuario, DateTime fechaInicio, DateTime fechaFin, string codigoMuestra)
        {
            var objCommand = GetSqlCommand("pNLS_ObtieneMuestrasDescargaFicha");
            InputParameterAdd.DateTime(objCommand, "fechaDesde", fechaInicio);
            InputParameterAdd.DateTime(objCommand, "fechaHasta", fechaFin);
            InputParameterAdd.Int(objCommand, "tipo", tipo);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Varchar(objCommand, "codificacion", codigoMuestra);
            DataTable dataTable = Execute(objCommand);
            List<AdministrarFichas> lstData = new List<AdministrarFichas>();
            foreach (DataRow row in dataTable.Rows)
            {
                AdministrarFichas xAdministrarFichas = new AdministrarFichas
                {
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    codigoMuestra = Converter.GetString(row, "Codificacion"),
                    fechaObtencion = Converter.GetString(row, "fechaObtencion"),
                    fechaResultado = Converter.GetString(row, "fechaResultado")
                };
                lstData.Add(xAdministrarFichas);
            }
            return lstData;
        }
    }
}
