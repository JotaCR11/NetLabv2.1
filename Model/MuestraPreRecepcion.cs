using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Web.Mvc;

namespace Model
{
    [Serializable]
    public class MuestraPreRecepcion
    {
        [Display(Name = "Tipo Documento:")]
        public int tipoDocumento { get; set; }
        [Display(Name = "Nro Documento:")]
        public string nroDocumento { get; set; }
        [Display(Name = "Apellido Paterno:")]
        public string apePaterno { get; set; }
        [Display(Name = "Apellido Materno:")]
        public string apeMaterno { get; set; }
        [Display(Name = "Nombres:")]
        public string nombres { get; set; }
        public int idUsuarioRegistro { get; set; }
        [Display(Name = "Validación:")]
        public string tipoValidacion { get; set; }
        [Display(Name = "Código de Muestra:")]
        public string codificacion { get; set; }
        public List<SelectListItem> tipoDocumentoList { get; set; }
        public bool EstadoReniec { get; set; }
        [Display(Name = "Criterios de Rechazo:")]
        public List<SelectListItem> ListRechazos { get; set; }

        [Display(Name = "Tipo Seguro de Salud:")]
        public string tipoSeguro { get; set; }
        public int? tipoSeguroSalud { get; set; }

        public int idCriterioRechazo { get; set; }

        public Ubigeo UbigeoActual { get; set; }

        public Ubigeo UbigeoReniec { get; set; }

        public string DireccionReniec { get; set; }
        public string DireccionActual { get; set; }

        [Display(Name = "Genero:")]
        public string Sexo { get; set; }
        public int? Genero { get; set; }
        [Display(Name = "Cecluar:")]
        public string Celular1 { get; set; }
        [Display(Name = "Fecha Ingreso INS:")]
        public DateTime fechaIngresoINS { get; set; }
        [Display(Name = "Fecha Obtención:")]
        public DateTime FechaObtencion { get; set; }
        [Display(Name = "Fecha Inicio de Síntomas:")]
        public DateTime? FechaInicioSintomas { get; set; }
        [Display(Name = "Fecha Nacimiento:")]
        public DateTime fechaNacimiento { get; set; }
        public int idPais { get; set; }
        public string NombrePais { get; set; }
        public string otroSeguroSalud { get; set; }
    }
}
