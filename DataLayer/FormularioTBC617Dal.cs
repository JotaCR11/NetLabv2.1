using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System.Collections.Generic;
using DataLayer.DalConverter;
using Model;
using System.Data;
using System.Linq;
using System;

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
                idOrden = Converter.GetGuid(row, "idOrden"),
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
                        fechaObtencion = Converter.GetDateTime(row, "fechaObtencion"),
                        diasRecepcionLab = Converter.GetInt(row,"diasLab"),
                        diasRecepcionLabSiembra = Converter.GetInt(row, "diasLabSiembra")
                    }).ToList();
        }
        public int RegistrarFOR617(ordenTuberculosisFor617 xDato)
        {
            var idOrdenTuberculosis = Guid.NewGuid();
            var objCommand = GetSqlCommand("pNLI_ordenTuberculosisFor617");
            InputParameterAdd.Guid(objCommand, "idOrdenTuberculosis", idOrdenTuberculosis);
            InputParameterAdd.Guid(objCommand, "idOrden", xDato.idOrden);
            InputParameterAdd.Varchar(objCommand, "codigoOrden", xDato.codigoOrden);
            InputParameterAdd.Varchar(objCommand, "codigoMuestra", xDato.codigoMuestra);
            InputParameterAdd.Varchar(objCommand, "nroOficio", xDato.nroOficio);
            InputParameterAdd.Varchar(objCommand, "EstablecimientoProcedencia", xDato.EstablecimientoProcedencia);
            InputParameterAdd.Varchar(objCommand, "TipoMuestraRecepcionada", xDato.TipoMuestraRecepcionada);
            InputParameterAdd.Varchar(objCommand, "Examen", xDato.Examen);
            InputParameterAdd.DateTime(objCommand, "fechaRecepcionRom", DateTime.Parse(xDato.strfechaRecepcionRom));
            InputParameterAdd.DateTime(objCommand, "fechaObtencion", DateTime.Parse(xDato.strfechaObtencion));
            InputParameterAdd.DateTime(objCommand, "fechaEntregaRomLab", xDato.fechaEntregaRomLab.HasValue ? xDato.fechaEntregaRomLab : null);
            InputParameterAdd.Varchar(objCommand, "responsableEvaluacion", xDato.responsableEvaluacion);
            InputParameterAdd.Varchar(objCommand, "calidadMuestra", xDato.calidadMuestra);
            InputParameterAdd.Varchar(objCommand, "volumenMuestra", xDato.volumenMuestra);
            InputParameterAdd.Varchar(objCommand, "caracteristicasCultivo", xDato.caracteristicasCultivo);
            InputParameterAdd.DateTime(objCommand, "fechaSiembra", xDato.fechaSiembra.HasValue ? xDato.fechaSiembra : null);
            InputParameterAdd.Varchar(objCommand, "perfilResistencia", xDato.perfilResistencia);
            InputParameterAdd.Varchar(objCommand, "baciloscopia", xDato.Baciloscopia);
            InputParameterAdd.Varchar(objCommand, "antecedentesPaciente", xDato.AntecedentePaciente);
            InputParameterAdd.Varchar(objCommand, "crecimientoCultivo", xDato.crecimiento);
            InputParameterAdd.Varchar(objCommand, "tipomuestraprimaria", xDato.MuestraPrimaria);
            InputParameterAdd.Varchar(objCommand, "criterioRechazo", xDato.criterioRechazo);
            InputParameterAdd.Varchar(objCommand, "resultadoEvaluacion", xDato.resultadoEvaluacion);
            InputParameterAdd.Varchar(objCommand, "observacion1", xDato.observacion1);
            InputParameterAdd.Varchar(objCommand, "observacion2", xDato.observacion2);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", xDato.IdUsuarioRegistro);
            ExecuteNonQuery(objCommand);
            return 1;
        }
    }
}
