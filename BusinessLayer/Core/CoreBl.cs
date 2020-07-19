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
        Guid CrearOrdenInicial(Guid pacienteId);
        void CrearOrdenExamenCore(CrearOrdenExamenVM model);
    }

    public class CoreBl : ICoreBl
    {
        private static CoreBl instancia;
        public Guid CrearOrdenInicial(Guid pacienteId)
        {
            var ordenId = Guid.NewGuid();

            return ordenId;
        }

        public void CrearOrdenExamenCore(CrearOrdenExamenVM model)
        {

        }

        public void Dispose()
        {
            instancia = null;
        }
    }
}
