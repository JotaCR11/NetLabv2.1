using Enums;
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

        public void CrearOrdenInicial(Guid ordenId, Guid pacienteId, int idUsuario, TipoRegistroOrden tipoRegistro)
        {
            var objCommand = GetSqlCommand("pNLI_CrearNuevaOrdenInicialCore");
            InputParameterAdd.Guid(objCommand, "ordenId", ordenId);
            InputParameterAdd.Guid(objCommand, "pacienteId", pacienteId);
            InputParameterAdd.Int(objCommand, "usuarioId", idUsuario);
            InputParameterAdd.Bit(objCommand, "tipoRegistro", tipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION);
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
            InputParameterAdd.Bit(objCommand, "tipoRegistro", model.TipoRegistro == TipoRegistroOrden.ORDEN_RECEPCION);
            objCommand.ExecuteNonQuery();
        }

        public Orden ObtenerOrdenPorId(Guid idorden)
        {
            Orden resultado = new Orden();
            var objCommand = GetSqlCommand("pNLS_ObtenerOrdenCorePorId");
            InputParameterAdd.Guid(objCommand, "ordenId", idorden);
            DataTable dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                resultado = new Orden()
                {
                    IdOrden = idorden,
                    CodigoOrden= Converter.GetString(row, "CodigoOrden"),
                    TipoRegistro = Converter.GetBool(row, "TipoRegistro") ? TipoRegistroOrden.ORDEN_RECEPCION : TipoRegistroOrden.SOLO_ORDEN,
                    Estatus = Converter.GetInt(row, "estatus"),
                    Estado = Converter.GetInt(row, "Estado"),
                    FechaRegistro = Converter.GetDateTime(row, "FechaRegistro"),
                    IdPaciente = Converter.GetGuid(row, "IdPaciente"),
                };
            }

            return resultado;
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
                    OrdenMuestraId = Converter.GetGuid(row, "idOrdenMuestra"),
                    Enfermedad = Converter.GetString(row, "Enfermedad"),
                    Examen = Converter.GetString(row, "Examen"),
                    TipoMuestra = Converter.GetString(row, "TipoMuestra"),
                    FechaObtencionDB = Converter.GetDateTime(row, "FechaObtencionDB"),
                    HoraObtencionDB = Converter.GetDateTime(row, "HoraObtencionDB"),
                    Conforme = Converter.GetInt(row, "conforme") == 1,
                    EstablecimientoDestinoId = Converter.GetInt(row, "EstablecimientoDestinoId"),
                    EstablecimientoDestinoNombre = Converter.GetString(row, "EstablecimientoNombre"),
                    IdTipoMuestra = Converter.GetInt(row, "idTipoMuestra"),
                    IdCriterioRechazo = Converter.GetInt(row, "idCriterioRechazo"),
                    CriterioRechazoGlosa = Converter.GetString(row, "Glosa"),
                    IdOrdenMuestraRecepcion = Converter.GetGuid(row, "idOrdenMuestraRecepcion")
                });
            }

            return resultado;
        }

        public List<EnfermedadDatos> ObtenerDatosClinicosPorEnfermedad(Guid idOrden)
        {
            var resultado = new List<EnfermedadDatos>();
            var objCommand = GetSqlCommand("pNLS_DatosPorEnfermedadExamen");
            //InputParameterAdd.Int(objCommand, "idEnfermedad", idEnfermedad);
            //InputParameterAdd.Varchar(objCommand, "idExamen", idExamen);
            InputParameterAdd.Guid(objCommand, "idOrden", idOrden);
            var dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                resultado.Add(new EnfermedadDatos
                {
                    IdOrden = idOrden,
                    IdEnfermedad = Converter.GetInt(row, "idEnfermedad"),
                    EnfermedadNombre = Converter.GetString(row, "NombreEnfermedad"),
                    IdCategoriaDatoPadre = Converter.GetInt(row, "idCategoriaDatoPadre"),
                    IdCategoriaDato = Converter.GetInt(row, "idCategoriaDato"),
                    CategoriaNombre = Converter.GetString(row, "Nombre"),
                    Orientacion = Converter.GetInt(row, "Orientacion"),
                    Visible = Converter.GetInt(row, "Visible"),
                    IdDato = Converter.GetInt(row, "idDato"),
                    DatoNombre = Converter.GetString(row, "prefijo"),
                    IdsExamen = Converter.GetString(row, "idsExamen"),
                    IdTipoDato = (TipoCampo)Converter.GetInt(row, "idTipo"),
                    Obligatorio = Converter.GetBool(row, "obligatorio"),
                    idListaDato = Converter.GetInt(row, "idListaDato"),
                    idOpcionDato = Converter.GetInt(row, "idOpcionDato"),
                    OpcionDatoValor = Converter.GetString(row, "valor"),
                    OpcionDatoOrden = Converter.GetInt(row, "OpcionDatoOrden")
                });
            }

            return resultado;
        }

        public void EliminarOrdenExamen(Guid ordenExamenId)
        {
            var objCommand = GetSqlCommand("pNLD_EliminarOrdenExamenCore");
            InputParameterAdd.Guid(objCommand, "ordenexamenId", ordenExamenId);
            objCommand.ExecuteNonQuery();
        }

        public void CrearOrdenDatosClinicos(List<OrdenDatoClinicoCore> datosclinicos, List<CrearOrdenExamenTabla> ordenexamenes)
        {
            var objCommand = GetSqlCommand("pNLI_CrearOrdenDatoClinicoActualizarOrdenExamenesCore");

            objCommand.Parameters.AddWithValue("@datosclinicos", CreateDataTableDatosClinicos(datosclinicos));
            objCommand.Parameters.AddWithValue("@ordenexamenes", CreateDataTableOrdenExamen(ordenexamenes));
            objCommand.ExecuteNonQuery();
        }

        private static DataTable CreateDataTableDatosClinicos(List<OrdenDatoClinicoCore> tabla)
        {
            DataTable table = new DataTable();
            table.Columns.Add("idOrden", typeof(Guid));
            table.Columns.Add("idEnfermedad", typeof(int));
            table.Columns.Add("idCategoriaDato", typeof(int));
            table.Columns.Add("idDato", typeof(int));
            table.Columns.Add("noPrecisa", typeof(bool));
            table.Columns.Add("valor", typeof(string));
            table.Columns.Add("idUsuarioRegistro", typeof(int));
            foreach (OrdenDatoClinicoCore item in tabla)
            {
                var row = table.NewRow();
                row["idOrden"] = item.IdOrden;
                row["idEnfermedad"] = item.IdEnfermedad;
                row["idCategoriaDato"] = item.IdCategoriaDato;
                row["idDato"] = item.IdDato;
                row["noPrecisa"] = item.NoPrecisa;
                row["valor"] = item.Valor;
                row["idUsuarioRegistro"] = item.IdUsuarioRegistro;
                table.Rows.Add(row);
            }

            return table;
        }

        private static DataTable CreateDataTableOrdenExamen(List<CrearOrdenExamenTabla> tabla)
        {
            DataTable table = new DataTable();
            table.Columns.Add("idOrden", typeof(Guid));
            table.Columns.Add("idOrdenExamen", typeof(Guid));
            table.Columns.Add("idOrdenMuestra", typeof(Guid));
            table.Columns.Add("codigoMuestra", typeof(string));
            table.Columns.Add("conforme", typeof(bool));
            table.Columns.Add("motivosrechazo", typeof(string));
            table.Columns.Add("laboratorioRecepcion", typeof(int));
            table.Columns.Add("fechaColeccion", typeof(DateTime));
            table.Columns.Add("horaColeccion", typeof(DateTime));
            table.Columns.Add("idProyecto", typeof(int));
            foreach (CrearOrdenExamenTabla item in tabla)
            {
                var row = table.NewRow();
                row["idOrden"] = item.OrdenId;
                row["idOrdenExamen"] = item.OrdenExamenId;
                row["idOrdenMuestra"] = item.OrdenMuestraId;
                row["codigoMuestra"] = item.CodigoMuestra;
                row["conforme"] = item.Conforme;
                row["motivosrechazo"] = item.MotivoRechazo;
                row["laboratorioRecepcion"] = item.EstablecimientoDestinoId;//string.IsNullOrWhiteSpace(item.LaboratorioDestino) ? 0 : int.Parse(item.LaboratorioDestino);
                row["fechaColeccion"] = item.FechaObtencionDT;
                row["horaColeccion"] = item.HoraObtencionDT;
                row["idProyecto"] = item.ProyectoId;
                table.Rows.Add(row);
            }

            return table;
        }

        public string FinalizarCreacionOrden(CrearOrdenVM orden)
        {
            var objCommand = GetSqlCommand("pNLU_FinalizarOrdenCore");
            InputParameterAdd.Guid(objCommand, "idOrden", orden.Orden.IdOrden);
            InputParameterAdd.Int(objCommand, "idProyecto", orden.ProyectoId);
            InputParameterAdd.DateTime(objCommand, "fechaIngresoROM", orden.FechaIngresoROM);
            InputParameterAdd.Int(objCommand, "idSolicitante", orden.SolicitanteId);
            InputParameterAdd.DateTime(objCommand, "fechaSolicitud", orden.FechaSolicitud);
            //estatus se esta asignando -1 por defecto para todas las tablas dentro de este SP. Actualizarlo con el boton Guardar de la orden
            InputParameterAdd.DateTime(objCommand, "fechaEvaluacionFicha", orden.FechaEvaluacionFicha);
            InputParameterAdd.Varchar(objCommand, "nroOficio", orden.NroOficio);
            InputParameterAdd.Varchar(objCommand, "observaciones", orden.Observacion);
            InputParameterAdd.Int(objCommand, "idEstablecimientoOrigen", orden.EstablecimientoOrigenId);
            InputParameterAdd.Int(objCommand, "idEstablecimientoEnvio", orden.EstablecimientoEnvioId);
            OutputParameterAdd.Varchar(objCommand, "mensajeresultado", 200);
            objCommand.ExecuteNonQuery();
            //ExecuteNonQuery(objCommand);
            return (string)objCommand.Parameters["@mensajeresultado"].Value;

        }

        public void DesactivarReniec()
        {
            var objCommand = GetSqlCommand("pNLU_DesactivarReniec");
            objCommand.ExecuteNonQuery();
        }

        public void ActivarReniec()
        {
            var objCommand = GetSqlCommand("pNLU_ActivarReniec");
            objCommand.ExecuteNonQuery();
        }
    }
}