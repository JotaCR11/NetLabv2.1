using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;
using System.Data;
using System.Collections.Generic;
using DataLayer.DalConverter;

namespace DataLayer
{
    public class UsuarioExamenDal : DaoBase
    {
        public UsuarioExamenDal(IDalSettings settings) : base(settings)
        {
        }

        public UsuarioExamenDal() : this(new NetlabSettings())
        {
        }
        public List<Examen> GetExamenByUsuarioId(int idUsuario)
        {
            List<Examen> listaExamen = new List<Examen>();

            var objCommand = GetSqlCommand("pNLS_ExamenByUsuarioId");
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);

            DataTable dataExamen = Execute(objCommand);
            if (dataExamen.Rows.Count == 0)
                return null;

            return ExamenConvertTo.Examenes(Execute(objCommand));
        }
        public void UpdateExamenByUsuario(ExamenUsuario examenUsuario)
        {
            var objCommand = GetSqlCommand("pNLU_UsuarioEnfermedadExamen");

            InputParameterAdd.Guid(objCommand, "idExamen", examenUsuario.IdExamen);
            InputParameterAdd.Int(objCommand, "idUsuario", examenUsuario.idUsuario);
            InputParameterAdd.Int(objCommand, "idUsuarioEdicion", examenUsuario.IdUsuarioEdicion);

            ExecuteNonQuery(objCommand);
        }
        public void InsertExamenByUsuario(ExamenUsuario examenUsuario, int TipoUsuarioExamen)
        {
            var objCommand = GetSqlCommand("pNLI_UsuarioEnfermedadExamen");

            InputParameterAdd.Guid(objCommand, "idExamen", examenUsuario.IdExamen);
            InputParameterAdd.Int(objCommand, "idUsuario", examenUsuario.idUsuarioEnfermedadExamen);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", examenUsuario.IdUsuarioRegistro);
            InputParameterAdd.Int(objCommand, "idTipo", TipoUsuarioExamen);

            ExecuteNonQuery(objCommand);
        }
        public void InsertExamenByUsuarioEnfermedad(int idusuario,int idUsuarioRegistro, int TipoUsuarioExamen, int idEnfermedad)
        {
            var objCommand = GetSqlCommand("pNLI_UsuarioEnfermedadExamenbyEnfermedad");
            
            InputParameterAdd.Int(objCommand, "idUsuario", idusuario);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", idUsuarioRegistro);
            InputParameterAdd.Int(objCommand, "idTipo", TipoUsuarioExamen);
            InputParameterAdd.Int(objCommand, "idEnfermedad", idEnfermedad);

            ExecuteNonQuery(objCommand);
        }

        public List<ExamenConsulta> ListaExamenConsultaUsuario(int idUsuario)
        {
            List<ExamenConsulta> listaExamen = new List<ExamenConsulta>();

            var objCommand = GetSqlCommand("pNLS_ListaExamenConsultaUsuario");
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);

            DataTable dataExamen = Execute(objCommand);
            if (dataExamen.Rows.Count == 0)
                return null;

            foreach (DataRow row in dataExamen.Rows)
            {
                ExamenConsulta examen = new ExamenConsulta
                {
                    idExamen = Converter.GetGuid(row, "idExamen"),
                    Examen = Converter.GetString(row, "Examen"),
                    Enfermedad = Converter.GetString(row, "Enfermedad"),
                    idEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                    Establecimiento = Converter.GetString(row, "Establecimiento"),
                    TipoAcceso = Converter.GetString(row, "TipoAcceso"),
                    idUsuarioConsultaExamen = Converter.GetInt(row, "id")
                };
                listaExamen.Add(examen);
            }

