using DataLayer;
using DataLayer.Formulario;
using Model;
using Model.Formulario;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLayer
{
    public class FormularioBl
    {
        #region FOR Recepcion de Muestras
        public List<ForRecepcionMuestrasDTO> ObtenerDatosForRecepcionMuestrasPorUsuario(int idUsuario)
        {
            using (var dal = new FormularioDal())
            {
                return dal.ObtenerDatosForRecepcionMuestrasPorUsuario(idUsuario);
            }
        }

        public void RegistrarForRecepcionMuestras(ForRecepcionMuestras formulario)
        {
            using (var dal = new FormularioDal())
            {
                dal.RegistrarForRecepcionMuestras(formulario);
            }
        }
        #endregion

        #region FOR Envio de Muestras
        public List<ForEnvioMuestrasDTO> ObtenerDatosForEnvioMuestrasPorUsuario(int idUsuario)
        {
            using (var dal = new FormularioDal())
            {
                return dal.ObtenerDatosForEnvioMuestrasPorUsuario(idUsuario);
            }
        }

        public void RegistrarForRecepcionMuestras(ForEnvioMuestras formulario)
        {
            using (var dal = new FormularioDal())
            {
                dal.RegistrarForRecepcionMuestras(formulario);
            }
        }
        #endregion
    }
}
