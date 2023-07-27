using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
    public class ForRecepcionMuestras : General//FOR-CNSP-284
    {
        public int IdUsuario { get; set; }
        public int IdLaboratorioProcedencia { get; set; }
        public int TipoEnvio { get; set; }
        public int MuestraCantidad { get; set; }
        public int MuestraTipo { get; set; }
        public decimal Temperatura { get; set; }
        public int IdLaboratorioDestino { get; set; }
        public DateTime HoraLlegada { get; set; }
        public string Observaciones { get; set; }
        public int UsuarioEdicion { get; set; }
    }

    public class ForEnvioMuestras : General//FOR-CNSP-027
    {
        public int IdUsuario { get; set; }
        public int IdLaboratorioProcedencia { get; set; }
        public int MuestraCantidad { get; set; }
        public int MuestraTipo { get; set; }
        public int FichaCantidad { get; set; }
        public int FichaSiNo { get; set; }
        public string Codigos { get; set; }
        public int IdLaboratorioDestino { get; set; }
        public DateTime HoraLlegada { get; set; }
        public string Observaciones { get; set; }
        public int UsuarioEdicion { get; set; }
    }
}
