//using Core.DAL;
using Core.Dominio.Interfaces;
using Core.Modelo;
using Core.Persistencia;
using NPoco;
using System;
using System.Collections.Generic;
using System.Linq;
using static Core.Comun.Enums;
using static Core.Modelo.PEED;
using VM = Core.Modelo.VMPEED;

namespace Core.Dominio.Repositorios
{
    public class RepositorioPEED : IRepositorioPEED
    {
        #region Evaluacion
        public void AgregarEvaluacion(PEEDEvaluacion evaluacion)
        {
            using (IDatabase db = DBContext.GetInstance())
            {
                evaluacion.FechaRegistro = DateTime.Now;
                evaluacion.Estado = 1;
                db.Insert(evaluacion);
                //db.Insert<PEEDEvaluacion>(new PEEDEvaluacion
                //{
                //    IdLaboratorioEvaluado = evaluacion.IdLaboratorioEvaluado,
                //    IdLaboratorioEvaluador = evaluacion.IdLaboratorioEvaluador,
                //    Nombre = evaluacion.Nombre,
                //    Ordenamiento = evaluacion.Ordenamiento,
                //    FechaRegistro = DateTime.Now,
                //    //EstablecimientoEvaluado = new Establecimiento { IdEstablecimiento = evaluacion.EstablecimientoEvaluado.IdEstablecimiento}
                //});
            }
        }
        public bool ExisteEvaluacionPorNombre(string nombre)
        {
            return false;
        }
        public List<PEEDEvaluacion> ObtenerEvaluaciones()
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                       .Include(x => x.EstablecimientoEvaluado)
                       .Include(x => x.EstablecimientoEvaluador)
                       .Include(x => x.Enfermedad)
                       .ToList();
            }
        }
        public List<PEEDEvaluacion> ObtenerEvaluaciones(string filtro)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                        .Include(x => x.EstablecimientoEvaluado)
                        .Include(x => x.EstablecimientoEvaluador)
                        .Include(x => x.Enfermedad)
                        .Where(x => x.Nombre.ToLower().Contains(filtro.ToLower())).ToList();
            }
        }
        public string ObtenerNombreEvaluacion(int idEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDEvaluacion>(idEvaluacion).Nombre;
            }
        }
        public void FinalizarEvaluacion(int idEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDEvaluacion>(idEvaluacion);
                item.Estado = (int)EstadoEvaluacion.Registrado;
                db.Update(item, x => new { x.Estado });
            }
        }
        public PEEDEvaluacion ObtenerEvaluacionPorId(int IdEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                        .Include(x => x.EstablecimientoEvaluado)
                        .Include(x => x.EstablecimientoEvaluador)
                        .Include(x => x.Enfermedad)
                        .Where(x => x.IdEvaluacion.Equals(IdEvaluacion)).FirstOrDefault();
            }
        }
        public void EditarEvaluacion(PEEDEvaluacion evaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                db.Update(evaluacion);
            }
        }
        //Registrador - Ingreso de Resultados
        public List<PEEDEvaluacion> ObtenerEvaluacionesParaEvaluado()
        {
            using (var db = DBContext.GetInstance())
            {
                //return db.Query<PEEDEvaluacion>()//(x=> x.Panels, "select u.*, c.* from Users u inner join Cars c on u.UserId = c.UserId order by u.UserId")
                //       .Include(x => x.EstablecimientoEvaluado)
                //       .Include(x => x.EstablecimientoEvaluador)
                //       .Include(x => x.Enfermedad)
                //       //.IncludeMany(x=> x.Panels)
                //       .Where(x => x.Estado == (int)EstadoEvaluacion.Registrado)
                //       .ToList();
                var resultados = db.Query<PEEDEvaluacion>
                    ()
                       //("select e.*, p.* from PEEDEvaluacion e inner join PEEDPanel p on e.IdEvaluacion = p.IdEvaluacion where e.Estado = @0", (int)EstadoEvaluacion.Registrado)
                       .Include(x => x.EstablecimientoEvaluado)
                       .Include(x => x.EstablecimientoEvaluador)
                       .Include(x => x.Enfermedad)
                       //.IncludeMany(x=> x.Panels)
                       .Where(x => x.Estado >= (int)EstadoEvaluacion.Registrado)
                       .ToList();

                foreach (var item in resultados)
                {
                    item.Paneles = db.Query<PEEDPanel>().Where(x => x.IdEvaluacion == item.IdEvaluacion).ToList();
                }

                //var resultados = db.FetchOneToMany<PEEDEvaluacion>(x => x.Paneles,
                //    "select e.*, p.* from PEEDEvaluacion e inner join PEEDPanel p on e.IdEvaluacion = p.IdEvaluacion where e.Estado = @0", (int)EstadoEvaluacion.Registrado);

                ////resultados.ForEach(x =>
                ////{
                ////    x.EstablecimientoEvaluador = new Establecimiento();
                ////    x.EstablecimientoEvaluador = db.SingleById<Establecimiento>(x.IdLaboratorioEvaluador);
                ////    x.EstablecimientoEvaluado = new Establecimiento();
                ////    x.EstablecimientoEvaluado = db.SingleById<Establecimiento>(x.IdLaboratorioEvaluado);
                ////    x.Enfermedad = new Enfermedad();
                ////    x.Enfermedad = db.SingleById<Enfermedad>(x.IdEnfermedad);
                ////});

                return resultados;
            }
        }
        public void FinalizarEvaluacionEvaluado(int idEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDEvaluacion>(idEvaluacion);
                item.Estado = (int)EstadoEvaluacion.Finalizado;
                db.Update(item, x => new { x.Estado });
            }
        }
        #endregion

        #region Panel
        public void AgregarPanel(PEEDPanel panel)
        {
            using (var db = DBContext.GetInstance())
            {
                panel.FechaRegistro = DateTime.Now;
                panel.Estado = 1;
                db.Insert(panel);
                List<PEEDMaterial> materiales = new List<PEEDMaterial>();
                for (int i = 1; i < 21; i++)
                {
                    materiales.Add(new PEEDMaterial
                    {
                        IdPanel = panel.IdPanel,
                        NroCodigo = $"P-I-{i:00}",
                        FechaRegistro = panel.FechaRegistro,
                        UsuarioRegistro = panel.UsuarioRegistro,
                        Orden = i
                    });
                }

                db.InsertBatch(materiales);
            }
        }
        public List<PEEDPanel> ObtenerPaneles(int idEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanel>().Include(x => x.Evaluacion).Where(x => x.IdEvaluacion == idEvaluacion).ToList();
            }
        }
        public List<PEEDPanel> ObtenerPaneles(int idEvaluacion, string filtro)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanel>().Include(x => x.Evaluacion).Where(x => x.IdEvaluacion == idEvaluacion && x.NroCodigo.ToLower().Contains(filtro.ToLower())).ToList();
            }
        }
        public string ObtenerNroCodigoPanel(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDPanel>(idPanel).NroCodigo;
            }
        }
        public PEEDPanel ObtenerPanelPorId(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDPanel>(idPanel);
            }
        }
        #endregion

        #region Material
        public void AgregarMaterial(PEED.PEEDMaterial material)
        {
            using (var db = DBContext.GetInstance())
            {
                material.FechaRegistro = DateTime.Now;
                material.Estado = 1;
                db.Insert(material);
            }
        }
        public bool ExisteMaterialPorNroCodigo(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                var result = db.Single<PEEDMaterial>(" where idPanel = @0 and nroCodigo = @1", idPanel, nroCodigo);
                return result != null;
            }
        }
        public List<PEEDMaterial> ObtenerMateriales(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterial>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterial> ObtenerMateriales(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterial>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public void EditarMaterial(PEEDMaterial material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterial>(material.IdMaterial);
                dbmaterial.EspecieF = material.EspecieF;
                dbmaterial.EspecieV = material.EspecieV;
                dbmaterial.EspecieNegativo = material.EspecieNegativo;
                dbmaterial.EstadioFA = material.EstadioFA;
                dbmaterial.EstadioFS = material.EstadioFS;
                dbmaterial.EstadioVA = material.EstadioVA;
                dbmaterial.EstadioVS = material.EstadioVS;
                dbmaterial.DensidadFA = material.DensidadFA;
                dbmaterial.DensidadVA = material.DensidadVA;

                db.Update(dbmaterial);
            }
        }
        public PEEDMaterial ObtenerMaterialPorId(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDMaterial>(idMaterial);
            }
        }
        public PEEDMaterial ObtenerSiguienteMaterialPorIdAnterior(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterial>(idMaterial);
                int nuevoOrden = ultimoMaterial.Orden == 20 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterial>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }
        //true: si existen materiales pendientes de ingresar resultados - Usuario Evaluador
        public bool VerificarIngresoResultados(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDMaterial>(" where idPanel = @0 and EspecieF = 0 and EspecieV = 0 and EspecieNegativo = 0", idPanel);
                return materiales.Any();
            }
        }
        //true: si existen materiales pendientes de ingresar resultados - UsuarioEvaluado
        public bool VerificarIngresoResultadosEvaluado(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDMaterial>(" where idPanel = @0 and EspecieFEvaluado = 0 and EspecieVEvaluado = 0 and EspecieNegativoEvaluado = 0", idPanel);
                return materiales.Any();
            }
        }

        //EVALUADO
        public void EditarMaterialEvaluado(PEEDMaterial material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterial>(material.IdMaterial);
                dbmaterial.EspecieFEvaluado = material.EspecieFEvaluado;
                dbmaterial.EspecieVEvaluado = material.EspecieVEvaluado;
                dbmaterial.EspecieNegativoEvaluado = material.EspecieNegativoEvaluado;
                dbmaterial.EstadioFAEvaluado = material.EstadioFAEvaluado;
                dbmaterial.EstadioFSEvaluado = material.EstadioFSEvaluado;
                dbmaterial.EstadioVAEvaluado = material.EstadioVAEvaluado;
                dbmaterial.EstadioVSEvaluado = material.EstadioVSEvaluado;
                dbmaterial.DensidadFAEvaluado = material.DensidadFAEvaluado;
                dbmaterial.DensidadVAEvaluado = material.DensidadVAEvaluado;

                db.Update(dbmaterial);
            }
        }
        #endregion

        public VM.PEEDConcordancia ObtenerResultadosDePanel(int idPanel)
        {
            var materiales = new List<PEEDMaterial>();
            var resultados = new List<VM.PEEDResultados>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            using (var db = DBContext.GetInstance())
            {
                var panel = db.SingleById<PEEDPanel>(idPanel);
                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Include(x => x.EstablecimientoEvaluado)
                        .Where(x => x.IdEvaluacion.Equals(panel.IdEvaluacion)).FirstOrDefault();

                labEvaluado = evaluacion.EstablecimientoEvaluado.Nombre;
                labEvaluadoCodigo = evaluacion.EstablecimientoEvaluado.CodigoUnico;
                materiales = db.Fetch<PEEDMaterial>(" where idPanel = @0", panel.IdPanel);
            }

            materiales.ForEach(material =>
            {
                var item = new VM.PEEDResultados
                {
                    ResultadoMatch = material.EspecieNegativo ? (material.EspecieF == material.EspecieFEvaluado && material.EspecieV == material.EspecieVEvaluado ? "NN" : "PN") : (material.EspecieF == material.EspecieFEvaluado && material.EspecieV == material.EspecieVEvaluado ? "PP" : (!material.EspecieNegativo && !material.EspecieNegativoEvaluado ? "PP" : "NP")),
                    CEtVA = material.EstadioVA && material.EstadioVAEvaluado ? "PP" : (material.EstadioVAEvaluado ? "NP" : (material.EstadioVA ? "PN" : "NN")),
                    CEtVS = material.EstadioVS && material.EstadioVSEvaluado ? "PP" : (material.EstadioVSEvaluado ? "NP" : (material.EstadioVS ? "PN" : "NN")),
                    CEtFA = material.EstadioFA && material.EstadioFAEvaluado ? "PP" : (material.EstadioFAEvaluado ? "NP" : (material.EstadioFA ? "PN" : "NN")),
                    CEtFS = material.EstadioFS && material.EstadioFSEvaluado ? "PP" : (material.EstadioFSEvaluado ? "NP" : (material.EstadioFS ? "PN" : "NN")),
                    EspeciePV = material.EstadioVA || material.EstadioVS ? (material.EstadioVAEvaluado || material.EstadioVSEvaluado ? "PP" : "PN") : (material.EstadioVAEvaluado || material.EstadioVSEvaluado ? "NP" : "NN"),
                    EspeciePF = material.EstadioFA || material.EstadioFS ? (material.EstadioFAEvaluado || material.EstadioFSEvaluado ? "PP" : "PN") : (material.EstadioFAEvaluado || material.EstadioFSEvaluado ? "NP" : "NN")
                };

                if (item.ResultadoMatch == "PP")
                {
                    if (material.DensidadVA == 0)
                    {
                        item.DensidadPV = material.DensidadVAEvaluado == 0 ? 0.5m : 0;
                    }
                    else
                    {
                        if (material.DensidadVA >= 1 && material.DensidadVA <= 50)
                        {
                            item.DensidadPV = material.DensidadVAEvaluado >= 1 && material.DensidadVAEvaluado <= 75 ? 0.5m : 0;
                        }
                        else
                        {
                            item.DensidadPV = material.DensidadVAEvaluado <= (material.DensidadVA * 1.25) && material.DensidadVAEvaluado >= material.DensidadVA * 0.75 ? 0.5m : 0;
                        }
                    }

                    if (material.DensidadFA == 0)
                    {
                        item.DensidadPF = material.DensidadFAEvaluado == 0 ? 0.5m : 0;
                    }
                    else
                    {
                        if (material.DensidadFA >= 1 && material.DensidadFA <= 50)
                        {
                            item.DensidadPF = material.DensidadFAEvaluado >= 1 && material.DensidadFAEvaluado <= 75 ? 0.5m : 0;
                        }
                        else
                        {
                            item.DensidadPF = material.DensidadFAEvaluado <= (material.DensidadFA * 1.25) && material.DensidadFAEvaluado >= material.DensidadFA * 0.75 ? 0.5m : 0;
                        }
                    }
                }

                resultados.Add(item);
            });

            //Concordancia
            VM.PEEDConcordancia concordancia = new VM.PEEDConcordancia();
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.Resultado = resultados.Sum(x => x.ResultadoValor ? 1 : 0) / 20;
            concordancia.Estadio = resultados.Sum(x => x.CEtValor.HasValue ? x.CEtValor.Value : 0) / (20 - materiales.Count(x => x.EspecieNegativoEvaluado));
            concordancia.Especie = resultados.Sum(x => x.EspecieValor.HasValue ? x.EspecieValor.Value : 0) / (20 - materiales.Count(x => x.EspecieNegativoEvaluado));
            concordancia.Densidad = resultados.Sum(x => x.DensidadValor.HasValue ? x.DensidadValor.Value : 0) / (20 - materiales.Count(x => x.EspecieNegativoEvaluado));
            //

            //
            decimal resultadoNN = resultados.Count(x => x.ResultadoMatch == "NN");
            decimal resultadoNP = resultados.Count(x => x.ResultadoMatch == "NP");
            decimal resultadoPN = resultados.Count(x => x.ResultadoMatch == "PN");
            decimal resultadoPP = resultados.Count(x => x.ResultadoMatch == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumNNNPH = resultadoNN + resultadoNP;
            decimal resultadoSumPNPPH = resultadoPN + resultadoPP;

            ////Sumatorias Verticales
            decimal resultadoSumNNNPV = resultadoNN + resultadoNP;
            decimal resultadoSumPNPPV = resultadoPN + resultadoPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPNPPD = resultadoNN + resultadoPP;

            decimal p0 = (resultadoNN + resultadoPP) / resultadoSumPNPPD;
            decimal p1 = ((resultadoSumNNNPH / resultadoSumPNPPD) * (resultadoSumNNNPV / resultadoSumPNPPD)) + ((resultadoSumPNPPH / resultadoSumPNPPD) * (resultadoSumPNPPV / resultadoSumPNPPD));

            concordancia.ResultadoVPN = resultadoNN / (resultadoNN + resultadoNP);
            concordancia.ResultadoVPP = resultadoPN / (resultadoPN + resultadoPP);
            concordancia.ResultadoKappa = (p0 - p1) / (1 - p1);

            //Concordancia P.Vivax
            decimal resultadoPVNN = resultados.Count(x => x.EspeciePV == "NN");
            decimal resultadoPVNP = resultados.Count(x => x.EspeciePV == "NP");
            decimal resultadoPVPN = resultados.Count(x => x.EspeciePV == "PN");
            decimal resultadoPVPP = resultados.Count(x => x.EspeciePV == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPVNNNPH = resultadoPVNN + resultadoPVNP;
            decimal resultadoSumPVPNPPH = resultadoPVPN + resultadoPVPP;

            ////Sumatorias Verticales
            decimal resultadoSumPVNNNPV = resultadoPVNN + resultadoPVNP;
            decimal resultadoSumPVPNPPV = resultadoPVPN + resultadoPVPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPVPNPPD = resultadoPVNN + resultadoPVPP;

            decimal pPV0 = (resultadoPVNN + resultadoPVPP) / resultadoSumPVPNPPD;
            decimal pPV1 = (resultadoSumPVNNNPH / resultadoSumPVPNPPD) * (resultadoSumPVNNNPV / resultadoSumPVPNPPD) + (resultadoSumPVPNPPH / resultadoSumPVPNPPD) * (resultadoSumPVPNPPV / resultadoSumPVPNPPD);

            concordancia.PVVPN = resultadoPVNN / (resultadoPVNN + resultadoPVNP);
            concordancia.PVVPP = resultadoPVPN / (resultadoPVPN + resultadoPVPP);
            concordancia.PVKappa = (pPV0 - pPV1) / (1 - pPV1);

            //Concordancia P.Falciparum
            decimal resultadoPFNN = resultados.Count(x => x.EspeciePF == "NN");
            decimal resultadoPFNP = resultados.Count(x => x.EspeciePF == "NP");
            decimal resultadoPFPN = resultados.Count(x => x.EspeciePF == "PN");
            decimal resultadoPFPP = resultados.Count(x => x.EspeciePF == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPFNNNPH = resultadoPFNN + resultadoPFNP;
            decimal resultadoSumPFPNPPH = resultadoPFPN + resultadoPFPP;

            ////Sumatorias Verticales
            decimal resultadoSumPFNNNPV = resultadoPFNN + resultadoPFNP;
            decimal resultadoSumPFPNPPV = resultadoPFPN + resultadoPFPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPFPNPPD = resultadoPFNN + resultadoPFPP;

            decimal pPF0 = (resultadoPFNN + resultadoPFPP) / resultadoSumPFPNPPD;
            decimal pPF1 = (resultadoSumPFNNNPH / resultadoSumPFPNPPD) * (resultadoSumPFNNNPV / resultadoSumPFPNPPD) + (resultadoSumPFPNPPH / resultadoSumPFPNPPD) * (resultadoSumPFPNPPV / resultadoSumPFPNPPD);

            concordancia.PFVPN = resultadoPFNN / (resultadoPFNN + resultadoPFNP);
            concordancia.PFVPP = resultadoPFPN / (resultadoPFPN + resultadoPFPP);
            concordancia.PFKappa = (pPF0 - pPF1) / (1 - pPF1);

            //////////////////////////////Estadio

            // Vivax Asexuado
            decimal vaNN = resultados.Count(x => x.CEtVA == "NN");
            decimal vaNP = resultados.Count(x => x.CEtVA == "NP");
            decimal vaPN = resultados.Count(x => x.CEtVA == "PN");
            decimal vaPP = resultados.Count(x => x.CEtVA == "PP");

            concordancia.EstadioVAsexualVPN = vaNN / (vaNN + vaNP);
            concordancia.EstadioVAsexualVPP = vaPN / (vaPN + vaPP);

            ////Sumatoria Diagonal
            decimal vaSumDiagonal = vaNN + vaNP + vaPN + vaPP;

            decimal p0EVA = (vaNN + vaPP) / vaSumDiagonal;
            decimal p1EVA = ((vaNN + vaNP) / vaSumDiagonal) * ((vaNN + vaNP) / vaSumDiagonal) + ((vaPN + vaPP) / vaSumDiagonal) * ((vaNN + vaPP) / vaSumDiagonal);

            concordancia.EstadioKVAsexual = (p0EVA - p1EVA) / (1 - p1EVA);

            // Vivax Sexuado
            decimal vsNN = resultados.Count(x => x.CEtVS == "NN");
            decimal vsNP = resultados.Count(x => x.CEtVS == "NP");
            decimal vsPN = resultados.Count(x => x.CEtVS == "PN");
            decimal vsPP = resultados.Count(x => x.CEtVS == "PP");

            concordancia.EstadioVSexualVPN = vsNN / (vsNN + vsNP);
            concordancia.EstadioVSexualVPP = vsPN / (vsPN + vsPP);

            ////Sumatoria Diagonal
            decimal vsSumDiagonal = vsNN + vsNP + vsPN + vsPP;

            decimal p0EVS = (vsNN + vsPP) / vsSumDiagonal;
            decimal p1EVS = ((vsNN + vsNP) / vsSumDiagonal) * ((vsNN + vsNP) / vsSumDiagonal) + ((vsPN + vsPP) / vsSumDiagonal) * ((vsNN + vsPP) / vsSumDiagonal);

            concordancia.EstadioKVSexual = (p0EVS - p1EVS) / (1 - p1EVS);

            // Falciparum Asexuado
            decimal faNN = resultados.Count(x => x.CEtFA == "NN");
            decimal faNP = resultados.Count(x => x.CEtFA == "NP");
            decimal faPN = resultados.Count(x => x.CEtFA == "PN");
            decimal faPP = resultados.Count(x => x.CEtFA == "PP");

            concordancia.EstadioFAsexualVPN = faNN / (faNN + faNP);
            concordancia.EstadioFAsexualVPP = faPN / (faPN + faPP);

            ////Sumatoria Diagonal
            decimal faSumDiagonal = faNN + faNP + faPN + faPP;

            decimal p0EFA = (faNN + faPP) / faSumDiagonal;
            decimal p1EFA = ((faNN + faNP) / faSumDiagonal) * ((faNN + faNP) / faSumDiagonal) + ((faPN + faPP) / faSumDiagonal) * ((faNN + faPP) / faSumDiagonal);

            concordancia.EstadioKFAsexual = (p0EFA - p1EFA) / (1 - p1EFA);

            // Falciparum Sexuado
            decimal fsNN = resultados.Count(x => x.CEtFS == "NN");
            decimal fsNP = resultados.Count(x => x.CEtFS == "NP");
            decimal fsPN = resultados.Count(x => x.CEtFS == "PN");
            decimal fsPP = resultados.Count(x => x.CEtFS == "PP");

            concordancia.EstadioFSexualVPN = fsNN / (fsNN + fsNP);
            concordancia.EstadioFSexualVPP = fsPN / (fsPN + fsPP);

            ////Sumatoria Diagonal
            decimal fsSumDiagonal = fsNN + fsNP + fsPN + fsPP;

            decimal p0EFS = (fsNN + fsPP) / fsSumDiagonal;
            decimal p1EFS = ((fsNN + fsNP) / fsSumDiagonal) * ((fsNN + fsNP) / fsSumDiagonal) + ((fsPN + fsPP) / fsSumDiagonal) * ((fsNN + fsPP) / fsSumDiagonal);

            concordancia.EstadioKFSexual = (p0EFS - p1EFS) / (1 - p1EFS);

            return concordancia;
        }
    }
}
