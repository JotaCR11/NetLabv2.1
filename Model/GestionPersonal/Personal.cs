using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.GestionPersonal
{
    [Serializable]
    public class Personal : General
    {
        public Guid idPersonal { get; set; }
        public Guid idArchivoPersonal { get; set; }
        [Display(Name = "Nombres:")]
        public string nombres { get; set; }
        [Display(Name = "Apellido Paterno:")]
        public string apellidoPaterno { get; set; }
        [Display(Name = "Apellido Materno:")]
        public string apellidoMaterno { get; set; }
        [Display(Name = "Estado Civil:")]
        public int idestadoCivil { get; set; }
		public string estadoCivil { get; set; }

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
        public List<Archivo> listaArchivo { get; set; }
        //
        public List<PersonalConocimiento> personalConocimientoList { get; set; }
        public List<PersonalExperienciaLaboral> personalExperienciaLaboralList { get; set; }
        public List<PersonalGradoInstruccion> personalGradoInstruccionList { get; set; }
    }
    [Serializable]
    public class PersonalGradoInstruccion : General
    {
        public Guid idPersonalGradoInstruccion { get; set; }
        public Guid idArchivoGradoInstruccion { get; set; }
        public Guid IdPersonal { get; set; }
        public string grado { get; set; }
        public string nombreInstitucion { get; set; }
        public string inicioMesAnio { get; set; }
        public string finMesAnio { get; set; }
        public string nivelAcademico { get; set; }

        public Archivo Archivo { get; set; }
    }
    [Serializable]
    public class PersonalExperienciaLaboral : General
    {
        public Guid idPersonalExperienciaLaboral { get; set; }
        public Guid idArchivoExperienciaLaboral { get; set; }
        public Guid IdPersonal { get; set; }
        public string nombreInstitucion { get; set; }
        public string cargoInstitucion { get; set; }
        public string inicioMesAnio { get; set; }
        public string finMesAnio { get; set; }
        public string actividadEspecifica { get; set; }

        public Archivo Archivo { get; set; }
    }
    [Serializable]
    public class PersonalConocimiento : General
    {
        public Guid idPersonalConocimiento { get; set; }
        public Guid idArchivoConocimiento { get; set; }
        public Guid IdPersonal { get; set; }
        public string nombreCurso { get; set; }
        public string nombreInstitucion { get; set; }
        public string inicioMesAnio { get; set; }
        public string finMesAnio { get; set; }
        public string tipoParticipacion { get; set; }

        public Archivo Archivo { get; set; }
    }
}
