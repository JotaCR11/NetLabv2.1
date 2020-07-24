using DataLayer;
using Model.Entidades;
using Model.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLayer
{
    public interface ICoreBl : IDisposable //Hay que ver bien esto como funciona
    {
        Guid CrearOrdenInicial(Guid pacienteId, int idUsuario);
        void CrearOrdenExamenCore(CrearOrdenExamenVM model);
        Paciente ObtenerPacientePorId(Guid idpaciente);
    }

    public class CoreBl : ICoreBl
    {
        private static CoreBl instancia;

        public void Dispose()
        {
            instancia = null;
        }

        public Guid CrearOrdenInicial(Guid pacienteId, int idUsuario)
        {
            var ordenId = Guid.NewGuid();
            using (var dal = new CoreDal())
            {
                dal.CrearOrdenInicial(ordenId, pacienteId, idUsuario);
            }

            return ordenId;
        }

        public void CrearOrdenExamenCore(CrearOrdenExamenVM model)
        {
            using (var dal = new CoreDal())
            {
                dal.CrearOrdenExamenCore(model);
            }
        }

        public Paciente ObtenerPacientePorId(Guid idpaciente)
        {
            using (var d = new CoreDal())
            {
                return d.ObtenerPacientePorId(idpaciente);
            }
        }

        public List<Examen> GetExamenesPorEnfermedad(int idEnfermedad)
        {
            using (var dal = new CoreDal())
            {
                return dal.GetExamenesPorEnfermedad(idEnfermedad);
            }
        }

        public List<TipoMuestra> ObtenerTipoMuestraPorExamen(Guid idExamen)
        {
            using (var dal = new CoreDal())
            {
                return dal.ObtenerTipoMuestraPorExamen(idExamen);
            }
        }

        public List<CrearOrdenExamenTabla> ObtenerOrdenExamenesActivos(Guid idOrden)
        {
            using (var dal = new CoreDal())
            {
                return dal.ObtenerOrdenExamenesActivos(idOrden);
            }
        }
    }
}
