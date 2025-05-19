using Newtonsoft.Json;
using NPoco;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Configuration;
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
            public bool EspecieM { get; set; }//Malariae
            public bool EspecieX { get; set; }//4ta especie - no definido
            public bool EspecieNegativo { get; set; }
            public double EspeciePeso { get; set; }
            public bool EstadioFS { get; set; }//Falciparum-Sexuado
            public bool EstadioFA { get; set; }//Falciparum-Asexuado
            public bool EstadioVS { get; set; }//Vivax-Sexuado
            public bool EstadioVA { get; set; }//Vivax-Asexuado
            public bool EstadioMS { get; set; }//Malariae-Sexuado
            public bool EstadioMA { get; set; }//Malariae-Asexuado
            public bool EstadioXS { get; set; }//X-Sexuado
            public bool EstadioXA { get; set; }//X-Asexuado
            public bool EstadioNegativo { get; set; }
            public double EstadioPeso { get; set; }
            public int DensidadFA { get; set; }//Falciparum-Asexuado
            public int DensidadVA { get; set; }//Vivax-Asexuado
            public int DensidadMA { get; set; }//Malariae-Asexuado
            public int DensidadXA { get; set; }//X-Asexuado
            public double DensidadPeso { get; set; }
            public int Estado { get; set; }
            public int Orden { get; set; }
            [Ignore]
            public int Version { get; set; }
        }

        [PrimaryKey("IdLaboratorio", AutoIncrement = true)]
        public class PEEDLaboratorio : PEEDBase
        {
            public int IdLaboratorio { get; set; }
            public string Nombre { get; set; }
            public string CodigoUnico { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterial", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterial : PEEDBase
        {
            public int IdPanelLaboratorioMaterial { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterial", ReferenceMemberName = "IdMaterial")]
            public PEEDMaterial MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterial")]
            public int IdMaterial { get; set; }

            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public bool EspecieFEvaluado { get; set; }//Falciparum
            public bool EspecieVEvaluado { get; set; }//Vivax
            public bool EspecieMEvaluado { get; set; }//Malariae
            public bool EspecieXEvaluado { get; set; }//X
            public bool EspecieNegativoEvaluado { get; set; }
            public bool EstadioFSEvaluado { get; set; }//Falciparum-Sexuado
            public bool EstadioFAEvaluado { get; set; }//Falciparum-Asexuado
            public bool EstadioVSEvaluado { get; set; }//Vivax-Sexuado
            public bool EstadioVAEvaluado { get; set; }//Vivax-Asexuado
            public bool EstadioMSEvaluado { get; set; }//Malariae-Sexuado
            public bool EstadioMAEvaluado { get; set; }//Malariae-Asexuado
            public bool EstadioXSEvaluado { get; set; }//X-Sexuado
            public bool EstadioXAEvaluado { get; set; }//X-Asexuado
            public bool EstadioNegativoEvaluado { get; set; }
            public int DensidadFAEvaluado { get; set; }//Falciparum-Asexuado
            public int DensidadVAEvaluado { get; set; }//Vivax-Asexuado
            public int DensidadMAEvaluado { get; set; }//Vivax-Asexuado
            public int DensidadXAEvaluado { get; set; }//Vivax-Asexuado
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            [Ignore]
            public int IdPanel { get; set; }
            [Ignore]
            public int Version { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorio", AutoIncrement = true)]
        public class PEEDPanelLaboratorio : PEEDBase
        {
            public int IdPanelLaboratorio { get; set; }
            //
            //[Reference(ReferenceType.OneToOne, ColumnName = "IdLaboratorioEvaluado", ReferenceMemberName = "IdLaboratorio")]
            //public PEEDLaboratorio LaboratorioEvaluado { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdLaboratorioEvaluado", ReferenceMemberName = "IdEstablecimiento")]
            public Establecimiento LaboratorioEvaluado { get; set; }

            [ForeignKey("IdLaboratorioEvaluado")]
            public int IdLaboratorioEvaluado { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }

            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }

            public EstadoEvaluacion EstadoEvaluacion { get; set; }
            public int Estado { get; set; }//1 activo - 0 inactivo
            public DateTime? FechaFinalizacion { get; set; }
            public int UsuarioFinalizacion { get; set; }
            //COVID
            public int Plataforma { get; set; }
            public int PSemiAutomatica { get; set; }
            public int KitExtraccion { get; set; }
            public int KitAmplificador { get; set; }
            public string Analista { get; set; }
            public string ResponsableLabDiagnostico { get; set; }
            public string ResponsableLabReferenciaRegional { get; set; }
            public decimal? Concordancia { get; set; }
            public string OtrosEquipo { get; set; }
            public string OtrosExtractor { get; set; }
            public string OtrosTermociclador { get; set; }
            public string OtrosKitExtraccion { get; set; }
            public string OtrosKitAmplificacion { get; set; }
            public DateTime? FechaFinRegistro { get; set; }
            public DateTime? FechaInicioRegistro { get; set; }
            public int Version { get; set; }
            [Ignore]
            public DateTime? FechaRecepcion { get; set; }
            [Ignore]
            public string FechaFinRegistroString
            {
                get
                {
                    return FechaFinRegistro.HasValue ? FechaFinRegistro.Value.ToString("dd/MM/yyyy") : string.Empty;
                }
                set { }
            }
            [Ignore]
            public string MensajeFechaFin
            {
                get
                {
                    if (FechaFinRegistro.HasValue)
                    {
                        if (EstadoEvaluacion != EstadoEvaluacion.Finalizado)
                        {
                            var dias = (FechaFinRegistro.Value - DateTime.Today).TotalDays;
                            if (dias >= 0)
                            {
                                return $"Quedan {dias} día(s) para la fecha límite de registro de resultados.";
                            }
                            else
                            {
                                return $"La fecha límite de registro de resultados culminó hace {dias} días.";
                            }
                        }
                        else { return "Registro Finalizado"; }
                    }
                    else
                    {
                        return string.Empty;
                    }
                }
                set { }
            }
        }

        [PrimaryKey("IdPanelLaboratorioRecepcion", AutoIncrement = true)]
        public class PEEDPanelLaboratorioRecepcion
        {
            public int IdPanelLaboratorioRecepcion { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public int IdUsuarioRecepcion { get; set; }
            public DateTime FechaRecepcion { get; set; }
            public int CriterioRecepcion { get; set; }
            public string Observacion { get; set; }
            public DateTime FechaRegistro { get; set; }
            public int IdUsuarioRegistro { get; set; }
            public DateTime? FechaEdicion { get; set; }
            public int? IdUsuarioEdicion { get; set; }
            public string NoParticipacion { get; set; }
            public PEEDPanelLaboratorioRecepcion()
            {
                FechaRecepcion = DateTime.Today;
            }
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
            public int Version { get; set; }
            public bool Malariae { get; set; }
            public bool Ovale { get; set; }
            public string RutaArchivo { get; set; }
            [Ignore]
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
            public int Estado { get; set; }
            public EstadoEvaluacion EstadoEvaluacion { get; set; }
            public DateTime? FechaFinalizacion { get; set; }
            public int UsuarioFinalizacion { get; set; }
            //[Ignore]
            //public string Antibioticos
            //{
            //    get
            //    {
            //        var antibioticos = ConfigurationManager.AppSettings["Antibioticos"].ToString().Split(',');
            //        var Listantibioticos = new List<Antibiotico>();
            //        foreach (var item in antibioticos)
            //        {
            //            Listantibioticos.Add(new Antibiotico { nombreAntibiotico = item, valorDD = "", valorCIM = "", interpretacion = "" });
            //        }
            //        return JsonConvert.SerializeObject(Listantibioticos, Formatting.Indented);
            //    }
            //    set { }
            //}
            [Ignore]
            public int tipoPeed { get; set; }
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
            public int Estado { get; set; }

            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdEnfermedad", ReferenceMemberName = "IdEnfermedad")]
            public Enfermedad Enfermedad { get; set; }

            [ForeignKey("IdEnfermedad")]
            public int IdEnfermedad { get; set; }
            public int Version { get; set; }
            public string NombreIngles { get; set; }
            public bool EsInternacional { get; set; }
            public int tipoPeed { get; set; }
            [Ignore]
            public string EstadoString
            {
                get
                {
                    return ((EstadoEvaluacion)Estado).ToString();
                }
                set { }
            }
            public List<PEEDPanelLaboratorio> Paneles { get; set; }
        }
        [PrimaryKey("idMaterialCovid", AutoIncrement = true)]
        public class PEEDMaterialCovid : PEEDBase
        {
            public int IdMaterialCovid { get; set; }

            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }

            public string NroCodigo { get; set; }
            public int Estado { get; set; }
            public int Orden { get; set; }
            public string Respuesta { get; set; }
            public GenOpciones Gen1 { get; set; }
            public string Gen1Ct { get; set; }
            public GenOpciones Gen2 { get; set; }
            public string Gen2Ct { get; set; }
            public GenOpciones Gen3 { get; set; }
            public string Gen3Ct { get; set; }
            public GenControlInternoOpciones ControlInternoEn { get; set; }
            public GenControlInternoOpciones ControlInternoEx { get; set; }
            public string ControlInternoEnCt { get; set; }
            public string ControlInternoExCt { get; set; }
            public GenOpciones Gen4 { get; set; }
            public string Gen4Ct { get; set; }
        }
        [PrimaryKey("IdPanelLaboratorioMaterialCovid", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialCovid : PEEDBase
        {
            public int IdPanelLaboratorioMaterialCovid { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialCovid", ReferenceMemberName = "IdMaterialCovid")]
            public PEEDMaterialCovid MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialCovid")]
            public int IdMaterialCovid { get; set; }

            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            public string Respuesta { get; set; }
            public GenOpciones Gen1Evaluado { get; set; }
            public string Gen1CtEvaluado { get; set; }
            public GenOpciones Gen2Evaluado { get; set; }
            public string Gen2CtEvaluado { get; set; }
            public GenOpciones Gen3Evaluado { get; set; }
            public string Gen3CtEvaluado { get; set; }

            public GenOpciones Gen4Evaluado { get; set; }
            public string Gen4CtEvaluado { get; set; }
            public GenControlInternoOpciones ControlInternoEnEvaluado { get; set; }
            public GenControlInternoOpciones ControlInternoExEvaluado { get; set; }
            public string ControlInternoEnCtEvaluado { get; set; }
            public string ControlInternoExCtEvaluado { get; set; }
            [Ignore]
            public int IdPanel { get; set; }
            public PEEDPanelLaboratorioMaterialCovid()
            {
                Gen2Evaluado = Gen1Evaluado == GenOpciones.RdRp ? GenOpciones.S : Gen2Evaluado;
                Gen3Evaluado = Gen1Evaluado == GenOpciones.RdRp ? (Gen2Evaluado == GenOpciones.S ? GenOpciones.ORF : GenOpciones.S) : Gen3Evaluado;
            }
        }

        [PrimaryKey("IdCabecera", AutoIncrement = true)]
        public class PEEDResultadoCabecera
        {
            public int IdCabecera { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public bool LabInternacional { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string LaboratorioEvaluadoCodigoEess { get; set; }
            public string FechaRecepcion { get; set; }
            public string PanelCodigo { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            //
            //string.Format("{0:0.##}", Model.Item1.Resultado * 100) %
            public string ConcordanciaResultado { get; set; }
            public string ConcordanciaEspecie { get; set; }
            public string ConcordanciaEstadio { get; set; }
            public string ConcordanciaDensidad { get; set; }
            //
            //string.Format("{0:0.##}", Model.Item1.ResultadoVPN * 100) %
            public string ResultadoVPN { get; set; }
            public string ResultadoVPP { get; set; }
            public decimal ResultadoKappa { get; set; }
            public string PVVPN { get; set; }
            public string PVVPP { get; set; }
            public decimal PVKappa { get; set; }
            public string PFVPN { get; set; }
            public string PFVPP { get; set; }
            public decimal PFKappa { get; set; }
            public string PMVPN { get; set; }
            public string PMVPP { get; set; }
            public decimal PMKappa { get; set; }
            public string PXVPN { get; set; }
            public string PXVPP { get; set; }
            public decimal PXKappa { get; set; }
            //
            public string EstadioVAsexualVPN { get; set; }
            public string EstadioVAsexualVPP { get; set; }
            public string EstadioVSexualVPN { get; set; }
            public string EstadioVSexualVPP { get; set; }
            public string EstadioFAsexualVPN { get; set; }
            public string EstadioFAsexualVPP { get; set; }
            public string EstadioFSexualVPN { get; set; }
            public string EstadioFSexualVPP { get; set; }
            public string EstadioMAsexualVPN { get; set; }
            public string EstadioMAsexualVPP { get; set; }
            public string EstadioMSexualVPN { get; set; }
            public string EstadioMSexualVPP { get; set; }
            public string EstadioXAsexualVPN { get; set; }
            public string EstadioXAsexualVPP { get; set; }
            public string EstadioXSexualVPN { get; set; }
            public string EstadioXSexualVPP { get; set; }
            //Kappa
            public string EstadioKVAsexual { get; set; }
            public string EstadioKVSexual { get; set; }
            public string EstadioKFAsexual { get; set; }
            public string EstadioKFSexual { get; set; }
            public string EstadioKMAsexual { get; set; }
            public string EstadioKMSexual { get; set; }
            public string EstadioKXAsexual { get; set; }
            public string EstadioKXSexual { get; set; }
            //
            public string LaboratorioEvaluadoCodigo { get; set; }
            //
            //var datos = new[] { cr, ce, cet, cd }
            //string.Format("{0:0.##}", resultado.Item1.Resultado * 100).Replace(",", ".")
            public string Item1ResultadoCR { get; set; }
            public string Item1EspecieCE { get; set; }
            public string Item1EstadioCET { get; set; }
            public string Item1DensidadCD { get; set; }
            //0: inactivo, 1: activo, 2: solicitó cambio(una vez aprobada solicitud, este registro pasa a 0)
            public int Estado { get; set; }
            public int Version { get; set; }
            //Concordancia por Especies
            public string ConcordanciaF { get; set; }
            public string ConcordanciaV { get; set; }
            public string ConcordanciaM { get; set; }
            public string ConcordanciaX { get; set; }
            //public bool EvaluacionInternacional { get; set; }
            public List<PEEDResultadosLista> Lista { get; set; }
            public PEEDResultadoCabecera()
            {
                Lista = new List<PEEDResultadosLista>();
            }
        }

        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosLista
        {
            public int Orden { get; set; }
            public int IdLista { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdCabecera", ReferenceMemberName = "IdCabecera")]
            public PEEDResultadoCabecera Cabecera { get; set; }
            [ForeignKey("IdCabecera")]
            public int IdCabecera { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            //Evaluado Especie
            public bool EspecieVEvaluado { get; set; }
            public bool EspecieFEvaluado { get; set; }
            public bool EspecieMEvaluado { get; set; }
            public bool EspecieXEvaluado { get; set; }
            public bool EspecieNegativoEvaluado { get; set; }
            //Evaluado Estadio
            public bool EstadioVSEvaluado { get; set; }
            public bool EstadioVAEvaluado { get; set; }
            public bool EstadioFSEvaluado { get; set; }
            public bool EstadioFAEvaluado { get; set; }
            public bool EstadioMSEvaluado { get; set; }
            public bool EstadioMAEvaluado { get; set; }
            public bool EstadioXSEvaluado { get; set; }
            public bool EstadioXAEvaluado { get; set; }
            //Evaluado Densidad
            public int DensidadVAEvaluado { get; set; }
            public int DensidadFAEvaluado { get; set; }
            public int DensidadMAEvaluado { get; set; }
            public int DensidadXAEvaluado { get; set; }
            //Evaluador Especie
            public bool EvaluadorEspecieV { get; set; }
            public bool EvaluadorEspecieF { get; set; }
            public bool EvaluadorEspecieM { get; set; }
            public bool EvaluadorEspecieX { get; set; }
            public bool EvaluadorEspecieNegativo { get; set; }
            //Evaluador Estadio
            public bool EvaluadorEstadioVS { get; set; }
            public bool EvaluadorEstadioVA { get; set; }
            public bool EvaluadorEstadioFS { get; set; }
            public bool EvaluadorEstadioFA { get; set; }
            public bool EvaluadorEstadioMS { get; set; }
            public bool EvaluadorEstadioMA { get; set; }
            public bool EvaluadorEstadioXS { get; set; }
            public bool EvaluadorEstadioXA { get; set; }
            //Evaluador Densidad
            public int EvaluadorDensidadVA { get; set; }
            public int EvaluadorDensidadFA { get; set; }
            public int EvaluadorDensidadMA { get; set; }
            public int EvaluadorDensidadXA { get; set; }
            //
            //0: inactivo, 1: activo, 2: solicitó cambio(una vez aprobada solicitud, este registro pasa a 0)
            public int Estado { get; set; }
            public PEEDResultadosLista()
            {
                Estado = 1;
            }
        }

        public class ResultadoEvaluacionVM
        {
            public bool Internacional { get; set; }
            public string[] Laboratorios { get; set; }
            public string[] LaboratoriosCodigoEess { get; set; }
            public string[] Colores { get; set; }
            public int Filas { get; set; }
            public string[] Resultados { get; set; }
            public string[] Especie { get; set; }
            public string[] Estadio { get; set; }
            public string[] Densidad { get; set; }
            public Dictionary<string, string> LabAbreviaturas { get; set; }
        }

        public class ConcordanciaItemObjeto
        {
            public string label { get; set; }
            public string[] data { get; set; }
            public string backgroundColor { get; set; }
        }

        [PrimaryKey("idMaterialBioquimica", AutoIncrement = true)]
        public class PEEDMaterialBioquimica
        {
            public int idMaterialBioquimica { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string Respuesta { get; set; }
            public int idAnalito { get; set; }
            public int idAnalizador { get; set; }
            public int idReactivo { get; set; }
            public int idMetodo { get; set; }
            public int Estado { get; set; }
            public DateTime? FechaRegistro { get; set; }
            public int UsuarioRegistro { get; set; }
        }
        [PrimaryKey("idAnalito", AutoIncrement = true)]
        public class PEEDAnalito
        {
            public int idAnalito { get; set; }
            public string nombreAnalito { get; set; }
            public int activo { get; set; }
            public int idUsuarioRegistro { get; set; }
            public DateTime? fechaRegistro { get; set; }
        }
        [PrimaryKey("idAnalizador", AutoIncrement = true)]
        public class PEEDAnalizador
        {
            public int idAnalizador { get; set; }
            public string nombreAnalizador { get; set; }
            public int activo { get; set; }
            public int idUsuarioRegistro { get; set; }
            public DateTime? fechaRegistro { get; set; }

        }
        [PrimaryKey("idReactivo", AutoIncrement = true)]
        public class PEEDReactivo
        {
            public int idReactivo { get; set; }
            public string nombreReactivo { get; set; }
            public int activo { get; set; }
            public DateTime? fechaRegistro { get; set; }
            public int idUsuarioRegistro { get; set; }
        }
        [PrimaryKey("idMetodo", AutoIncrement = true)]
        public class PEEDMetodo
        {
            public int idMetodo { get; set; }
            public string nombreMetodo { get; set; }
            public int activo { get; set; }
            public DateTime? fechaRegistro { get; set; }
            public int idUsuarioRegistro { get; set; }
        }
        [PrimaryKey("idEquipo")]
        public class PEEDEquipo
        {
            public int idEquipo { get; set; }
            public string nombreEquipo { get; set; }
            public int activo { get; set; }
            public int tipoEquipo { get; set; }
            public DateTime? fechaRegistro { get; set; }
            public int idUsuarioRegistro { get; set; }
        }
        public class PEEDAnalitoReactivoMetodo
        {
            public int idAnalito { get; set; }
            public int idAnalizador { get; set; }
            public int idReactivo { get; set; }
            public int idMetodo { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterialBioquimica", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialBioquimica : PEEDBase
        {
            public int IdPanelLaboratorioMaterialBioquimica { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialBioquimica", ReferenceMemberName = "IdMaterialBioquimica")]
            public PEEDMaterialBioquimica MaterialEvaluador { get; set; }
            [ForeignKey("idMaterialBioquimica")]
            public int idMaterialBioquimica { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            public string Respuesta { get; set; }
            public int idAnalitoEvaluado { get; set; }
            public int idAnalizadorEvaluado { get; set; }
            public int idReactivoEvaluado { get; set; }
            public int idMetodoEvaluado { get; set; }
            public int idEquipoEvaluado { get; set; }
            [Ignore]
            public string nombreAnalitoEvaluado { get; set; }
            [Ignore]
            public string nombreAnalizadorEvaluado { get; set; }
            [Ignore]
            public string nombreReactivoEvaluado { get; set; }
            [Ignore]
            public string nombreMetodoEvaluado { get; set; }
            [Ignore]
            public string nombreEquipoEvaluado { get; set; }
        }

        [PrimaryKey("IdMaterialRam", AutoIncrement = true)]
        public class PEEDMaterialRam : PEEDBase
        {
            public int IdMaterialRam { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public int tipoIdentificacion { get; set; }
            public string especie { get; set; }
            public string genero { get; set; }
            public string Antibiotico { get; set; }
            public string mecanismoResistencia { get; set; }
            public string resumen { get; set; }
            public string identificacionBioquimica { get; set; }
            public string observaciones { get; set; }
            public int estado { get; set; }
            public int tipoIdentificacionAutomatizada { get; set; }
            public string otroTipoIdentiicacion { get; set; }
            //public DateTime? FechaRegistro { get; set; }
            //public int UsuarioRegistro { get; set; }

            //public DateTime? FechaEdicion { get; set; }
            //public int UsuarioEdicion { get; set; }
        }

        [PrimaryKey("Id", AutoIncrement = true)]
        public class PEEDAntibiotico
        {
            public int Id { get; set; }
            public string Nombre { get; set; }
            //[ResultColumn]
            //public List<PEEDAntibiotico> ListaAntibioticos { get; set; } = new List<PEEDAntibiotico>();
        }
        [PrimaryKey("Id", AutoIncrement = true)]
        public class PEEDMecanismo
        {
            public int Id { get; set; }
            public string Glosa { get; set; }
            public int Estado { get; set; }
        }
        [PrimaryKey("Id", AutoIncrement = true)]
        public class PEEDRamGenero
        {
            public int Id { get; set; }
            public string Codigo { get; set; }
            public string Glosa { get; set; }
            public int Estado { get; set; }

            [Ignore]
            public List<PEEDRamGenero> Generos { get; set; } = new List<PEEDRamGenero>();
        }
        [PrimaryKey("Id", AutoIncrement = true)]
        public class PEEDRamEspecie
        {
            public int Id { get; set; }
            public int GeneroId { get; set; }
            public string Codigo { get; set; }
            public string Glosa { get; set; }
            public int Estado { get; set; }

            //[Reference(ReferenceType.Foreign, ColumnName = "GeneroId", ReferenceMemberName = "Id")]
            //public PEEDRamGenero Genero { get; set; }
        }
        public class Antibiotico
        {
            public string nombreAntibiotico { get; set; }
            public string valorDD { get; set; }
            public string valorCIM { get; set; }
            public string interpretacion { get; set; }
            public int selected { get; set; }
        }
        public class Mecanismo
        {
            public int Id { get; set; }
            public string Glosa { get; set; }
            public int selected { get; set; }
        }
        [PrimaryKey("IdPanelLaboratorioMaterialRam", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialRam : PEEDBase
        {
            public int IdPanelLaboratorioMaterialRam { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialRam", ReferenceMemberName = "IdMaterialRam")]
            public PEEDMaterialRam MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialRam")]
            public int IdMaterialRam { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public int tipoIdentificacion { get; set; }
            public string especie { get; set; }
            public string genero { get; set; }
            public string Antibiotico { get; set; }
            public string mecanismoResistencia { get; set; }
            public string mecanismoResistenciajs { get; set; }

            public int tipoIdentificacionAutomatizada { get; set; }

            public string otroTipoIdentiicacion { get; set; }

            public string observaciones { get; set; }
            public int EDTA_SMA { get; set; }
            public int APB { get; set; }
            public int Test_Modificado_Hodge { get; set; }
            public int BLEE { get; set; }
            public string Spot_Colistin { get; set; }
            public string Inmunolateralidad { get; set; }
            public string Blue_Carba { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            public DateTime? FechaRegistro { get; set; }
            public int UsuarioRegistro { get; set; }

            public DateTime? FechaEdicion { get; set; }
            public int UsuarioEdicion { get; set; }
            [Ignore]
            public string resumen { get; set; }
           
            [Ignore]
            public List<VMPEED.PEEDMecanismo> mecanismos { get; set; }
            [Ignore]
            public List<VMPEED.Antibiotico> _antibiotico { get; set; }
        }
        [PrimaryKey("IdCabeceraRam", AutoIncrement = true)]
        public class PEEDResultadoCabeceraRam : PEEDBase
        {
            public int IdCabeceraRam { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluadoCodigoEess { get; set; }
            public string FechaRecepcion { get; set; }
            public string PanelCodigo { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            //Concordancia General
            
            public string ConcordanciaFinalResultado { get; set; }
            public string ConcordanciaIdentificacion { get; set; }
            public string ConcordanciaSusceptibilidad { get; set; }
            public string ConcordanciaMecanismo { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public List<PEEDResultadosListaRam> Lista { get; set; }
            public PEEDResultadoCabeceraRam()
            {
                Lista = new List<PEEDResultadosListaRam>();
            }
        }
        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosListaRam
        {
            public int IdLista { get; set; }
            public int IdCabeceraRam { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string IdentificacionEvaluado { get; set; }
            public string AntibioticoEvaluado { get; set; }
            public string MecanismoEvaluado { get; set; }
            public string IdentificacionEvaluador { get; set; }
            public string AntibioticoEvaluador { get; set; }
            public string MecanismoEvaluador { get; set; }
            public string concordanciaGeneroEspecie { get; set; }
            public string concordanciaAntibiotico { get; set; }
            public string concordanciaMecanismo { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public string IdentificacionPc { get; set; }
            [Ignore]
            public string AntibioticoPc { get; set; }
            [Ignore]
            public string MecanismoPc { get; set; }


            // Relación con PEEDResultadoCabeceraRam
            [Reference(ReferenceType.Foreign, ColumnName = "IdCabeceraRam", ReferenceMemberName = "IdCabeceraRam")]

            [Ignore] 
            public PEEDResultadoCabeceraRam PEEDResultadoCabeceraRam { get; set; }
            [Ignore]
            public List<VMPEED.PEEDMecanismo> ListamecanismosEvaluado { get; set; }
            [Ignore]
            public List<VMPEED.PEEDMecanismo> ListamecanismosEvaluador { get; set; }
            [Ignore]
            public List<VMPEED.Antibiotico> ListaAntibioticoEvaluado { get; set; }
            [Ignore]
            public List<VMPEED.Antibiotico> ListaAntibioticoEvaluador { get; set; }
        }

        #region Baciloscopia
        [PrimaryKey("IdMaterialBk", AutoIncrement = true)]
        public class PEEDMaterialBaciloscopia : PEEDBase
        {
            public int IdMaterialBk { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ObservacionMicroscopica { get; set; }
            public string Resultado { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public int Version { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterialBk", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialBaciloscopia : PEEDBase
        {
            public int IdPanelLaboratorioMaterialBk { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialBk", ReferenceMemberName = "IdMaterialBk")]
            public PEEDMaterialBaciloscopia MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialBk")]
            public int IdMaterialBk { get; set; }

            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ResultadoEvaluado { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            [Ignore]
            public int IdPanel { get; set; }
        }
        [PrimaryKey("IdCabeceraBk", AutoIncrement = true)]
        public class PEEDResultadoCabeceraBaciloscopia : PEEDBase
        {
            public int IdCabeceraBk { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string PanelCodigo { get; set; }
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string ConcordanciaFinalObsMicroscopica { get; set; }
            public string ConcordanciaFinalResultado { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public List<PEEDResultadosListaBaciloscopia> Lista { get; set; }
            public PEEDResultadoCabeceraBaciloscopia()
            {
                Lista = new List<PEEDResultadosListaBaciloscopia>();
            }
        }
        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosListaBaciloscopia
        {
            public int IdLista { get; set; }
            public int IdCabeceraBk { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ResultadoEvaluado { get; set; }
            public string ObservacionMicroscopicaEvaluador { get; set; }
            public string ResultadoEvaluador { get; set; }
            public string ConcordanciaObsMicroscopica { get; set; }
            public string ConcordanciaResultado { get; set; }
            public int Estado { get; set; }

            // Relación con PEEDResultadoCabeceraRam
            [Reference(ReferenceType.Foreign, ColumnName = "IdCabeceraBk", ReferenceMemberName = "IdCabeceraBk")]

            [Ignore]
            public PEEDResultadoCabeceraBaciloscopia PEEDResultadoCabeceraBaciloscopia { get; set; }
        }
        #endregion

        #region Dengue
        //Dengue + Chiku
        [PrimaryKey("IdMaterialDengue", AutoIncrement = true)]
        public class PEEDMaterialDengue //: PEEDBase
        {
            public int IdMaterialDengue { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            //public decimal DensidadOpcion { get; set; }
            //public decimal ValorCorte { get; set; }
            //public decimal DO_VC { get; set; }
            public decimal Resultado { get; set; }//ResultadoINS
            public string Observaciones { get; set; }
            public int Estado { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterialDengue", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialDengue : PEEDBase
        {
            public int IdPanelLaboratorioMaterialDengue { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialDengue", ReferenceMemberName = "IdMaterialDengue")]
            public PEEDMaterialDengue MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialDengue")]
            public int IdMaterialDengue { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public decimal DensidadOpcion { get; set; }
            public decimal ValorCorte { get; set; }
            public decimal DO_VC { get; set; }
            public decimal Resultado { get; set; }//Resultado Lab Evaluado
            public string Observaciones { get; set; }
            public int Estado { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
        }

        public class PEEDResultadoCabeceraDengue : PEEDBase
        {
            public int IdCabeceraBk { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string PanelCodigo { get; set; }
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string ConcordanciaFinalObsMicroscopica { get; set; }
            public string ConcordanciaFinalResultado { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public List<PEEDResultadosListaDengue> Lista { get; set; }
            public PEEDResultadoCabeceraDengue()
            {
                Lista = new List<PEEDResultadosListaDengue>();
            }
        }
        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosListaDengue
        {
            public int IdLista { get; set; }
            public int IdCabeceraBk { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ResultadoEvaluado { get; set; }
            public string ObservacionMicroscopicaEvaluador { get; set; }
            public string ResultadoEvaluador { get; set; }
            public string ConcordanciaObsMicroscopica { get; set; }
            public string ConcordanciaResultado { get; set; }
            public int Estado { get; set; }

            // Relación con PEEDResultadoCabecera
            [Reference(ReferenceType.Foreign, ColumnName = "IdCabeceraBk", ReferenceMemberName = "IdCabeceraBk")]

            [Ignore]
            public PEEDResultadoCabeceraDengue PEEDResultadoCabeceraDengue { get; set; }
        }
        #endregion

        #region Leptospirosis
        public class PEEDMaterialLeptospirosis : PEEDBase
        {
            public int IdMaterialBk { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ObservacionMicroscopica { get; set; }
            public string Resultado { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public int Version { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterialBk", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialLeptospirosis : PEEDBase
        {
            public int IdPanelLaboratorioMaterialBk { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialBk", ReferenceMemberName = "IdMaterialBk")]
            public PEEDMaterialLeptospirosis MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialBk")]
            public int IdMaterialBk { get; set; }

            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ResultadoEvaluado { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            [Ignore]
            public int IdPanel { get; set; }
        }
        [PrimaryKey("IdCabeceraBk", AutoIncrement = true)]
        public class PEEDResultadoCabeceraLeptospirosis : PEEDBase
        {
            public int IdCabeceraBk { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string PanelCodigo { get; set; }
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string ConcordanciaFinalObsMicroscopica { get; set; }
            public string ConcordanciaFinalResultado { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public List<PEEDResultadosListaLeptospirosis> Lista { get; set; }
            public PEEDResultadoCabeceraLeptospirosis()
            {
                Lista = new List<PEEDResultadosListaLeptospirosis>();
            }
        }

        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosListaLeptospirosis
        {
            public int IdLista { get; set; }
            public int IdCabeceraBk { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ResultadoEvaluado { get; set; }
            public string ObservacionMicroscopicaEvaluador { get; set; }
            public string ResultadoEvaluador { get; set; }
            public string ConcordanciaObsMicroscopica { get; set; }
            public string ConcordanciaResultado { get; set; }
            public int Estado { get; set; }

            // Relación con PEEDResultadoCabeceraLeptospirosis
            [Reference(ReferenceType.Foreign, ColumnName = "IdCabeceraBk", ReferenceMemberName = "IdCabeceraBk")]

            [Ignore]
            public PEEDResultadoCabeceraLeptospirosis PEEDResultadoCabeceraLeptospirosis { get; set; }
        }
        #endregion

        #region GenexpertRif
        [PrimaryKey("IdMaterialGenexpertRif", AutoIncrement = true)]
        public class PEEDMaterialGenexpertRif : PEEDBase
        {
            public int IdMaterialGenexpertRif { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string MycobacteriumTuberculosis { get; set; }
            public string NivelDetectado { get; set; }
            public string Resistencia { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public int Version { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterialGenexpertRif", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialGenexpertRif : PEEDBase
        {
            public int IdPanelLaboratorioMaterialGenexpertRif { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialGenexpertRif", ReferenceMemberName = "IdMaterialGenexpertRif")]
            public PEEDMaterialGenexpertRif MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialGenexpertRif")]
            public int IdMaterialGenexpertRif { get; set; }

            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string MycobacteriumTuberculosisEvaluado { get; set; }
            public string NivelDetectadoEvaluado { get; set; }
            public string ResistenciaEvaluado { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            [Ignore]
            public int IdPanel { get; set; }
        }
        [PrimaryKey("IdCabeceraGenexpertRif", AutoIncrement = true)]
        public class PEEDResultadoCabeceraGenexpertRif : PEEDBase
        {
            public int IdCabeceraGenexpertRif { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string PanelCodigo { get; set; }
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string ConcordanciaFinalMycobacteriumTuberculosis { get; set; }
            public string ConcordanciaFinalNivelDetectado { get; set; }
            public string ConcordanciaFinalResistencia { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public List<PEEDResultadosListaGenexpertRif> Lista { get; set; }
            public PEEDResultadoCabeceraGenexpertRif()
            {
                Lista = new List<PEEDResultadosListaGenexpertRif>();
            }
        }
        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosListaGenexpertRif
        {
            public int IdLista { get; set; }
            public int IdCabeceraGenexpertRif { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string MycobacteriumTuberculosisEvaluado { get; set; }
            public string NivelDetectadoEvaluado { get; set; }
            public string ResistenciaEvaluado { get; set; }
            public string MycobacteriumTuberculosisEvaluador { get; set; }
            public string NivelDetectadoEvaluador { get; set; }
            public string ResistenciaEvaluador { get; set; }
            public string ConcordanciaMycobacteriumTuberculosis { get; set; }
            public string ConcordanciaNivelDetectado { get; set; }
            public string ConcordanciaResistencia { get; set; }
            public int Estado { get; set; }

            [Reference(ReferenceType.Foreign, ColumnName = "IdCabeceraGenexpertRif", ReferenceMemberName = "IdCabeceraGenexpertRif")]

            [Ignore]
            public PEEDResultadoCabeceraGenexpertRif PEEDResultadoCabeceraGenexpertRif { get; set; }
        }
        #endregion

        #region GenexpertXDR
        [PrimaryKey("IdMaterialGenexpertXDR", AutoIncrement = true)]
        public class PEEDMaterialGenexpertXDR : PEEDBase
        {
            public int IdMaterialGenexpertXDR { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string MTB { get; set; }
            public string Antibiotico { get; set; }
            public string Resistencia { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public int Version { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterialGenexpertXDR", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialGenexpertXDR : PEEDBase
        {
            public int IdPanelLaboratorioMaterialGenexpertXDR { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialGenexpertXDR", ReferenceMemberName = "IdMaterialGenexpertXDR")]
            public PEEDMaterialGenexpertXDR MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialGenexpertXDR")]
            public int IdMaterialGenexpertXDR { get; set; }

            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string MTBEvaluado { get; set; }
            public string AntibioticoEvaluado { get; set; }
            public string ResistenciaEvaluado { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            [Ignore]
            public int IdPanel { get; set; }
        }
        [PrimaryKey("IdCabeceraGenexpertXDR", AutoIncrement = true)]
        public class PEEDResultadoCabeceraGenexpertXDR : PEEDBase
        {
            public int IdCabeceraGenexpertXDR { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string PanelCodigo { get; set; }
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string ConcordanciaFinalMTB { get; set; }
            public string ConcordanciaFinalAntibiotico { get; set; }
            public string ConcordanciaFinalResistencia { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public List<PEEDResultadosListaGenexpertXDR> Lista { get; set; }
            public PEEDResultadoCabeceraGenexpertXDR()
            {
                Lista = new List<PEEDResultadosListaGenexpertXDR>();
            }
        }
        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosListaGenexpertXDR
        {
            public int IdLista { get; set; }
            public int IdCabeceraGenexpertXDR { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string MTBEvaluado { get; set; }
            public string AntibioticoEvaluado { get; set; }
            public string ResistenciaEvaluado { get; set; }
            public string MTBEvaluador { get; set; }
            public string AntibioticoEvaluador { get; set; }
            public string ResistenciaEvaluador { get; set; }
            public string ConcordanciaMTB { get; set; }
            public string ConcordanciaAntibiotico { get; set; }
            public string ConcordanciaResistencia { get; set; }
            public int Estado { get; set; }

            [Reference(ReferenceType.Foreign, ColumnName = "IdCabeceraGenexpertXDR", ReferenceMemberName = "IdCabeceraGenexpertXDR")]

            [Ignore]
            public PEEDResultadoCabeceraGenexpertXDR PEEDResultadoCabeceraGenexpertXDR { get; set; }
        }

        #endregion

        #region CargaViralVIH
        [PrimaryKey("IdMaterialCargaViralVih", AutoIncrement = true)]
        public class PEEDMaterialCargaViralVih : PEEDBase
        {
            public int IdMaterialCargaViralVih { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }
            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ArnVih { get; set; }
            public string CopiasArnCpMl { get; set; }
            public string CopiasArnLog10 { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public int Version { get; set; }
        }

        [PrimaryKey("IdPanelLaboratorioMaterialCargaViralVih", AutoIncrement = true)]
        public class PEEDPanelLaboratorioMaterialCargaViralVih : PEEDBase
        {
            public int IdPanelLaboratorioMaterialCargaViralVih { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            //Material Evaluador - para obtener la relacion entre evaluador y evaluado
            [Reference(ReferenceType.OneToOne, ColumnName = "IdMaterialCargaViralVih", ReferenceMemberName = "IdMaterialCargaViralVih")]
            public PEEDMaterialCargaViralVih MaterialEvaluador { get; set; }
            [ForeignKey("IdMaterialCargaViralVih")]
            public int IdMaterialCargaViralVih { get; set; }

            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ArnVihEvaluado { get; set; }
            public string CopiasArnCpMlEvaluado { get; set; }
            public string CopiasArnLog10Evaluado { get; set; }
            public DateTime? FechaRegistroEvaluado { get; set; }
            public int UsuarioRegistroEvaluado { get; set; }
            [Ignore]
            public int IdPanel { get; set; }
        }
        [PrimaryKey("IdCabeceraCargaViralVih", AutoIncrement = true)]
        public class PEEDResultadoCabeceraCargaViralVih : PEEDBase
        {
            public int IdCabeceraCargaViralVih { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string PanelCodigo { get; set; }
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string ConcordanciaFinalArnVih { get; set; }
            public string ConcordanciaFinalCopiasArnCpMl { get; set; }
            public string ConcordanciaFinalCopiasArnLog10 { get; set; }
            public int Estado { get; set; }
            [Ignore]
            public List<PEEDResultadosListaCargaViralVih> Lista { get; set; }
            public PEEDResultadoCabeceraCargaViralVih()
            {
                Lista = new List<PEEDResultadosListaCargaViralVih>();
            }
        }
        [PrimaryKey("IdLista", AutoIncrement = true)]
        public class PEEDResultadosListaCargaViralVih
        {
            public int IdLista { get; set; }
            public int IdCabeceraCargaViralVih { get; set; }
            public int IdPeedPanelLaboratorio { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public string ArnVihEvaluado { get; set; }
            public string CopiasArnCpMlEvaluado { get; set; }
            public string CopiasArnLog10Evaluado { get; set; }
            public string ArnVihEvaluador { get; set; }
            public string CopiasArnCpMlEvaluador { get; set; }
            public string CopiasArnLog10Evaluador { get; set; }
            public string ConcordanciaArnVih { get; set; }
            public string ConcordanciaCopiasArnCpMl { get; set; }
            public string ConcordanciaCopiasArnLog10 { get; set; }
            public int Estado { get; set; }

            [Reference(ReferenceType.Foreign, ColumnName = "IdCabeceraCargaViralVih", ReferenceMemberName = "IdCabeceraCargaViralVih")]

            [Ignore]
            public PEEDResultadoCabeceraCargaViralVih PEEDResultadoCabeceraCargaViralVih { get; set; }
        }
        #endregion
    }
    public class EstablecimientoAgrupado
    {
        public int idEstablecimiento { get; set; }
        public int idEstablecimientoAgrupado { get; set; }
        public int estado { get; set; }
        public DateTime fechaRegistro { get; set; }
        public int idUsuarioRegistro { get; set; }
        public DateTime? fechaEdicion { get; set; }
        public int? idUsuarioEdicion { get; set; }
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
            public string NroCodigo { get; set; }
            //Seccion Resultado
            public string ResultadoMatch { get; set; }
            public bool ResultadoValor
            {
                get
                {
                    return ResultadoMatch == "NN" || ResultadoMatch == "PP";
                }
                set { }
            }
            //Seccion Concordancia Estadio (CEt)
            public string CEtVA { get; set; }
            public string CEtVS { get; set; }
            public string CEtFA { get; set; }
            public string CEtFS { get; set; }
            public string CEtMA { get; set; }
            public string CEtMS { get; set; }
            public string CEtXA { get; set; }
            public string CEtXS { get; set; }
            public decimal? CEtValor
            {
                get
                {
                    if (ResultadoMatch != "PP") return null;

                    decimal valor = 0;
                    if (CEtVA == "PP" || CEtVA == "NN") valor++;
                    if (CEtVS == "PP" || CEtVS == "NN") valor++;
                    if (CEtFA == "PP" || CEtFA == "NN") valor++;
                    if (CEtFS == "PP" || CEtFS == "NN") valor++;
                    if (valor == 0) return null;

                    return decimal.Divide(valor, 4);
                }
                set { }
            }
            public int CEtSumaPNNP
            {
                get
                {
                    if (ResultadoMatch != "PP") return 0;

                    int valor = 0;
                    if (CEtVA == "PN" || CEtVA == "NP") valor++;
                    if (CEtVS == "PN" || CEtVS == "NP") valor++;
                    if (CEtFA == "PN" || CEtFA == "NP") valor++;
                    if (CEtFS == "PN" || CEtFS == "NP") valor++;
                    if (CEtMA == "PN" || CEtMA == "NP") valor++;
                    if (CEtMS == "PN" || CEtMS == "NP") valor++;
                    if (CEtXA == "PN" || CEtXA == "NP") valor++;
                    if (CEtXS == "PN" || CEtXS == "NP") valor++;

                    return valor;
                }
                set { }
            }
            public int CEtSumaPP
            {
                get
                {
                    if (ResultadoMatch != "PP") return 0;

                    int valor = 0;
                    if (CEtVA == "PP") valor++;
                    if (CEtVS == "PP") valor++;
                    if (CEtFA == "PP") valor++;
                    if (CEtFS == "PP") valor++;
                    if (CEtMA == "PP") valor++;
                    if (CEtMS == "PP") valor++;
                    if (CEtXA == "PP") valor++;
                    if (CEtXS == "PP") valor++;

                    return valor;
                }
                set { }
            }
            public decimal CEtPromedio
            {
                get
                {
                    if (CEtSumaPNNP + CEtSumaPP == 0) return 0;

                    return Math.Round(Convert.ToDecimal(Convert.ToDecimal(CEtSumaPP) / (Convert.ToDecimal(CEtSumaPNNP) + Convert.ToDecimal(CEtSumaPP))), 4);
                }
                set { }
            }
            //Seccion Especie
            public string EspeciePV { get; set; }
            public string EspeciePF { get; set; }
            public string EspeciePM { get; set; }
            public string EspeciePX { get; set; }
            public decimal? EspecieValor
            {
                get
                {
                    if (ResultadoMatch != "PP") return null;

                    decimal valor = 0;
                    if (EspeciePV == "PP" || EspeciePV == "NN") valor++;
                    if (EspeciePF == "PP" || EspeciePF == "NN") valor++;
                    //return valor == 0 ? null : valor / 2; //Esto no se puede por la version de C#
                    if (valor == 0) return null;

                    return decimal.Divide(valor, 2);
                }
                set { }
            }
            public int EspecieSumaPNNP
            {
                get
                {
                    if (ResultadoMatch != "PP") return 0;

                    int valor = 0;
                    if (EspeciePV == "PN" || EspeciePV == "NP") valor++;
                    if (EspeciePF == "PN" || EspeciePF == "NP") valor++;
                    if (EspeciePM == "PN" || EspeciePM == "NP") valor++;
                    if (EspeciePX == "PN" || EspeciePX == "NP") valor++;

                    return valor;
                }
                set { }
            }
            public int EspecieSumaPP
            {
                get
                {
                    if (ResultadoMatch != "PP") return 0;

                    int valor = 0;
                    if (EspeciePV == "PP") valor++;
                    if (EspeciePF == "PP") valor++;
                    if (EspeciePM == "PP") valor++;
                    if (EspeciePX == "PP") valor++;

                    return valor;
                }
                set { }
            }
            public decimal EspeciePromedio
            {
                get
                {
                    if (EspecieSumaPNNP + EspecieSumaPP == 0) return 0;
                    return Math.Round(Convert.ToDecimal(Convert.ToDecimal(EspecieSumaPP) / (Convert.ToDecimal(EspecieSumaPNNP) + Convert.ToDecimal(EspecieSumaPP))), 4);
                }
                set { }
            }
            //Seccion Concordancia Densidad
            public decimal? DensidadPV { get; set; }
            public decimal? DensidadPF { get; set; }
            public decimal? DensidadPM { get; set; }
            public decimal? DensidadPX { get; set; }
            public decimal? DensidadValor
            {
                get
                {
                    if (ResultadoMatch == "PP")
                    {
                        var dvsuma = (DensidadPV.HasValue ? DensidadPV.Value : 0) + (DensidadPF.HasValue ? DensidadPF.Value : 0);

                        return Math.Round(Convert.ToDecimal(dvsuma), 4);
                    }

                    return null;
                }
                set { }
            }
            public decimal? DensidadValorVersion2
            {
                get
                {
                    if (ResultadoMatch == "PP")
                    {
                        var dvsuma = (DensidadPV.HasValue ? DensidadPV.Value : 0) + (DensidadPF.HasValue ? DensidadPF.Value : 0) + (DensidadPM.HasValue ? DensidadPM.Value : 0) + (DensidadPX.HasValue ? DensidadPX.Value : 0);
                        var dvconteo = (DensidadPV.HasValue ? 1 : 0) + (DensidadPF.HasValue ? 1 : 0) + (DensidadPM.HasValue ? 1 : 0) + (DensidadPX.HasValue ? 1 : 0);

                        return Math.Round(Convert.ToDecimal(dvsuma) / Convert.ToDecimal(dvconteo), 4);
                    }

                    return null;
                }
                set { }
            }
            ///////////
            public int vPuntaje { get; set; }
            ///////////
        }

        public class PEEDConcordancia
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string LaboratorioEvaluadoCodigoEess { get; set; }
            public decimal Resultado { get; set; }//Concordancia en Resultado
            public decimal Especie { get; set; }//Concordancia en Especie
            public decimal Estadio { get; set; }
            public decimal Densidad { get; set; }
            public decimal ResultadoVPN { get; set; }
            public decimal ResultadoVPP { get; set; }
            public decimal ResultadoKappa { get; set; }
            public decimal PVVPN { get; set; }//P. Vivax VPN
            public decimal PVVPP { get; set; }
            public decimal PVKappa { get; set; }
            public decimal PFVPN { get; set; }//P. Falciparum VPN
            public decimal PFVPP { get; set; }
            public decimal PFKappa { get; set; }
            public decimal PMVPN { get; set; }//P. Malariae VPN
            public decimal PMVPP { get; set; }
            public decimal PMKappa { get; set; }
            public decimal PXVPN { get; set; }//P. X VPN
            public decimal PXVPP { get; set; }
            public decimal PXKappa { get; set; }
            public decimal EstadioVAsexualVPN { get; set; }//Estadio Vivax Sexuado VPN
            public decimal EstadioVAsexualVPP { get; set; }
            public decimal EstadioVSexualVPN { get; set; }
            public decimal EstadioVSexualVPP { get; set; }
            public decimal EstadioFAsexualVPN { get; set; }//Estadio Falciparum Sexuado VPN
            public decimal EstadioFAsexualVPP { get; set; }
            public decimal EstadioFSexualVPN { get; set; }
            public decimal EstadioFSexualVPP { get; set; }
            public decimal EstadioMAsexualVPN { get; set; }//Estadio Malariae Sexuado VPN
            public decimal EstadioMAsexualVPP { get; set; }
            public decimal EstadioMSexualVPN { get; set; }
            public decimal EstadioMSexualVPP { get; set; }
            public decimal EstadioXAsexualVPN { get; set; }//Estadio X Sexuado VPN
            public decimal EstadioXAsexualVPP { get; set; }
            public decimal EstadioXSexualVPN { get; set; }
            public decimal EstadioXSexualVPP { get; set; }
            public decimal EstadioKVAsexual { get; set; }//Estadio Kappa P.Vivax Asexual
            public decimal EstadioKVSexual { get; set; }
            public decimal EstadioKFAsexual { get; set; }//Estadio Kappa P.Falciparum Asexual
            public decimal EstadioKFSexual { get; set; }
            public decimal EstadioKMAsexual { get; set; }//Estadio Kappa P.Malariae Asexual
            public decimal EstadioKMSexual { get; set; }
            public decimal EstadioKXAsexual { get; set; }//Estadio Kappa P.X Asexual
            public decimal EstadioKXSexual { get; set; }
            //Fecha cuando evaluador finaliza el panel y queda listo para que evaluado ingrese sus resultados
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }
            //COVID
            public decimal ResultadoCovid { get; set; }
            public decimal Concordancia { get; set; }
            public decimal Sensibilidad { get; set; }
            public decimal Especificidad { get; set; }
            public string Analista { get; set; }
            public string ResponsableLabDiagnostico { get; set; }
            public string ResponsableLabReferenciaRegional { get; set; }
            public int Peec { get; set; }
            public decimal ConcordanciaF { get; set; }
            public decimal ConcordanciaV { get; set; }
            public decimal ConcordanciaM { get; set; }
            public decimal ConcordanciaX { get; set; }
            //
            public bool EvaluacionInternacional { get; set; }
            public string nombreEvaluacion { get; set; }
        }
        public class PEEDPanel : PEED.PEEDPanel
        {
            public int LaboratorioEvaluado { get; set; }
        }

        public class PEEDPanelLaboratorioVM : PEED.PEEDBase
        {
            public int Ordenamiento { get; set; }
            public string NroCodigo { get; set; }
            public int IdLaboratorioEvaluado { get; set; }
            public DateTime? FechaInicioRegistro { get; set; }
            public DateTime? FechaFinRegistro { get; set; }
            public int Version { get; set; }
            [Ignore]
            public int tipoPeed { get; set; }
        }

        public class PEEDCOVIDOtrosDatos
        {
            public string plataformavalue { get; set; }
            public string psavalue { get; set; }
            public string kitextractorvalue { get; set; }
            public string kitamplificadorvalue { get; set; }
            public string optequipootros { get; set; }
            public string optsemiautoeotros { get; set; }
            public string optsemiautototros { get; set; }
            public string optextraccionotros { get; set; }
            public string optamplificacionotros { get; set; }
        }

        public class PEEDCOVIDResultados
        {
            public string CodigoMuestra { get; set; }
            public string PanelResultado { get; set; }
            public string PanelCtRdRp { get; set; }
            public string PanelCtS { get; set; }
            public string PanelCtORF1ab { get; set; }
            public string PanelCtE { get; set; }
            public string PanelCtN { get; set; }
            public string PanelCtControlInternoEn { get; set; }
            public string PanelCtControlInternoEx { get; set; }
            public string EvaluadoResultado { get; set; }
            public string EvaluadoCtRdRp { get; set; }
            public string EvaluadoCtS { get; set; }
            public string EvaluadoCtORF1ab { get; set; }
            public string EvaluadoCtE { get; set; }
            public string EvaluadoCtN { get; set; }
            public string EvaluadoCtControlInternoEn { get; set; }
            public string EvaluadoCtControlInternoEx { get; set; }
        }
        public class ResulatdoAnterior
        {
            public string nombreArchivo { get; set; }
            public string ruta { get; set; }
            public virtual List<ResulatdoAnterior> LstResulatdoAnterior { get; set; }
        }
        //
        public class PEEDBioquimicaResultados
        {
            public string CodigoMuestra { get; set; }
            public string PanelAnalito { get; set; }
            public string PanelResultado { get; set; }
            public string PanelEquipo { get; set; }
            public string PanelReactivo { get; set; }
            public string PanelAnalizador { get; set; }
            public string PanelMetodo { get; set; }
        }

        public class PEEDPanelLaboratorioBioquimicaVM : PEED.PEEDBase
        {
            public int Ordenamiento { get; set; }
            public string NroCodigo { get; set; }
            public int IdLaboratorioEvaluado { get; set; }
            public DateTime? FechaInicioRegistro { get; set; }
            public DateTime? FechaFinRegistro { get; set; }
            public int Version { get; set; }
        }
        public class PEEDPanelBioquimicaLaboratorio : PEED.PEEDBase
        {
            public int IdPanelLaboratorio { get; set; }
            //
            //[Reference(ReferenceType.OneToOne, ColumnName = "IdLaboratorioEvaluado", ReferenceMemberName = "IdLaboratorio")]
            //public PEEDLaboratorio LaboratorioEvaluado { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdLaboratorioEvaluado", ReferenceMemberName = "IdEstablecimiento")]
            public Establecimiento LaboratorioEvaluado { get; set; }

            [ForeignKey("IdLaboratorioEvaluado")]
            public int IdLaboratorioEvaluado { get; set; }
            //
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanel", ReferenceMemberName = "IdPanel")]
            public PEEDPanel Panel { get; set; }

            [ForeignKey("IdPanel")]
            public int IdPanel { get; set; }

            public EstadoEvaluacion EstadoEvaluacion { get; set; }
            public int Estado { get; set; }//1 activo - 0 inactivo
            public DateTime? FechaInicio { get; set; }
            public DateTime? FechaFinalizacion { get; set; }
            public int UsuarioFinalizacion { get; set; }
            public string Analista { get; set; }
            public string ResponsableLabDiagnostico { get; set; }
            public string ResponsableLabReferenciaRegional { get; set; }

            public DateTime? FechaFinRegistro { get; set; }
            public int Version { get; set; }
            [Ignore]
            public DateTime? FechaRecepcion { get; set; }
            [Ignore]
            public string FechaFinRegistroString
            {
                get
                {
                    return FechaFinRegistro.HasValue ? FechaFinRegistro.Value.ToString("dd/MM/yyyy") : string.Empty;
                }
                set { }
            }
            [Ignore]
            public string FechaInicioString
            {
                get
                {
                    return FechaInicio.HasValue ? FechaInicio.Value.ToString("dd/MM/yyyy") : string.Empty;
                }
                set { }
            }
            [Ignore]
            public string MensajeFechaFin
            {
                get
                {
                    if (FechaFinRegistro.HasValue)
                    {
                        if (EstadoEvaluacion != EstadoEvaluacion.Finalizado)
                        {
                            var dias = (FechaInicio.Value - FechaFinRegistro.Value).TotalDays;
                            if (dias >= 0)
                            {
                                return $"Quedan {dias} día(s) para la fecha límite de registro de resultados.";
                            }
                            else
                            {
                                return $"La fecha límite de registro de resultados culminó hace {dias} días.";
                            }
                        }
                        else { return "Registro Finalizado"; }
                    }
                    else
                    {
                        return string.Empty;
                    }
                }
                set { }
            }
        }

        [PrimaryKey("IdPanelLaboratorioRecepcion", AutoIncrement = true)]
        public class PEEDPanelLaboratorioRecepcionBioquimica
        {
            public int IdPanelLaboratorioRecepcion { get; set; }
            [Reference(ReferenceType.OneToOne, ColumnName = "IdPanelLaboratorio", ReferenceMemberName = "IdPanelLaboratorio")]
            public PEEDPanelBioquimicaLaboratorio PanelLaboratorio { get; set; }

            [ForeignKey("IdPanelLaboratorio")]
            public int IdPanelLaboratorio { get; set; }
            public int IdUsuarioRecepcion { get; set; }
            public DateTime FechaRecepcion { get; set; }
            public int CriterioRecepcion { get; set; }
            public string Observacion { get; set; }
            public DateTime FechaRegistro { get; set; }
            public int IdUsuarioRegistro { get; set; }
            public DateTime? FechaEdicion { get; set; }
            public int? IdUsuarioEdicion { get; set; }
            public PEEDPanelLaboratorioRecepcionBioquimica()
            {
                FechaRecepcion = DateTime.Today;
            }
        }
        public class PEEDMetodoVM
        {
            public int idAnalito { get; set; }
            public int idReactivo { get; set; }
            public int idMetodo { get; set; }
            public string nombreMetodo { get; set; }
        }
        public class PEEDReactivoVM
        {
            public int idAnalito { get; set; }
            public int idAnalizador { get; set; }
            public int idReactivo { get; set; }
            public string nombreReactivo { get; set; }
        }
        public class PEEDAnalizadorVM
        {
            public int idAnalizador { get; set; }
            public string nombreAnalizador { get; set; }
        }

        public class PEEDMaterialRamVM
        {
            public int idMaterialRam { get; set; }
            public int idPanel { get; set; }
            public string nroPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public int tipoIdentificacion { get; set; }
            public int tipoIdentificacionAutomatizada { get; set; }
            public string especie { get; set; }
            public string genero { get; set; }
            public string EspecieGenero { get; set; }
            public List<Antibiotico> antibiotico { get; set; }
            public string mecanismoResistencia { get; set; }
            public List<PEEDMecanismo> mecanismos { get; set; }
            public int estado { get; set; }
            public string otros { get; set; }
            public string resumen { get; set; }
            public string identificacionBioquimica { get; set; }
            public string observaciones { get; set; }
            public DateTime? FechaRegistro { get; set; }
            public int UsuarioRegistro { get; set; }

            public DateTime? FechaEdicion { get; set; }
            public int UsuarioEdicion { get; set; }
        }

        public class Antibiotico
        {
            public string nombreAntibiotico { get; set; }
            public string valorDD { get; set; }
            public string valorCIM { get; set; }
            public string interpretacion { get; set; }
            public int selected { get; set; }
        }
        public class PEEDMecanismo
        {
            public int Id { get; set; }
            public string Glosa { get; set; }
            public int selected { get; set; }
        }
        public class PEEDMecanismoVM
        {
            public List<PEEDMecanismo> Mecanismos { get; set; }
            public List<int> SelectedMecanismoIds { get; set; } = new List<int>();
        }
        public class AntibioticoPc
        {
            public string nombreAntibiotico { get; set; }
            public string interpretacionEvaluado { get; set; }
            public string interpretacionEvaluador { get; set; }
            public string concordanciaPc { get; set; }
        }
        public class PEEDPanelLaboratorioMaterialRamVM
        {
            public int IdPanelLaboratorioMaterialRam { get; set; }
            //            
            //public PEEDPanelLaboratorio PanelLaboratorio { get; set; }
            //public PEEDMaterialRam MaterialEvaluador { get; set; }
            public int IdPanelLaboratorio { get; set; }
            public int idMaterialRam { get; set; }
            public string nroPanel { get; set; }
            public string NroCodigo { get; set; }
            public int Orden { get; set; }
            public int tipoIdentificacion { get; set; }
            public string especie { get; set; }
            public string genero { get; set; }
            public string EspecieGenero { get; set; }
            public List<Antibiotico> antibiotico { get; set; }
            public List<PEEDMecanismo> mecanismoResistencia { get; set; }
            public int estado { get; set; }
            public DateTime? FechaRegistro { get; set; }
            public int UsuarioRegistro { get; set; }

            public DateTime? FechaEdicion { get; set; }
            public int UsuarioEdicion { get; set; }
            public string resumen { get; set; }
            public string IdentificacionBiquimica { get; set; }
        }

        public class PEEDConcordanciaRam
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public string LaboratorioEvaluadoCodigoEess { get; set; }
            public decimal Resultado { get; set; }//Concordancia en Resultado
            public decimal Suceptibilidad { get; set; }//Concordancia en Resultado
            public decimal Identificacion { get; set; }//Concordancia en Resultado
            public decimal Mecanismo { get; set; }//Concordancia en Resultado

            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }

        }
        public class PEEDResultadosRam
        {
            public string NroCodigo { get; set; }
            //Seccion Resultado
            //public string ResultadoMatch { get; set; }
            //public string IdentificacioPc { get; set; }
            //public string AntibioticoPc { get; set; }
            //public string MecanismoPc { get; set; }
            public List<Antibiotico> antibioticoEvaluado { get; set; }
            public List<Antibiotico> antibioticoEvaluador { get; set; }
            public List<PEEDMecanismo> mecanismoEvaluado { get; set; }
            public List<PEEDMecanismo> mecanismoEvaluador { get; set; }
            public string identificacionEvaluado { get; set; }
            public string identificacionEvaluador { get; set; }
            public string especieEvaluado { get; set; }
            public string especieEvaluador { get; set; }
            public decimal concordanciaAntibiotico { get; set; }
            public decimal concordanciaMecanismo { get; set; }
            public decimal concordanciaGeneroEspecie { get; set; }
        }

        #region Baciloscopia
        public class PEEDConcordanciaBaciloscopia
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            //public string LaboratorioEvaluadoCodigoEess { get; set; }
            public decimal ObservacionMicroscopica { get; set; }//Concordancia en Resultado
            public decimal Resultado { get; set; }//Concordancia en Resultado
            
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }

        }
        public class PEEDResultadosBaciloscopia
        {
            public string NroCodigo { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ObservacionMicroscopicaEvaluador { get; set; }
            public string ResultadoEvaluado { get; set; }
            public string ResultadoEvaluador { get; set; }
            public decimal concordanciaObsMicroscopica { get; set; }
            public decimal concordanciaResultado { get; set; }
        }
        #endregion

        #region Dengue
        public class PEEDConcordanciaDengue
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            //public string LaboratorioEvaluadoCodigoEess { get; set; }
            public decimal ObservacionMicroscopica { get; set; }//Concordancia en Resultado
            public decimal Resultado { get; set; }//Concordancia en Resultado

            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }

        }
        public class PEEDResultadosDengue
        {
            public string NroCodigo { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ObservacionMicroscopicaEvaluador { get; set; }
            public string ResultadoEvaluado { get; set; }
            public string ResultadoEvaluador { get; set; }
            public decimal concordanciaObsMicroscopica { get; set; }
            public decimal concordanciaResultado { get; set; }
        }
        #endregion

        #region Leptospirosis
        public class PEEDConcordanciaLeptospirosis
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            //public string LaboratorioEvaluadoCodigoEess { get; set; }
            public decimal ObservacionMicroscopica { get; set; }//Concordancia en Resultado
            public decimal Resultado { get; set; }//Concordancia en Resultado

            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }

        }
        public class PEEDResultadosLeptospirosis
        {
            public string NroCodigo { get; set; }
            public string ObservacionMicroscopicaEvaluado { get; set; }
            public string ObservacionMicroscopicaEvaluador { get; set; }
            public string ResultadoEvaluado { get; set; }
            public string ResultadoEvaluador { get; set; }
            public decimal concordanciaObsMicroscopica { get; set; }
            public decimal concordanciaResultado { get; set; }
        }
        #endregion

        #region GenexpertRif
        public class PEEDConcordanciaGenexpertRif
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public decimal MycobacteriumTuberculosis { get; set; }//Concordancia en Resultado
            public decimal NivelDetectado { get; set; }//Concordancia en Resultado
            public decimal Resistencia { get; set; }//Concordancia en Resultado
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }

        }
        public class PEEDResultadosGenexpertRif
        {
            public string NroCodigo { get; set; }
            public string MycobacteriumTuberculosisEvaluado { get; set; }
            public string MycobacteriumTuberculosisEvaluador { get; set; }
            public string NivelDetectadoEvaluado { get; set; }
            public string NivelDetectadoEvaluador { get; set; }
            public string ResistenciaEvaluado { get; set; }
            public string ResistenciaEvaluador { get; set; }
            public decimal concordanciaMycobacteriumTuberculosis { get; set; }
            public decimal concordanciaNivelDetectado { get; set; }
            public decimal concordanciaResistencia { get; set; }
        }
        #endregion

        #region GenexpertXDR
        public class PEEDConcordanciaGenexpertXDR
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public decimal MTB { get; set; }//Concordancia en Resultado
            public decimal Antibiotico { get; set; }//Concordancia en Resultado
            public decimal Resistencia { get; set; }//Concordancia en Resultado
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }

        }
        public class PEEDResultadosGenexpertXDR
        {
            public string NroCodigo { get; set; }
            public string MTBEvaluado { get; set; }
            public string MTBEvaluador { get; set; }
            public string AntibioticoEvaluado { get; set; }
            public string AntibioticoEvaluador { get; set; }
            public string ResistenciaEvaluado { get; set; }
            public string ResistenciaEvaluador { get; set; }
            public decimal concordanciaMTB { get; set; }
            public decimal concordanciaAntibiotico { get; set; }
            public decimal concordanciaResistencia { get; set; }
        }
        #endregion

        #region CargaViralVih
        public class PEEDConcordanciaCargaViralVih
        {
            public string LaboratorioEvaluadoCodigo { get; set; }
            public string LaboratorioEvaluado { get; set; }
            public decimal ArnVih { get; set; }//Concordancia en Resultado
            public decimal CopiasArnCpMl { get; set; }//Concordancia en Resultado
            public decimal CopiasArnLog10 { get; set; }//Concordancia en Resultado
            public string FechaRecepcion { get; set; }
            public string FechaFinalizacionEvaluado { get; set; }
            public string FechaRegistroResultadosEvaluado { get; set; }
            public string PanelCodigo { get; set; }

        }
        public class PEEDResultadosCargaViralVih
        {
            public string NroCodigo { get; set; }
            public string ArnVihEvaluado { get; set; }
            public string ArnVihEvaluador { get; set; }
            public string CopiasArnCpMlEvaluado { get; set; }
            public string CopiasArnCpMlEvaluador { get; set; }
            public string CopiasArnLog10Evaluado { get; set; }
            public string CopiasArnLog10Evaluador { get; set; }
            public decimal concordanciaArnVih { get; set; }
            public decimal concordanciaCopiasArnCpMl { get; set; }
            public decimal concordanciaCopiasArnLog10 { get; set; }
        }
        #endregion
    }
}

