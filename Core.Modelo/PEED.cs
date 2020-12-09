using NPoco;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using static Core.Comun.Enums;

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

        [PrimaryKey("IdMaterial", AutoIncrement = true)]
        public class PEEDMaterial : PEEDBase
        {
            public int IdMaterial { get; set; }

            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }

            public string NroCodigo { get; set; }
            public bool EspecieF { get; set; }//Falciparum
            public bool EspecieV { get; set; }//Vivax
            public bool EspecieNegativo { get; set; }
            public double EspeciePeso { get; set; }
            public bool EstadioFS { get; set; }//Falciparum-Sexuado
            public bool EstadioFA { get; set; }//Falciparum-Asexuado
            public bool EstadioVS { get; set; }//Vivax-Sexuado
            public bool EstadioVA { get; set; }//Vivax-Asexuado
            public bool EstadioNegativo { get; set; }
            public double EstadioPeso { get; set; }
            public int DensidadFA { get; set; }//Falciparum-Asexuado
            public int DensidadVA { get; set; }//Vivax-Asexuado
            public double DensidadPeso { get; set; }
            public int Estado { get; set; }
            //EVALUADO
            public bool EspecieFEvaluado { get; set; }//Falciparum
            public bool EspecieVEvaluado { get; set; }//Vivax
            public bool EspecieNegativoEvaluado { get; set; }
            public bool EstadioFSEvaluado { get; set; }//Falciparum-Sexuado
            public bool EstadioFAEvaluado { get; set; }//Falciparum-Asexuado
            public bool EstadioVSEvaluado { get; set; }//Vivax-Sexuado
            public bool EstadioVAEvaluado { get; set; }//Vivax-Asexuado
            public bool EstadioNegativoEvaluado { get; set; }
            public int DensidadFAEvaluado { get; set; }//Falciparum-Asexuado
            public int DensidadVAEvaluado { get; set; }//Vivax-Asexuado
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            public int Orden { get; set; }
        }

        [PrimaryKey("idMaterialCovid", AutoIncrement = true)]
        public class PEEDMaterialCOVID : PEEDBase
        {
            public int idMaterialCovid { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public string Respuesta { get; set; }
            public int Estado { get; set; }
            public int Orden { get; set; }

        }
        [PrimaryKey("IdPanel", AutoIncrement = true)]
        public class PEEDPanel : PEEDBase
        {
            public int IdPanel { get; set; }

            [Reference(ReferenceType.OneToOne, ColumnName = "IdEvaluacion", ReferenceMemberName = "IdEvaluacion")]
            public PEEDEvaluacion Evaluacion { get; set; }
            [ForeignKey("IdEvaluacion")]
            public int IdEvaluacion { get; set; }

            public string NroCodigo { get; set; }
            public int Ordenamiento { get; set; }
            public int Estado { get; set; }
            [NotMapped, Ignore]
            public string OrdenamientoString
            {
                get
                {
                    return ((Ordenamiento)Ordenamiento).ToString();
                }
                set { }
            }
            [Ignore]
            public Ordenamiento OrdenamientoEnum { get; set; }
        }

        [PrimaryKey("IdEvaluacion", AutoIncrement = true)]
        public class PEEDEvaluacion : PEEDBase
        {
            public int IdEvaluacion { get; set; }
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
            [Ignore]
            public string EstadoString
            {
                get
                {
                    return ((EstadoEvaluacion)Estado).ToString();
                }
                set { }
            }
            public List<PEEDPanel> Paneles { get; set; }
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

        public class PEEDResultados
        {
            //Seccion Resultado
            public string ResultadoMatch { get; set; }
            public bool ResultadoValor { get; set; }
            //Seccion Concordancia Estadio (CEt)
            public string CEtVA { get; set; }
            public string CEtVS { get; set; }
            public string CEtFA { get; set; }
            public string CEtFS { get; set; }
            public decimal CEtValor { get; set; }
            //Seccion Especie
            public string EspeciePV { get; set; }
            public string EspeciePF { get; set; }
            public decimal EspecieValor { get; set; }
            //Seccion Concordancia Densidad
            public string DensidadPV { get; set; }
            public string DensidadPF { get; set; }
            public decimal DensidadValor { get; set; }
        }
    }
}
