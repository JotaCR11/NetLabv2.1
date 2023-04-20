using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System.Collections.Generic;
using DataLayer.DalConverter;
using Model;
using System.Data;
using System.Linq;

namespace DataLayer
{
    public class FormularioTBC617Dal : DaoBase
    {
        public FormularioTBC617Dal(IDalSettings settings) : base(settings)
        {
        }

        public FormularioTBC617Dal() : this(new NetlabSettings())
        {
        }
        public ordenTuberculosisFor617 GetordenTuberculosisFor617byCodigoMuestra(string codigoMuestra)
        {
            var objCommand = GetSqlCommand("pNLS_ordenTuberculosisFor617bycodigoMuestra");
            InputParameterAdd.Varchar(objCommand, "codigoMuestra", codigoMuestra);
            var dataTable = Execute(objCommand);
            if (dataTable.Rows.Count == 0)
                return null;
            var row = dataTable.Rows[0];

            return new ordenTuberculosisFor617() 
            { 
                idOrden = Converter.GetGuid(row,"idOrden"),
                codigoOrden = Converter.GetString(row, "codigoOrden"),
                codigoMuestra = Converter.GetString(row, "codigoMuestra"),
                nroOficio = Converter.GetString(row, "nroOficio"),
                EstablecimientoProcedencia = Converter.GetString(row, "EstablecimientoProcedencia"),
                TipoMuestraRecepcionada = Converter.GetString(row, "TipoMuestraRecepcionada"),
                Examen = Converter.GetString(row, "Examen"),
                Baciloscopia = Converter.GetString(row, "Baciloscopia"),
                AntecedentePaciente = Converter.GetString(row, "AntecedentePaciente"),
                MuestraPrimaria = Converter.GetString(row, "MuestraPrimaria"),
                strfechaRecepcionRom = Converter.GetString(row, "fechaRecepcionRomINS"),
                strfechaObtencion = Converter.GetString(row, "fechaColeccion"),
            };
        }
        public List<ordenTuberculosisFor617> GetordenTuberculosisFor617(string codigoOrden, string codigoMuestra, string nroOficio)
        {
            var objCommand = GetSqlCommand("pNLS_ordenTuberculosisFor617");
            InputParameterAdd.Varchar(objCommand, "codigoOrden", codigoOrden);
            InputParameterAdd.Varchar(objCommand, "codigoMuestra", codigoMuestra);
            InputParameterAdd.Varchar(objCommand, "nroOficio", nroOficio);
            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new ordenTuberculosisFor617
                    {
                        idOrdenTuberculosis = Converter.GetGuid(row, "idOrdenTuberculosis"),
                        idOrden = Converter.GetGuid(row, "idOrden"),
                        codigoOrden = Converter.GetString(row, "codigoOrden"),
                        codigoMuestra = Converter.GetString(row, "codigoMuestra"),
                        nroOficio = Converter.GetString(row, "nroOficio"),
                        EstablecimientoProcedencia = Converter.GetString(row, "EstablecimientoProcedencia"),
                        TipoMuestraRecepcionada = Converter.GetString(row, "tipoMuestraRecepcionada"),
                        Examen = Converter.GetString(row, "Examen"),
                        fechaRecepcionRom = Converter.GetDateTime(row, "fechaRecepcionRom"),
                        fechaObtencion = Converter.GetDateTime(row, "fechaObtencion")
                    }).ToList();
        }
    }
}
