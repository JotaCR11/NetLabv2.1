using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.Formulario
{
    public class ForRecepcionMuestrasDTO
    {
        public int IdUsuario { get; set; }
        public string NombreUsuario { get; set; }
        public string FechaRegistro { get; set; }
        public int IdLaboratorioProcedencia { get; set; }
        public string LaboratorioProcedencia { get; set; }
        public int TipoEnvio { get; set; }
        public int MuestraCantidad { get; set; }
        public int MuestraTipo { get; set; }
        public decimal Temperatura { get; set; }
        public int IdLaboratorioDestino { get; set; }
        public string LaboratorioDestino { get; set; }
        public DateTime HoraLlegada { get; set; }
        public string Observaciones { get; set; }
        public string UsuarioEdicion { get; set; }
    }

    public class ForEnvioMuestrasDTO
    {
        public int IdUsuario { get; set; }
        public string NombreUsuario { get; set; }
        public string FechaRegistro { get; set; }
        public int IdLaboratorioProcedencia { get; set; }
        public string LaboratorioProcedencia { get; set; }
        public int MuestraCantidad { get; set; }
        public int MuestraTipo { get; set; }
        public int FichaCantidad { get; set; }
        public int FichaSiNo { get; set; }
        public string Codigos { get; set; }
        public int IdLaboratorioDestino { get; set; }
        public string LaboratorioDestino { get; set; }
        public DateTime HoraLlegada { get; set; }
        public string Observaciones { get; set; }
        public string UsuarioEdicion { get; set; }
    }
}
