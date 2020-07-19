using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model.ViewModels;
using System;
using System.Collections.Generic;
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

        public void CrearOrdenInicial(Guid ordenId, Guid pacienteId)
        {
            var objCommand = GetSqlCommand("pNLI_CrearNuevaOrdenInicialCore");
            InputParameterAdd.Guid(objCommand, "ordenId", ordenId);
            InputParameterAdd.Guid(objCommand, "pacienteId", pacienteId);
            objCommand.ExecuteNonQuery();
        }

        public void CrearOrdenExamen(CrearOrdenExamenVM model)
        {
            var objCommand = GetSqlCommand("pNLI_CrearOrdenExamenCore");
            InputParameterAdd.Guid(objCommand, "ordenexamenId", model.OrdenExamenId);
            InputParameterAdd.Guid(objCommand, "ordenId", model.OrdenId);
            InputParameterAdd.Int(objCommand, "enfermedadId", model.EnfermedadId);
            InputParameterAdd.Guid(objCommand, "examenId", model.ExamenId);
            InputParameterAdd.Int(objCommand, "tipoMuestraId", model.TipoMuestraId);
            //estatus se esta asignando -1 por defecto para todas las tablas dentro de este SP. Actualizarlo con el boton Guardar de la orden
            InputParameterAdd.Int(objCommand, "usuarioId", model.UsuarioId);
            InputParameterAdd.Date(objCommand, "fechaColeccion", model.FechaObtencionDT);
            InputParameterAdd.Time(objCommand, "horaColeccion", model.HoraObtencionDT);
            InputParameterAdd.Int(objCommand, "establecimientoId", model.EstablecimientoDestinoId);
        }
    }
}