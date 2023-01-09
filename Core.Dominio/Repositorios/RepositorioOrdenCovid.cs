using Core.Dominio.Interfaces;
using Core.Modelo;
using Core.Persistencia;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Dominio.Repositorios
{
    public class RepositorioOrdenCovid : IRepositorioOrdenCovid
    {
        public void RegistrarCola(ColaAtencion xColaAtencion)
        {
            using (var db = DBContext.GetInstance())
            {
                db.Insert(xColaAtencion);
            }
        }

        public Guid ObtenerIdPacientePorNroDocumento(int tipodocumento, string nrodocumento)
        {
            using (var db = DBContext.GetInstance())
            {
                var pacientes = db.Query<Paciente>().Where(x => x.TipoDocumento == tipodocumento && x.NroDocumento == nrodocumento).ToList();
                return pacientes.Any() ? pacientes.First().IdPaciente : Guid.Empty;
            }
        }

        public void ActualizarCola(int idcola, int estado)
        {
            using (var db = DBContext.GetInstance())
            {
                var cola = db.Query<ColaAtencion>().Where(x => x.Id == idcola).FirstOrDefault();
                cola.Estado = estado;
                cola.FechaAtendido = DateTime.Now;

                db.Update(cola);
            }
        }
        // Falta agregar al Establecimiento del usuario de registro
        public List<ColaAtencion> ObtenerColaEnEspera()
        {
            using (var db = DBContext.GetInstance())
            {
                var lista = db.Query<ColaAtencion>().Where(x => x.Estado == 1 && x.Preferencial).OrderBy(x => x.FechaCreacion).ToList();
                lista.AddRange(db.Query<ColaAtencion>().Where(x => x.Estado == 1 && !x.Preferencial).OrderBy(x => x.FechaCreacion).ToList());
                return lista;
            }
        }

        public ColaAtencion ObtenerSiguiente()
        {
            using (var db = DBContext.GetInstance())
            {
                //obtiene el siguiente en preferencial
                
                var siguienteencola = db.Query<ColaAtencion>().Where(x => x.Estado == 1 && x.Preferencial).OrderBy(x => x.FechaCreacion).FirstOrDefault();
                if(siguienteencola == null)
                {
                    //si no hay mas preferencial, trae el siguiente
                    siguienteencola = db.Query<ColaAtencion>().Where(x => x.Estado == 1).OrderBy(x => x.FechaCreacion).FirstOrDefault();
                }

                return siguienteencola;
            }
        }
        public int ExistePacienteColaEnEspera(Guid idpaciente)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<ColaAtencion>().Where(x => x.IdPaciente == idpaciente && x.Estado == 1).Count();
            }
        }
    }
}
