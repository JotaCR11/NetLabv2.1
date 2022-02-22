using Core.Modelo;
using Core.Persistencia;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Dominio.Validacion
{
    public interface IRepositorioValidacion
    {
        Guid ObtenerCodigoVerificacionPorInformeOrdenExamen(int nroinforme);
        void RegistrarCodigoVerificacion(ReporteResultadosDescargados obj);
    }

    public class RepositorioValidacion : IRepositorioValidacion
    {
        public Guid ObtenerCodigoVerificacionPorInformeOrdenExamen(int nroinforme)
        {
            using (var db = DBContextValidacion.GetInstance())
            {
                var items = db.Query<ReporteResultadosDescargados>().Where(x => x.NroInforme == nroinforme);
                return items.Any() ? items.First().CodigoVerificacion : Guid.Empty;
            }
        }

        public void RegistrarCodigoVerificacion(ReporteResultadosDescargados obj)
        {
            using (var db = DBContextValidacion.GetInstance())
            {
                db.Insert(obj);
            }
        }
    }
}
