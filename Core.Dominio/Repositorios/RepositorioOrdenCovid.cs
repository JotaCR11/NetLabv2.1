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
        public void RegistrarCola(Guid idpaciente, bool preferencial)
        {
            var nuevaCola = new ColaAtencion
            {
                IdPaciente = idpaciente,
                Preferencial = preferencial,
                Estado = 1,
                FechaCreacion = DateTime.Now
            };

            using (var db = DBContext.GetInstance())
            {
                db.Insert(nuevaCola);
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
                if(estado == 2)
                {
                    cola.FechaEnAtencion = DateTime.Now;
                }else if(estado == 3)
                {
                    cola.FechaAtendido = DateTime.Now;
                }

                db.Update(cola);
            }
        }

        public List<ColaAtencion> ObtenerColaEnEspera()
        {
            using (var db = DBContext.GetInstance())
            {
                var lista = db.Query<ColaAtencion>().Where(x => x.Estado == 1).OrderBy(x => x.Id).ToList();
                return lista;
            }
        }

        public ColaAtencion ObtenerSiguiente()
        {
            using (var db = DBContext.GetInstance())
            {
                //obtiene el siguiente en preferencial
                var siguienteencola = db.Query<ColaAtencion>().Where(x => x.Estado == 1 && x.Preferencial).OrderBy(x => x.Id).FirstOrDefault();
                if(siguienteencola == null)
                {
                    //si no hay mas preferencial, trae el siguiente
                    siguienteencola = db.Query<ColaAtencion>().Where(x => x.Estado == 1).OrderBy(x => x.Id).FirstOrDefault();
                }

                return siguienteencola;
            }
        }
    }
}
