using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.ViewData
{
    [Serializable]
    public class OrdenLiberacionVd
    {
        public string CodigoOrden { get; set; }
        public string PacienteNroDocumento { get; set; }
        public string PacienteNombres { get; set; }
        public DateTime PacienteFechaNacimiento { get; set; }
        public int PacienteEdadAnios { get; set; }
        public int PacienteEdadMeses { get; set; }
        public int PacienteCodificacion { get; set; }
        public string ProyectoNombre { get; set; }
        public int ProyectoIdProyecto { get; set; }
        public string EstablecimientoNombre { get; set; }
        public int IdEstablecimiento { get; set; }
        public string NroOficio { get; set; }
        public string Observacion { get; set; }
        public int Estatus { get; set; }
        public Guid IdOrden { get; set; }
        public List<Liberados> LiberadosList { get; set; }
        //solicitud de liberacion resultado
        public int LRMotivo { get; set; }
        public string LROtroMotivo { get; set; }
        public string LRComentarioAdicional { get; set; }
        public DateTime? LRFechaRegistro { get; set; }
        public string LRUsuarioRegistro { get; set; }
        public string LRUsuarioTelefono { get; set; }
        public List<OrdenInforme> Informes { get; set; }
        public string LRMotivoString { get {
                string motivo = string.Empty;
                switch (LRMotivo)
                {
                    case 0://otro motivo
                        motivo = LROtroMotivo;
                        break;
                    case 1:
                        motivo = "Error de paciente.";
                        break;
                    case 2:
                        motivo = "Error en carga de resultado.";
                        break;
                    case 3:
                        motivo = "Error en verificación de resultado.";
                        break;
                    default:
                        motivo = "Motivo no especificado.";
                        break;
                }

                return motivo;
            } set { } }
        public bool MostrarLRInfo { get {
                return ((LRMotivo == 0 && !string.IsNullOrWhiteSpace(LROtroMotivo)) || LRMotivo != 0) &&
                    LRFechaRegistro.HasValue && !string.IsNullOrWhiteSpace(LRUsuarioRegistro);
            } set { } }
        public OrdenLiberacionVd()
        {
            LiberadosList = new List<Liberados>();
            Informes = new List<OrdenInforme>();
        }
    }

    [Serializable]
    public class OrdenInforme
    {
        public DateTime FechaImpresion { get; set; }
        public int IdUsuario { get; set; }
        public string NombreUsuario { get; set; }
        public string UsuarioTelefono { get; set; }
        public string UsuarioEESS { get; set; }
    }
}
