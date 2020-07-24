using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model.Entidades;
using Model.ViewModels;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataLayer
{
    public class CoreDal : DaoBase
    {
        public CoreDal(IDalSettings settings) : base(settings)
        {
        }

        public CoreDal() : this(new NetlabSettings())
        {
        }

        public void CrearOrdenInicial(Guid ordenId, Guid pacienteId, int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLI_CrearNuevaOrdenInicialCore");
            InputParameterAdd.Guid(objCommand, "ordenId", ordenId);
            InputParameterAdd.Guid(objCommand, "pacienteId", pacienteId);
            InputParameterAdd.Int(objCommand, "usuarioId", idUsuario);
            objCommand.ExecuteNonQuery();
        }

        public void CrearOrdenExamenCore(CrearOrdenExamenVM model)
        {
            var objCommand = GetSqlCommand("pNLI_CrearOrdenExamenCore");
            InputParameterAdd.Guid(objCommand, "ordenexamenId", model.OrdenExamenId);
            InputParameterAdd.Guid(objCommand, "ordenId", model.OrdenId);
            InputParameterAdd.Int(objCommand, "enfermedadId", model.EnfermedadId);
            InputParameterAdd.Guid(objCommand, "examenId", model.ExamenId);
            InputParameterAdd.Int(objCommand, "tipoMuestraId", model.TipoMuestraId);
            //estatus se esta asignando -1 por defecto para todas las tablas dentro de este SP. Actualizarlo con el boton Guardar de la orden
            InputParameterAdd.Int(objCommand, "usuarioId", model.UsuarioId);
            InputParameterAdd.DateTime(objCommand, "fechaColeccion", model.FechaObtencionDT);
            InputParameterAdd.DateTime(objCommand, "horaColeccion", model.HoraObtencionDT);
            InputParameterAdd.Int(objCommand, "establecimientoId", model.EstablecimientoDestinoId);
            objCommand.ExecuteNonQuery();
        }

        public Paciente ObtenerPacientePorId(Guid idpaciente)
        {
            Paciente resultado = new Paciente();
            var objCommand = GetSqlCommand("pNLS_ObtenerPacientePorId");
            InputParameterAdd.Guid(objCommand, "pacienteId", idpaciente);
            DataTable dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                resultado = new Paciente()
                {
                    Celular1 = Converter.GetString(row, "celular1"),
                    Celular2 = Converter.GetString(row, "celular2"),
                    Departamento = Converter.GetString(row, "departamento"),
                    Direccion = Converter.GetString(row, "direccion"),
                    Distrito = Converter.GetString(row, "distrito"),
                    Edad = Converter.GetInt(row, "edad"),
                    Email = Converter.GetString(row, "email"),
                    Estatus = Converter.GetInt(row, "estatus"),
                    FechaRegistro = Converter.GetDateTime(row, "fecharegistro"),
                    Genero = Converter.GetString(row, "genero"),
                    IdPaciente = Converter.GetGuid(row, "idpaciente"),
                    NombreCompleto = Converter.GetString(row, "nombrecompleto"),
                    NroDocumento = Converter.GetString(row, "nrodocumento"),
                    Ocupacion = Converter.GetString(row, "ocupacion"),
                    Provincia = Converter.GetString(row, "provincia"),
                    TelefonoFijo = Converter.GetString(row, "telefonofijo"),
                    TipoSeguroSalud = Converter.GetString(row, "tiposegurosalud"),
                };
            }

            return resultado;
        }

        public List<Examen> GetExamenesPorEnfermedad(int idEnfermedad)
        {
            var resultado = new List<Examen>();
            var objCommand = GetSqlCommand("pNLS_ExamenesPorEnfermedad");
            InputParameterAdd.Int(objCommand, "idEnfermedad", idEnfermedad);
            var dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                resultado.Add(new Examen
                {
                    IdExamen = Converter.GetGuid(row, "idExamen"),
                    Nombre = Converter.GetString(row, "nombre"),
                    IPruebarapida = Converter.GetInt(row, "ipruebarapida")
                });
            }

            return resultado;
        }

        public List<TipoMuestra> ObtenerTipoMuestraPorExamen(Guid idExamen)
        {
            var objCommand = GetSqlCommand("pNLS_TipoMuestraByIdExamen");
            InputParameterAdd.Guid(objCommand, "idExamen", idExamen);
            var dataTable = Execute(objCommand);
            var resultado = new List<TipoMuestra>();

            foreach (DataRow row in dataTable.Rows)
            {
                resultado.Add(new TipoMuestra
                {
                    idTipoMuestra = Converter.GetInt(row, "idTipoMuestra"),
                    nombre = Converter.GetString(row, "nombre")
                });
            }

            return resultado;
        }

        public List<CrearOrdenExamenTabla> ObtenerOrdenExamenesActivos(Guid idOrden)
        {
            var resultado = new List<CrearOrdenExamenTabla>();
            var objCommand = GetSqlCommand("pNLS_ObtenerOrdenExamenLista");
            InputParameterAdd.Guid(objCommand, "idOrden", idOrden);
            var dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                resultado.Add(new CrearOrdenExamenTabla
                {
                    OrdenId = Converter.GetGuid(row, "idOrden"),
                    OrdenExamenId = Converter.GetGuid(row, "idOrdenExamen"),
                    Enfermedad = Converter.GetString(row, "Enfermedad"),
                    Examen = Converter.GetString(row, "Examen"),
                    TipoMuestra = Converter.GetString(row, "TipoMuestra"),
                    FechaObtencionDB = Converter.GetDateTime(row, "FechaObtencionDB"),
                    Conforme = Converter.GetInt(row, "conforme") == 1
                });
            }

            return resultado;
        }
    }
}