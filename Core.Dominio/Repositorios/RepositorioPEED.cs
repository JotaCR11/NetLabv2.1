//using Core.DAL;
using Core.Dominio.Interfaces;
using Core.Modelo;
using Core.Persistencia;
using NPoco;
using System;
using System.Collections.Generic;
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
        #endregion

        #region Panel
        public void AgregarPanel(PEEDPanel panel)
        {
            using (var db = DBContext.GetInstance())
            {
                panel.FechaRegistro = DateTime.Now;
                panel.Estado = 1;
                db.Insert(panel);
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
                return db.Query<PEEDMaterial>().Include(x=> x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterial> ObtenerMateriales(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterial>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        #endregion
    }
}
