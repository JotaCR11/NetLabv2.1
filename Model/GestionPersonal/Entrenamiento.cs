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
        public string Laboratorio_Area_Unidad { get; set; }
        public string Metodo { get; set; }
        public string PersonalEntrenado_Evaluado { get; set; }
        public string PerosnalEntrenador_Evaluador { get; set; }
        //public Mes xMes { get; set; }
        public string Anio { get; set; }
    }
}
