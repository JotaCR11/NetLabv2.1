using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;

namespace DataLayer
{
    public class PEEDMediosTBCDal : DaoBase
    {
        public PEEDMediosTBCDal(IDalSettings settings) : base(settings)
        {
        }

        public PEEDMediosTBCDal() : this(new NetlabSettings())
        {
        }

        public string InsertarRonda(string nombre, int tipoEval, int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLI_PEEDEvaluacionMediosTBC");
            InputParameterAdd.Varchar(objCommand, "nombre", nombre);
            InputParameterAdd.Int(objCommand, "tipoEval", tipoEval);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);

            ExecuteNonQuery(objCommand);

            return "ok";
        }
        public List<PeedEvaluacionMediosTBC> obtenerRonda()
        {
            var DataPeedMediosTBC = Execute(GetSqlCommand("pNLS_PEEDEvaluacionMEdiosTBC"));
            return (from DataRow row in DataPeedMediosTBC.Rows
                    select new PeedEvaluacionMediosTBC { 
                        idEvaluacionMediosTBC = Converter.GetGuid(row, "idEvaluacionMediosTBC"),
                        nombre = Converter.GetString(row, "nombre")
                    }).ToList();
        }
        public List<Establecimiento> obtenerLaboratorioPeedMediosTBC()
        {
            var DataPeedMediosTBC = Execute(GetSqlCommand("pNLS_EstabelcimientoPeedMediosTBC"));
            return (from DataRow row in DataPeedMediosTBC.Rows
                    select new Establecimiento
                    {
                        IdEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                        Nombre = Converter.GetString(row, "nombre"),
                        NombreDisa = Converter.GetString(row, "nombreDISA")
                    }).ToList();
        }
        public void InsertarInvitacion(PeedInvitacionMediosTBC xPeedInvitacionMediosTBC)
        {
            var objCommand = GetSqlCommand("pNLI_PEEDInvitacionMediosTBC");
            InputParameterAdd.Guid(objCommand, "idEvaluacionMediosTBC", xPeedInvitacionMediosTBC.idEvaluacionMediosTBC);
            InputParameterAdd.Guid(objCommand, "idInvitacionMediosTBC", xPeedInvitacionMediosTBC.idInvitacionMediosTBC);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", xPeedInvitacionMediosTBC.idEstablecimiento);
            InputParameterAdd.DateTime(objCommand, "fechaEnvioInvitacion", xPeedInvitacionMediosTBC.fechaEnvioInvitacion);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", xPeedInvitacionMediosTBC.IdUsuarioRegistro);

            ExecuteNonQuery(objCommand);

        }

        public List<PeedInvitacionMediosTBC> obtenerInvitacionesPeedMediosTBC(int idEstablecimiento)
        {
            var sqlcmd = GetSqlCommand("pNLS_PEEDInvitacionMediosTBC");
            InputParameterAdd.Int(sqlcmd, "idEstablecimiento", idEstablecimiento);
            var DataPeedMediosTBC = Execute(sqlcmd);
            return (from DataRow row in DataPeedMediosTBC.Rows
                    select new PeedInvitacionMediosTBC
                    {
                        idEvaluacionMediosTBC = Converter.GetGuid(row, "idEvaluacionMediosTBC"),
                        idInvitacionMediosTBC = Converter.GetGuid(row, "idInvitacionMediosTBC"),
                        fechaEnvioInvitacion = Converter.GetDateTime(row, "fechaEnvioInvitacion"),
                        Tipo = Converter.GetString(row, "Tipo"),
                        Ronda = Converter.GetString(row, "Ronda")
                    }).ToList();
        }
    }
}
