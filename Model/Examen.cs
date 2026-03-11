using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Model
{
    [Serializable]
    public class Examen : General
    {
        public Guid idExamen { get; set; }

        [Display(Name = "LOINC")]
        [StringLength(8, ErrorMessage = "No debe ingresar mas de 8 caracteres")]
        public string Loinc { get; set; }

        [Display(Name = "CPT")]
        [Range(0, int.MaxValue, ErrorMessage = "Ingrese un valor entero válido")]
        [RegularExpression(@"^\d+$", ErrorMessage = "Debe ingresar solo valores numéricos")]
        public int? Cpt { get; set; }

        [Display(Name = "Nombre")]
        [Required(ErrorMessage = "Se requiere el nombre")]
        [StringLength(500, ErrorMessage = "No debe ingresar mas de 500 caracteres")]
        public string nombre { get; set; }

        [Display(Name = "Descripción")]
        [DataType(DataType.MultilineText)]
        public string descripcion { get; set; }
        //Autor: Juan Muga
        //Descripción: identificar si el examen es una prueba rapida.
        //Fecha Creación: 04/11/2017
        public int PruebaRapida { get; set; }
        public int Tipo { get; set; }//Identifica si es para consulta o procesamiento o ambas


        public int? IdGenero { get; set; }

        public List<Analito> analitoList { get; set; }

        public List<TipoMuestra> tipoMuestraList { get; set; }
        public string nombreEnfermedad { get; set; }
        public int idExamenAgrupado { get; set; }
        [Display(Name = "Prueba Rapida")]
        public bool chPruebaRapida { get; set; }
    }
    [Serializable]
    public class ExamenPlataforma:General
    {
        public Guid idExamen { get; set; }
        public int idPlataforma { get; set; }
        public string Examen { get; set; }
        public string Plataforma { get; set; }
    }
    [Serializable]
    public class ExamenConsulta : General
    {
        public Guid idExamen { get; set; }
        public string Examen { get; set; }
        public int idEnfermedad { get; set; }
        public string Enfermedad { get; set; }
        public int idEstablecimiento { get; set; }
        public string Establecimiento { get; set; }
        public int idTipoAcceso { get; set; }
        public string TipoAcceso { get; set; }
        public List<Enfermedad> listaEnfermedad { get; set; }
        public List<Examen> listaExamen { get; set; }
        public int idUsuarioConsultaExamen { get; set; }
        //public List<Establecimiento> listaEstablecimiento { get; set; }
    }

    [Serializable]
    public class EnfermedadExamenAgrupado
    {
        public int idEnfermedad { get; set; }
        public string Enfermedad { get; set; }
        public int idExamenAgrupado { get; set; }
        public string ExamenAgrupado { get; set; }
    }

    [Serializable]
    public class TipoMuestraDTO
    {
        public int IdTipoMuestra { get; set; }
        public string TipoMuestra { get; set; }
    }

    [Serializable]
    public class ExamenTipoMuestraDTO
    {
        public Guid IdExamen { get; set; }
        public string NombreExamen { get; set; }
        public List<TipoMuestraDTO> listTipoMuestra { get; set; }
    }
}
