using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
	[Serializable]
	public class Evaluacion
	{
		public int IdEvaluacion { get; set; }
		[Required(ErrorMessage = "Seleccione Laboratorio")]
		public int IdProgramacion { get; set; }
		[Required(ErrorMessage = "Nombre del Gerente es obligatorio")]
		public string NombreGerenteSalud { get; set; }
		[Required(ErrorMessage = "Nombre del Responsable es obligatorio")]
		public string NombreResponsableLaboratorio { get; set; }
		[Required(ErrorMessage = "Nombre del Entrevistado es obligatorio")]
		public string NombreEntrevistado { get; set; }
		[Required(ErrorMessage = "Cargo es obligatorio")]
		public string CargoEntrevistado { get; set; }
		[Required(ErrorMessage = "Telefono es obligatorio")]
		public string Telefono { get; set; }
		[Required(ErrorMessage = "Correo obligatorio")]
		public string Correo { get; set; }
		public int Puntaje { get; set; }
		public int estado { get; set; }
		public List<EvaluacionRespuesta> respuestas { get; set; }
		public int IdUsuarioRegistro { get; set; }
		public DateTime FechaRegistro { get; set; }
		public int? IdUsuarioEdicion { get; set; }
		public DateTime? FechaEdicion { get; set; }
        public string nombreDisa { get; set; }
		public string Establecimiento { get; set; }
		public string usuario { get; set; }
		public List<EvaluacionCategoriaPregunta> listaCategeriaPregunta { get; set; }
		public int PuntajeMaximo { get; set; }
		public string observacion { get; set; }
	}

	[Serializable]
	public class EvaluacionPregunta
	{
		public int IdPregunta { get; set; }
		public int ItemPregunta { get; set; }
		public string NombrePregunta { get; set; }
		public int NumeralNTP { get; set; }
		public int IdCategoria { get; set; }
		public int estado { get; set; }
	}

	[Serializable]
	public class EvaluacionRespuesta
	{
		public int IdEvaluacion { get; set; }
		public int IdPregunta { get; set; }
		public int ValorRespuesta { get; set; }
		public string Observaciones { get; set; }
		public int IdUsuarioRegistro { get; set; }
		public string Obligatorio { get; set; }
	}

	[Serializable]
	public class EvaluacionCategoria
	{
		public int Id { get; set; }
		public int IdCategoria { get; set; }
		public string NombreCategoria { get; set; }
		public int IdSubCategoria { get; set; }
		public string NombreSubCategoria { get; set; }
		public int estado { get; set; }
	}

	[Serializable]
	public class EvaluacionCategoriaPregunta
	{
		public int IdCategoria { get; set; }
		public string NombreCategoria { get; set; }
		public int IdSubCategoria { get; set; }
		public string NombreSubCategoria { get; set; }
		public int IdPregunta { get; set; }
		public int ItemPregunta { get; set; }
		public string NombrePregunta { get; set; }
		public string NumeralNTP { get; set; }
		public string Establecimiento { get; set; }
		public string nombreDisa { get; set; }
		public int IdProgramacion { get; set; }
		public Boolean Obligatorio { get; set; }
		public Boolean Visible { get; set; }
		//public int ValorRespuesta { get; set; }
		//public string Observaciones { get; set; }
		public TmpEvaluacion tmpEvaluacion { get; set; }
		public int tipoConsulta { get; set; }
		public int IdEvaluacion { get; set; }
	}

	[Serializable]
	public class EvaluacionGraficoEstadistico
	{
		public int IdEvaluacion { get; set; }
		public int IdCategoria { get; set; }
		public string NombreCategoria { get; set; }
		public int Cantidad { get; set; }
		public int IdSubCategoria { get; set; }
		public string NombreSubCategoria { get; set; }
		public int TotalPuntaje { get; set; }
		public double Porcentaje { get; set; }
		public string Establecimiento { get; set; }
		public string CodigoProgramacion { get; set; }
		public int PorcentajeCumplimiento { get; set; }
	}

	[Serializable]
	public class Programacion
	{
		public int IdProgramacion { get; set; }
		public string CodigoProgramacion { get; set; }
		public int IdEstablecimiento { get; set; }
		public string Departamento { get; set; }
		public string Establecimiento { get; set; }
		public int estado { get; set; }
		public DateTime FechaRegistro { get; set; }
		public int IdUsuarioRegistro { get; set; }
		public DateTime FechaEdicion { get; set; }
		public int IdUsuarioEdicion { get; set; }
		public string Observacion { get; set; }
	}

	[Serializable]
	public class ProgramacionUsuario
	{
		public int IdProgramacion { get; set; }
		public int IdUsuarioResponsable { get; set; }
		public string Usuario { get; set; }
		public string documentoIdentidad { get; set; }
		public string login { get; set; }
		public string Rol { get; set; }
		public int ItemInicio { get; set; }
		public int ItemFin { get; set; }
		public int estado { get; set; }
		public DateTime FechaRegistro { get; set; }
		public int IdUsuarioRegistro { get; set; }
		public DateTime FechaEdicion { get; set; }
		public int IdUsuarioEdicion { get; set; }
		public int EstadoProgramacion { get; set; }
	}

	[Serializable]
	public class ProgramacionPregunta
    {
		public int IdProgramacion { get; set; }
		public int IdUsuarioResponsable { get; set; }
		public int IdUsuarioRegistro { get; set; }
		public int IdPregunta { get; set; }
		public int itemPregunta { get; set; }
		public string NombrePregunta { get; set; }
		public Boolean Obligatorio { get; set; }
		public Boolean Visible { get; set; }
		public int estado { get; set; }
	}

	[Serializable]
	public class TmpEvaluacion
    {
		public int IdProgramacion { get; set; }
		public string NombreGerenteSalud { get; set; }
		public string NombreResponsableLaboratorio { get; set; }
		public string NombreEntrevistado { get; set; }
		public string CargoEntrevistado { get; set; }
		public string Telefono { get; set; }
		public string Correo { get; set; }
		public int IdPregunta { get; set; }
		public int ValorRespuesta { get; set; }
		public string Observaciones { get; set; }
		public int IdUsuarioRegistro { get; set; }
	}
}