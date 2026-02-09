using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
    [Serializable]
    public class ValidaResult
    {
        [Display(Name = "EESS/LAB")]
        public string Establecimiento { get; set; }

        [Display(Name = "Código Orden")]
        public string CodigoOrden { get; set; }

        [Display(Name = "Número Documento")]
        public string nroDocumento { get; set; }

        [Display(Name = "Fecha de Registro")]
        public DateTime fechaRegistro { get; set; }

        public Guid idOrden { get; set; }

        public string nroOficio { get; set; }
        public string paciente { get; set; }

        public int idUsuarioIngreso { get; set; }

        public int idLaboratorio { get; set; }

        public string NomLab { get; set; }

        [Display(Name = "Fecha de Solicitud")]
        public DateTime fechaSolicitud { get; set; }

        public int genero { get; set; }

        public DateTime fechaNacimiento { get; set; }

        public int validado { get; set; }

        public string tipoDocumento { get; set; }
        public int EXISTE_PENDIENTE { get; set; }

        public int EXISTE_VALIDADO { get; set; }

        //SOTERO AGRGEADO PARA SOLICITUD DE INGRESO DE NUEVOS RESULTDOS EN MUESTRAS VALIDADAS

        public int SOLICITA_INGRESO { get; set; }
        public int SOLICITA_OK { get; set; }
        public int SOLICITA_NO { get; set; }
             
        public int idProyecto { get; set; }

        public string idExamen { get; set; }
        public string NombreExamen { get; set; }

        public string idOrdenExamen { get; set; }
        public string Resultado { get; set; }
        public string Conforme { get; set; }
        public string Comentarios { get; set; }
        public string codigoMuestra { get; set; }
        public string celular { get; set; }
        public string ExamenComun { get; set; }
        public DateTime fechaColeccion { get; set; }
        public string MotivosLiberacion { get; set; }
        public int IdMotivo { get; set; }
        public string MotivosObservacion { get; set; }
        public int ModificaEESSOrigen { get; set; }
        public int ModificaResultado { get; set; }
        public int ModificaPaciente { get; set; }
        public int ModificaTipoMuestra { get; set; }
        public int ModificaExamen { get; set; }
        public int ModificaFechaMuestra { get; set; }
        public int ModificaFechaRecepcionRom { get; set; }
        public int ModificaMotivo { get; set; }
        public int ModificaSolicitante { get; set; }
        public string idOrdenResultadoAnalito  { get; set; }
        public string observacionAnalista { get; set; }
        public List<ResultAnalito> newResultado { get; set; }
        public int catalogo { get; set; }
        public string diastranscurridos { get; set; }
        public int PermiteVerificacion { get; set; }
        public int TipoSolicitudEdicion { get; set; }
        public Guid idPaciente { get; set; }
    }
    [Serializable]
    public class ValidaResultadoMasivo
    {
        public string idOrdenExamen { get; set; }
        public string Conforme { get; set; }
        public string Comentarios { get; set; }
    }
}
