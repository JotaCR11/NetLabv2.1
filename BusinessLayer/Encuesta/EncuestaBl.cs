using DataLayer.Encuesta;
using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLayer.Encuesta
{
    public class EncuestaBl
    {
        public List<EvaluacionCategoriaPregunta> GetListaCategoriaPregunta()
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaCategoriaPregunta();
            }
        }

        public List<Laboratorio> GetListaLaboratorioReferencial()
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaLaboratorioReferencial();
            }
        }
    }
}