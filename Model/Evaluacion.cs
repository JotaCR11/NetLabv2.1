using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
	[Serializable]
	public class Evaluacion
	{
		public int IdEvaluacion { get; set; }
		public int IdEstablecimiento { get; set; }
		public string NombreGerenteSalud { get; set; }
		public string NombreResponsableLaboratorio { get; set; }
		public string NombreEntrevistado { get; set; }
		public string CargoEntrevistado { get; set; }
		public int Puntaje { get; set; }
		public int estado { get; set; }
		public int IdUsuarioRegistro { get; set; }
		public DateTime FechaRegistro { get; set; }
		public int? IdUsuarioEdicion { get; set; }
		public DateTime? FechaEdicion { get; set; }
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
		public byte[] FileEvidencia { get; set; }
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
	}
}