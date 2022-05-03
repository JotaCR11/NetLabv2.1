using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web.Mvc;

namespace Model.GestionPersonal
{
    [Serializable]
    public class Personal : General
    {
        public Guid idPersonal { get; set; }
        [Display(Name = "Nombres:")]
        public string nombres { get; set; }
        [Display(Name = "Apellido Paterno:")]
        public string apellidoPaterno { get; set; }
        [Display(Name = "Apellido Materno:")]
        public string apellidoMaterno { get; set; }
        [Display(Name = "Estado Civil:")]
		public int estadoCivil { get; set; }

        [Display(Name = "Nacionalidad:")]
        public string nacionalidad { get; set; }
        public Ubigeo Ubigeo { get; set; }
        public string codigoUbigeo { get; set; }

        [Display(Name = "DNI:")]
        public string nroDocumento { get; set; }
        [Display(Name = "RUC:")]
        public string nroRuc { get; set; }
        [Display(Name = "Dirección:")]
        public string direccionActual { get; set; }
        [Display(Name = "Telefono Fijo:")]
        public string nroTelefonoFijo { get; set; }
        [Display(Name = "Celular:")]
        public string nroTelefonoCelular { get; set; }
        [Display(Name = "Email:")]
        public string email { get; set; }
        [Display(Name = "Profesión:")]
        public int profesion { get; set; }

        [Display(Name = "Fecha Ingreso:")]
        [DisplayFormat(DataFormatString = "{0:dd/MM/yyyy}", ApplyFormatInEditMode = true)]
        [Required]
        [AllowHtml]
        public DateTime fechaIngreso{ get; set; }
        public List<ArchivoPersonal> listaArchivoPersonal { get; set; }
        //
        public List<PersonalConocimiento> personalConocimientoList { get; set; }
        public List<PersonalExperienciaLaboral> personalExperienciaLaboralList { get; set; }
        public List<PersonalGradoInstruccion> personalGradoInstruccionList { get; set; }

    }
    [Serializable]
    public class PersonalGradoInstruccion : General
    {
        public Guid idPersonalGradoInstruccion { get; set; }
        public Guid IdPersonal { get; set; }
        public string conceptoNivelAcademico { get; set; }
        public int idconceptoNivelAcademico { get; set; }
        public int idespecialidad { get; set; }
        public string especialidad { get; set; }
        public string nombreInstitucion { get; set; }
        public string inicioMesAnio { get; set; }
        public string finMesAnio { get; set; }
        public string ciudadPais { get; set; }
        public decimal horasLectivas { get; set; }
        public string nombreArchivo { get; set; }
        public string rutaArchivo { get; set; }

        public Archivo Archivo { get; set; }
    }
    [Serializable]
    public class PersonalExperienciaLaboral : General
    {
        public Guid idPersonalExperienciaLaboral { get; set; }
        public Guid IdPersonal { get; set; }
        public string nombreInstitucion { get; set; }
        public string cargoInstitucion { get; set; }
        public string inicioMesAnio { get; set; }
        public string finMesAnio { get; set; }
        public string actividadEspecifica { get; set; }
        public string nombreArchivo { get; set; }
        public string rutaArchivo { get; set; }

    }
    [Serializable]
    public class PersonalConocimiento : General
    {
        public Guid idPersonalConocimiento { get; set; }
        public Guid IdPersonal { get; set; }
        public string nombreCurso { get; set; }
        public string nombreInstitucion { get; set; }
        public string inicioMesAnio { get; set; }
        public string finMesAnio { get; set; }
        public string tipoParticipacion { get; set; }
        public string nombreArchivo { get; set; }
        public string rutaArchivo { get; set; }
    }
    

    [Serializable]
    public class BandejaInduccion : General
    {
        public Guid idPersonalInduccion { get; set; }
        public Guid idPersonal { get; set; }

        public int estatus { get; set; }
        public int pConocimiento { get; set; }
        public int pEntrenamiento { get; set; }
        public int pEvaluacion { get; set; }
        public int pExperienciaLaboral { get; set; }
        public int pGradoInstruccion { get; set; }

        public string datosPersonal { get;set; }
        public DateTime? fechaActividadesGenerales { get; set; }
        public DateTime? fechaActivEspecificas { get; set; }
        public string ResponsableCNSP { get; set; }
        public string ResponsableActividades { get; set; }
        public string EstablecimientoActivEspecifica { get; set; }
        public int idEstablecimientoActivEspecificas { get; set; }
        public int tipo { get; set; }
        public virtual List<BandejaInduccion> personalList { get; set; }
    }
   [Serializable]
   public class Induccion : General
    {
        public int idUsuarioInduccion { get; set; }
        public int idEstablecimiento { get; set; }
        public string idsPersonalInduccion { get; set; }
        public Guid idPersonalInduccion { get; set; }
    }
    [Serializable]
    public class InduccionPDF
    {
        public string NombrePersonal { get; set; }
        public string Profesion { get; set; }
        public string fechaIngreso { get; set; }
        public string fechaActividadGeneral { get; set; }
        public string fechaActividadEspecifica { get; set; }
        public string aprobadoPor { get; set; }        
    }
}
