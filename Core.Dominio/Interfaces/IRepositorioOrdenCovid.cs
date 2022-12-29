using Core.Modelo;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Dominio.Interfaces
{
    public interface IRepositorioOrdenCovid
    {
        void RegistrarCola(ColaAtencion xColaAtencion);
        Guid ObtenerIdPacientePorNroDocumento(int tipodocumento, string nrodocumento);
        void ActualizarCola(int idcola, int estado);
        List<ColaAtencion> ObtenerColaEnEspera();
        ColaAtencion ObtenerSiguiente();
        int ExistePacienteColaEnEspera(Guid idpaciente);
    }
}