            return listaExamen;
        }

        public List<ExamenConsulta> AgregarExamenesConsulta(int idUsuario, int Enfermedad, string Examenes, int tipoAcceso, int idEstablecimiento, int IdUsuarioRegistro)
        {
            var objCommand = GetSqlCommand("pNLI_InsertUsuarioConsultaExamen");
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Int(objCommand, "idEnfermedad", Enfermedad);
            InputParameterAdd.Varchar(objCommand, "idExamen", Examenes);
            InputParameterAdd.Int(objCommand, "idTipoAcceso", tipoAcceso);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimiento);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", IdUsuarioRegistro);
            DataTable dataExamen = Execute(objCommand);
            if (dataExamen.Rows.Count == 0)
                return null;

            List<ExamenConsulta> listaExamen = new List<ExamenConsulta>();
            foreach (DataRow row in dataExamen.Rows)
            {
                ExamenConsulta examen = new ExamenConsulta
                {
                    idExamen = Converter.GetGuid(row, "idExamen"),
                    Examen = Converter.GetString(row, "Examen"),
                    Enfermedad = Converter.GetString(row, "Enfermedad"),
                    idEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                    Establecimiento = Converter.GetString(row, "Establecimiento"),
                    TipoAcceso = Converter.GetString(row, "TipoAcceso"),
                    idUsuarioConsultaExamen = Converter.GetInt(row, "id")
                };
                listaExamen.Add(examen);
            }

            return listaExamen;
        }

        public List<ExamenConsulta> UpdateUsuarioExamenConsulta(int idUsuario, string ids, int idUsuarioEdicion)
        {
            var objCommand = GetSqlCommand("pNLU_UpdateUsuarioConsultaExamen");
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Varchar(objCommand, "ids", ids);
            InputParameterAdd.Int(objCommand, "idUsuarioEdicion", idUsuarioEdicion);
            DataTable dataExamen = Execute(objCommand);
            if (dataExamen.Rows.Count == 0)
                return null;

            List<ExamenConsulta> listaExamen = new List<ExamenConsulta>();
            foreach (DataRow row in dataExamen.Rows)
            {
                ExamenConsulta examen = new ExamenConsulta
                {
                    idExamen = Converter.GetGuid(row, "idExamen"),
                    Examen = Converter.GetString(row, "Examen"),
                    Enfermedad = Converter.GetString(row, "Enfermedad"),
                    idEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                    Establecimiento = Converter.GetString(row, "Establecimiento"),
                    TipoAcceso = Converter.GetString(row, "TipoAcceso"),
                    idUsuarioConsultaExamen = Converter.GetInt(row, "id")
                };
                listaExamen.Add(examen);
            }

            return listaExamen;
        }

        public List<ExamenConsulta> EliminarTotalExamenUsuario(int idUsuario, int idUsuarioEdicion)
        {
            var objCommand = GetSqlCommand("pNLU_UpdateAllExamenes");
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Int(objCommand, "idUsuarioEdicion", idUsuarioEdicion);
            DataTable dataExamen = Execute(objCommand);
            if (dataExamen.Rows.Count == 0)
                return null;

            List<ExamenConsulta> listaExamen = new List<ExamenConsulta>();
            foreach (DataRow row in dataExamen.Rows)
            {
                ExamenConsulta examen = new ExamenConsulta
                {
                    idExamen = Converter.GetGuid(row, "idExamen"),
                    Examen = Converter.GetString(row, "Examen"),
                    Enfermedad = Converter.GetString(row, "Enfermedad"),
                    idEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                    Establecimiento = Converter.GetString(row, "Establecimiento"),
                    TipoAcceso = Converter.GetString(row, "TipoAcceso"),
                    idUsuarioConsultaExamen = Converter.GetInt(row, "id")
                };
                listaExamen.Add(examen);
            }

            return listaExamen;
        }

        public void DeleteUsuarioEnfermedadExamen(ExamenUsuario ExamenUsuario)
        {
            var objCommand = GetSqlCommand("pNLU_UsuarioEnfermedadExamenTotal");
            InputParameterAdd.Int(objCommand, "idUsuario", ExamenUsuario.idUsuario);
            InputParameterAdd.Int(objCommand, "idUsuarioEdicion", ExamenUsuario.IdUsuarioEdicion);

            ExecuteNonQuery(objCommand);
        }
    }
}
