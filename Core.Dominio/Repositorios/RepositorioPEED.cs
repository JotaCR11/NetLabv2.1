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
        public List<PEEDEvaluacion> ObtenerEvaluaciones(int idLaboratorioUsuario)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                       .Include(x => x.EstablecimientoEvaluado)
                       .Include(x => x.EstablecimientoEvaluador)
                       .Include(x => x.Enfermedad)
                       .Where(x => x.IdLaboratorioEvaluador == idLaboratorioUsuario)
                       .ToList();
            }
        }
        public List<PEEDEvaluacion> ObtenerEvaluaciones(string filtro, int idLaboratorioUsuario)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                        .Include(x => x.EstablecimientoEvaluado)
                        .Include(x => x.EstablecimientoEvaluador)
                        .Include(x => x.Enfermedad)
                        .Where(x => x.Nombre.ToLower().Contains(filtro.ToLower()) ||
                                    x.IdLaboratorioEvaluador == idLaboratorioUsuario
                        ).ToList();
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
                db.Update(item, x => new { x.Estado});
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
        public List<PEEDEvaluacion> ObtenerEvaluacionesParaEvaluado(int idLaboratorioUsuario)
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
                       .Where(x => x.Estado >= (int)EstadoEvaluacion.Registrado &&
                                   x.IdLaboratorioEvaluado == idLaboratorioUsuario)
                       .ToList();

                foreach (var item in resultados)
                {
                    item.Paneles = db.Query<PEEDPanel>().Where(x=> x.IdEvaluacion == item.IdEvaluacion).ToList();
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
        public void AgregarPanel(PEEDPanel panel, int idLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                panel.FechaRegistro = DateTime.Now;
                panel.Estado = 1;
                db.Insert(panel);

                switch (idLaboratorio)
                {
                    case 977:
                        List<PEEDMaterial> materiales = new List<PEEDMaterial>();
                        //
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
                        break;
                    case 995:
                        List<PEEDMaterialCOVID> materialesCOVID = new List<PEEDMaterialCOVID>();
                        //01.CoV2.1.20
                        //
                        for (int i = 1; i < 11; i++)
                        {
                            materialesCOVID.Add(new PEEDMaterialCOVID
                            {
                                IdPanel = panel.IdPanel,
                                NroCodigo = $"{i:00}.CoV2.1.20",
                                FechaRegistro = panel.FechaRegistro,
                                UsuarioRegistro = panel.UsuarioRegistro,
                                Orden = i
                            });
                        }
                        try
                        {
                            db.InsertBatch(materialesCOVID);

                        }
                        catch (Exception ex )
                        {
                            throw ex;
                        }
                        break;
                    default:
                        break;
                }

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
        public List<PEEDMaterialCOVID> ObtenerMaterialesCOVID(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialCOVID>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialCOVID> ObtenerMaterialesCOVID(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialCOVID>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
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
        public void EditarMaterialCovid(PEEDMaterialCOVID material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialCOVID>(material.idMaterialCovid);
                dbmaterial.Respuesta = material.Respuesta;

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
        public PEEDMaterialCOVID ObtenerMaterialCovidPorId(int idMaterialCovid)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDMaterialCOVID>(idMaterialCovid);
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

        public void ObtenerResultadosDeEvaluacion(int idEvaluacion)
        {
            var materiales = new List<PEEDMaterial>();
            var resultados = new List<Core.Modelo.VMPEED.PEEDResultados>();
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Single<PEEDPanel>(" where idEvaluacion = @0", idEvaluacion);
                materiales = db.Fetch<PEEDMaterial>(" where idPanel = @0", panel.IdPanel);
            }

            materiales.ForEach(material =>
            {
                resultados.Add(new Core.Modelo.VMPEED.PEEDResultados
                {
                    ResultadoMatch = material.EspecieNegativo ? (material.EspecieF == material.EspecieFEvaluado && material.EspecieV == material.EspecieVEvaluado ? "NN":"PN"):(material.EspecieF == material.EspecieFEvaluado && material.EspecieV == material.EspecieVEvaluado ? "PP":(!material.EspecieNegativo && !material.EspecieNegativoEvaluado ? "PP":"NP")),
                    
                });
            });
        }
    }
}
