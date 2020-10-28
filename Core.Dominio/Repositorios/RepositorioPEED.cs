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
        public List<PEEDPanel> ObtenerPaneles()
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanel>().ToList();
            }
        }
        public List<PEEDPanel> ObtenerPaneles(string filtro)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanel>().Where(x=> x.NroCodigo.ToLower().Contains(filtro.ToLower())).ToList();
            }
        }
        #endregion

        public void AgregarMaterial(PEED.PEEDMaterial material)
        {
            throw new NotImplementedException();
        }
        public List<PEED.PEEDMaterial> ObtenerMateriales()
        {
            throw new NotImplementedException();
        }
    }
}
