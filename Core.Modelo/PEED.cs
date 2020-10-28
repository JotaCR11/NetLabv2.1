using NPoco;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Modelo
{
    public class PEED
    {
        public class PEEDBase
        {
            public DateTime? FechaRegistro { get; set; }
            public int UsuarioRegistro { get; set; }
            public DateTime? FechaEdicion { get; set; }
            public int UsuarioEdicion { get; set; }
        }
        public class PEEDMaterial: PEEDBase
        {
            public int IdMaterial { get; set; }
            public string NroCodigo { get; set; }
            public int EspecieTipo { get; set; }
            public double EspeciePeso { get; set; }
            public int EstadioTipo { get; set; }
            public double EstadioPeso { get; set; }
            public int DensidadTipo { get; set; }
            public double DensidadPeso { get; set; }
            public int Estado { get; set; }
        }
        [PrimaryKey("IdPanel", AutoIncrement = true)]
        public class PEEDPanel : PEEDBase
        {
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Ordenamiento { get; set; }
            public int Estado { get; set; }
        }

        [PrimaryKey("IdEvaluacion", AutoIncrement = true)]
        public class PEEDEvaluacion : PEEDBase
        {
            public int IdEvaluacion { get; set; }
            public int IdPanel { get; set; }
            public string Nombre { get; set; }

            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdLaboratorioEvaluador", ReferenceMemberName = "IdEstablecimiento")]
            public Establecimiento EstablecimientoEvaluador { get; set; }
            
            [ForeignKey("IdLaboratorioEvaluador")]
            public int IdLaboratorioEvaluador { get; set; }

            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdLaboratorioEvaluado", ReferenceMemberName = "IdEstablecimiento")]
            public Establecimiento EstablecimientoEvaluado { get; set; }
            
            [ForeignKey("IdLaboratorioEvaluado")]
            public int IdLaboratorioEvaluado { get; set; }
            
            public int Ordenamiento { get; set; }
            public int Estado { get; set; }

            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdEnfermedad", ReferenceMemberName = "IdEnfermedad")]
            public Enfermedad Enfermedad { get; set; }

            [ForeignKey("IdEnfermedad")]
            public int IdEnfermedad { get; set; }


        }
    }

    public class VMPEED
    {
        public class PEEDEvaluacion
        {
            public int IdEvaluacion { get; set; }
            public string EvaluacionNombre { get; set; }
            public int IdPanel { get; set; }
            public string PanelNombre { get; set; }
            public string Nombre { get; set; }
            public int IdLaboratorioEvaluador { get; set; }
            public int IdLaboratorioEvaluado { get; set; }
            public int Ordenamiento { get; set; }
            public int Estado { get; set; }
        }
    }
}
