//using Core.DAL;
using Core.Dominio.Interfaces;
using Core.Modelo;
using Core.Persistencia;
using NPoco;
using System;
using System.Collections.Generic;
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
        public List<PEEDEvaluacion> ObtenerEvaluacionesFinalizadas()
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
                       .Where(x => x.Estado == (int)EstadoEvaluacion.Registrado)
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
                        UsuarioRegistro = panel.UsuarioRegistro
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
    }
}
