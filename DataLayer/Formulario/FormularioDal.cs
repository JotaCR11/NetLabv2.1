using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;
using Model.Formulario;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataLayer.Formulario
{
    public class FormularioDal : DaoBase
    {
        public FormularioDal(IDalSettings settings) : base(settings)
        {
        }

        public FormularioDal() : this(new NetlabSettings())
        {
        }

        #region FOR Recepcion de Muestras
        public List<ForRecepcionMuestrasDTO> ObtenerDatosForRecepcionMuestrasPorUsuario(int idUsuario)
        {
            var sqlcmd = GetSqlCommand("pNLS_ForRecepcionMuestras");
            InputParameterAdd.Int(sqlcmd, "idUsuario", idUsuario);
            var execSP = Execute(sqlcmd);
            return (from DataRow row in execSP.Rows
                    select new ForRecepcionMuestrasDTO
                    {
                        IdUsuario = Converter.GetInt(row, "IdUsuario"),
                        NombreUsuario = Converter.GetString(row, "NombreUsuario"),
                        FechaRegistro = Converter.GetString(row, "FechaRegistro"),
                        HoraLlegada = Converter.GetDateTime(row, "HoraLlegada"),
                        IdLaboratorioDestino = Converter.GetInt(row, "IdLaboratorioDestino"),
                        IdLaboratorioProcedencia = Converter.GetInt(row, "IdLaboratorioProcedencia"),
                        LaboratorioDestino = Converter.GetString(row, "LaboratorioDestino"),
                        LaboratorioProcedencia = Converter.GetString(row, "LaboratorioProcedencia"),
                        MuestraCantidad = Converter.GetInt(row, "MuestraCantidad"),
                        MuestraTipo = Converter.GetInt(row, "MuestraTipo"),
                        Observaciones = Converter.GetString(row, "Observaciones"),
                        UsuarioEdicion = Converter.GetString(row, "UsuarioEdicion"),
                        Temperatura = Converter.GetDecimal(row, "Temperatura"),
                        TipoEnvio = Converter.GetInt(row, "TipoEnvio")
                    }).ToList();
        }

        public void RegistrarForRecepcionMuestras(ForRecepcionMuestras formulario)
        {
            var objCommand = GetSqlCommand("pNLI_ForRecepcionMuestras");
            InputParameterAdd.Int(objCommand, "idUsuario", formulario.IdUsuario);
            //Campos de For
            ExecuteNonQuery(objCommand);
        }
        #endregion

        #region FOR Envio de Muestras
        public List<ForEnvioMuestrasDTO> ObtenerDatosForEnvioMuestrasPorUsuario(int idUsuario)
        {
            var sqlcmd = GetSqlCommand("pNLS_ForEnvioMuestras");
            InputParameterAdd.Int(sqlcmd, "idUsuario", idUsuario);
            var execSP = Execute(sqlcmd);
            return (from DataRow row in execSP.Rows
                    select new ForEnvioMuestrasDTO
                    {
                        IdUsuario = Converter.GetInt(row, "IdUsuario"),
                        NombreUsuario = Converter.GetString(row, "NombreUsuario"),
                        Codigos = Converter.GetString(row, "Codigos"),
                        FechaRegistro = Converter.GetString(row, "FechaRegistro"),
                        FichaCantidad = Converter.GetInt(row, "FichaCantidad"),
                        FichaSiNo = Converter.GetInt(row, "FichaSiNo"),
                        HoraLlegada = Converter.GetDateTime(row, "HoraLlegada"),
                        IdLaboratorioDestino = Converter.GetInt(row, "IdLaboratorioDestino"),
                        IdLaboratorioProcedencia = Converter.GetInt(row, "IdLaboratorioProcedencia"),
                        LaboratorioDestino = Converter.GetString(row, "LaboratorioDestino"),
                        LaboratorioProcedencia = Converter.GetString(row, "LaboratorioProcedencia"),
                        MuestraCantidad = Converter.GetInt(row, "MuestraCantidad"),
                        MuestraTipo = Converter.GetInt(row, "MuestraTipo"),
                        Observaciones = Converter.GetString(row, "Observaciones"),
                        UsuarioEdicion = Converter.GetString(row, "UsuarioEdicion")
                    }).ToList();
        }

        public void RegistrarForRecepcionMuestras(ForEnvioMuestras formulario)
        {
            var objCommand = GetSqlCommand("pNLI_ForEnvioMuestras");
            InputParameterAdd.Int(objCommand, "idUsuario", formulario.IdUsuario);
            //Campos de For
            ExecuteNonQuery(objCommand);
        }
        #endregion
    }
}
