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
            InputParameterAdd.Guid(objCommand, "idInvitacionMediosTBC", xPeedEnvioMediosTBC.idInvitacionMediosTBC);
            InputParameterAdd.Int(objCommand, "nroTubos", xPeedEnvioMediosTBC.nroTubos);
            InputParameterAdd.DateTime(objCommand, "fechaPreparacion", xPeedEnvioMediosTBC.fechaPreparacion);
            InputParameterAdd.DateTime(objCommand, "fechaVencimiento", xPeedEnvioMediosTBC.fechaVencimiento);
            InputParameterAdd.DateTime(objCommand, "feechaEnvio", xPeedEnvioMediosTBC.fechaEnvio);
            InputParameterAdd.Varchar(objCommand, "glutamato_marca", xPeedEnvioMediosTBC.glutamato_marca);
            InputParameterAdd.Varchar(objCommand, "glutamato_lugar", xPeedEnvioMediosTBC.glutamato_lugar);
            InputParameterAdd.Varchar(objCommand, "fosfato_marca", xPeedEnvioMediosTBC.fosfato_marca);
            InputParameterAdd.Varchar(objCommand, "fosfato_lugar", xPeedEnvioMediosTBC.fosfato_lugar);
            InputParameterAdd.Varchar(objCommand, "sulfato_marca", xPeedEnvioMediosTBC.sulfato_marca);
            InputParameterAdd.Varchar(objCommand, "sulfato_lugar", xPeedEnvioMediosTBC.sulfato_lugar);
            InputParameterAdd.Varchar(objCommand, "fosfato_diso_marca", xPeedEnvioMediosTBC.fosfato_diso_marca);
            InputParameterAdd.Varchar(objCommand, "fosfato_diso_lugar", xPeedEnvioMediosTBC.fosfato_diso_lugar);
            InputParameterAdd.Varchar(objCommand, "citrato_marca", xPeedEnvioMediosTBC.citrato_marca);
            InputParameterAdd.Varchar(objCommand, "citrato_lugar", xPeedEnvioMediosTBC.citrato_lugar);
            InputParameterAdd.Varchar(objCommand, "glicerina_marca", xPeedEnvioMediosTBC.glicerina_marca);
            InputParameterAdd.Varchar(objCommand, "glicerina_lugar", xPeedEnvioMediosTBC.glicerina_lugar);
            InputParameterAdd.Varchar(objCommand, "agua_lugar", xPeedEnvioMediosTBC.agua_lugar);
            InputParameterAdd.Varchar(objCommand, "huevo_lugar", xPeedEnvioMediosTBC.huevo_lugar);
            InputParameterAdd.Varchar(objCommand, "autoclave_temperatura", xPeedEnvioMediosTBC.autoclave_temperatura);
            InputParameterAdd.Varchar(objCommand, "autoclave_marca", xPeedEnvioMediosTBC.autoclave_marca);
            InputParameterAdd.Varchar(objCommand, "autoclave_lugar", "No hay dato");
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
            InputParameterAdd.Varchar(objCommand, "otroCoa_lugar", "Sin dato");
            InputParameterAdd.Varchar(objCommand, "otroCoa_temperatura", "0");
            InputParameterAdd.Varchar(objCommand, "cc_MedioCultivo", xPeedEnvioMediosTBC.cc_MedioCultivo);
            InputParameterAdd.Varchar(objCommand, "cc_Detalle", xPeedEnvioMediosTBC.cc_Detalle);
            InputParameterAdd.Varchar(objCommand, "ca_temperatura", "0");
            InputParameterAdd.Varchar(objCommand, "ca_Detalle", xPeedEnvioMediosTBC.ca_Detalle);
            InputParameterAdd.Varchar(objCommand, "am_prevee", xPeedEnvioMediosTBC.am_prevee);
            InputParameterAdd.Varchar(objCommand, "am_detalle", xPeedEnvioMediosTBC.am_detalle);
            InputParameterAdd.Varchar(objCommand, "per_NombreApellido", xPeedEnvioMediosTBC.per_NombreApellido);
            InputParameterAdd.Varchar(objCommand, "per_telefono", xPeedEnvioMediosTBC.per_telefono);
            InputParameterAdd.Varchar(objCommand, "per_cargo", xPeedEnvioMediosTBC.per_cargo);
            InputParameterAdd.Varchar(objCommand, "per_mail", xPeedEnvioMediosTBC.per_mail);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", xPeedEnvioMediosTBC.IdUsuarioRegistro);
            InputParameterAdd.Varchar(objCommand, "ca_Conserva", xPeedEnvioMediosTBC.ca_Conserva);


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
                        Estado = Converter.GetInt(row, "estado"),
                        Comentario= Converter.GetString(row, "Comentario"),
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

        public void InsertarEnvioMedios1(PeedEnvioMediosTBC xPeedEnvioMediosTBC)
        {
            var objCommand = GetSqlCommand("pNLI_PEEDEnvioMediosTBC1");
            InputParameterAdd.Guid(objCommand, "idInvitacionMediosTBC", xPeedEnvioMediosTBC.idInvitacionMediosTBC);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", xPeedEnvioMediosTBC.IdUsuarioRegistro);

            ExecuteNonQuery(objCommand);

        }
        public PeedEnvioMediosTBC ObtenerInvitacionbyIdInvitacion(Guid idInvitacion)
        {
            var sqlcmd = GetSqlCommand("pNLS_PEEDEnvioMediosTBCbyId");            
            InputParameterAdd.Guid(sqlcmd, "idInvitacionMediosTBC", idInvitacion);
            var DataPeedMediosTBC = Execute(sqlcmd);
            PeedEnvioMediosTBC xDataPeedMediosTBC = new PeedEnvioMediosTBC();
            var x = from DataRow row in DataPeedMediosTBC.Rows
                    select new PeedEnvioMediosTBC
                    {
                        idEnvioMediosTBC = Converter.GetGuid(row, "idEnvioMediosTBC"),
                        idInvitacionMediosTBC = Converter.GetGuid(row, "idInvitacionMediosTBC"),
                        nroTubos = Converter.GetInt(row, "nroTubos"),
                        fechaPreparacion = Converter.GetDateTime(row, "fechaPreparacion"),
                        fechaVencimiento = Converter.GetDateTime(row, "fechaVencimiento"),
                        fechaEnvio = Converter.GetDateTime(row, "fechaEnvio"),
                        glutamato_marca = Converter.GetString(row, "glutamato_marca"),
                        glutamato_lugar = Converter.GetString(row, "glutamato_lugar"),
                        fosfato_marca = Converter.GetString(row, "fosfato_marca"),
                        fosfato_lugar = Converter.GetString(row, "fosfato_lugar"),
                        sulfato_marca = Converter.GetString(row, "sulfato_marca"),
                        sulfato_lugar = Converter.GetString(row, "sulfato_lugar"),
                        fosfato_diso_marca = Converter.GetString(row, "fosfato_diso_marca"),
                        fosfato_diso_lugar = Converter.GetString(row, "fosfato_diso_lugar"),
                        citrato_marca = Converter.GetString(row, "citrato_marca"),
                        citrato_lugar = Converter.GetString(row, "citrato_lugar"),
                        glicerina_marca = Converter.GetString(row, "glicerina_marca"),
                        glicerina_lugar = Converter.GetString(row, "glicerina_lugar"),
                        agua_lugar = Converter.GetString(row, "agua_lugar"),
                        huevo_lugar = Converter.GetString(row, "huevo_lugar"),
                        autoclave_marca = Converter.GetString(row, "autoclave_marca"),
                        //autoclave_lugar = Converter.GetString(row, "autoclave_lugar"),
                        autoclave_temperatura = Converter.GetString(row, "autoclave_temperatura"),
                        banio_marca = Converter.GetString(row, "banio_marca"),
                        //banio_lugar = Converter.GetString(row, "banio_lugar"),
                        banio_temperatura = Converter.GetString(row, "banio_temperatura"),
                        otro_marca = Converter.GetString(row, "otro_marca"),
                        //otro_lugar = Converter.GetString(row, "otro_lugar"),
                        otro_temperatura = Converter.GetString(row, "otro_temperatura"),
                        balanzaDigital_marca = Converter.GetString(row, "balanzaDigital_marca"),
                        balanzaMecanica_marca = Converter.GetString(row, "balanzaMecanica_marca"),
                        potenciometro_marca = Converter.GetString(row, "potenciometro_marca"),
                        tirasPH_marca = Converter.GetString(row, "tirasPH_marca"),
                        valorPH_marca = Converter.GetString(row, "valorPH_marca"),
                        coagulador_marca = Converter.GetString(row, "coagulador_marca"),
                        coagulador_tiempo = Converter.GetString(row, "coagulador_tiempo"),
                        coagulador_temperatura = Converter.GetString(row, "coagulador_temperatura"),
                        autoclaveCoa_marca = Converter.GetString(row, "autoclaveCoa_marca"),
                        autoclaveCoa_tiempo = Converter.GetString(row, "autoclaveCoa_tiempo"),
                        autoclaveCoa_temperatura = Converter.GetString(row, "autoclaveCoa_temperatura"),
                        estufa_marca = Converter.GetString(row, "estufa_marca"),
                        estufa_tiempo = Converter.GetString(row, "estufa_tiempo"),
                        estufa_temperatura = Converter.GetString(row, "estufa_temperatura"),
                        //otroCoa_lugar = Converter.GetString(row, "otroCoa_lugar"),
                        otroCoa_temperatura = Converter.GetString(row, "otroCoa_temperatura"),
                        cc_MedioCultivo = Converter.GetString(row, "cc_MedioCultivo"),
                        cc_Detalle = Converter.GetString(row, "cc_Detalle"),
                        //ca_temperatura = Converter.GetString(row, "ca_temperatura"),
                        ca_Conserva = Converter.GetString(row, "ca_Conserva"),
                        ca_Detalle = Converter.GetString(row, "ca_Detalle"),
                        am_prevee = Converter.GetString(row, "am_prevee"),
                        am_detalle = Converter.GetString(row, "am_detalle"),
                        per_NombreApellido = Converter.GetString(row, "per_NombreApellido"),
                        per_telefono = Converter.GetString(row, "per_telefono"),
                        per_cargo = Converter.GetString(row, "per_cargo"),
                        per_mail = Converter.GetString(row, "per_mail")
                    };
            if (x != null)
            {
                xDataPeedMediosTBC = x.FirstOrDefault();
            }
            
            return xDataPeedMediosTBC;
        }
        public void FinalizarRegistroMediosTBC(Guid idInvitacion)
        {
            var objCommand = GetSqlCommand("pNLU_FinaliarRegistroMedios");
            InputParameterAdd.Guid(objCommand, "idInvitacionMediosTBC", idInvitacion);
            ExecuteNonQuery(objCommand);

        }
        public List<PeedInvitacionMediosTBC> obtenerInvitacionesPeedMediosTBCFinalizado()
        {
            var sqlcmd = GetSqlCommand("pNLS_PEEDInvitacionMediosTBCFinalizado");
            var DataPeedMediosTBC = Execute(sqlcmd);
            return (from DataRow row in DataPeedMediosTBC.Rows
                    select new PeedInvitacionMediosTBC
                    {
                        idEvaluacionMediosTBC = Converter.GetGuid(row, "idEvaluacionMediosTBC"),
                        idInvitacionMediosTBC = Converter.GetGuid(row, "idInvitacionMediosTBC"),
                        fechaEnvioInvitacion = Converter.GetDateTime(row, "fechaEnvioInvitacion"),
                        Tipo = Converter.GetString(row, "Tipo"),
                        Ronda = Converter.GetString(row, "Ronda"),
                        Estado = Converter.GetInt(row, "Estado"),
                        Comentario = Converter.GetString(row, "Comentario"),
                    }).ToList();
        }
    }
}
