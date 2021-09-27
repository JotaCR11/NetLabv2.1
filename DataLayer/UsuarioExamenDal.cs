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
                    TipoAcceso = Converter.GetString(row, "TipoAcceso")
                };
                listaExamen.Add(examen);
            }

            return listaExamen;
        }

        public ExamenConsulta GetDatosExamenConsulta()
        {
            ExamenConsulta DatoExamenConsulta = new ExamenConsulta();
            DatoExamenConsulta.listaEnfermedad = new List<Enfermedad>();
            DatoExamenConsulta.listaExamen = new List<Examen>();
            DatoExamenConsulta.listaEstablecimiento = new List<Establecimiento>();
            var objCommand = GetSqlCommand("pNLS_GetDatosExamenConsulta");
            DataSet dataSet = ExecuteDataSet(objCommand);
            DataTable dataEnfermedad = dataSet.Tables[0];
            DataTable dataExamen = dataSet.Tables[1];
            DataTable dataEstablecimiento = dataSet.Tables[2];

            foreach (DataRow row in dataEnfermedad.Rows)
            {
                var enfermedad = new Enfermedad
                {
                    idEnfermedad = Converter.GetInt(row, "idEnfermedad"),
                    nombre = Converter.GetString(row, "Enfermedad")
                };
                DatoExamenConsulta.listaEnfermedad.Add(enfermedad);
            }
            foreach (DataRow row in dataExamen.Rows)
            {
                var examen = new Examen
                {
                    idExamen = Converter.GetGuid(row, "idExamen"),
                    nombre = Converter.GetString(row, "Examen")
                };
                DatoExamenConsulta.listaExamen.Add(examen);
            }
            foreach (DataRow row in dataEstablecimiento.Rows)
            {
                var establecimiento = new Establecimiento
                {
                    IdEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                    Nombre = Converter.GetString(row, "Establecimiento")
                };
                DatoExamenConsulta.listaEstablecimiento.Add(establecimiento);
            }
            return DatoExamenConsulta;
        }
    }
}
