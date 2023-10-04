using DataLayer;
using Model;
using System;
using System.Collections.Generic;

namespace BusinessLayer
{
    public class FormularioTBC617Bl
    {
        public List<ordenTuberculosisFor617> GetordenTuberculosisFor617(string codigoOrden, string codigoMuestra, string nroOficio, string tipoMuestra)
        {
            using (var FormularioTBC617Dal = new FormularioTBC617Dal())
            {
                return FormularioTBC617Dal.GetordenTuberculosisFor617(codigoOrden, codigoMuestra, nroOficio, tipoMuestra);
            }
        }
        public ordenTuberculosisFor617 GetordenTuberculosisFor617byCodigoMuestra(string codigoMuestra)
        {
            using (var FormularioTBC617Dal = new FormularioTBC617Dal())
            {
                return FormularioTBC617Dal.GetordenTuberculosisFor617byCodigoMuestra(codigoMuestra);
            }
        }
        public int RegistrarFOR617(ordenTuberculosisFor617 xDato)
        {
            using (var FormularioTBC617Dal = new FormularioTBC617Dal())
            {
                return FormularioTBC617Dal.RegistrarFOR617(xDato);
            }

        }
        public List<ordenTuberculosisFor617> GetordenTuberculosisFor617Historial(string codigoMuestra)
        {
            using (var FormularioTBC617Dal = new FormularioTBC617Dal())
            {
                return FormularioTBC617Dal.GetordenTuberculosisFor617Historial(codigoMuestra);
            }
        }
    }
}
