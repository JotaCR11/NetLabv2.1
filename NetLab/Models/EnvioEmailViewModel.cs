using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Models
{
    [Serializable]
    public class EnvioEmailViewModel : IValidatableObject
    {
        [Required(ErrorMessage = "Ingrese el DNI.")]
        [RegularExpression(@"^\d{8}$", ErrorMessage = "El DNI debe tener 8 dígitos.")]
        public string Dni { get; set; }

        [Required(ErrorMessage = "Seleccione la enfermedad.")]
        public int? IdEnfermedad { get; set; }

        [Required(ErrorMessage = "Ingrese la fecha de toma de muestra.")]
        [DataType(DataType.Date)]
        public DateTime? FechaToma { get; set; }

        [Required(ErrorMessage = "Ingrese la fecha de resultado.")]
        [DataType(DataType.Date)]
        public DateTime? FechaResultado { get; set; }

        /// <summary>Correos separados por ';' (los arma la vista).</summary>
        public string Destinatarios { get; set; }

        /// <summary>Opciones del dropdownlist (no se envía desde el formulario).</summary>
        public IEnumerable<SelectListItem> Enfermedades { get; set; }

        public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
        {
            if (FechaToma.HasValue && FechaResultado.HasValue && FechaResultado.Value < FechaToma.Value)
            {
                yield return new ValidationResult(
                    "La fecha de resultado no puede ser anterior a la fecha de toma de muestra.",
                    new[] { "FechaResultado" });
            }
        }
        public class Enfermedad
        {
            public int IdEnfermedad { get; set; }
            public string Nombre { get; set; }
        }

        public class ResultadoEnvio
        {
            public string Email { get; set; }
            public bool Ok { get; set; }
            public string Error { get; set; }
        }
    }
}