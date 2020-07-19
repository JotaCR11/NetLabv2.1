using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Enums;
using Model.Entidades;

namespace Model.ViewModels
{
	public class CrearOrdenVM
	{
		public Entidades.Orden Orden { get; set; }
		public TipoRegistroOrden TipoRegistro { get; set; }
		public Entidades.Paciente Paciente { get; set; }
		public int EstablecimientoOrigenId { get; set; }
		public int EstablecimientoEnvioId { get; set; }
		public DateTime FechaIngresoROM { get; set; }
		public DateTime? FechaEvaluacionFicha { get; set; }
		public int ProyectoId { get; set; }
		public string NroOficio { get; set; }
		public CrearOrdenVM()
		{
			Orden = new Entidades.Orden
			{
				IdOrden = Guid.NewGuid()
			};
			Paciente = new Entidades.Paciente();
			FechaIngresoROM = DateTime.Today;
			FechaEvaluacionFicha = DateTime.Today;
		}
	}

	public class CrearOrdenExamenVM
	{
		public Guid OrdenId { get; set; }
		public Guid OrdenExamenId { get; set; }
		public int EnfermedadId { get; set; }
		public int EstablecimientoDestinoId { get; set; }
		public Guid ExamenId { get; set; }
		public int TipoMuestraId { get; set; }
		public string FechaObtencion { get; set; }
		public string HoraObtencion { get; set; }
		public int UsuarioId { get; set; }
		public DateTime FechaObtencionDT
		{
			get
			{
				return DateTime.Parse(FechaObtencion);
			}
		}
		public DateTime HoraObtencionDT
		{
			get
			{
				var horaIndx = HoraObtencion.Split(':');
				var dt = new DateTime(DateTime.Today.Year, DateTime.Today.Month, DateTime.Today.Day, Convert.ToInt32(horaIndx[0]), Convert.ToInt32(horaIndx[1]), 0);
				return dt;
			}
		}

		public CrearOrdenExamenVM()
		{
			OrdenExamenId = Guid.NewGuid();
		}
	}
}
