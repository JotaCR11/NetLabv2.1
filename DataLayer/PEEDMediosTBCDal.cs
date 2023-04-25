using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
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
        public void InsertarEnvioMedios(PeedEnvioMediosTBC xPeedEnvioMediosTBC)
        {
            var objCommand = GetSqlCommand("pNLI_PEEDEnvioMediosTBC");
            InputParameterAdd.Guid(objCommand, "idEnvioMediosTBC", xPeedEnvioMediosTBC.idEnvioMediosTBC);
            InputParameterAdd.Guid(objCommand, "idInvitacionMediosTBC", xPeedEnvioMediosTBC.idInvitacionMediosTBC);
            InputParameterAdd.Int(objCommand, "nroTubos", xPeedEnvioMediosTBC.nroTubos);
            InputParameterAdd.DateTime(objCommand, "fechaPreparacion", xPeedEnvioMediosTBC.fechaPreparacion);
            InputParameterAdd.DateTime(objCommand, "fechaVencimiento", xPeedEnvioMediosTBC.fechaVencimiento);
            InputParameterAdd.DateTime(objCommand, "fechaEnvio", xPeedEnvioMediosTBC.fechaEnvio);
            InputParameterAdd.Varchar(objCommand, "glutamato_marca", xPeedEnvioMediosTBC.glutamato_marca);
            InputParameterAdd.Varchar(objCommand, "glutamato_lugar", xPeedEnvioMediosTBC.glutamato_lugar);
            InputParameterAdd.Varchar(objCommand, "fosfato_marca", xPeedEnvioMediosTBC.fosfato_marca);
            InputParameterAdd.Varchar(objCommand, "fosfato_lugar", xPeedEnvioMediosTBC.fosfato_lugar);
            InputParameterAdd.Varchar(objCommand, "sulfato_marca", xPeedEnvioMediosTBC.sulfato_marca);
            InputParameterAdd.Varchar(objCommand, "sulfato_lugar", xPeedEnvioMediosTBC.sulfato_lugar);
            InputParameterAdd.Varchar(objCommand, "citrato_marca", xPeedEnvioMediosTBC.citrato_marca);
            InputParameterAdd.Varchar(objCommand, "citrato_lugar", xPeedEnvioMediosTBC.citrato_lugar);
            InputParameterAdd.Varchar(objCommand, "glicerina_marca", xPeedEnvioMediosTBC.glicerina_marca);
            InputParameterAdd.Varchar(objCommand, "glicerina_lugar", xPeedEnvioMediosTBC.glicerina_lugar);
            InputParameterAdd.Varchar(objCommand, "agua_lugar", xPeedEnvioMediosTBC.agua_lugar);
            InputParameterAdd.Varchar(objCommand, "huevo_lugar", xPeedEnvioMediosTBC.huevo_lugar);
            InputParameterAdd.Varchar(objCommand, "autoclave_marca", xPeedEnvioMediosTBC.autoclave_marca);
            InputParameterAdd.Varchar(objCommand, "autoclave_lugar", "No hay dato");            
            InputParameterAdd.Varchar(objCommand, "autoclave_marca", xPeedEnvioMediosTBC.autoclave_temperatura);
            InputParameterAdd.Varchar(objCommand, "banio_marca", xPeedEnvioMediosTBC.banio_marca);
            InputParameterAdd.Varchar(objCommand, "banio_lugar", "No hay dato");
            InputParameterAdd.Varchar(objCommand, "banio_temperatura", xPeedEnvioMediosTBC.banio_temperatura);
            InputParameterAdd.Varchar(objCommand, "otro_marca", xPeedEnvioMediosTBC.otro_marca);
            InputParameterAdd.Varchar(objCommand, "otro_lugar", "No hay dato");
            InputParameterAdd.Varchar(objCommand, "otro_temperatura", xPeedEnvioMediosTBC.otro_temperatura);
            InputParameterAdd.Varchar(objCommand, "balanzaDigital_marca", xPeedEnvioMediosTBC.balanzaDigital_marca);
            InputParameterAdd.Varchar(objCommand, "balanzaMecanica_marca", xPeedEnvioMediosTBC.balanzaMecanica_marca);
            InputParameterAdd.Varchar(objCommand, "potenciometro_marca", xPeedEnvioMediosTBC.potenciometro_marca);
            InputParameterAdd.Varchar(objCommand, "tirasPH_marca", xPeedEnvioMediosTBC.tirasPH_marca);
            InputParameterAdd.Varchar(objCommand, "valorPH_marca", xPeedEnvioMediosTBC.valorPH_marca);
            InputParameterAdd.Varchar(objCommand, "coagulador_marca", xPeedEnvioMediosTBC.coagulador_marca);
            InputParameterAdd.Varchar(objCommand, "coagulador_tiempo", xPeedEnvioMediosTBC.coagulador_tiempo);
            InputParameterAdd.Varchar(objCommand, "coagulador_temperatura", xPeedEnvioMediosTBC.coagulador_temperatura);
            InputParameterAdd.Varchar(objCommand, "autoclaveCoa_marca", xPeedEnvioMediosTBC.autoclaveCoa_marca);
            InputParameterAdd.Varchar(objCommand, "autoclaveCoa_tiempo", xPeedEnvioMediosTBC.autoclaveCoa_tiempo);
            InputParameterAdd.Varchar(objCommand, "autoclaveCoa_temperatura", xPeedEnvioMediosTBC.autoclaveCoa_temperatura);
            InputParameterAdd.Varchar(objCommand, "estufa_marca", xPeedEnvioMediosTBC.estufa_marca);
            InputParameterAdd.Varchar(objCommand, "estufa_tiempo", xPeedEnvioMediosTBC.estufa_tiempo);
            InputParameterAdd.Varchar(objCommand, "estufa_temperatura", xPeedEnvioMediosTBC.estufa_temperatura);
            //InputParameterAdd.Varchar(objCommand, "otroCoa_lugar", xPeedEnvioMediosTBC.otroCoa_lugar);
            InputParameterAdd.Varchar(objCommand, "estufa_tiempo", xPeedEnvioMediosTBC.estufa_tiempo);
            InputParameterAdd.Varchar(objCommand, "estufa_temperatura", xPeedEnvioMediosTBC.estufa_temperatura);
            InputParameterAdd.Varchar(objCommand, "cc_MedioCultivo", xPeedEnvioMediosTBC.cc_MedioCultivo);
            InputParameterAdd.Varchar(objCommand, "cc_Detalle", xPeedEnvioMediosTBC.cc_Detalle);
            //InputParameterAdd.Varchar(objCommand, "ca_temperatura", xPeedEnvioMediosTBC.ca_temperatura);
            InputParameterAdd.Varchar(objCommand, "ca_Detalle", xPeedEnvioMediosTBC.ca_Detalle);
            InputParameterAdd.Varchar(objCommand, "am_prevee", xPeedEnvioMediosTBC.am_prevee);
            InputParameterAdd.Varchar(objCommand, "am_detalle", xPeedEnvioMediosTBC.am_detalle);
            InputParameterAdd.Varchar(objCommand, "per_NombreApellido", xPeedEnvioMediosTBC.per_NombreApellido);

            InputParameterAdd.Varchar(objCommand, "per_telefono", xPeedEnvioMediosTBC.per_telefono);
            InputParameterAdd.Varchar(objCommand, "per_cargo", xPeedEnvioMediosTBC.per_cargo);
            InputParameterAdd.Varchar(objCommand, "per_mail", xPeedEnvioMediosTBC.per_mail);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", xPeedEnvioMediosTBC.IdUsuarioRegistro);

            ExecuteNonQuery(objCommand);

        }

        public PeedEvaluacionMediosTBC ObtenerRondaPorId(Guid id)
        {
            var sqlcmd = GetSqlCommand("pNLS_PEEDEvaluacionMEdiosTBCPorId");
            InputParameterAdd.Guid(sqlcmd, "id", id);
            var DataPeedMediosTBC = Execute(sqlcmd);

            return (from DataRow row in DataPeedMediosTBC.Rows
                    select new PeedEvaluacionMediosTBC
                    {
                        idEvaluacionMediosTBC = Converter.GetGuid(row, "idEvaluacionMediosTBC"),
                        nombre = Converter.GetString(row, "nombre"),
                        Estado = Converter.GetInt(row, "estado"),
                        tipoEvaluacion = Converter.GetInt(row, "tipoEvaluacion")
                    }).ToList().FirstOrDefault();
        }

        public List<UsuarioPeedTbc> ObtenerUsuariosParaInvitacionesPeedMediosTBC(string idsEstablecimiento)
        {
            var sqlcmd = GetSqlCommand("pNLS_UsuarioPEEDInvitacionMediosTBC");
            InputParameterAdd.Varchar(sqlcmd, "IdsEstablecimiento", idsEstablecimiento);
            var DataPeedMediosTBC = Execute(sqlcmd);
            return (from DataRow row in DataPeedMediosTBC.Rows
                    select new UsuarioPeedTbc
                    {
                        IdUsuarioEstablecimientotbc = Converter.GetInt(row, "Id"),
                        NombreUsuario = Converter.GetString(row, "usuario"),
                        CorreoContacto = Converter.GetString(row, "CorreoContacto")
                    }).ToList();
        }

        public List<PeedInvitacionMediosTBC> obtenerInvitacionesPeedMediosTBCPorUsuario(int idUsuario, int idEstablecimiento)
        {
            var sqlcmd = GetSqlCommand("pNLS_PEEDInvitacionMediosTBCPorUsuario");
            InputParameterAdd.Int(sqlcmd, "idUsuario", idUsuario);
            InputParameterAdd.Int(sqlcmd, "idEstablecimiento", idEstablecimiento);
            var DataPeedMediosTBC = Execute(sqlcmd);
            return (from DataRow row in DataPeedMediosTBC.Rows
                    select new PeedInvitacionMediosTBC
                    {
                        idEvaluacionMediosTBC = Converter.GetGuid(row, "idEvaluacionMediosTBC"),
                        idInvitacionMediosTBC = Converter.GetGuid(row, "idInvitacionMediosTBC"),
                        fechaEnvioInvitacion = Converter.GetDateTime(row, "fechaEnvioInvitacion"),
                        Tipo = Converter.GetString(row, "Tipo"),
                        Ronda = Converter.GetString(row, "Ronda"),
                        Estado = Converter.GetInt(row, "estado")
                    }).ToList();
        }

        public void ResponderInvitacion(PeedInvitacionMediosTBC xPeedInvitacionMediosTBC)
        {
            var objCommand = GetSqlCommand("pNLU_ResponderInvitacion");
            InputParameterAdd.Guid(objCommand, "id", xPeedInvitacionMediosTBC.idInvitacionMediosTBC);
            InputParameterAdd.Int(objCommand, "estado", xPeedInvitacionMediosTBC.Estado);
            InputParameterAdd.Varchar(objCommand, "comentario", xPeedInvitacionMediosTBC.Comentario);
            InputParameterAdd.Int(objCommand, "idusuario", xPeedInvitacionMediosTBC.IdUsuarioEdicion);

            ExecuteNonQuery(objCommand);

        }
    }
}
