using DataLayer.Encuesta;
using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLayer.Encuesta
{
    public class EncuestaBl
    {
        public List<EvaluacionCategoriaPregunta> GetListaCategoriaPregunta(int IdUsuarioResponsable)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaCategoriaPregunta(IdUsuarioResponsable);
            }
        }

        public List<Laboratorio> GetListaLaboratorioReferencial()
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaLaboratorioReferencial();
            }
        }

        public int InsertEncuestaEvaluacion(Evaluacion evalua)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                encuestaDal.BeginTransaction(System.Data.IsolationLevel.ReadCommitted);
                try
                { 
                    evalua.Puntaje = evalua.respuestas.Where(x=>x.Obligatorio == "True").Sum(x => x.ValorRespuesta); //evalua.respuestas.Sum(x => x.ValorRespuesta);
                    evalua.IdEvaluacion = encuestaDal.InsertEncuestaEvaluacion(evalua);
                    if (evalua.IdEvaluacion > 0)
                    {
                        InsertEncuestaEvaluacionRespuesta(evalua);
                    }
                    encuestaDal.Commit();
                }
                catch(Exception ex)
                {
                    encuestaDal.Rollback();
                    throw ex;
                }
                finally
                {
                    encuestaDal.Dispose();
                } 
            }
            return evalua.IdEvaluacion;

        }

        public void InsertEncuestaEvaluacionRespuesta(Evaluacion evalua)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                for (int i = 0; i < evalua.respuestas.Count; i++)
                {
                    encuestaDal.InsertEncuestaEvaluacionRespuesta(evalua.IdEvaluacion, evalua.respuestas[i], evalua.IdUsuarioRegistro);
                }
            }
        }

        public List<Evaluacion> GetListaEvaluaciones(DateTime fechaDesde, DateTime fechaHasta)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaEvaluaciones(fechaDesde,fechaHasta);
            }
        }

        public int SolicitarEdicion(int IdEvaluacion, int IdUsuario)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.SolicitarEdicion(IdEvaluacion, IdUsuario);
            }
        }

        public Evaluacion GetEvaluacionPorId(int IdEvaluacion)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetEvaluacionPorId(IdEvaluacion);
            }
        }

        //public Evaluacion GetEvaluacionPorEditar(int idUsuario)
        //{
        //    using (var encuestaDal = new EncuestaDal())
        //    {
        //        return encuestaDal.GetEvaluacionPorEditar(idUsuario);
        //    }
        //}

        public int UpdateEncuestaEvaluacion(Evaluacion evalua)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                //encuestaDal.BeginTransaction(System.Data.IsolationLevel.ReadCommitted);
                try
                {
                    //evalua.Puntaje = evalua.respuestas.Sum(x => x.ValorRespuesta);
                    //evalua.IdEvaluacion = encuestaDal.UpdateEncuestaEvaluacion(evalua);
                    if (evalua.IdEvaluacion > 0 && evalua.respuestas.Count > 0)
                    {
                        UpdateEvaluacionRespuesta(evalua);
                    }
                    //encuestaDal.Commit();
                }
                catch (Exception ex)
                {
                    //encuestaDal.Rollback();
                    throw ex;
                }
                finally
                {
                    encuestaDal.Dispose();
                }
            }
            return evalua.IdEvaluacion;

        }

        public void UpdateEvaluacionRespuesta(Evaluacion evalua)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                for (int i = 0; i < evalua.respuestas.Count; i++)
                {
                    encuestaDal.UpdateEvaluacionRespuesta(evalua.IdEvaluacion, evalua.respuestas[i]);
                }
            }
        }

        public List<Programacion> ListaProgramacion(DateTime fechaDesde, DateTime fechaHasta)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.ListaProgramacion(fechaDesde,fechaHasta);
            }
        }

        public int InsertEncuestaProgramacion(Programacion prg)
        {
            int result = 0;
            using (var encuestaDal = new EncuestaDal())
            {
                try
                {
                    result = encuestaDal.InsertEncuestaProgramacion(prg);
                }
                catch(Exception ex)
                {
                    throw ex;
                }
            }
            return result;
        }

        public List<Usuario> GetListaUsuariosEncuesta(string texto)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaUsuariosEncuesta(texto);
            }
        }

        public int InsertEncuestaProgramacionUsuario(ProgramacionUsuario prgUser)
        {
            int result = 0;
            using (var encuestaDal = new EncuestaDal())
            {
                try
                {
                    result = encuestaDal.InsertEncuestaProgramacionUsuario(prgUser);
                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
            return result;
        }

        public List<ProgramacionUsuario> ListaProgramacionUsuario(int IdProgramacion)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.ListaProgramacionUsuario(IdProgramacion);
            }
        }

        public List<ProgramacionPregunta> GetListaitemPreguntaPorUsuario(int IdProgramacion, int IdUsuarioResponsable)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaitemPreguntaPorUsuario(IdProgramacion, IdUsuarioResponsable);
            }
        }

        public int InactivarProgramacion(int IdProgramacion, int IdUsuarioEdicion)
        {
            int result = 0;
            using (var encuestaDal = new EncuestaDal())
            {
                try
                {
                    encuestaDal.InactivarProgramacion(IdProgramacion, IdUsuarioEdicion);
                    result = 1;
                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
            return result;
        }

        public int EliminarProgramacionUsuario(int IdProgramacion, int IdUsuarioResponsable, int IdUsuarioEdicion)
        {
            int result = 0;
            using (var encuestaDal = new EncuestaDal())
            {
                try
                {
                    encuestaDal.EliminarProgramacionUsuario(IdProgramacion, IdUsuarioResponsable, IdUsuarioEdicion);
                    result = 1;
                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
            return result;
        }

        public void InsertEncuestaProgramacionPregunta(List<ProgramacionPregunta> ProgramacionPregunta, int IdUsuario)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                encuestaDal.BeginTransaction(System.Data.IsolationLevel.ReadCommitted);
                try
                {
                    for (int i = 0; i < ProgramacionPregunta.Count; i++)
                    {
                        ProgramacionPregunta[i].IdUsuarioRegistro = IdUsuario;
                        encuestaDal.InsertEncuestaProgramacionPregunta(ProgramacionPregunta[i]);
                    }
                    
                    encuestaDal.Commit();
                }
                catch (Exception ex)
                {
                    encuestaDal.Rollback();
                    throw ex;
                }
                finally
                {
                    encuestaDal.Dispose();
                }
            }
        }

        public string EstablecimientoPorProgramacion(int IdProgramacion)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.EstablecimientoPorProgramacion(IdProgramacion);
            }
        }

        public bool ValidaTerminoEncuesta(int IdEvaluacion, int tipo)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return (bool)encuestaDal.ValidaTerminoEncuesta(IdEvaluacion,tipo);
            }
           
        }

        public Evaluacion GetListaCategoriaPreguntasPorEvaluacion(int IdEvaluacion)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetListaCategoriaPreguntasPorEvaluacion(IdEvaluacion);
            }
        }

        public void InsertEncuestaTMPEvaluacion(TmpEvaluacion evaluacion)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                encuestaDal.InsertEncuestaTMPEvaluacion(evaluacion);
            }
        }

        public List<Programacion> ListaCodigoProgramacion(int IdEstablecimiento)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.ListaCodigoProgramacion(IdEstablecimiento);
            }
        }

        public List<EvaluacionGraficoEstadistico> ResumenPorCategoria(DateTime fechaDesde, DateTime fechaHasta, int IdProgramacion,
                                                                      int IdCategoria, string IdSubCagoria, int estado)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.ResumenPorCategoria(fechaDesde,fechaHasta,IdProgramacion,IdCategoria,IdSubCagoria,estado);
            }
        }

        public List<EvaluacionCategoria> ListaGrupoRequisitos(int IdCategoria)
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.ListaGrupoRequisitos(IdCategoria);
            }
        }

        public int GetMaximaCantidadPreguntas()
        {
            using (var encuestaDal = new EncuestaDal())
            {
                return encuestaDal.GetMaximaCantidadPreguntas();
            }
        }
    }
}