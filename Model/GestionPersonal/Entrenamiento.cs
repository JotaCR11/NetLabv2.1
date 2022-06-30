using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.ComponentModel.DataAnnotations;

namespace Model.GestionPersonal
{
    [Serializable]
    public class Entrenamiento
    {

    }
    [Serializable]
    public class Programacion : General
    {
        public Guid idProgramacion { get; set; }
        [Display(Name = "Lab/Area/Unidad:")]
        public int idLaboratorio { get; set; }
        [Display(Name = "Personal Entrenado:")]
        public Guid idPersonalEntrenado { get; set; }
        [Display(Name = "Personal Entrenador:")]
        public Guid idPersonalEntrenador { get; set; }
        [Display(Name = "Personal Evaluado:")]
        public Guid idPersonalEvaluado { get; set; }
        [Display(Name = "Personal Evaluador:")]
        public Guid idPersonalEvaluador { get; set; }
        [Display(Name = "Responsable del Programa:")]
        public Guid idResponsableProgramacion { get; set; }
        [Display(Name = "Codigo Programa:")]
        public string codigoProgramacion { get; set; }
        [Display(Name = "Año:")]
        [Required(ErrorMessage = "Campo Obligatorio.")]
        public string anio { get; set; }
        [Display(Name = "Mes:")]
        [Required(ErrorMessage = "Campo Obligatorio.")]
        public int mes { get; set; }
        [Display(Name = "Tipo Prorgamación:")]
        [Required(ErrorMessage = "Campo Obligatorio.")]
        public int tipoProgramacion { get; set; }
        [Display(Name = "Objetivo:")]
        [Required(ErrorMessage = "Campo Obligatorio.")]
        public string objetivo { get; set; }


        public virtual List<Programacion> ListaProgramacion { get; set; }
    }
    [Serializable]
    public class BandejaProgramacion
    {
        public Guid idProgramacion { get; set; }
        [Display(Name = "Codigo Programa")]
        public string codigoProgramacion { get; set; }
        [Display(Name = "Laboratorio / Área / Unidad")]
        public string Laboratorio_Area_Unidad { get; set; }
        [Display(Name = "Método de ensayo / actividad/ funciones")]
        public string Metodo { get; set; } //Entrenamiento/Evaluacion de la Competencia/Reevaluación de la competencia
        [Display(Name = "Personal entrenado/evaluado")]
        public string PersonalEntrenado_Evaluado { get; set; }
        [Display(Name = "Entrenador/  Evaluador")]
        public string PersonalEntrenador_Evaluador { get; set; }
        [Display(Name = "*E/C/RE")]
        public string tipoProgramacion { get; set; }
        public List<Mes> Mes { get; set; }
        public string Anio { get; set; }
    }
    public enum Mes
    {
        enero = 1,
        febrero = 2,
        marzo = 3,
        abril = 4,
        mayo = 5,
        junio = 6,
        julio = 7,
        agosto = 8,
        septiembre = 9,
        octubre = 10,
        noviembre = 11,
        diciembre = 12
    }
}
