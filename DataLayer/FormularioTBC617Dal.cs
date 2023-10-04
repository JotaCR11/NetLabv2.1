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
            //var dataTable = Execute(objCommand)
            DataSet dataSet = ExecuteDataSet(objCommand);
            DataTable ordenDataTable = dataSet.Tables[0];
            DataTable ordenfor617DataTable = dataSet.Tables[1];
            var data = new ordenTuberculosisFor617();

            foreach (DataRow row in ordenDataTable.Rows)
            {
                data.idOrden = Converter.GetGuid(row, "idOrden");
                data.codigoOrden = Converter.GetString(row, "codigoOrden");
                data.codigoMuestra = Converter.GetString(row, "codigoMuestra");
                data.nroOficio = Converter.GetString(row, "nroOficio");
                data.EstablecimientoProcedencia = Converter.GetString(row, "EstablecimientoProcedencia");
                data.TipoMuestraRecepcionada = Converter.GetString(row, "TipoMuestraRecepcionada");
                data.Examen = Converter.GetString(row, "Examen");
                data.Baciloscopia = Converter.GetString(row, "Baciloscopia");
                data.AntecedentePaciente = Converter.GetString(row, "AntecedentePaciente");
                data.MuestraPrimaria = Converter.GetString(row, "MuestraPrimaria");
                data.strfechaRecepcionRom = Converter.GetString(row, "fechaRecepcionRomINS");
                data.strfechaObtencion = Converter.GetString(row, "fechaColeccion");
            }

            foreach (DataRow row in ordenfor617DataTable.Rows)
            {
                data.observacion1 = Converter.GetString(row, "observacion1");
                data.observacion2 = Converter.GetString(row, "observacion2");
                data.crecimiento = Converter.GetString(row, "crecimientoCultivo");
                data.fechaEntregaRomLab = Converter.GetDateTime(row, "fechaEntregaRomLab");
                data.fechaSiembra = Converter.GetDateTime(row, "fechaSiembra");
                data.calidadMuestra = Converter.GetString(row, "calidadMuestra");
                data.volumenMuestra = Converter.GetString(row, "volumenMuestra");
                data.caracteristicasCultivo = Converter.GetString(row, "caracteristicasCultivo");
                data.ExamenAdicional = Converter.GetString(row, "ExamenAdicional");
                data.perfilResistencia = Converter.GetString(row, "perfilResistencia");
                data.criterioRechazo = Converter.GetString(row, "criterioRechazo");
                data.resultadoEvaluacion = Converter.GetString(row, "resultadoEvaluacion");
            }



            return data;
        }
        public List<ordenTuberculosisFor617> GetordenTuberculosisFor617(string codigoOrden, string codigoMuestra, string nroOficio, string tipoMuestra)
        {
            var objCommand = GetSqlCommand("pNLS_ordenTuberculosisFor617");
            InputParameterAdd.Varchar(objCommand, "codigoOrden", codigoOrden);
            InputParameterAdd.Varchar(objCommand, "codigoMuestra", codigoMuestra);
            InputParameterAdd.Varchar(objCommand, "nroOficio", nroOficio);
            InputParameterAdd.Varchar(objCommand, "tipoMuestra", tipoMuestra);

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
                        fechaEntregaRomLab = Converter.GetDateTime(row, "fechaEntregaRomLab"),
                        diasRecepcionLab = Converter.GetInt(row, "diasLab"),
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
            InputParameterAdd.Varchar(objCommand, "ExamenAdicional", xDato.ExamenAdicional);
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
        public List<ordenTuberculosisFor617> GetordenTuberculosisFor617Historial(string codigoMuestra)
        {
            var objCommand = GetSqlCommand("pNLS_ordenTuberculosisFor617Historial");
            InputParameterAdd.Varchar(objCommand, "codigoMuestra", codigoMuestra);
            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new ordenTuberculosisFor617
                    {
                        codigoOrden = Converter.GetString(row, "codigoOrden"),
                        codigoMuestra = Converter.GetString(row, "codigoMuestra"),
                        nroOficio = Converter.GetString(row, "nroOficio"),
                        EstablecimientoProcedencia = Converter.GetString(row, "EstablecimientoProcedencia"),
                        TipoMuestraRecepcionada = Converter.GetString(row, "tipoMuestraRecepcionada"),
                        Examen = Converter.GetString(row, "Examen"),
                        fechaRecepcionRom = Converter.GetDateTime(row, "fechaRecepcionRom"),
                        strfechaEntregaRomLab = Converter.GetString(row, "fechaEntregaRomLab"),
                        strfechaEvaluacionINS = Converter.GetString(row, "fechaEvaluacionINS"),
                        strfechaObtencion = Converter.GetString(row, "fechaObtencion"),
                        responsableEvaluacion = Converter.GetString(row, "responsableEvaluacion"),
                        calidadMuestra = Converter.GetString(row, "calidadMuestra"),
                        volumenMuestra = Converter.GetString(row, "volumenMuestra"),
                        diasRecepcionLab = Converter.GetInt(row, "diasLab"),
                        caracteristicasCultivo = Converter.GetString(row, "caracteristicasCultivo"),
                        fechaSiembra = Converter.GetDateTime(row, "fechaSiembra"),
                        diasRecepcionLabSiembra = Converter.GetInt(row, "diasLabSiembra"),
                        ExamenAdicional = Converter.GetString(row, "ExamenAdicional"),
                        perfilResistencia = Converter.GetString(row, "perfilResistencia"),
                        criterioRechazo = Converter.GetString(row, "criterioRechazo"),
                        Baciloscopia = Converter.GetString(row, "baciloscopia"),
                        AntecedentePaciente = Converter.GetString(row, "antecedentesPaciente"),
                        resultadoEvaluacion = Converter.GetString(row, "resultadoEvaluacion"),
                        MuestraPrimaria = Converter.GetString(row, "tipoMuestraPrimaria"),
                        crecimiento = Converter.GetString(row, "crecimientoCultivo"),
                        observacion1 = Converter.GetString(row, "observacion1"),
                        observacion2 = Converter.GetString(row, "observacion2"),
                        strUsuario = Converter.GetString(row, "UsuarioRegistro"),
                        strfechaRegistro = Converter.GetString(row, "fechaRegistro")
                    }).ToList();
        }
    }
}
