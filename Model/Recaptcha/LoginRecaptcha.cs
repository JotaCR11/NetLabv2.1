using System;
using System.ComponentModel.DataAnnotations;

namespace Model
{
    public class LoginRecaptcha
    {
        [Required(ErrorMessage = "El Nro de Documento es obligatorio.")]
        public string NroDocumento { get; set; }
        [Required(ErrorMessage = "La fecha de emisión es obligatorio.")]
        public DateTime FechaEmision { get; set; }
        [Required(ErrorMessage = "La fecha de nacimiento es obligatorio.")]
        public DateTime FechaNacimiento { get; set; }
    }
}
