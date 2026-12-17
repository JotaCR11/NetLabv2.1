//using Core.DAL;
using Core.Dominio.Interfaces;
using Core.Modelo;
using Core.Persistencia;
using ExcelDataReader;
using Newtonsoft.Json;
using NPoco;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using static Core.Comun.Enums;
using static Core.Modelo.PEED;
using static Model.ResultadoWebService;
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
                evaluacion.NombreIngles = String.IsNullOrWhiteSpace(evaluacion.NombreIngles) ? evaluacion.Nombre : evaluacion.NombreIngles;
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
        public List<PEEDEvaluacion> ObtenerEvaluaciones(int idEstablecimientoUsuario)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                       .Include(x => x.EstablecimientoEvaluador)
                       .Include(x => x.Enfermedad)
                       .Where(x => x.IdLaboratorioEvaluador == idEstablecimientoUsuario)
                       .ToList();
            }
        }
        public List<PEEDEvaluacion> ObtenerEvaluaciones(string filtro, int idEstablecimientoUsuario)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                        .Include(x => x.EstablecimientoEvaluador)
                        .Include(x => x.Enfermedad)
                        .Where(x => x.Nombre.ToLower().Contains(filtro.ToLower()) &&
                                    x.IdLaboratorioEvaluador == idEstablecimientoUsuario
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
        public void FinalizarPanel(int idPanel, int idUsuario)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanel>(idPanel);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;
                item.UsuarioFinalizacion = idUsuario;
                item.FechaFinalizacion = DateTime.Now;
                db.Update(item, x => new { x.EstadoEvaluacion, x.UsuarioFinalizacion, x.FechaFinalizacion });
            }
        }
        public PEEDEvaluacion ObtenerEvaluacionPorId(int IdEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEvaluacion>()
                        .Include(x => x.EstablecimientoEvaluador)
                        .Include(x => x.Enfermedad)
                        .Where(x => x.IdEvaluacion.Equals(IdEvaluacion)).FirstOrDefault();
            }
        }
        public void EditarEvaluacion(PEEDEvaluacion evaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                evaluacion.NombreIngles = String.IsNullOrWhiteSpace(evaluacion.NombreIngles) ? evaluacion.Nombre : evaluacion.NombreIngles;
                db.Update(evaluacion);
            }
        }
        //Registrador - Ingreso de Resultados
        public List<PEEDPanelLaboratorio> ObtenerEvaluacionesParaEvaluado(int idEstablecimiento)//, string filtro)
        {
            using (var db = DBContext.GetInstance())
            {
                var paneles = new List<PEEDPanelLaboratorio>();
                ////se agregó este if para que el cambio afecte solo a covid y no tumbarse peed malaria
                //if (filtro == "1")
                //{
                //    paneles = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel)
                //            .Where(x => x.Estado == 1
                //            && x.EstadoEvaluacion == EstadoEvaluacion.Recepcionado
                //            && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado
                //            && x.IdLaboratorioEvaluado == idEstablecimiento).ToList();
                //}
                //else
                //{
                var listaEstablecimiento = new List<EstablecimientoAgrupado>();
                listaEstablecimiento = db.Query<EstablecimientoAgrupado>().Where(x => x.idEstablecimiento == idEstablecimiento).ToList();

                //paneles = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel)
                //        .Where(x => x.Estado == 1
                //        && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado
                //        && x.IdLaboratorioEvaluado == idEstablecimiento).ToList();

                paneles = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel)
                        .Where(x => x.Estado == 1
                        && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado
                        && listaEstablecimiento.Select(s => s.idEstablecimientoAgrupado).Contains(x.IdLaboratorioEvaluado)).ToList();
                //}

                paneles.ForEach(panelLab =>
                {
                    panelLab.Panel.Evaluacion = db.Query<PEEDEvaluacion>().Include(x => x.EstablecimientoEvaluador).Include(x => x.Enfermedad).Where(x => x.IdEvaluacion == panelLab.Panel.IdEvaluacion).First();
                });


                var ev = db.SingleById<PEEDEvaluacion>(idEstablecimiento);
                ev.EstablecimientoEvaluador = db.SingleOrDefaultById<Establecimiento>(ev.IdLaboratorioEvaluador);


                return paneles;
            }
        }
        public void FinalizarPanelEvaluado(int IdPanelLaboratorio, int usuarioFinalizacion, VMPEED.PEEDCOVIDOtrosDatos otrosdatos, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = fecharecepcionpanel ?? DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                item.Plataforma = !string.IsNullOrWhiteSpace(otrosdatos.plataformavalue) ? Convert.ToInt32(otrosdatos.plataformavalue) : 0;
                item.PSemiAutomatica = !string.IsNullOrWhiteSpace(otrosdatos.psavalue) ? Convert.ToInt32(otrosdatos.psavalue) : 0;
                item.KitExtraccion = !string.IsNullOrWhiteSpace(otrosdatos.kitextractorvalue) ? Convert.ToInt32(otrosdatos.kitextractorvalue) : 0;
                item.KitAmplificador = !string.IsNullOrWhiteSpace(otrosdatos.kitamplificadorvalue) ? Convert.ToInt32(otrosdatos.kitamplificadorvalue) : 0;
                item.Analista = analista;
                item.ResponsableLabDiagnostico = resp1;
                item.ResponsableLabReferenciaRegional = resp2;
                item.OtrosEquipo = otrosdatos.optequipootros;
                item.OtrosExtractor = otrosdatos.optsemiautoeotros;
                item.OtrosTermociclador = otrosdatos.optsemiautototros;
                item.OtrosKitExtraccion = otrosdatos.optextraccionotros;
                item.OtrosKitAmplificacion = otrosdatos.optamplificacionotros;
                item.Concordancia = ObtenerPorcentajeConcordancia(IdPanelLaboratorio);
                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Plataforma, x.PSemiAutomatica, x.KitExtraccion, x.KitAmplificador, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia, x.OtrosEquipo, x.OtrosExtractor, x.OtrosKitAmplificacion, x.OtrosKitExtraccion, x.OtrosTermociclador });
            }
        }
        #endregion

        #region Panel
        //Solo se crea un registro en tabla PEEDPanel que servirá para crear las referencias
        public void AgregarPanel(PEEDPanel panel, int idEstablecimientoUsuario, int version)
        {
            using (var db = DBContext.GetInstance())
            {
                panel.FechaRegistro = DateTime.Now;
                panel.Estado = 1;
                panel.EstadoEvaluacion = idEstablecimientoUsuario == 23893 ? EstadoEvaluacion.Finalizado : EstadoEvaluacion.Registrado;
                panel.Version = version;
                panel.RutaArchivo = panel.RutaArchivo;

                db.Insert(panel);

                switch (idEstablecimientoUsuario)
                {
                    case 995:
                    case 23928:
                        List<PEEDMaterialCovid> materialesCOVID = new List<PEEDMaterialCovid>();
                        //01.CoV2.1.20
                        //
                        for (int i = 1; i < 11; i++)
                        {
                            materialesCOVID.Add(new PEEDMaterialCovid
                            {
                                IdPanel = panel.IdPanel,
                                NroCodigo = $"{i:00}.CoV2.RG1.21",
                                FechaRegistro = panel.FechaRegistro,
                                UsuarioRegistro = panel.UsuarioRegistro,
                                Orden = i
                            });
                        }
                        try
                        {
                            db.InsertBatch(materialesCOVID);
                        }
                        catch (Exception ex)
                        {
                            throw ex;
                        }
                        break;
                    case 997:
                    case 977:
                    case 23817:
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
                    case 23893:
                        List<PEEDMaterialBioquimica> materialesBioquimica = new List<PEEDMaterialBioquimica>();
                        var ListaAnalito = db.Query<PEEDAnalito>().Where(x => x.activo == 1).OrderBy(b => b.idAnalito).ToList();
                        //
                        foreach (var item in ListaAnalito)
                        {
                            materialesBioquimica.Add(new PEEDMaterialBioquimica
                            {
                                IdPanel = panel.IdPanel,
                                NroCodigo = $"{item.idAnalito:00}",
                                FechaRegistro = panel.FechaRegistro,
                                UsuarioRegistro = panel.UsuarioRegistro,
                                Orden = item.idAnalito,
                                idAnalito = item.idAnalito
                            });
                        }
                        try
                        {
                            db.InsertBatch(materialesBioquimica);
                        }
                        catch (Exception ex)
                        {
                            throw ex;
                        }
                        break;
                    case 24129://QA 24092:
                        List<PEEDMaterialRam> material = new List<PEEDMaterialRam>();
                        //
                        int r = 1;
                        for (int i = 19; i <= 23; i++)//revisar para que sea autoamtico
                        {
                            material.Add(new PEEDMaterialRam
                            {
                                IdPanel = panel.IdPanel,
                                NroCodigo = $"PEED-BACLI-{i:00}",
                                FechaRegistro = panel.FechaRegistro,
                                UsuarioRegistro = panel.UsuarioRegistro,
                                Orden = r,
                                Antibiotico = AntibioticoInicial(db),
                                mecanismoResistencia = MecanismoInicial(db)
                            });
                            r++;
                        }
                        db.InsertBatch(material);
                        break;
                    case 24020:
                        if (panel.tipoPeed == 8)
                        {
                            List<PEEDMaterialGenexpertRif> materialesGenexpertRif = new List<PEEDMaterialGenexpertRif>();
                            //
                            for (int i = 1; i < 6; i++)
                            {
                                materialesGenexpertRif.Add(new PEEDMaterialGenexpertRif
                                {
                                    IdPanel = panel.IdPanel,
                                    NroCodigo = $"PEED-GRIF-{i:00}",
                                    FechaRegistro = panel.FechaRegistro,
                                    UsuarioRegistro = panel.UsuarioRegistro,
                                    Orden = i
                                });
                            }
                            db.InsertBatch(materialesGenexpertRif);
                        }
                        else if (panel.tipoPeed == 9)
                        {
                            List<PEEDMaterialGenexpertXDR> materialesGenexpertXDR = new List<PEEDMaterialGenexpertXDR>();
                            //
                            for (int i = 1; i < 6; i++)
                            {
                                materialesGenexpertXDR.Add(new PEEDMaterialGenexpertXDR
                                {
                                    IdPanel = panel.IdPanel,
                                    NroCodigo = $"PEED-GXDR-{i:00}",
                                    FechaRegistro = panel.FechaRegistro,
                                    UsuarioRegistro = panel.UsuarioRegistro,
                                    Orden = i
                                });
                            }
                            db.InsertBatch(materialesGenexpertXDR);
                        }
                        else
                        {
                            List<PEEDMaterialBaciloscopia> materialesBk = new List<PEEDMaterialBaciloscopia>();
                            //
                            for (int i = 1; i < 11; i++)
                            {
                                materialesBk.Add(new PEEDMaterialBaciloscopia
                                {
                                    IdPanel = panel.IdPanel,
                                    NroCodigo = $"PEED-BK-{i:00}",
                                    FechaRegistro = panel.FechaRegistro,
                                    UsuarioRegistro = panel.UsuarioRegistro,
                                    Orden = i
                                });
                            }
                            db.InsertBatch(materialesBk);
                        }
                        break;
                    case 123:
                        List<PEEDMaterialLeptospirosis> materialesLeptospirosis = new List<PEEDMaterialLeptospirosis>();
                        //
                        for (int i = 1; i < 6; i++)
                        {
                            materialesLeptospirosis.Add(new PEEDMaterialLeptospirosis
                            {
                                IdPanel = panel.IdPanel,
                                NroCodigo = $"PEED-BK-{i:00}",
                                FechaRegistro = panel.FechaRegistro,
                                UsuarioRegistro = panel.UsuarioRegistro,
                                Orden = i
                            });
                        }
                        db.InsertBatch(materialesLeptospirosis);
                        break;
                    case 24022:
                        List<PEEDMaterialDengue> materialesDengue = new List<PEEDMaterialDengue>();
                        //
                        for (int i = 1; i < 6; i++)
                        {
                            materialesDengue.Add(new PEEDMaterialDengue
                            {
                                IdPanel = panel.IdPanel,
                                NroCodigo = $"PEED-DN-{i:00}",
                                //REVISAR: DEBE AGREGAR ESTOS CAMPOS COMENTADOS
                                //FechaRegistro = panel.FechaRegistro,
                                //UsuarioRegistro = panel.UsuarioRegistro,
                                Orden = i
                            });
                        }
                        db.InsertBatch(materialesDengue);
                        break;
                    case 24021:
                        if (panel.tipoPeed == 10)
                        {
                            List<PEEDMaterialCargaViralVih> materialCargaViral = new List<PEEDMaterialCargaViralVih>();
                            for (int i = 1; i < 6; i++)
                            {
                                materialCargaViral.Add(new PEEDMaterialCargaViralVih
                                {
                                    IdPanel = panel.IdPanel,
                                    NroCodigo = $"PEED-CV-VIH-{i:00}",
                                    FechaRegistro = panel.FechaRegistro,
                                    UsuarioRegistro = panel.UsuarioRegistro,
                                    Orden = i
                                });
                            }
                            db.InsertBatch(materialCargaViral);
                        }
                        break;
                    default:
                        break;
                }

            }
        }

        public bool VerificarPanel(int ordenamiento, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                var paneles = db.Query<PEEDPanel>().Where(x => x.Ordenamiento == ordenamiento && x.NroCodigo.ToLower() == nroCodigo.ToLower() && x.Estado == 1);
                return paneles.Any();
            }
        }

        public bool VerificarPanel(int idEvaluacion, int ordenamiento, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                var paneles = db.Query<PEEDPanel>().Where(x => x.IdEvaluacion == idEvaluacion && x.Ordenamiento == ordenamiento && x.NroCodigo.ToLower() == nroCodigo.ToLower() && x.Estado == 1);
                return paneles.Any();
            }
        }

        public string VerificarAsignarPanelLab(int idPanel, string nroCodigo, int laboratorioevaluado, int ordenamiento)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.SingleById<PEEDPanel>(idPanel);
                string resultado = string.Empty;
                var paneles = db.Query<PEEDPanel>().Where(x => x.IdEvaluacion == panel.IdEvaluacion && x.NroCodigo.ToLower().Trim() == nroCodigo.ToLower().Trim() && x.Ordenamiento == ordenamiento).ToList();
                if (paneles.Any())
                {
                    if (paneles.First().EstadoEvaluacion == EstadoEvaluacion.Registrado)
                    {
                        resultado = "El panel con tipo de ordenamiento seleccionado no ha sido finalizado.";
                    }
                    else
                    {
                        var idpanel = paneles.First().IdPanel;
                        var panellab = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanel == idpanel && x.IdLaboratorioEvaluado == laboratorioevaluado && x.Estado == 1);
                        //var panellab = db.Query<PEEDPanelLaboratorio>().Where(x => paneles.Any(y=> y.IdPanel == x.IdPanel) && x.IdLaboratorioEvaluado == laboratorioevaluado && x.Estado == 1);
                        if (panellab.Any()) resultado = "Ya existe un panel asignado a ese laboratorio.";
                    }
                }
                else
                {
                    resultado = "No existe Panel con tipo de ordenamiento seleccionado.";
                }

                return resultado;
            }
        }

        public List<PEEDPanel> ObtenerPaneles(int idEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanel>().Include(x => x.Evaluacion).Where(x => x.IdEvaluacion == idEvaluacion && x.Estado == 1).OrderBy(x => x.NroCodigo).ToList();
                //return db.Query<PEEDPanelLaboratorio>()
                //.Include(x => x.Panel)
                //.Where(x => x.Panel.IdEvaluacion == idEvaluacion).ToList();
            }
        }
        public List<PEEDPanel> ObtenerPaneles(int idEvaluacion, string filtro)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanel>().Include(x => x.Evaluacion).Where(x => x.IdEvaluacion == idEvaluacion && x.Estado == 1 && x.NroCodigo.ToLower().Contains(filtro.ToLower())).OrderBy(x => x.NroCodigo).ToList();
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

        public List<PEEDPanelLaboratorio> ObtenerLaboratoriosEvaluadosPorPanel(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var items = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanel == idPanel && x.Estado == 1).ToList();
                //var establecimientos = items.Select(x => x.LaboratorioEvaluado).ToList();
                //return establecimientos;
                return items;
            }
        }

        public void AsignarLaboratorioAPanel(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    Version = panelLab.Version
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterial> materialesEvaluador = new List<PEEDMaterial>();
                materialesEvaluador = db.Query<PEEDMaterial>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterial> materiales = new List<PEEDPanelLaboratorioMaterial>();
                for (int i = 1; i < 21; i++)
                {
                    materiales.Add(new PEEDPanelLaboratorioMaterial
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterial = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterial : 0,
                        NroCodigo = $"P-I-{i:00}",
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }

                db.InsertBatch(materiales);
            }
        }

        public void EliminarAsignacionPanelLab(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                var panelLab = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1).FirstOrDefault();
                if (panelLab != null)
                {
                    panelLab.Estado = 0;
                    panelLab.FechaEdicion = DateTime.Now;
                    db.Update(panelLab);
                }
            }
        }

        public List<PEEDPanelLaboratorio> ObtenerPanelLaboratorioOPS()
        {
            using (var db = DBContext.GetInstance())
            {
                var items2 = db.Query<PEEDPanelLaboratorio>()
                                .Include(x => x.LaboratorioEvaluado)
                                .Include(x => x.Panel)
                                .Include(x => x.Panel.Evaluacion)
                                .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                .OrderByDescending(x => x.Panel.IdEvaluacion)
                                .OrderByDescending(x => x.IdPanel)
                                .ToList();

                var items = items2.Where(x => x.LaboratorioEvaluado.PEECInternacional).ToList();
                return items;
            }
        }

        public List<PEEDPanelLaboratorio> ObtenerPanelLaboratorioHonduras()
        {
            using (var db = DBContext.GetInstance())
            {
                var items = db.Query<PEEDPanelLaboratorio>()
                                    .Include(x => x.LaboratorioEvaluado)
                                    .Include(x => x.Panel)
                                    .Include(x => x.Panel.Evaluacion)
                                    .Include(x => x.Panel.Evaluacion.EstablecimientoEvaluador)
                                    .Where(x => x.Estado == 1 && x.Panel.Evaluacion.IdLaboratorioEvaluador == 23817 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                    .OrderByDescending(x => x.Panel.IdEvaluacion).OrderByDescending(x => x.IdPanel).ToList();
                return items;
            }
        }
        public List<PEEDPanelLaboratorio> ObtenerTodosPanelLaboratorio(int usuarioLogueado, int idEstablecimientoSeleccionado, int tipopeec, List<Model.UsuarioEESSPEEC> permisos)
        {
            //si es administrador del tipo de peec, va a mostrar todos los laboratorios evaluados por su establecimientoSeleccionado
            //si no es administrador del tipo de peec, SOLO mostrar como laboratorio evaluado = establecimientoSeleccionado
            var admin = permisos.Any(x => x.IdUsuario == usuarioLogueado && x.Peec == tipopeec && x.Administrador);
            var eessAdmin = permisos.Where(x => x.IdUsuario == usuarioLogueado && x.Administrador).Select(x => x.IdEstablecimiento).ToList();

            using (var db = DBContext.GetInstance())
            {
                if (usuarioLogueado == 3725)//ops - solo ver evaluaciones internacionales
                {
                    var items2 = db.Query<PEEDPanelLaboratorio>()
                                .Include(x => x.LaboratorioEvaluado)
                                .Include(x => x.Panel)
                                .Include(x => x.Panel.Evaluacion)
                                .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                .OrderByDescending(x => x.Panel.IdEvaluacion)
                                .OrderByDescending(x => x.IdPanel)
                                .ToList();

                    var items = items2.Where(x => x.LaboratorioEvaluado.PEECInternacional).ToList();
                    //revisar despues
                    //var items = db.Query<PEEDPanelLaboratorio>().Include(x => x.LaboratorioEvaluado).Include(x => x.Panel).Include(x => x.Panel.Evaluacion).Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado && x.LaboratorioEvaluado.PEECInternacional).OrderBy(x => x.Panel.IdEvaluacion).OrderBy(x => x.IdPanel).ToList();
                    return items;
                }
                else if (usuarioLogueado == 3724)
                {
                    var items = db.Query<PEEDPanelLaboratorio>()
                                    .Include(x => x.LaboratorioEvaluado)
                                    .Include(x => x.Panel)
                                    .Include(x => x.Panel.Evaluacion)
                                    .Include(x => x.Panel.Evaluacion.EstablecimientoEvaluador)
                                    .Where(x => x.Estado == 1 && x.Panel.Evaluacion.IdLaboratorioEvaluador == idEstablecimientoSeleccionado && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                    //.OrderByDescending(x => x.IdPanelLaboratorio)
                                    .OrderByDescending(x => x.Panel.IdEvaluacion).OrderByDescending(x => x.IdPanel).ToList();

                    //items.ForEach(item =>
                    //{
                    //    item.LaboratorioEvaluado = db.FirstOrDefault<Establecimiento>("select * from Establecimiento where idEstablecimiento=@0", item.IdLaboratorioEvaluado);
                    //});

                    return items;
                }
                else if (tipopeec == 2)
                {
                    var query2 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 2 && x.Panel.Evaluacion.IdEnfermedad == 1005684))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();

                    return query2;
                }
                else if (tipopeec == 4)//ram
                {
                    var query3 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 4 && x.Panel.Evaluacion.IdEnfermedad == 1005699))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();

                    return query3;
                }
                else if (tipopeec == 5) //Baciloscopia
                {
                    var query5 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 5 && x.Panel.Evaluacion.IdEnfermedad == 1005634))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();

                    return query5;
                }
                else if (tipopeec == 6) //Dengue
                {
                    var query5 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 6 && x.Panel.Evaluacion.IdEnfermedad == 1005634))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();

                    return query5;
                }
                else if (tipopeec == 7) //Leptospirosis
                {
                    var query5 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 7 && x.Panel.Evaluacion.IdEnfermedad == 1005634))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();

                    return query5;
                }
                else if (tipopeec == 8) //GenexpertRif
                {
                    var query5 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 8 && x.Panel.Evaluacion.IdEnfermedad == 1005634))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();

                    return query5;
                }
                else if (tipopeec == 9) //GenexpertXDR
                {
                    var query5 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 9 && x.Panel.Evaluacion.IdEnfermedad == 1005634))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();

                    return query5;
                }
                else if (tipopeec == 10) //Carga Viral VIH
                {
                    var query5 = db.Query<PEEDPanelLaboratorio>()
                                                  .Include(x => x.LaboratorioEvaluado)
                                                  .Include(x => x.Panel)
                                                  .Include(x => x.Panel.Evaluacion)
                                                  .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                  .Where(x => (tipopeec == 10 && x.Panel.Evaluacion.IdEnfermedad == 1005635))
                                                  //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                  .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                  .OrderByDescending(x => x.IdPanel).ToList();
                    return query5;
                }
                else
                {
                    var query = db.Query<PEEDPanelLaboratorio>()
                                                   .Include(x => x.LaboratorioEvaluado)
                                                   .Include(x => x.Panel)
                                                   .Include(x => x.Panel.Evaluacion)
                                                   .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                                   .Where(x => (admin && eessAdmin.Contains(x.Panel.Evaluacion.IdLaboratorioEvaluador)) || (!admin && x.IdLaboratorioEvaluado == idEstablecimientoSeleccionado))
                                                   .Where(x => (tipopeec == 1 && x.Panel.Evaluacion.IdEnfermedad == 1005682) || (tipopeec == 3 && x.Panel.Evaluacion.IdEnfermedad == 1005680))
                                                   //.OrderByDescending(x => x.IdPanelLaboratorio)
                                                   .OrderByDescending(x => x.Panel.IdEvaluacion)
                                                   .OrderByDescending(x => x.IdPanel).ToList();

                    return query;
                }
            }
            //}
        }
        public List<PEEDPanelLaboratorio> ObtenerTodosPanelLaboratorio2(int usuarioLogueado, int idEstablecimientoSeleccionado, int tipopeec, List<Model.UsuarioEESSPEEC> permisos)
        {
            using (var db = DBContext.GetInstance())
            {
                var listaPecc = permisos.Where(x => x.IdUsuario == usuarioLogueado && x.IdEstablecimiento == idEstablecimientoSeleccionado).Select(x => x.Peec).ToList();
                if (idEstablecimientoSeleccionado == 995)//virus respiratorio
                {
                    //si permisos tiene solo peec 1 o 2, mostrar peec malaria(actualmente no tiene ninguno), si permisos tiene peec 3, mostrar peec covid
                    if (permisos.Any(x => x.IdUsuario == usuarioLogueado && x.IdEstablecimiento == idEstablecimientoSeleccionado))
                    {
                        if (listaPecc.Any(x => x == 1) && listaPecc.Any(x => x == 2) && listaPecc.Any(x => x == 3))
                        {
                            var query = db.Query<PEEDPanelLaboratorio>()
                                          .Include(x => x.LaboratorioEvaluado)
                                          .Include(x => x.Panel)
                                          .Include(x => x.Panel.Evaluacion)
                                          .Where(x => x.Panel.Evaluacion.IdLaboratorioEvaluador == 995 && x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                          .OrderBy(x => x.Panel.IdEvaluacion)
                                          .OrderBy(x => x.IdPanel);
                        }
                        else if (listaPecc.Any(x => x == 1) && listaPecc.Any(x => x == 2))//malaria
                        {
                            var query = db.Query<PEEDPanelLaboratorio>()
                                          .Include(x => x.LaboratorioEvaluado)
                                          .Include(x => x.Panel)
                                          .Include(x => x.Panel.Evaluacion)
                                          .Where(x => x.Panel.Evaluacion.IdLaboratorioEvaluador == 995 && x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                                          .OrderBy(x => x.Panel.IdEvaluacion)
                                          .OrderBy(x => x.IdPanel);
                        }
                    }
                    var items = db.Query<PEEDPanelLaboratorio>().Include(x => x.LaboratorioEvaluado).Include(x => x.Panel).Include(x => x.Panel.Evaluacion).Where(x => x.Panel.Evaluacion.IdLaboratorioEvaluador == 995 && x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado).OrderBy(x => x.Panel.IdEvaluacion).OrderBy(x => x.IdPanel).ToList();
                    return items;
                }
                else
                {
                    if (usuarioLogueado == 3725)//ops - solo ver evaluaciones internacionales
                    {
                        var items2 = db.Query<PEEDPanelLaboratorio>().Include(x => x.LaboratorioEvaluado).Include(x => x.Panel).Include(x => x.Panel.Evaluacion).Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado).OrderBy(x => x.Panel.IdEvaluacion).OrderBy(x => x.IdPanel).ToList();

                        var items = items2.Where(x => x.LaboratorioEvaluado.PEECInternacional).ToList();
                        //revisar despues
                        //var items = db.Query<PEEDPanelLaboratorio>().Include(x => x.LaboratorioEvaluado).Include(x => x.Panel).Include(x => x.Panel.Evaluacion).Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado && x.LaboratorioEvaluado.PEECInternacional).OrderBy(x => x.Panel.IdEvaluacion).OrderBy(x => x.IdPanel).ToList();
                        return items;
                    }
                    else
                    {
                        var verTodosEESS = usuarioLogueado == 3724 ? idEstablecimientoSeleccionado : 0;
                        //x.Panel.Evaluacion.EstablecimientoEvaluador
                        if (verTodosEESS == 0)//ver INS y Honduras
                        {
                            //si permisos tiene peec 1 o 2, entonces trae todo peec malaria, si permisos tiene peec 3, trae todo peec covid, 
                            var items = db.Query<PEEDPanelLaboratorio>().Include(x => x.LaboratorioEvaluado).Include(x => x.Panel).Include(x => x.Panel.Evaluacion).Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado).OrderBy(x => x.Panel.IdEvaluacion).OrderBy(x => x.IdPanel).ToList();
                            return items;
                        }
                        else //ver solo Honduras
                        {
                            var items = db.Query<PEEDPanelLaboratorio>().Include(x => x.LaboratorioEvaluado).Include(x => x.Panel).Include(x => x.Panel.Evaluacion).Include(x => x.Panel.Evaluacion.EstablecimientoEvaluador).Where(x => x.Estado == 1 && x.Panel.Evaluacion.EstablecimientoEvaluador.IdEstablecimiento == verTodosEESS && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado).OrderBy(x => x.Panel.IdEvaluacion).OrderBy(x => x.IdPanel).ToList();
                            return items;
                        }
                    }
                }
            }
        }

        public List<PEEDPanelLaboratorio> ObtenerTodosPanelLaboratorio()
        {
            using (var db = DBContext.GetInstance())
            {
                //x.Panel.Evaluacion.EstablecimientoEvaluador
                var items = db.Query<PEEDPanelLaboratorio>()
                    .Include(x => x.LaboratorioEvaluado)
                    .Include(x => x.Panel)
                    .Where(x => x.Estado == 1 && x.Panel.EstadoEvaluacion == EstadoEvaluacion.Finalizado).OrderBy(x => x.Panel.IdEvaluacion).OrderBy(x => x.IdPanel).ToList();
                return items;
            }
        }

        public void EliminarAsignacionPanelLaboratorioPorId(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                var panelLab = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1).FirstOrDefault();
                if (panelLab != null)
                {
                    panelLab.Estado = 0;
                    panelLab.FechaEdicion = DateTime.Now;
                    db.Update(panelLab);
                }
            }
        }

        public bool VerificarPanelLaboratorioFinalizado(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var panelLabs = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanel == idPanel && x.EstadoEvaluacion == EstadoEvaluacion.Finalizado).ToList();
                return panelLabs.Any();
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
                dbmaterial.EspecieM = material.EspecieM;
                dbmaterial.EspecieX = material.EspecieX;
                dbmaterial.EspecieNegativo = material.EspecieNegativo;
                dbmaterial.EstadioFA = material.EspecieF ? material.EstadioFA : false;
                dbmaterial.EstadioFS = material.EspecieF ? material.EstadioFS : false;
                dbmaterial.EstadioVA = material.EspecieV ? material.EstadioVA : false;
                dbmaterial.EstadioVS = material.EspecieV ? material.EstadioVS : false;
                dbmaterial.EstadioMA = material.EspecieM ? material.EstadioMA : false;
                dbmaterial.EstadioMS = material.EspecieM ? material.EstadioMS : false;
                dbmaterial.EstadioXA = material.EspecieX ? material.EstadioXA : false;
                dbmaterial.EstadioXS = material.EspecieX ? material.EstadioXS : false;
                dbmaterial.DensidadFA = material.EspecieF ? material.DensidadFA : 0;
                dbmaterial.DensidadVA = material.EspecieV ? material.DensidadVA : 0;
                dbmaterial.DensidadMA = material.EspecieM ? material.DensidadMA : 0;
                dbmaterial.DensidadXA = material.EspecieX ? material.DensidadXA : 0;

                db.Update(dbmaterial);
            }
        }
        public PEEDMaterial ObtenerMaterialPorId(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var material = db.SingleById<PEEDMaterial>(idMaterial);
                return material;
            }
        }
        public PEEDMaterial ObtenerSiguienteMaterialPorIdAnterior(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterial>(idMaterial);
                if (ultimoMaterial.Orden == 20)
                {
                    return new PEEDMaterial();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;//ultimoMaterial.Orden == 20 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterial>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }
        //true: si existen materiales pendientes de ingresar resultados - Usuario Evaluador
        public bool VerificarIngresoResultados(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDMaterial>(" where idPanel = @0", idPanel); // and EspecieF = 0 and EspecieV = 0 and EspecieNegativo = 0", idPanel);
                return materiales.Any(x => !x.EspecieF && !x.EspecieV && !x.EspecieNegativo && !x.EspecieM && !x.EspecieX);

                //return materiales.Any();
            }
        }
        //true: si existen materiales pendientes de ingresar resultados - UsuarioEvaluado
        public bool VerificarIngresoResultadosEvaluado(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterial>(" where IdPanelLaboratorio = @0 and EspecieFEvaluado = 0 and EspecieVEvaluado = 0 and EspecieNegativoEvaluado = 0 and EspecieMEvaluado = 0 and EspecieXEvaluado = 0", idPanel);
                return materiales.Any();
            }
        }
        public Dictionary<string, string> ObtenerMaterialesMalariaeOvale(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var resultado = new Dictionary<string, string>();
                var materiales = db.Fetch<PEEDMaterial>(" where idPanel = @0 and (EspecieM = 1 or EspecieX = 1)", idPanel);
                materiales.ForEach(x =>
                {
                    var especie = x.EspecieM && x.EspecieX ? "P. malariae - P. ovale" : x.EspecieM ? "P. malariae" : "P. ovale";
                    resultado.Add(x.NroCodigo, especie);
                });

                return resultado;
            }
        }
        #endregion
        //EVALUADO
        public List<PEEDPanelLaboratorioMaterial> ObtenerMaterialesEvaluado(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterial>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterial> ObtenerMaterialesEvaluado(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterial>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public void AgregarPanelLaboratorioEvaluado(PEEDPanelLaboratorio panelLaboratorio)
        {
            List<PEEDMaterial> materialesEvaluador = new List<PEEDMaterial>();
            using (var db = DBContext.GetInstance())
            {
                materialesEvaluador = db.Query<PEEDMaterial>().Where(x => x.IdPanel == panelLaboratorio.IdPanel).ToList();
            }

            panelLaboratorio.FechaRegistro = DateTime.Now;
            panelLaboratorio.Estado = 1;

            List<PEEDPanelLaboratorioMaterial> laboratorioMateriales = new List<PEEDPanelLaboratorioMaterial>();
            for (int i = 1; i < 21; i++)
            {
                laboratorioMateriales.Add(new PEEDPanelLaboratorioMaterial
                {
                    IdPanelLaboratorio = panelLaboratorio.IdPanelLaboratorio,
                    IdMaterial = materialesEvaluador.FirstOrDefault(x => x.Orden == i).IdMaterial,
                    NroCodigo = $"P-I-{i:00}",
                    FechaRegistro = panelLaboratorio.FechaRegistro,
                    UsuarioRegistro = panelLaboratorio.UsuarioRegistro,
                    Orden = i
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(panelLaboratorio);
                db.InsertBatch(laboratorioMateriales);
            }
        }
        public PEEDPanelLaboratorioMaterial ObtenerMaterialEvaluadoPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterial>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterial == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public void EditarMaterialEvaluado(PEEDPanelLaboratorioMaterial material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterial>(material.IdPanelLaboratorioMaterial);
                dbmaterial.EspecieFEvaluado = material.EspecieFEvaluado;
                dbmaterial.EspecieVEvaluado = material.EspecieVEvaluado;
                dbmaterial.EspecieMEvaluado = material.EspecieMEvaluado;
                dbmaterial.EspecieXEvaluado = material.EspecieXEvaluado;
                dbmaterial.EspecieNegativoEvaluado = material.EspecieNegativoEvaluado;
                dbmaterial.EstadioFAEvaluado = material.EspecieFEvaluado ? material.EstadioFAEvaluado : false;
                dbmaterial.EstadioFSEvaluado = material.EspecieFEvaluado ? material.EstadioFSEvaluado : false;
                dbmaterial.EstadioVAEvaluado = material.EspecieVEvaluado ? material.EstadioVAEvaluado : false;
                dbmaterial.EstadioVSEvaluado = material.EspecieVEvaluado ? material.EstadioVSEvaluado : false;
                dbmaterial.EstadioMAEvaluado = material.EspecieMEvaluado ? material.EstadioMAEvaluado : false;
                dbmaterial.EstadioMSEvaluado = material.EspecieMEvaluado ? material.EstadioMSEvaluado : false;
                dbmaterial.EstadioXAEvaluado = material.EspecieXEvaluado ? material.EstadioXAEvaluado : false;
                dbmaterial.EstadioXSEvaluado = material.EspecieXEvaluado ? material.EstadioXSEvaluado : false;
                dbmaterial.DensidadFAEvaluado = material.EspecieFEvaluado ? material.DensidadFAEvaluado : 0;
                dbmaterial.DensidadVAEvaluado = material.EspecieVEvaluado ? material.DensidadVAEvaluado : 0;
                dbmaterial.DensidadMAEvaluado = material.EspecieMEvaluado ? material.DensidadMAEvaluado : 0;
                dbmaterial.DensidadXAEvaluado = material.EspecieXEvaluado ? material.DensidadXAEvaluado : 0;

                db.Update(dbmaterial);
            }
        }

        public PEEDResultadoCabecera ObtenerResultadosAnterior(int idPanelLaboratorio, bool nuevaversion)
        {
            //Buscar en BD si ya existe registro con estado = 1
            var resultado = new PEEDResultadoCabecera();
            var panellab = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panellab = db.SingleById<PEEDPanelLaboratorio>(idPanelLaboratorio);
                var items = db.Fetch<PEEDResultadoCabecera>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosLista>().Where(x => x.IdCabecera == resultado.IdCabecera && x.Estado == 1).ToList();
                }
            }

            //si no existe, generar resultados, guardarlos en BD(estado = 1) y retornar
            if (resultado.IdPanelLaboratorio == 0)
            {
                //var fechalimite = new DateTime(2022, 4, 1);//colocar en webconfig, podria variar
                //if (panellab.FechaRegistro.HasValue && panellab.FechaRegistro.Value <= fechalimite)
                if (!nuevaversion)
                {
                    var tuple = ObtenerResultadosDePanel(idPanelLaboratorio);
                    resultado = RegistrarResultadosReporte(idPanelLaboratorio, tuple);
                }
                else
                {
                    var tuple = ObtenerResultadosDePanel_v2(idPanelLaboratorio);
                    resultado = RegistrarResultadosReporte(idPanelLaboratorio, tuple, 2);
                }
            }

            return resultado;
        }

        public PEEDResultadoCabecera ObtenerResultados(int idPanelLaboratorio, bool nuevaversion = true)
        {
            var resultado = new PEEDResultadoCabecera();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabecera>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosLista>().Where(x => x.IdCabecera == resultado.IdCabecera && x.Estado == 1).ToList();
                }
            }

            if (resultado.IdPanelLaboratorio == 0)
            {
                if (panelLaboratorio.Version == 1)
                {
                    var tuple = ObtenerResultadosDePanel(idPanelLaboratorio);
                    resultado = RegistrarResultadosReporte(idPanelLaboratorio, tuple);
                }
                else
                {
                    var tuple = ObtenerResultadosDePanel_v2(idPanelLaboratorio);
                    resultado = RegistrarResultadosReporte(idPanelLaboratorio, tuple, 2);
                }
            }

            return resultado;
        }

        //Version Inicial
        public Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>> ObtenerResultadosDePanel(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterial>();
            var resultados = new List<VM.PEEDResultados>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigoEess = string.Empty;//abreviatura para reporte general
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            int peec = 0;
            bool evaluacionInternacional = false;
            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;// + " - " + panelLaboratorio.LaboratorioEvaluado.Direccion;
                labEvaluadoCodigoEess = panelLaboratorio.LaboratorioEvaluado.CodigoEess;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;
                materiales = db.Query<PEEDPanelLaboratorioMaterial>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
                fechafinalizacionPanelLab = panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                peec = db.SingleById<Establecimiento>(panelLaboratorio.IdLaboratorioEvaluado).Peec ?? 0;
                evaluacionInternacional = evaluacion.EsInternacional;
            }

            materiales.ForEach(material =>
            {
                //item ₧ Lista detalle
                var item = new VM.PEEDResultados
                {
                    NroCodigo = material.NroCodigo,
                    ResultadoMatch = material.MaterialEvaluador.EspecieNegativo ? (material.MaterialEvaluador.EspecieNegativo == material.EspecieNegativoEvaluado ? "NN" : "PN") : (material.MaterialEvaluador.EspecieF == material.EspecieFEvaluado && material.MaterialEvaluador.EspecieV == material.EspecieVEvaluado ? "PP" : (!material.MaterialEvaluador.EspecieNegativo && !material.EspecieNegativoEvaluado ? "PP" : "NP")),

                    CEtVA = material.MaterialEvaluador.EstadioVA && material.EstadioVAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioVA ? "NP" : (material.EstadioVAEvaluado ? "PN" : "NN")),
                    CEtVS = material.MaterialEvaluador.EstadioVS && material.EstadioVSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioVS ? "NP" : (material.EstadioVSEvaluado ? "PN" : "NN")),
                    CEtFA = material.MaterialEvaluador.EstadioFA && material.EstadioFAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioFA ? "NP" : (material.EstadioFAEvaluado ? "PN" : "NN")),
                    CEtFS = material.MaterialEvaluador.EstadioFS && material.EstadioFSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioFS ? "NP" : (material.EstadioFSEvaluado ? "PN" : "NN")),

                    EspeciePV = material.EstadioVAEvaluado || material.EstadioVSEvaluado ?
                    (material.MaterialEvaluador.EstadioVA || material.MaterialEvaluador.EstadioVS ? "PP" : "PN")
                    :
                    (material.MaterialEvaluador.EstadioVA || material.MaterialEvaluador.EstadioVS ? "NP" : "NN"),

                    EspeciePF = material.EstadioFAEvaluado || material.EstadioFSEvaluado ?
                    (material.MaterialEvaluador.EstadioFA || material.MaterialEvaluador.EstadioFS ? "PP" : "PN")
                    :
                    (material.MaterialEvaluador.EstadioFA || material.MaterialEvaluador.EstadioFS ? "NP" : "NN")
                };

                if (item.ResultadoMatch == "PP")
                {
                    if (material.MaterialEvaluador.DensidadVA == 0)
                    {
                        item.DensidadPV = material.DensidadVAEvaluado == 0 ? 0.5m : 0;
                    }
                    else
                    {
                        if (material.MaterialEvaluador.DensidadVA >= 1 && material.MaterialEvaluador.DensidadVA <= 50)
                        {
                            item.DensidadPV = material.DensidadVAEvaluado >= 1 && material.DensidadVAEvaluado <= 75 ? 0.5m : 0;
                        }
                        else
                        {
                            item.DensidadPV = material.DensidadVAEvaluado <= (material.MaterialEvaluador.DensidadVA * 1.25) && material.DensidadVAEvaluado >= material.MaterialEvaluador.DensidadVA * 0.75 ? 0.5m : 0;
                        }
                    }

                    if (material.MaterialEvaluador.DensidadFA == 0)
                    {
                        item.DensidadPF = material.DensidadFAEvaluado == 0 ? 0.5m : 0;
                    }
                    else
                    {
                        if (material.MaterialEvaluador.DensidadFA >= 1 && material.MaterialEvaluador.DensidadFA <= 50)
                        {
                            item.DensidadPF = material.DensidadFAEvaluado >= 1 && material.DensidadFAEvaluado <= 75 ? 0.5m : 0;
                        }
                        else
                        {
                            item.DensidadPF = material.DensidadFAEvaluado <= (material.MaterialEvaluador.DensidadFA * 1.25) && material.DensidadFAEvaluado >= material.MaterialEvaluador.DensidadFA * 0.75 ? 0.5m : 0;
                        }
                    }
                }

                //var dvsuma = (item.DensidadPV.HasValue ? item.DensidadPV.Value : 0) + (item.DensidadPF.HasValue ? item.DensidadPF.Value : 0) + (item.DensidadPM.HasValue ? item.DensidadPM.Value : 0) + (item.DensidadPX.HasValue ? item.DensidadPX.Value : 0);
                //var dvconteo = (item.DensidadPV.HasValue ? 1 : 0) + (item.DensidadPF.HasValue ? 1 : 0) + (item.DensidadPM.HasValue ? 1 : 0) + (item.DensidadPX.HasValue ? 1 : 0);

                //var testt =  Math.Round(Convert.ToDecimal(dvsuma) / Convert.ToDecimal(dvconteo), 4);

                resultados.Add(item);
            });

            //Concordancia
            VM.PEEDConcordancia concordancia = new VM.PEEDConcordancia();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigoEess = labEvaluadoCodigoEess;//abreviatura para reporte general
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.Resultado = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.ResultadoValor ? 1 : 0)) / 20, 4);
            concordancia.Estadio = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.CEtValor.HasValue ? x.CEtValor.Value : 0)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
            concordancia.Especie = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.EspecieValor.HasValue ? x.EspecieValor.Value : 0)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
            concordancia.Densidad = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.DensidadValor.HasValue ? x.DensidadValor.Value : 0)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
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
            decimal resultadoSumNNNPV = resultadoNN + resultadoPN;
            decimal resultadoSumPNPPV = resultadoNP + resultadoPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPNPPD = resultadoSumNNNPV + resultadoSumPNPPV;

            decimal p0 = resultadoSumPNPPD == 0 ? 0 : Math.Round((resultadoNN + resultadoPP) / resultadoSumPNPPD, 4);
            decimal p1 = resultadoSumPNPPD == 0 ? 0 : (Math.Round((resultadoSumNNNPH / resultadoSumPNPPD), 4) * Math.Round((resultadoSumNNNPV / resultadoSumPNPPD), 4)) + (Math.Round((resultadoSumPNPPH / resultadoSumPNPPD), 4) * Math.Round((resultadoSumPNPPV / resultadoSumPNPPD), 4));

            concordancia.ResultadoVPN = resultadoNN + resultadoNP == 0 ? 0 : Math.Round(resultadoNN / (resultadoNN + resultadoNP), 4);
            concordancia.ResultadoVPP = resultadoPN + resultadoPP == 0 ? 0 : Math.Round(resultadoPP / (resultadoPN + resultadoPP), 4);
            concordancia.ResultadoKappa = Math.Round((p0 - p1) / (1 - p1), 1);

            //Concordancia P.Vivax
            decimal resultadoPVNN = resultados.Count(x => x.EspeciePV == "NN");
            decimal resultadoPVNP = resultados.Count(x => x.EspeciePV == "NP");
            decimal resultadoPVPN = resultados.Count(x => x.EspeciePV == "PN");
            decimal resultadoPVPP = resultados.Count(x => x.EspeciePV == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPVNNNPH = resultadoPVNN + resultadoPVNP;
            decimal resultadoSumPVPNPPH = resultadoPVPN + resultadoPVPP;

            ////Sumatorias Verticales
            decimal resultadoSumPVNNNPV = resultadoPVNN + resultadoPVPN;
            decimal resultadoSumPVPNPPV = resultadoPVNP + resultadoPVPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPVPNPPD = resultadoSumPVNNNPV + resultadoSumPVPNPPV;

            decimal pPV0 = resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoPVNN + resultadoPVPP) / resultadoSumPVPNPPD, 4);
            decimal pPV1 = resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoSumPVNNNPH / resultadoSumPVPNPPD), 4) * Math.Round((resultadoSumPVNNNPV / resultadoSumPVPNPPD), 4) + Math.Round((resultadoSumPVPNPPH / resultadoSumPVPNPPD), 4) * Math.Round((resultadoSumPVPNPPV / resultadoSumPVPNPPD), 4);

            concordancia.PVVPN = resultadoPVNN + resultadoPVNP == 0 ? 0 : Math.Round(resultadoPVNN / (resultadoPVNN + resultadoPVNP), 4);
            concordancia.PVVPP = resultadoPVPN + resultadoPVPP == 0 ? 0 : Math.Round(resultadoPVPP / (resultadoPVPN + resultadoPVPP), 4);
            concordancia.PVKappa = Math.Round((pPV0 - pPV1) / (1 - pPV1), 1);

            //Concordancia por Especies
            concordancia.ConcordanciaV = resultadoPVNN + resultadoPVPP == 0 || resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoPVNN + resultadoPVPP) / resultadoSumPVPNPPD, 4);

            //Concordancia P.Falciparum
            decimal resultadoPFNN = resultados.Count(x => x.EspeciePF == "NN");
            decimal resultadoPFNP = resultados.Count(x => x.EspeciePF == "NP");
            decimal resultadoPFPN = resultados.Count(x => x.EspeciePF == "PN");
            decimal resultadoPFPP = resultados.Count(x => x.EspeciePF == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPFNNNPH = resultadoPFNN + resultadoPFNP;
            decimal resultadoSumPFPNPPH = resultadoPFPN + resultadoPFPP;

            ////Sumatorias Verticales
            decimal resultadoSumPFNNNPV = resultadoPFNN + resultadoPFPN;
            decimal resultadoSumPFPNPPV = resultadoPFNP + resultadoPFPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPFPNPPD = resultadoSumPFNNNPV + resultadoSumPFPNPPV;

            decimal pPF0 = resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoPFNN + resultadoPFPP) / resultadoSumPFPNPPD, 4);
            decimal pPF1 = resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoSumPFNNNPH / resultadoSumPFPNPPD), 4) * Math.Round((resultadoSumPFNNNPV / resultadoSumPFPNPPD), 4) + Math.Round((resultadoSumPFPNPPH / resultadoSumPFPNPPD), 4) * Math.Round((resultadoSumPFPNPPV / resultadoSumPFPNPPD), 4);

            concordancia.PFVPN = resultadoPFNN + resultadoPFNP == 0 ? 0 : Math.Round(resultadoPFNN / (resultadoPFNN + resultadoPFNP), 4);
            concordancia.PFVPP = resultadoPFPN + resultadoPFPP == 0 ? 0 : Math.Round(resultadoPFPP / (resultadoPFPN + resultadoPFPP), 4);
            concordancia.PFKappa = Math.Round((pPF0 - pPF1) / (1 - pPF1), 1);

            //Concordancia por Especies
            concordancia.ConcordanciaF = resultadoPFNN + resultadoPFPP == 0 || resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoPFNN + resultadoPFPP) / resultadoSumPFPNPPD, 4);
            //////////////////////////////Estadio

            // Vivax Asexuado
            decimal vaNN = resultados.Count(x => x.CEtVA == "NN");
            decimal vaNP = resultados.Count(x => x.CEtVA == "NP");
            decimal vaPN = resultados.Count(x => x.CEtVA == "PN");
            decimal vaPP = resultados.Count(x => x.CEtVA == "PP");

            concordancia.EstadioVAsexualVPN = vaNN + vaNP == 0 ? 0 : Math.Round(vaNN / (vaNN + vaNP), 4);
            concordancia.EstadioVAsexualVPP = vaPN + vaPP == 0 ? 0 : Math.Round(vaPP / (vaPN + vaPP), 4);

            ////Sumatoria Diagonal
            decimal vaSumDiagonal = vaNN + vaNP + vaPN + vaPP;

            decimal p0EVA = vaSumDiagonal == 0 ? 0 : Math.Round((vaNN + vaPP) / vaSumDiagonal, 4);
            decimal p1EVA = vaSumDiagonal == 0 ? 0 : Math.Round(((vaNN + vaNP) / vaSumDiagonal), 4) * Math.Round(((vaNN + vaPN) / vaSumDiagonal), 4) + Math.Round(((vaPN + vaPP) / vaSumDiagonal), 4) * Math.Round(((vaNP + vaPP) / vaSumDiagonal), 4);

            concordancia.EstadioKVAsexual = Math.Round((p0EVA - p1EVA) / (1 - p1EVA), 1);

            // Vivax Sexuado
            decimal vsNN = resultados.Count(x => x.CEtVS == "NN");
            decimal vsNP = resultados.Count(x => x.CEtVS == "NP");
            decimal vsPN = resultados.Count(x => x.CEtVS == "PN");
            decimal vsPP = resultados.Count(x => x.CEtVS == "PP");

            concordancia.EstadioVSexualVPN = vsNN + vsNP == 0 ? 0 : Math.Round(vsNN / (vsNN + vsNP), 4);
            concordancia.EstadioVSexualVPP = vsPN + vsPP == 0 ? 0 : Math.Round(vsPP / (vsPN + vsPP), 4);

            ////Sumatoria Diagonal
            decimal vsSumDiagonal = vsNN + vsNP + vsPN + vsPP;
            decimal p0EVS = vsSumDiagonal == 0 ? 0 : Math.Round((vsNN + vsPP) / vsSumDiagonal, 4);
            decimal p1EVS = vsSumDiagonal == 0 ? 0 : Math.Round(((vsNN + vsNP) / vsSumDiagonal), 4) * Math.Round(((vsNN + vsPN) / vsSumDiagonal), 4) + Math.Round(((vsPN + vsPP) / vsSumDiagonal), 4) * Math.Round(((vsNP + vsPP) / vsSumDiagonal), 4);

            concordancia.EstadioKVSexual = Math.Round((p0EVS - p1EVS) / (1 - p1EVS), 1);

            // Falciparum Asexuado
            decimal faNN = resultados.Count(x => x.CEtFA == "NN");
            decimal faNP = resultados.Count(x => x.CEtFA == "NP");
            decimal faPN = resultados.Count(x => x.CEtFA == "PN");
            decimal faPP = resultados.Count(x => x.CEtFA == "PP");

            concordancia.EstadioFAsexualVPN = faNN + faNP == 0 ? 0 : Math.Round(faNN / (faNN + faNP), 4);
            concordancia.EstadioFAsexualVPP = faPN + faPP == 0 ? 0 : Math.Round(faPP / (faPN + faPP), 4);

            ////Sumatoria Diagonal
            decimal faSumDiagonal = faNN + faNP + faPN + faPP;

            decimal p0EFA = faSumDiagonal == 0 ? 0 : Math.Round((faNN + faPP) / faSumDiagonal, 4);
            decimal p1EFA = faSumDiagonal == 0 ? 0 : Math.Round(((faNN + faNP) / faSumDiagonal), 4) * Math.Round(((faNN + faPN) / faSumDiagonal), 4) + Math.Round(((faPN + faPP) / faSumDiagonal), 4) * Math.Round(((faNP + faPP) / faSumDiagonal), 4);

            concordancia.EstadioKFAsexual = 1 - p1EFA == 0 ? 0 : Math.Round((p0EFA - p1EFA) / (1 - p1EFA), 1);

            // Falciparum Sexuado
            decimal fsNN = resultados.Count(x => x.CEtFS == "NN");
            decimal fsNP = resultados.Count(x => x.CEtFS == "NP");
            decimal fsPN = resultados.Count(x => x.CEtFS == "PN");
            decimal fsPP = resultados.Count(x => x.CEtFS == "PP");

            concordancia.EstadioFSexualVPN = fsNN + fsNP == 0 ? 0 : Math.Round(fsNN / (fsNN + fsNP), 4);
            concordancia.EstadioFSexualVPP = fsPN + fsPP == 0 ? 0 : Math.Round(fsPP / (fsPN + fsPP), 4);

            ////Sumatoria Diagonal
            decimal fsSumDiagonal = fsNN + fsNP + fsPN + fsPP;
            decimal p0EFS = fsSumDiagonal == 0 ? 0 : Math.Round((fsNN + fsPP) / fsSumDiagonal, 4);
            decimal p1EFS = fsSumDiagonal == 0 ? 0 : Math.Round(((fsNN + fsNP) / fsSumDiagonal), 4) * Math.Round(((fsNN + fsPN) / fsSumDiagonal), 4) + Math.Round(((fsPN + fsPP) / fsSumDiagonal), 4) * Math.Round(((fsNP + fsPP) / fsSumDiagonal), 4);

            concordancia.EstadioKFSexual = Math.Round((p0EFS - p1EFS) / (1 - p1EFS), 1);

            concordancia.Analista = analista;
            concordancia.ResponsableLabDiagnostico = resp1;
            concordancia.ResponsableLabReferenciaRegional = resp2;
            concordancia.Peec = peec;
            concordancia.ConcordanciaM = -1;
            concordancia.ConcordanciaX = -1;
            concordancia.EvaluacionInternacional = evaluacionInternacional;
            return new Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>>(concordancia, resultados, materiales);
        }

        public Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>> ObtenerResultadosDePanel_v2(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterial>();
            var resultados = new List<VM.PEEDResultados>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            string labEvaluadoCodigoEess = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            int peec = 0;
            bool evaluacionInternacional = false;
            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;// + " - " + panelLaboratorio.LaboratorioEvaluado.Direccion;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;
                labEvaluadoCodigoEess = panelLaboratorio.LaboratorioEvaluado.CodigoEess;
                materiales = db.Query<PEEDPanelLaboratorioMaterial>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
                fechafinalizacionPanelLab = panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                peec = db.SingleById<Establecimiento>(evaluacion.IdLaboratorioEvaluador).Peec ?? 0;
                evaluacionInternacional = evaluacion.EsInternacional;
            }

            materiales.ForEach(material =>
            {
                var item = new VM.PEEDResultados
                {
                    NroCodigo = material.NroCodigo,
                    ResultadoMatch = material.MaterialEvaluador.EspecieNegativo ? (material.MaterialEvaluador.EspecieNegativo == material.EspecieNegativoEvaluado ? "NN" : "PN") : (material.MaterialEvaluador.EspecieF == material.EspecieFEvaluado && material.MaterialEvaluador.EspecieV == material.EspecieVEvaluado && material.MaterialEvaluador.EspecieM == material.EspecieMEvaluado && material.MaterialEvaluador.EspecieX == material.EspecieXEvaluado ? "PP" : (!material.MaterialEvaluador.EspecieNegativo && !material.EspecieNegativoEvaluado ? "PP" : "NP")),
                    CEtVA = material.MaterialEvaluador.EstadioVA && material.EstadioVAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioVA ? "NP" : (material.EstadioVAEvaluado ? "PN" : "NN")),
                    CEtVS = material.MaterialEvaluador.EstadioVS && material.EstadioVSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioVS ? "NP" : (material.EstadioVSEvaluado ? "PN" : "NN")),
                    CEtFA = material.MaterialEvaluador.EstadioFA && material.EstadioFAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioFA ? "NP" : (material.EstadioFAEvaluado ? "PN" : "NN")),
                    CEtFS = material.MaterialEvaluador.EstadioFS && material.EstadioFSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioFS ? "NP" : (material.EstadioFSEvaluado ? "PN" : "NN")),
                    CEtMA = material.MaterialEvaluador.EstadioMA && material.EstadioMAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioMA ? "NP" : (material.EstadioMAEvaluado ? "PN" : "NN")),
                    CEtMS = material.MaterialEvaluador.EstadioMS && material.EstadioMSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioMS ? "NP" : (material.EstadioMSEvaluado ? "PN" : "NN")),
                    CEtXA = material.MaterialEvaluador.EstadioXA && material.EstadioXAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioXA ? "NP" : (material.EstadioXAEvaluado ? "PN" : "NN")),
                    CEtXS = material.MaterialEvaluador.EstadioXS && material.EstadioXSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioXS ? "NP" : (material.EstadioXSEvaluado ? "PN" : "NN")),

                    EspeciePV = material.EstadioVAEvaluado || material.EstadioVSEvaluado ?
                    (material.MaterialEvaluador.EstadioVA || material.MaterialEvaluador.EstadioVS ? "PP" : "PN")
                    :
                    (material.MaterialEvaluador.EstadioVA || material.MaterialEvaluador.EstadioVS ? "NP" : "NN"),

                    EspeciePF = material.EstadioFAEvaluado || material.EstadioFSEvaluado ?
                    (material.MaterialEvaluador.EstadioFA || material.MaterialEvaluador.EstadioFS ? "PP" : "PN")
                    :
                    (material.MaterialEvaluador.EstadioFA || material.MaterialEvaluador.EstadioFS ? "NP" : "NN"),

                    EspeciePM = material.EstadioMAEvaluado || material.EstadioMSEvaluado ?
                    (material.MaterialEvaluador.EstadioMA || material.MaterialEvaluador.EstadioMS ? "PP" : "PN")
                    :
                    (material.MaterialEvaluador.EstadioMA || material.MaterialEvaluador.EstadioMS ? "NP" : "NN"),

                    EspeciePX = material.EstadioXAEvaluado || material.EstadioXSEvaluado ?
                    (material.MaterialEvaluador.EstadioXA || material.MaterialEvaluador.EstadioXS ? "PP" : "PN")
                    :
                    (material.MaterialEvaluador.EstadioXA || material.MaterialEvaluador.EstadioXS ? "NP" : "NN")
                };

                //var test = Math.Round(Convert.ToDecimal(Convert.ToDecimal(item.EspecieSumaPP) / (Convert.ToDecimal(item.EspecieSumaPNNP) + Convert.ToDecimal(item.EspecieSumaPP))), 4);

                if (item.ResultadoMatch == "PP")
                {
                    if (material.MaterialEvaluador.DensidadVA == 0)
                    {
                        item.DensidadPV = material.DensidadVAEvaluado == 0 ? (decimal?)null : 0;
                    }
                    else
                    {
                        if (material.MaterialEvaluador.DensidadVA >= 1 && material.MaterialEvaluador.DensidadVA <= 50)
                        {
                            item.DensidadPV = material.DensidadVAEvaluado >= 1 && material.DensidadVAEvaluado <= 75 ? 1 : 0;
                        }
                        else
                        {
                            item.DensidadPV = material.DensidadVAEvaluado <= (material.MaterialEvaluador.DensidadVA * 1.25) && material.DensidadVAEvaluado >= material.MaterialEvaluador.DensidadVA * 0.75 ? 1 : 0;
                        }
                    }

                    if (material.MaterialEvaluador.DensidadFA == 0)
                    {
                        item.DensidadPF = material.DensidadFAEvaluado == 0 ? (decimal?)null : 0;
                    }
                    else
                    {
                        if (material.MaterialEvaluador.DensidadFA >= 1 && material.MaterialEvaluador.DensidadFA <= 50)
                        {
                            item.DensidadPF = material.DensidadFAEvaluado >= 1 && material.DensidadFAEvaluado <= 75 ? 1 : 0;
                        }
                        else
                        {
                            item.DensidadPF = material.DensidadFAEvaluado <= (material.MaterialEvaluador.DensidadFA * 1.25) && material.DensidadFAEvaluado >= material.MaterialEvaluador.DensidadFA * 0.75 ? 1 : 0;
                        }
                    }

                    //Malariae
                    if (material.MaterialEvaluador.DensidadMA == 0)
                    {
                        item.DensidadPM = material.DensidadMAEvaluado == 0 ? (decimal?)null : 0;
                    }
                    else
                    {
                        if (material.MaterialEvaluador.DensidadMA >= 1 && material.MaterialEvaluador.DensidadMA <= 50)
                        {
                            item.DensidadPM = material.DensidadMAEvaluado >= 1 && material.DensidadMAEvaluado <= 75 ? 1 : 0;
                        }
                        else
                        {
                            item.DensidadPM = material.DensidadMAEvaluado <= (material.MaterialEvaluador.DensidadMA * 1.25) && material.DensidadMAEvaluado >= material.MaterialEvaluador.DensidadMA * 0.75 ? 1 : 0;
                        }
                    }
                    //4TO
                    if (material.MaterialEvaluador.DensidadXA == 0)
                    {
                        item.DensidadPX = material.DensidadXAEvaluado == 0 ? (decimal?)null : 0;
                    }
                    else
                    {
                        if (material.MaterialEvaluador.DensidadXA >= 1 && material.MaterialEvaluador.DensidadXA <= 50)
                        {
                            item.DensidadPX = material.DensidadXAEvaluado >= 1 && material.DensidadXAEvaluado <= 75 ? 1 : 0;
                        }
                        else
                        {
                            item.DensidadPX = material.DensidadXAEvaluado <= (material.MaterialEvaluador.DensidadXA * 1.25) && material.DensidadXAEvaluado >= material.MaterialEvaluador.DensidadXA * 0.75 ? 1 : 0;
                        }
                    }
                }

                resultados.Add(item);
            });


            //Concordancia
            VM.PEEDConcordancia concordancia = new VM.PEEDConcordancia();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigoEess = labEvaluadoCodigoEess;//abreviatura para reporte general
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.Resultado = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.ResultadoValor ? 1 : 0)) / 20, 4);
            concordancia.Estadio = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.CEtPromedio)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
            concordancia.Especie = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.EspeciePromedio)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
            concordancia.Densidad = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.DensidadValorVersion2.HasValue ? x.DensidadValorVersion2.Value : 0)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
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
            decimal resultadoSumNNNPV = resultadoNN + resultadoPN;
            decimal resultadoSumPNPPV = resultadoNP + resultadoPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPNPPD = resultadoSumNNNPV + resultadoSumPNPPV;

            decimal p0 = resultadoSumPNPPD == 0 ? 0 : Math.Round((resultadoNN + resultadoPP) / resultadoSumPNPPD, 4);
            decimal p1 = resultadoSumPNPPD == 0 ? 0 : (Math.Round((resultadoSumNNNPH / resultadoSumPNPPD), 4) * Math.Round((resultadoSumNNNPV / resultadoSumPNPPD), 4)) + (Math.Round((resultadoSumPNPPH / resultadoSumPNPPD), 4) * Math.Round((resultadoSumPNPPV / resultadoSumPNPPD), 4));

            concordancia.ResultadoVPN = resultadoNN + resultadoNP == 0 ? 0 : Math.Round(resultadoNN / (resultadoNN + resultadoNP), 4);
            concordancia.ResultadoVPP = resultadoPN + resultadoPP == 0 ? 0 : Math.Round(resultadoPP / (resultadoPN + resultadoPP), 4);
            concordancia.ResultadoKappa = p1 == 1 ? 0 : Math.Round((p0 - p1) / (1 - p1), 1);

            //Concordancia P.Vivax
            decimal resultadoPVNN = resultados.Count(x => x.EspeciePV == "NN");
            decimal resultadoPVNP = resultados.Count(x => x.EspeciePV == "NP");
            decimal resultadoPVPN = resultados.Count(x => x.EspeciePV == "PN");
            decimal resultadoPVPP = resultados.Count(x => x.EspeciePV == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPVNNNPH = resultadoPVNN + resultadoPVNP;
            decimal resultadoSumPVPNPPH = resultadoPVPN + resultadoPVPP;

            ////Sumatorias Verticales
            decimal resultadoSumPVNNNPV = resultadoPVNN + resultadoPVPN;
            decimal resultadoSumPVPNPPV = resultadoPVNP + resultadoPVPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPVPNPPD = resultadoSumPVNNNPV + resultadoSumPVPNPPV;

            decimal pPV0 = resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoPVNN + resultadoPVPP) / resultadoSumPVPNPPD, 4);
            decimal pPV1 = resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoSumPVNNNPH / resultadoSumPVPNPPD), 4) * Math.Round((resultadoSumPVNNNPV / resultadoSumPVPNPPD), 4) + Math.Round((resultadoSumPVPNPPH / resultadoSumPVPNPPD), 4) * Math.Round((resultadoSumPVPNPPV / resultadoSumPVPNPPD), 4);

            concordancia.PVVPN = resultadoPVNN + resultadoPVNP == 0 ? 0 : Math.Round(resultadoPVNN / (resultadoPVNN + resultadoPVNP), 4);
            concordancia.PVVPP = resultadoPVPN + resultadoPVPP == 0 ? 0 : Math.Round(resultadoPVPP / (resultadoPVPN + resultadoPVPP), 4);
            concordancia.PVKappa = pPV1 == 1 ? 0 : Math.Round((pPV0 - pPV1) / (1 - pPV1), 1);

            //Concordancia por Especies
            concordancia.ConcordanciaV = resultadoPVNN + resultadoPVPP == 0 || resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoPVNN + resultadoPVPP) / resultadoSumPVPNPPD, 4);

            //Concordancia P.Falciparum
            decimal resultadoPFNN = resultados.Count(x => x.EspeciePF == "NN");
            decimal resultadoPFNP = resultados.Count(x => x.EspeciePF == "NP");
            decimal resultadoPFPN = resultados.Count(x => x.EspeciePF == "PN");
            decimal resultadoPFPP = resultados.Count(x => x.EspeciePF == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPFNNNPH = resultadoPFNN + resultadoPFNP;
            decimal resultadoSumPFPNPPH = resultadoPFPN + resultadoPFPP;

            ////Sumatorias Verticales
            decimal resultadoSumPFNNNPV = resultadoPFNN + resultadoPFPN;
            decimal resultadoSumPFPNPPV = resultadoPFNP + resultadoPFPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPFPNPPD = resultadoSumPFNNNPV + resultadoSumPFPNPPV;

            decimal pPF0 = resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoPFNN + resultadoPFPP) / resultadoSumPFPNPPD, 4);
            decimal pPF1 = resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoSumPFNNNPH / resultadoSumPFPNPPD), 4) * Math.Round((resultadoSumPFNNNPV / resultadoSumPFPNPPD), 4) + Math.Round((resultadoSumPFPNPPH / resultadoSumPFPNPPD), 4) * Math.Round((resultadoSumPFPNPPV / resultadoSumPFPNPPD), 4);

            concordancia.PFVPN = resultadoPFNN + resultadoPFNP == 0 ? 0 : Math.Round(resultadoPFNN / (resultadoPFNN + resultadoPFNP), 4);
            concordancia.PFVPP = resultadoPFPN + resultadoPFPP == 0 ? 0 : Math.Round(resultadoPFPP / (resultadoPFPN + resultadoPFPP), 4);
            concordancia.PFKappa = pPF1 == 1 ? 0 : Math.Round((pPF0 - pPF1) / (1 - pPF1), 1);

            //Concordancia por Especies
            concordancia.ConcordanciaF = resultadoPFNN + resultadoPFPP == 0 || resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoPFNN + resultadoPFPP) / resultadoSumPFPNPPD, 4);

            //Concordancia P.Malariae
            decimal resultadoPMNN = resultados.Count(x => x.EspeciePM == "NN");
            decimal resultadoPMNP = resultados.Count(x => x.EspeciePM == "NP");
            decimal resultadoPMPN = resultados.Count(x => x.EspeciePM == "PN");
            decimal resultadoPMPP = resultados.Count(x => x.EspeciePM == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPMNNNPH = resultadoPMNN + resultadoPMNP;
            decimal resultadoSumPMPNPPH = resultadoPMPN + resultadoPMPP;

            ////Sumatorias Verticales
            decimal resultadoSumPMNNNPM = resultadoPMNN + resultadoPMPN;
            decimal resultadoSumPMPNPPM = resultadoPMNP + resultadoPMPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPMPNPPD = resultadoSumPMNNNPM + resultadoSumPMPNPPM;

            decimal pPM0 = resultadoSumPMPNPPD == 0 ? 0 : Math.Round((resultadoPMNN + resultadoPMPP) / resultadoSumPMPNPPD, 4);
            decimal pPM1 = resultadoSumPMPNPPD == 0 ? 0 : Math.Round((resultadoSumPMNNNPH / resultadoSumPMPNPPD), 4) * Math.Round((resultadoSumPMNNNPM / resultadoSumPMPNPPD), 4) + Math.Round((resultadoSumPMPNPPH / resultadoSumPMPNPPD), 4) * Math.Round((resultadoSumPMPNPPM / resultadoSumPMPNPPD), 4);

            concordancia.PMVPN = resultadoPMNN + resultadoPMNP == 0 ? 0 : Math.Round(resultadoPMNN / (resultadoPMNN + resultadoPMNP), 4);
            concordancia.PMVPP = resultadoPMPN + resultadoPMPP == 0 ? 0 : Math.Round(resultadoPMPP / (resultadoPMPN + resultadoPMPP), 4);
            concordancia.PMKappa = pPM1 == 1 ? 0 : Math.Round((pPM0 - pPM1) / (1 - pPM1), 1);

            //Concordancia por Especies
            if (resultadoPMNN == resultados.Count)
            {
                concordancia.ConcordanciaM = -1;
            }
            else
            {
                concordancia.ConcordanciaM = resultadoPMNN + resultadoPMPP == 0 || resultadoSumPMPNPPD == 0 ? 0 : Math.Round((resultadoPMNN + resultadoPMPP) / resultadoSumPMPNPPD, 4);
            }

            //Concordancia P.X
            decimal resultadoPXNN = resultados.Count(x => x.EspeciePX == "NN");
            decimal resultadoPXNP = resultados.Count(x => x.EspeciePX == "NP");
            decimal resultadoPXPN = resultados.Count(x => x.EspeciePX == "PN");
            decimal resultadoPXPP = resultados.Count(x => x.EspeciePX == "PP");

            ////Sumatorias Horizontales
            decimal resultadoSumPXNNNPH = resultadoPXNN + resultadoPXNP;
            decimal resultadoSumPXPNPPH = resultadoPXPN + resultadoPXPP;

            ////Sumatorias Verticales
            decimal resultadoSumPXNNNPV = resultadoPXNN + resultadoPXPN;
            decimal resultadoSumPXPNPPV = resultadoPXNP + resultadoPXPP;

            ////Sumatoria Diagonal
            decimal resultadoSumPXPNPPD = resultadoSumPXNNNPV + resultadoSumPXPNPPV;

            decimal pPX0 = resultadoSumPXPNPPD == 0 ? 0 : Math.Round((resultadoPXNN + resultadoPXPP) / resultadoSumPXPNPPD, 4);
            decimal pPX1 = resultadoSumPXPNPPD == 0 ? 0 : Math.Round((resultadoSumPXNNNPH / resultadoSumPXPNPPD), 4) * Math.Round((resultadoSumPXNNNPV / resultadoSumPXPNPPD), 4) + Math.Round((resultadoSumPXPNPPH / resultadoSumPXPNPPD), 4) * Math.Round((resultadoSumPXPNPPV / resultadoSumPXPNPPD), 4);

            concordancia.PXVPN = resultadoPXNN + resultadoPXNP == 0 ? 0 : Math.Round(resultadoPXNN / (resultadoPXNN + resultadoPXNP), 4);
            concordancia.PXVPP = resultadoPXPN + resultadoPXPP == 0 ? 0 : Math.Round(resultadoPXPP / (resultadoPXPN + resultadoPXPP), 4);
            concordancia.PXKappa = pPX1 == 1 ? 0 : Math.Round((pPX0 - pPX1) / (1 - pPX1), 1);

            //Concordancia por Especies
            if (resultadoPXNN == resultados.Count)
            {
                concordancia.ConcordanciaX = -1;
            }
            else
            {
                concordancia.ConcordanciaX = resultadoPXNN + resultadoPXPP == 0 || resultadoSumPXPNPPD == 0 ? 0 : Math.Round((resultadoPXNN + resultadoPXPP) / resultadoSumPXPNPPD, 4);
            }

            //////////////////////////////Estadio

            // Vivax Asexuado
            decimal vaNN = resultados.Count(x => x.CEtVA == "NN");
            decimal vaNP = resultados.Count(x => x.CEtVA == "NP");
            decimal vaPN = resultados.Count(x => x.CEtVA == "PN");
            decimal vaPP = resultados.Count(x => x.CEtVA == "PP");

            concordancia.EstadioVAsexualVPN = vaNN + vaNP == 0 ? 0 : Math.Round(vaNN / (vaNN + vaNP), 4);
            concordancia.EstadioVAsexualVPP = vaPN + vaPP == 0 ? 0 : Math.Round(vaPP / (vaPN + vaPP), 4);

            ////Sumatoria Diagonal
            decimal vaSumDiagonal = vaNN + vaNP + vaPN + vaPP;

            decimal p0EVA = vaSumDiagonal == 0 ? 0 : Math.Round((vaNN + vaPP) / vaSumDiagonal, 4);
            decimal p1EVA = vaSumDiagonal == 0 ? 0 : Math.Round(((vaNN + vaNP) / vaSumDiagonal), 4) * Math.Round(((vaNN + vaPN) / vaSumDiagonal), 4) + Math.Round(((vaPN + vaPP) / vaSumDiagonal), 4) * Math.Round(((vaNP + vaPP) / vaSumDiagonal), 4);

            concordancia.EstadioKVAsexual = p1EVA == 1 ? 0 : Math.Round((p0EVA - p1EVA) / (1 - p1EVA), 1);

            // Vivax Sexuado
            decimal vsNN = resultados.Count(x => x.CEtVS == "NN");
            decimal vsNP = resultados.Count(x => x.CEtVS == "NP");
            decimal vsPN = resultados.Count(x => x.CEtVS == "PN");
            decimal vsPP = resultados.Count(x => x.CEtVS == "PP");

            concordancia.EstadioVSexualVPN = vsNN + vsNP == 0 ? 0 : Math.Round(vsNN / (vsNN + vsNP), 4);
            concordancia.EstadioVSexualVPP = vsPN + vsPP == 0 ? 0 : Math.Round(vsPP / (vsPN + vsPP), 4);

            ////Sumatoria Diagonal
            decimal vsSumDiagonal = vsNN + vsNP + vsPN + vsPP;
            decimal p0EVS = vsSumDiagonal == 0 ? 0 : Math.Round((vsNN + vsPP) / vsSumDiagonal, 4);
            decimal p1EVS = vsSumDiagonal == 0 ? 0 : Math.Round(((vsNN + vsNP) / vsSumDiagonal), 4) * Math.Round(((vsNN + vsPN) / vsSumDiagonal), 4) + Math.Round(((vsPN + vsPP) / vsSumDiagonal), 4) * Math.Round(((vsNP + vsPP) / vsSumDiagonal), 4);

            concordancia.EstadioKVSexual = p1EVS == 1 ? 0 : Math.Round((p0EVS - p1EVS) / (1 - p1EVS), 1);

            // Falciparum Asexuado
            decimal faNN = resultados.Count(x => x.CEtFA == "NN");
            decimal faNP = resultados.Count(x => x.CEtFA == "NP");
            decimal faPN = resultados.Count(x => x.CEtFA == "PN");
            decimal faPP = resultados.Count(x => x.CEtFA == "PP");

            concordancia.EstadioFAsexualVPN = faNN + faNP == 0 ? 0 : Math.Round(faNN / (faNN + faNP), 4);
            concordancia.EstadioFAsexualVPP = faPN + faPP == 0 ? 0 : Math.Round(faPP / (faPN + faPP), 4);

            ////Sumatoria Diagonal
            decimal faSumDiagonal = faNN + faNP + faPN + faPP;

            decimal p0EFA = faSumDiagonal == 0 ? 0 : Math.Round((faNN + faPP) / faSumDiagonal, 4);
            decimal p1EFA = faSumDiagonal == 0 ? 0 : Math.Round(((faNN + faNP) / faSumDiagonal), 4) * Math.Round(((faNN + faPN) / faSumDiagonal), 4) + Math.Round(((faPN + faPP) / faSumDiagonal), 4) * Math.Round(((faNP + faPP) / faSumDiagonal), 4);

            concordancia.EstadioKFAsexual = 1 - p1EFA == 0 ? 0 : Math.Round((p0EFA - p1EFA) / (1 - p1EFA), 1);

            // Falciparum Sexuado
            decimal fsNN = resultados.Count(x => x.CEtFS == "NN");
            decimal fsNP = resultados.Count(x => x.CEtFS == "NP");
            decimal fsPN = resultados.Count(x => x.CEtFS == "PN");
            decimal fsPP = resultados.Count(x => x.CEtFS == "PP");

            concordancia.EstadioFSexualVPN = fsNN + fsNP == 0 ? 0 : Math.Round(fsNN / (fsNN + fsNP), 4);
            concordancia.EstadioFSexualVPP = fsPN + fsPP == 0 ? 0 : Math.Round(fsPP / (fsPN + fsPP), 4);

            ////Sumatoria Diagonal
            decimal fsSumDiagonal = fsNN + fsNP + fsPN + fsPP;
            decimal p0EFS = fsSumDiagonal == 0 ? 0 : Math.Round((fsNN + fsPP) / fsSumDiagonal, 4);
            decimal p1EFS = fsSumDiagonal == 0 ? 0 : Math.Round(((fsNN + fsNP) / fsSumDiagonal), 4) * Math.Round(((fsNN + fsPN) / fsSumDiagonal), 4) + Math.Round(((fsPN + fsPP) / fsSumDiagonal), 4) * Math.Round(((fsNP + fsPP) / fsSumDiagonal), 4);

            concordancia.EstadioKFSexual = p1EFS == 1 ? 0 : Math.Round((p0EFS - p1EFS) / (1 - p1EFS), 1);

            // Malariae Asexuado
            decimal maNN = resultados.Count(x => x.CEtMA == "NN");
            decimal maNP = resultados.Count(x => x.CEtMA == "NP");
            decimal maPN = resultados.Count(x => x.CEtMA == "PN");
            decimal maPP = resultados.Count(x => x.CEtMA == "PP");

            concordancia.EstadioMAsexualVPN = maNN + maNP == 0 ? 0 : Math.Round(maNN / (maNN + maNP), 4);
            concordancia.EstadioMAsexualVPP = maPN + maPP == 0 ? 0 : Math.Round(maPP / (maPN + maPP), 4);

            ////Sumatoria Diagonal
            decimal maSumDiagonal = maNN + maNP + maPN + maPP;

            decimal p0EMA = maSumDiagonal == 0 ? 0 : Math.Round((maNN + maPP) / maSumDiagonal, 4);
            decimal p1EMA = maSumDiagonal == 0 ? 0 : Math.Round(((maNN + maNP) / maSumDiagonal), 4) * Math.Round(((maNN + maPN) / maSumDiagonal), 4) + Math.Round(((maPN + maPP) / maSumDiagonal), 4) * Math.Round(((maNP + maPP) / maSumDiagonal), 4);

            concordancia.EstadioKMAsexual = p1EMA == 1 ? 0 : Math.Round((p0EMA - p1EMA) / (1 - p1EMA), 1);

            // Malariae Sexuado
            decimal msNN = resultados.Count(x => x.CEtMS == "NN");
            decimal msNP = resultados.Count(x => x.CEtMS == "NP");
            decimal msPN = resultados.Count(x => x.CEtMS == "PN");
            decimal msPP = resultados.Count(x => x.CEtMS == "PP");

            concordancia.EstadioMSexualVPN = msNN + msNP == 0 ? 0 : Math.Round(msNN / (msNN + msNP), 4);
            concordancia.EstadioMSexualVPP = msPN + msPP == 0 ? 0 : Math.Round(msPP / (msPN + msPP), 4);

            ////Sumatoria Diagonal
            decimal msSumDiagonal = msNN + msNP + msPN + msPP;
            decimal p0EMS = msSumDiagonal == 0 ? 0 : Math.Round((msNN + msPP) / msSumDiagonal, 4);
            decimal p1EMS = msSumDiagonal == 0 ? 0 : Math.Round(((msNN + msNP) / msSumDiagonal), 4) * Math.Round(((msNN + msPN) / msSumDiagonal), 4) + Math.Round(((msPN + msPP) / msSumDiagonal), 4) * Math.Round(((msNP + msPP) / msSumDiagonal), 4);

            concordancia.EstadioKMSexual = p1EMS == 1 ? 0 : Math.Round((p0EMS - p1EMS) / (1 - p1EMS), 1);

            // X Asexuado
            decimal xaNN = resultados.Count(x => x.CEtXA == "NN");
            decimal xaNP = resultados.Count(x => x.CEtXA == "NP");
            decimal xaPN = resultados.Count(x => x.CEtXA == "PN");
            decimal xaPP = resultados.Count(x => x.CEtXA == "PP");

            concordancia.EstadioXAsexualVPN = xaNN + xaNP == 0 ? 0 : Math.Round(xaNN / (xaNN + xaNP), 4);
            concordancia.EstadioXAsexualVPP = xaPN + xaPP == 0 ? 0 : Math.Round(xaPP / (xaPN + xaPP), 4);

            ////Sumatoria Diagonal
            decimal xaSumDiagonal = xaNN + xaNP + xaPN + xaPP;

            decimal p0EXA = xaSumDiagonal == 0 ? 0 : Math.Round((xaNN + xaPP) / xaSumDiagonal, 4);
            decimal p1EXA = xaSumDiagonal == 0 ? 0 : Math.Round(((xaNN + xaNP) / xaSumDiagonal), 4) * Math.Round(((xaNN + xaPN) / xaSumDiagonal), 4) + Math.Round(((xaPN + xaPP) / xaSumDiagonal), 4) * Math.Round(((xaNP + xaPP) / xaSumDiagonal), 4);

            concordancia.EstadioKXAsexual = p1EXA == 1 ? 0 : Math.Round((p0EXA - p1EXA) / (1 - p1EXA), 1);

            // X Sexuado
            decimal xsNN = resultados.Count(x => x.CEtXS == "NN");
            decimal xsNP = resultados.Count(x => x.CEtXS == "NP");
            decimal xsPN = resultados.Count(x => x.CEtXS == "PN");
            decimal xsPP = resultados.Count(x => x.CEtXS == "PP");

            concordancia.EstadioXSexualVPN = xsNN + xsNP == 0 ? 0 : Math.Round(xsNN / (xsNN + xsNP), 4);
            concordancia.EstadioXSexualVPP = xsPN + xsPP == 0 ? 0 : Math.Round(xsPP / (xsPN + xsPP), 4);

            ////Sumatoria Diagonal
            decimal xsSumDiagonal = xsNN + xsNP + xsPN + xsPP;
            decimal p0EXS = xsSumDiagonal == 0 ? 0 : Math.Round((xsNN + xsPP) / xsSumDiagonal, 4);
            decimal p1EXS = xsSumDiagonal == 0 ? 0 : Math.Round(((xsNN + xsNP) / xsSumDiagonal), 4) * Math.Round(((xsNN + xsPN) / xsSumDiagonal), 4) + Math.Round(((xsPN + xsPP) / xsSumDiagonal), 4) * Math.Round(((xsNP + xsPP) / xsSumDiagonal), 4);

            concordancia.EstadioKXSexual = p1EXS == 1 ? 0 : Math.Round((p0EXS - p1EXS) / (1 - p1EXS), 1);
            /////
            concordancia.Analista = analista;
            concordancia.ResponsableLabDiagnostico = resp1;
            concordancia.ResponsableLabReferenciaRegional = resp2;
            concordancia.Peec = peec;
            concordancia.EvaluacionInternacional = evaluacionInternacional;
            return new Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>>(concordancia, resultados, materiales);
        }
        public List<PEEDPanel> ObtenerTodosPaneles()
        {
            using (var db = DBContext.GetInstance())
            {
                var paneles = db.Query<PEEDPanel>().Where(x => x.Estado == 1).ToList();
                return paneles;
            }
        }
        public List<Tuple<int, string, string>> ObtenerTodosPaneles(int establecimientoseleccionado, string nroCodigo)
        {
            var paneles = new List<PEEDPanel>();
            using (var db = DBContext.GetInstance())
            {
                paneles = db.Query<PEEDPanel>()
                         .Include(x => x.Evaluacion)
                         .Where(x => x.Evaluacion.IdLaboratorioEvaluador == establecimientoseleccionado && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower()) && x.Estado == 1 && x.EstadoEvaluacion == EstadoEvaluacion.Finalizado)
                         //.Distinct(x => x.NroCodigo)
                         .ToList();
            }

            List<Tuple<int, string, string>> tuple = new List<Tuple<int, string, string>>();
            var idevaluaciones = new Dictionary<int, int>();
            paneles.ForEach(p =>
            {
                string dictvalue = string.Format("{0} - {1}", p.Evaluacion.Nombre, p.NroCodigo);
                if (!tuple.Any(x => x.Item2.ToLower() == dictvalue.ToLower()) && !idevaluaciones.Any(x => x.Key == p.IdEvaluacion && x.Value == p.IdPanel))
                {
                    tuple.Add(new Tuple<int, string, string>(p.IdPanel, dictvalue, p.NroCodigo));
                    if (!idevaluaciones.Any(x => x.Key == p.IdEvaluacion))
                    {
                        idevaluaciones.Add(p.IdEvaluacion, p.IdPanel);
                    }
                }
            });

            return tuple;
        }
        public PEEDPanelLaboratorioMaterial ObtenerSiguienteMaterialPorIdAnteriorEvaluado(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterial>(idMaterial);
                if (ultimoMaterial.Orden == 20)
                {
                    return new PEEDPanelLaboratorioMaterial();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterial>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public PEEDPanelLaboratorioMaterial ObtenerPrimerMaterialEvaluado(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterial>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public PEEDMaterial ObtenerPrimerMaterial(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDMaterial>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }
        }
        public PEEDPanelLaboratorio ObtenerPanelLaboratorioPorId(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                var panelLab = db.SingleById<PEEDPanelLaboratorio>(idPanelLaboratorio);
                var panellabrecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                panelLab.FechaRecepcion = panellabrecepcion == null ? (DateTime?)null : panellabrecepcion.FechaRecepcion;
                panelLab.Panel = db.SingleById<PEEDPanel>(panelLab.IdPanel);
                panelLab.Panel.Evaluacion = db.SingleById<PEEDEvaluacion>(panelLab.Panel.IdEvaluacion);
                panelLab.Panel.Evaluacion.EstablecimientoEvaluador = db.SingleById<Establecimiento>(panelLab.Panel.Evaluacion.IdLaboratorioEvaluador);
                panelLab.LaboratorioEvaluado = db.SingleById<Establecimiento>(panelLab.IdLaboratorioEvaluado);
                return panelLab;
            }
        }

        public PEEDMaterialCovid ObtenerPrimerMaterialCovid(int idPanel)
        {
            var muestra = new PEEDMaterialCovid();
            using (var db = DBContext.GetInstance())
            {
                muestra = db.Single<PEEDMaterialCovid>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }

            return muestra;
        }
        public List<PEEDMaterialCovid> ObtenerMaterialesCovid(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialCovid>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialCovid> ObtenerMaterialesCovid(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialCovid>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialCovid ObtenerSiguienteMaterialPorIdAnteriorCovid(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialCovid>(idMaterial);
                int nuevoOrden = ultimoMaterial.Orden == 10 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialCovid>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }
        public void EditarMaterialCovid(PEEDMaterialCovid material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialCovid>(material.IdMaterialCovid);
                dbmaterial.Respuesta = material.Respuesta;
                dbmaterial.Gen1 = material.Gen1;
                dbmaterial.Gen2 = material.Gen2;
                dbmaterial.Gen3 = material.Gen3;
                dbmaterial.Gen4 = material.Gen4;
                dbmaterial.ControlInternoEn = material.ControlInternoEn;
                dbmaterial.ControlInternoEx = material.ControlInternoEx;
                dbmaterial.Gen1Ct = material.Gen1Ct;
                dbmaterial.Gen2Ct = material.Gen2Ct;
                dbmaterial.Gen3Ct = material.Gen3Ct;
                dbmaterial.Gen4Ct = material.Gen4Ct;
                dbmaterial.ControlInternoEnCt = material.ControlInternoEnCt;
                dbmaterial.ControlInternoExCt = material.ControlInternoExCt;
                db.Update(dbmaterial);
            }
        }
        public PEEDMaterialCovid ObtenerMaterialPorIdCovid(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDMaterialCovid>(idMaterial);
            }
        }

        public void AsignarLaboratorioAPanelCovid(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    FechaFinRegistro = panelLab.FechaFinRegistro
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialCovid> materialesEvaluador = new List<PEEDMaterialCovid>();
                materialesEvaluador = db.Query<PEEDMaterialCovid>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialCovid> materiales = new List<PEEDPanelLaboratorioMaterialCovid>();
                for (int i = 1; i < 11; i++)
                {
                    materiales.Add(new PEEDPanelLaboratorioMaterialCovid
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialCovid = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialCovid : 0,
                        NroCodigo = $"{i:00}.CoV2.RG1.21",
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }
                try
                {
                    db.InsertBatch(materiales);
                }
                catch (Exception ex)
                {
                    throw ex;
                }

            }
            //
        }
        public PEEDPanelLaboratorioMaterialCovid ObtenerMaterialEvaluadoCovidPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialCovid>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterialCovid == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public PEEDPanelLaboratorioMaterialCovid ObtenerSiguienteMaterialPorIdAnteriorEvaluadoCovid(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialCovid>(idMaterial);
                int nuevoOrden = ultimoMaterial.Orden == 10 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialCovid>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }

        public List<PEEDPanelLaboratorioMaterialCovid> ObtenerMaterialesEvaluadoCovid(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialCovid>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialCovid> ObtenerMaterialesEvaluadoCovid(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialCovid>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialCovid ObtenerPrimerMaterialEvaluadoCovid(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialCovid>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        //true: si existen materiales pendientes de ingresar resultados - UsuarioEvaluado
        public bool VerificarIngresoResultadosEvaluadoCovid(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialCovid>(" where IdPanelLaboratorio = @0 and Respuesta = @1", idPanel, null);
                return materiales.Any();
            }
        }

        public void EditarMaterialEvaluadoCovid(PEEDPanelLaboratorioMaterialCovid material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialCovid>(material.IdPanelLaboratorioMaterialCovid);
                dbmaterial.Respuesta = material.Respuesta;
                dbmaterial.Gen1Evaluado = material.Gen1Evaluado;
                dbmaterial.Gen2Evaluado = material.Gen2Evaluado;
                dbmaterial.Gen3Evaluado = material.Gen3Evaluado;
                dbmaterial.Gen4Evaluado = material.Gen4Evaluado;
                dbmaterial.ControlInternoEnEvaluado = material.ControlInternoEnEvaluado;
                dbmaterial.ControlInternoExEvaluado = material.ControlInternoExEvaluado;
                dbmaterial.Gen1CtEvaluado = material.Gen1CtEvaluado;
                dbmaterial.Gen2CtEvaluado = material.Gen2CtEvaluado;
                dbmaterial.Gen3CtEvaluado = material.Gen3CtEvaluado;
                dbmaterial.Gen4CtEvaluado = material.Gen4CtEvaluado;
                dbmaterial.ControlInternoEnCtEvaluado = material.ControlInternoEnCtEvaluado;
                dbmaterial.ControlInternoExCtEvaluado = material.ControlInternoExCtEvaluado;
                db.Update(dbmaterial);
            }
        }

        public Tuple<VM.PEEDConcordancia, List<VM.PEEDCOVIDResultados>, List<PEEDPanelLaboratorioMaterialCovid>> ObtenerResultadosDePanelCovid(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialCovid>();
            var resultados = new List<VM.PEEDCOVIDResultados>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = $"{panelLaboratorio.LaboratorioEvaluado.CodigoUnico} - {panelLaboratorio.LaboratorioEvaluado.Nombre}";
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;
                materiales = db.Query<PEEDPanelLaboratorioMaterialCovid>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
            }

            materiales.ForEach(material =>
            {
                var item = new VM.PEEDCOVIDResultados
                {
                    CodigoMuestra = material.MaterialEvaluador.NroCodigo,
                    PanelResultado = material.MaterialEvaluador.Respuesta == "1" ? "POSITIVO" : "NEGATIVO",
                    PanelCtRdRp = material.MaterialEvaluador.Gen1 == GenOpciones.RdRp ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.RdRp ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.RdRp ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtE = material.MaterialEvaluador.Gen1 == GenOpciones.E ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.E ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.E ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtORF1ab = material.MaterialEvaluador.Gen1 == GenOpciones.ORF ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.ORF ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.ORF ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtS = material.MaterialEvaluador.Gen1 == GenOpciones.S ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.S ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.S ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtN = material.MaterialEvaluador.Gen1 == GenOpciones.S ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.S ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.S ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtControlInternoEn = material.MaterialEvaluador.ControlInternoEnCt,
                    PanelCtControlInternoEx = material.MaterialEvaluador.ControlInternoExCt,

                    EvaluadoResultado = material.Respuesta == "1" ? "POSITIVO" : "NEGATIVO",
                    EvaluadoCtRdRp = material.Gen1Evaluado == GenOpciones.RdRp ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.RdRp ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.RdRp ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtE = material.Gen1Evaluado == GenOpciones.E ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.E ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.E ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtORF1ab = material.Gen1Evaluado == GenOpciones.ORF ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.ORF ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.ORF ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtS = material.Gen1Evaluado == GenOpciones.S ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.S ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.S ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtN = material.Gen1Evaluado == GenOpciones.S ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.S ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.S ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtControlInternoEn = material.ControlInternoEnCtEvaluado,
                    EvaluadoCtControlInternoEx = material.ControlInternoExCtEvaluado
                };

                resultados.Add(item);
            });

            int verdaderoPositivo = materiales.Count(x => x.MaterialEvaluador.Respuesta == "1");
            int positivosEvaluado = materiales.Count(x => x.Respuesta == "1");
            int verdaderoNegativo = materiales.Count(x => x.MaterialEvaluador.Respuesta == "2");
            int negativoEvaluado = materiales.Count(x => x.Respuesta == "2");
            int falsoPositivo = verdaderoPositivo < positivosEvaluado ? positivosEvaluado - verdaderoPositivo : 0;
            int falsoNegativo = verdaderoNegativo < negativoEvaluado ? negativoEvaluado - verdaderoNegativo : 0;
            ///sensibilidad: verdaderoPositivo+falsoNegativo == 0
            ///especificidad: verdaderoNegativo + falsoPositivo == 0
            ///si se da uno de estos casos, por ahora, se esta asumiendo que es 100% ... a la espera de confirmacion de usuarios.
            decimal sensibilidad = verdaderoPositivo + falsoNegativo < 1 ? 100 : Math.Round(verdaderoPositivo / Convert.ToDecimal(verdaderoPositivo + falsoNegativo) * 100, 2);
            decimal especificidad = verdaderoNegativo + falsoPositivo < 1 ? 100 : Math.Round(verdaderoNegativo / Convert.ToDecimal(verdaderoNegativo + falsoPositivo) * 100, 2);
            decimal porcentajeconcordancia = Math.Round(100 - Convert.ToDecimal(falsoPositivo + falsoNegativo) * 100 / 10, 2);

            //Concordancia
            VM.PEEDConcordancia concordancia = new VM.PEEDConcordancia();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            //concordancia.Resultado = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.vPuntaje) / 10), 2);
            concordancia.Concordancia = porcentajeconcordancia;
            concordancia.Sensibilidad = sensibilidad;
            concordancia.Especificidad = especificidad;
            concordancia.FechaRegistroResultadosEvaluado = fecharegistroresultadosPanelLab.Value.ToString("dd/MM/yyyy");
            concordancia.Analista = analista;
            concordancia.ResponsableLabDiagnostico = resp1;
            concordancia.ResponsableLabReferenciaRegional = resp2;
            return new Tuple<VM.PEEDConcordancia, List<VM.PEEDCOVIDResultados>, List<PEEDPanelLaboratorioMaterialCovid>>(concordancia, resultados, materiales);
        }

        public PEEDEnfermedad ObtenerEnfermedadPorEvaluacion(int idEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                return (PEEDEnfermedad)db.SingleById<PEEDEvaluacion>(idEvaluacion).IdEnfermedad;
            }
        }
        public void CargarPanelDesdeExcel(int idpanel, string rutaarchivo, int idusuarioregistro)
        {
            List<string> keysOrder = new List<string>();
            List<Dictionary<string, string>> allRowsDict = new List<Dictionary<string, string>>();
            using (var stream = System.IO.File.Open(rutaarchivo, FileMode.Open, FileAccess.Read))
            {
                using (var reader = ExcelReaderFactory.CreateReader(stream))
                {
                    do
                    {
                        //if (reader.Name.ToLower() == "codigos")
                        //{
                        int columnsCount = reader.FieldCount;
                        while (reader.Read())
                        {
                            if (reader.Depth == 0)
                            {
                                for (int i = 0; i < columnsCount; i++)
                                {
                                    keysOrder.Add(reader.GetString(i));
                                }
                            }
                            if (reader.Depth > 0)
                            {
                                Dictionary<string, string> rowsValuesDict = new Dictionary<string, string>();
                                for (int i = 0; i < columnsCount; i++)
                                {
                                    //if (reader.IsDBNull(i))
                                    //{
                                    //    rowValues.Add(string.Empty);
                                    //}
                                    //else
                                    //{
                                    //    var objValue = reader.GetValue(i);
                                    //    rowValues.Add(objValue.ToString());
                                    //}
                                    string svalue = string.Empty;
                                    if (!reader.IsDBNull(i))
                                    {
                                        svalue = reader.GetValue(i).ToString();
                                    }

                                    rowsValuesDict.Add(keysOrder[i], svalue);
                                }

                                //allRows.Add(rowValues);
                                allRowsDict.Add(rowsValuesDict);
                            }
                        }
                        //}
                    } while (reader.NextResult());
                }
            }

            List<PEEDMaterial> materiales = new List<PEEDMaterial>();
            int orden = 0;
            foreach (var rowItem in allRowsDict)
            {
                if (orden < 21)
                {
                    orden++;
                    //orden = orden + 1;
                    var material = new PEEDMaterial
                    {
                        IdPanel = idpanel,
                        NroCodigo = $"P-I-{orden:00}",
                        Orden = orden,
                        //FechaRegistro = DateTime.Now
                    };

                    for (int i = 0; i < keysOrder.Count; i++)
                    {
                        var key = keysOrder[i];
                        string svalue = string.Empty;
                        if (rowItem.Count > i)
                        {
                            svalue = !string.IsNullOrEmpty(rowItem[key]) ? rowItem[key] : string.Empty;
                            string valuelower = svalue.ToLower();
                            string keylower = key.ToLower();
                            if (keylower.Contains("resultado"))
                            {
                                material.EspecieNegativo = valuelower == "n";
                                material.EspecieV = valuelower.Contains("v");
                                material.EspecieF = valuelower.Contains("f");
                                material.EspecieM = valuelower.Contains("m");
                                material.EspecieX = valuelower.Contains("o");
                            }
                            else if (keylower == "va")
                            {
                                material.EstadioVA = valuelower == "x";
                            }
                            else if (keylower == "vs")
                            {
                                material.EstadioVS = valuelower == "x";
                            }
                            else if (keylower.Contains("vivax"))
                            {
                                int dva = 0;
                                material.DensidadVA = int.TryParse(valuelower, out dva) ? dva : 0;
                            }
                            else if (keylower == "fa")
                            {
                                material.EstadioFA = valuelower == "x";
                            }
                            else if (keylower == "fs")
                            {
                                material.EstadioFS = valuelower == "x";
                            }
                            else if (keylower.Contains("falc"))
                            {
                                int dfa = 0;
                                material.DensidadFA = int.TryParse(valuelower, out dfa) ? dfa : 0;
                            }
                            else if (keylower == "ma")
                            {
                                material.EstadioMA = valuelower == "x";
                            }
                            else if (keylower == "ms")
                            {
                                material.EstadioMS = valuelower == "x";
                            }
                            else if (keylower.Contains("malar"))
                            {
                                int dma = 0;
                                material.DensidadMA = int.TryParse(valuelower, out dma) ? dma : 0;
                            }
                            else if (keylower == "oa")
                            {
                                material.EstadioXA = valuelower == "x";
                            }
                            else if (keylower == "os")
                            {
                                material.EstadioXS = valuelower == "x";
                            }
                            else if (keylower.Contains("oval"))
                            {
                                int dxa = 0;
                                material.DensidadXA = int.TryParse(valuelower, out dxa) ? dxa : 0;
                            }
                        }
                    }

                    materiales.Add(material);
                }
            }

            var dbmateriales = new List<PEEDMaterial>();
            using (var db = DBContext.GetInstance())
            {
                dbmateriales = db.Query<PEEDMaterial>().Where(x => x.IdPanel == idpanel).ToList();
            }

            if (dbmateriales.Any())//ya existen registros, actualizarlos
            {
                dbmateriales.ForEach(dbm =>
                {
                    var nm = materiales.FirstOrDefault(x => x.Orden == dbm.Orden);
                    dbm.UsuarioEdicion = idusuarioregistro;
                    dbm.FechaEdicion = DateTime.Now;
                    dbm.EspecieNegativo = nm.EspecieNegativo;
                    dbm.EspecieF = nm.EspecieF;
                    dbm.EspecieV = nm.EspecieV;
                    dbm.EstadioVA = nm.EstadioVA;
                    dbm.EstadioVS = nm.EstadioVS;
                    dbm.DensidadVA = nm.DensidadVA;
                    dbm.EstadioFA = nm.EstadioFA;
                    dbm.EstadioFS = nm.EstadioFS;
                    dbm.DensidadFA = nm.DensidadFA;
                    //
                    dbm.EspecieM = nm.EspecieM;
                    dbm.EspecieX = nm.EspecieX;
                    dbm.EstadioMA = nm.EstadioMA;
                    dbm.EstadioMS = nm.EstadioMS;
                    dbm.DensidadMA = nm.DensidadMA;
                    dbm.EstadioXA = nm.EstadioXA;
                    dbm.EstadioXS = nm.EstadioXS;
                    dbm.DensidadXA = nm.DensidadXA;
                });

                using (var db = DBContext.GetInstance())
                {
                    //db.UpdateBatch((IEnumerable<UpdateBatch<PEEDMaterial>>)dbmateriales);
                    foreach (var material in dbmateriales)
                    {
                        db.Update(material);
                    }
                }
            }
            else
            {
                materiales.ForEach(m =>
                {
                    m.FechaRegistro = DateTime.Now;
                    m.UsuarioRegistro = idusuarioregistro;
                });

                using (var db = DBContext.GetInstance())
                {
                    db.InsertBatch(materiales);
                }
            }
        }

        public List<PEEDPanelLaboratorio> ObtenerPanelesPorRecepcionar(int idEstablecimientoUsuario)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorio>()
                       .Where(x => x.IdLaboratorioEvaluado == idEstablecimientoUsuario && x.EstadoEvaluacion == EstadoEvaluacion.Registrado)
                       .ToList();
            }
        }

        public void RecepcionarPanelCovid(PEEDPanelLaboratorioRecepcion panellabrecepcion)
        {
            var hora = DateTime.Now;
            panellabrecepcion.FechaRecepcion = panellabrecepcion.FechaRecepcion.Add(new TimeSpan(hora.Hour, hora.Minute, hora.Second));
            panellabrecepcion.FechaRegistro = DateTime.Now;

            using (var db = DBContext.GetInstance())
            {
                var panellab = db.SingleById<PEEDPanelLaboratorio>(panellabrecepcion.IdPanelLaboratorio);
                panellab.EstadoEvaluacion = EstadoEvaluacion.Recepcionado;
                panellab.FechaEdicion = DateTime.Now;
                panellab.UsuarioEdicion = panellabrecepcion.IdUsuarioRegistro;
                db.Insert(panellabrecepcion);
                db.Update(panellab, x => new { x.EstadoEvaluacion, x.FechaEdicion, x.UsuarioEdicion });
            }
        }

        public List<PEEDResultadoCabecera> ObtenerResultadosPorEvaluacion(int idEvaluacion)
        {
            using (var db = DBContext.GetInstance())
            {
                //var panelLabList = db.Query<PEEDPanelLaboratorio>()
                //.Include(x => x.Panel)
                //.Where(x => x.IdPanel == idPanel)
                //.ToList();

                var resultado = db.Query<PEEDResultadoCabecera>()
                    //.Where(x => panelLabList.Select(pl => pl.IdPanelLaboratorio).Contains(x.IdPanelLaboratorio))
                    .Include(x => x.PanelLaboratorio)
                    .Include(x => x.PanelLaboratorio.Panel)
                    .Where(x => x.PanelLaboratorio.Panel.IdEvaluacion == idEvaluacion)
                    .Where(x => x.PanelLaboratorio.Estado == 1)
                    .ToList();

                return resultado;
            }
        }

        private decimal ObtenerPorcentajeConcordancia(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialCovid>();
            var resultados = new List<VM.PEEDCOVIDResultados>();
            using (var db = DBContext.GetInstance())
            {
                materiales = db.Query<PEEDPanelLaboratorioMaterialCovid>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }

            materiales.ForEach(material =>
            {
                var item = new VM.PEEDCOVIDResultados
                {
                    CodigoMuestra = material.MaterialEvaluador.NroCodigo,
                    PanelResultado = material.Respuesta == "1" ? "POSITIVO" : "NEGATIVO",
                    PanelCtRdRp = material.MaterialEvaluador.Gen1 == GenOpciones.RdRp ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.RdRp ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.RdRp ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtE = material.MaterialEvaluador.Gen1 == GenOpciones.E ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.E ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.E ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtORF1ab = material.MaterialEvaluador.Gen1 == GenOpciones.ORF ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.ORF ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.ORF ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtS = material.MaterialEvaluador.Gen1 == GenOpciones.S ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.S ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.S ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtN = material.MaterialEvaluador.Gen1 == GenOpciones.S ? material.MaterialEvaluador.Gen1Ct : (material.MaterialEvaluador.Gen2 == GenOpciones.S ? material.MaterialEvaluador.Gen2Ct : (material.MaterialEvaluador.Gen3 == GenOpciones.S ? material.MaterialEvaluador.Gen3Ct : (material.MaterialEvaluador.Gen4 == GenOpciones.N ? material.MaterialEvaluador.Gen4Ct : string.Empty))),
                    PanelCtControlInternoEn = material.MaterialEvaluador.ControlInternoEnCt,
                    PanelCtControlInternoEx = material.MaterialEvaluador.ControlInternoExCt,

                    EvaluadoResultado = material.Respuesta == "1" ? "POSITIVO" : "NEGATIVO",
                    EvaluadoCtRdRp = material.Gen1Evaluado == GenOpciones.RdRp ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.RdRp ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.RdRp ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtE = material.Gen1Evaluado == GenOpciones.E ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.E ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.E ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtORF1ab = material.Gen1Evaluado == GenOpciones.ORF ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.ORF ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.ORF ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtS = material.Gen1Evaluado == GenOpciones.S ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.S ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.S ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtN = material.Gen1Evaluado == GenOpciones.S ? material.Gen1CtEvaluado : (material.Gen2Evaluado == GenOpciones.S ? material.Gen2CtEvaluado : (material.Gen3Evaluado == GenOpciones.S ? material.Gen3CtEvaluado : (material.Gen4Evaluado == GenOpciones.N ? material.Gen4CtEvaluado : string.Empty))),
                    EvaluadoCtControlInternoEn = material.ControlInternoEnCtEvaluado,
                    EvaluadoCtControlInternoEx = material.ControlInternoExCtEvaluado
                };

                resultados.Add(item);
            });

            int verdaderoPositivo = materiales.Count(x => x.MaterialEvaluador.Respuesta == "1");
            int positivosEvaluado = materiales.Count(x => x.Respuesta == "1");
            int verdaderoNegativo = materiales.Count(x => x.MaterialEvaluador.Respuesta == "2");
            int negativoEvaluado = materiales.Count(x => x.Respuesta == "2");
            int falsoPositivo = verdaderoPositivo < positivosEvaluado ? positivosEvaluado - verdaderoPositivo : 0;
            int falsoNegativo = verdaderoNegativo < negativoEvaluado ? negativoEvaluado - verdaderoNegativo : 0;
            decimal sensibilidad = verdaderoPositivo + falsoNegativo < 1 ? 100 : Math.Round(verdaderoPositivo / Convert.ToDecimal(verdaderoPositivo + falsoNegativo) * 100, 2);
            decimal especificidad = verdaderoNegativo + falsoPositivo < 1 ? 100 : Math.Round(verdaderoNegativo / Convert.ToDecimal(verdaderoNegativo + falsoPositivo) * 100, 2);
            decimal porcentajeconcordancia = Math.Round(100 - Convert.ToDecimal(falsoPositivo + falsoNegativo) * 100 / 10, 2);

            return porcentajeconcordancia;
        }
        private PEEDResultadoCabecera RegistrarResultadosReporte(int idPanelLaboratorio, Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>> model, int? version = null)
        {
            var lista = new List<PEEDResultadosLista>();

            var rrcabecera = new PEEDResultadoCabecera
            {
                IdPanelLaboratorio = idPanelLaboratorio,
                LabInternacional = model.Item1.Peec == 2,
                LaboratorioEvaluado = model.Item1.LaboratorioEvaluado,
                LaboratorioEvaluadoCodigoEess = model.Item1.LaboratorioEvaluadoCodigoEess,
                FechaRecepcion = model.Item1.FechaRecepcion,
                PanelCodigo = model.Item1.PanelCodigo,
                FechaFinalizacionEvaluado = model.Item1.FechaFinalizacionEvaluado,
                Lista = lista,
                ConcordanciaResultado = string.Format("{0:0.##} %", model.Item1.Resultado * 100),
                ConcordanciaEspecie = string.Format("{0:0.##} %", model.Item1.Especie * 100),
                ConcordanciaEstadio = string.Format("{0:0.##} %", model.Item1.Estadio * 100),
                ConcordanciaDensidad = string.Format("{0:0.##} %", model.Item1.Densidad * 100),
                ResultadoVPN = string.Format("{0:0.##} %", model.Item1.ResultadoVPN * 100),
                ResultadoVPP = string.Format("{0:0.##} %", model.Item1.ResultadoVPP * 100),
                ResultadoKappa = model.Item1.ResultadoKappa,
                PVVPN = string.Format("{0:0.##} %", model.Item1.PVVPN * 100),
                PVVPP = string.Format("{0:0.##} %", model.Item1.PVVPP * 100),
                PVKappa = model.Item1.PVKappa,
                PFVPN = string.Format("{0:0.##} %", model.Item1.PFVPN * 100),
                PFVPP = string.Format("{0:0.##} %", model.Item1.PFVPP * 100),
                PFKappa = model.Item1.PFKappa,
                PMVPN = string.Format("{0:0.##} %", model.Item1.PMVPN * 100),
                PMVPP = string.Format("{0:0.##} %", model.Item1.PMVPP * 100),
                PMKappa = model.Item1.PMKappa,
                PXVPN = string.Format("{0:0.##} %", model.Item1.PXVPN * 100),
                PXVPP = string.Format("{0:0.##} %", model.Item1.PXVPP * 100),
                PXKappa = model.Item1.PXKappa,
                EstadioVAsexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioVAsexualVPN * 100),
                EstadioVAsexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioVAsexualVPP * 100),
                EstadioVSexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioVSexualVPN * 100),
                EstadioVSexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioVSexualVPP * 100),
                EstadioFAsexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioFAsexualVPN * 100),
                EstadioFAsexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioFAsexualVPP * 100),
                EstadioFSexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioFSexualVPN * 100),
                EstadioFSexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioFSexualVPP * 100),
                EstadioMAsexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioMAsexualVPN * 100),
                EstadioMAsexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioMAsexualVPP * 100),
                EstadioMSexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioMSexualVPN * 100),
                EstadioMSexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioMSexualVPP * 100),
                EstadioXAsexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioXAsexualVPN * 100),
                EstadioXAsexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioXAsexualVPP * 100),
                EstadioXSexualVPN = string.Format("{0:0.##} %", model.Item1.EstadioXSexualVPN * 100),
                EstadioXSexualVPP = string.Format("{0:0.##} %", model.Item1.EstadioXSexualVPP * 100),
                //Kappa
                EstadioKVAsexual = string.Format("{0:0.##}", model.Item1.EstadioKVAsexual),
                EstadioKVSexual = string.Format("{0:0.##}", model.Item1.EstadioKVSexual),
                EstadioKFAsexual = string.Format("{0:0.##}", model.Item1.EstadioKFAsexual),
                EstadioKFSexual = string.Format("{0:0.##}", model.Item1.EstadioKFSexual),
                EstadioKMAsexual = string.Format("{0:0.##}", model.Item1.EstadioKMAsexual),
                EstadioKMSexual = string.Format("{0:0.##}", model.Item1.EstadioKMSexual),
                EstadioKXAsexual = string.Format("{0:0.##}", model.Item1.EstadioKXAsexual),
                EstadioKXSexual = string.Format("{0:0.##}", model.Item1.EstadioKXSexual),
                //
                Item1ResultadoCR = string.Format("{0:0.##}", model.Item1.Resultado * 100).Replace(",", "."),
                Item1EspecieCE = string.Format("{0:0.##}", model.Item1.Especie * 100).Replace(",", "."),
                Item1EstadioCET = string.Format("{0:0.##}", model.Item1.Estadio * 100).Replace(",", "."),
                Item1DensidadCD = string.Format("{0:0.##}", model.Item1.Densidad * 100).Replace(",", "."),
                LaboratorioEvaluadoCodigo = model.Item1.LaboratorioEvaluadoCodigo,
                Estado = 1,
                Version = version ?? 1,
                //Concordancia Por Especies
                ConcordanciaF = string.Format("{0:0.##}", model.Item1.ConcordanciaF * 100).Replace(",", "."),
                ConcordanciaV = string.Format("{0:0.##}", model.Item1.ConcordanciaV * 100).Replace(",", "."),
                ConcordanciaM = model.Item1.ConcordanciaM == -1 ? "Ocultar" : string.Format("{0:0.##}", model.Item1.ConcordanciaM * 100).Replace(",", "."),
                ConcordanciaX = model.Item1.ConcordanciaX == -1 ? "Ocultar" : string.Format("{0:0.##}", model.Item1.ConcordanciaX * 100).Replace(",", "."),
                //EvaluacionInternacional = model.Item1.EvaluacionInternacional
            };

            for (int i = 0; i < 20; i++)
            {
                var item3 = model.Item3[i];
                var item2 = model.Item2[i];
                lista.Add(new PEEDResultadosLista
                {
                    Orden = i + 1,
                    NroCodigo = item2.NroCodigo,
                    //Especie Evaluado
                    EspecieVEvaluado = item3.EspecieVEvaluado,
                    EspecieFEvaluado = item3.EspecieFEvaluado,
                    EspecieMEvaluado = item3.EspecieMEvaluado,
                    EspecieXEvaluado = item3.EspecieXEvaluado,
                    EspecieNegativoEvaluado = item3.EspecieNegativoEvaluado,
                    //Estadio Evaluado
                    EstadioVSEvaluado = item3.EstadioVSEvaluado,
                    EstadioVAEvaluado = item3.EstadioVAEvaluado,
                    EstadioFSEvaluado = item3.EstadioFSEvaluado,
                    EstadioFAEvaluado = item3.EstadioFAEvaluado,
                    EstadioMSEvaluado = item3.EstadioMSEvaluado,
                    EstadioMAEvaluado = item3.EstadioMAEvaluado,
                    EstadioXSEvaluado = item3.EstadioXSEvaluado,
                    EstadioXAEvaluado = item3.EstadioXAEvaluado,
                    //Densidad Evaluado
                    DensidadVAEvaluado = item3.DensidadVAEvaluado,
                    DensidadFAEvaluado = item3.DensidadFAEvaluado,
                    DensidadMAEvaluado = item3.DensidadMAEvaluado,
                    DensidadXAEvaluado = item3.DensidadXAEvaluado,
                    //Especie Evaluador
                    EvaluadorEspecieV = item3.MaterialEvaluador.EspecieV,
                    EvaluadorEspecieF = item3.MaterialEvaluador.EspecieF,
                    EvaluadorEspecieM = item3.MaterialEvaluador.EspecieM,
                    EvaluadorEspecieX = item3.MaterialEvaluador.EspecieX,
                    EvaluadorEspecieNegativo = item3.MaterialEvaluador.EspecieNegativo,
                    //Estadio Evaluador
                    EvaluadorEstadioVS = item3.MaterialEvaluador.EstadioVS,
                    EvaluadorEstadioVA = item3.MaterialEvaluador.EstadioVA,
                    EvaluadorEstadioFS = item3.MaterialEvaluador.EstadioFS,
                    EvaluadorEstadioFA = item3.MaterialEvaluador.EstadioFA,
                    EvaluadorEstadioMS = item3.MaterialEvaluador.EstadioMS,
                    EvaluadorEstadioMA = item3.MaterialEvaluador.EstadioMA,
                    EvaluadorEstadioXS = item3.MaterialEvaluador.EstadioXS,
                    EvaluadorEstadioXA = item3.MaterialEvaluador.EstadioXA,
                    //Densidad  Evaluador
                    EvaluadorDensidadVA = item3.MaterialEvaluador.DensidadVA,
                    EvaluadorDensidadFA = item3.MaterialEvaluador.DensidadFA,
                    EvaluadorDensidadMA = item3.MaterialEvaluador.DensidadMA,
                    EvaluadorDensidadXA = item3.MaterialEvaluador.DensidadXA,
                    Estado = 1
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(rrcabecera);

                lista.ForEach(item => { item.IdCabecera = rrcabecera.IdCabecera; });
                db.InsertBatch(lista);
            }

            return rrcabecera;
        }
        public List<PEEDMaterialBioquimica> ObtenerMaterialesBioquimica(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialBioquimica>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialBioquimica> ObtenerMaterialesBioquimica(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialBioquimica>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialBioquimica ObtenerSiguienteMaterialPorIdAnteriorBioquimica(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialBioquimica>(idMaterial);
                int nuevoOrden = ultimoMaterial.Orden == 18 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialBioquimica>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }
        public PEEDMaterialBioquimica ObtenerMaterialPorIdBioquimica(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDMaterialBioquimica>(idMaterial);
            }
        }
        public PEEDMaterialBioquimica ObtenerPrimerMaterialBioquimica(int idPanel)
        {
            var muestra = new PEEDMaterialBioquimica();
            using (var db = DBContext.GetInstance())
            {
                muestra = db.Single<PEEDMaterialBioquimica>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }

            return muestra;
        }

        public void EditarMaterialBioquimica(PEEDMaterialBioquimica material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialBioquimica>(material.idMaterialBioquimica);
                dbmaterial.idAnalizador = material.idAnalizador;
                dbmaterial.idReactivo = material.idReactivo;
                dbmaterial.idMetodo = material.idMetodo;

                db.Update(dbmaterial);
            }
        }
        public void AsignarLaboratorioAPanelBioquimica(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    FechaFinRegistro = panelLab.FechaFinRegistro,
                    FechaInicioRegistro = panelLab.FechaInicioRegistro
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialBioquimica> materialesEvaluador = new List<PEEDMaterialBioquimica>();
                materialesEvaluador = db.Query<PEEDMaterialBioquimica>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialBioquimica> materiales = new List<PEEDPanelLaboratorioMaterialBioquimica>();
                for (int i = 1; i <= 18; i++)
                {
                    materiales.Add(new PEEDPanelLaboratorioMaterialBioquimica
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        idMaterialBioquimica = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).idMaterialBioquimica : 0,
                        NroCodigo = i.ToString(),
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }
                try
                {
                    db.InsertBatch(materiales);
                }
                catch (Exception ex)
                {
                    throw ex;
                }

            }

            //
        }
        public bool VerificarIngresoResultadosEvaluadoBioq(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialBioquimica>(" where IdPanelLaboratorio = @0 and Respuesta is null", idPanel);
                return materiales.Any();
            }
        }
        public List<PEEDPanelLaboratorioMaterialBioquimica> ObtenerMaterialesEvaluadoBioquimica(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                var lista = db.Query<PEEDPanelLaboratorioMaterialBioquimica>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
                lista.ForEach(datos =>
                {
                    datos.nombreAnalitoEvaluado = int.Parse(datos.NroCodigo) > 0 ? db.SingleById<PEEDAnalito>(int.Parse(datos.NroCodigo)).nombreAnalito : "";
                    datos.nombreEquipoEvaluado = datos.idEquipoEvaluado > 0 ? db.SingleById<PEEDEquipo>(datos.idEquipoEvaluado).nombreEquipo : "";
                    datos.nombreAnalizadorEvaluado = datos.idAnalizadorEvaluado > 0 ? db.SingleById<PEEDAnalizador>(datos.idAnalizadorEvaluado).nombreAnalizador : "";
                    datos.nombreReactivoEvaluado = datos.idReactivoEvaluado > 0 ? db.SingleById<PEEDReactivo>(datos.idReactivoEvaluado).nombreReactivo : "";
                    datos.nombreMetodoEvaluado = datos.idMetodoEvaluado > 0 ? db.SingleById<PEEDMetodo>(datos.idMetodoEvaluado).nombreMetodo : "";
                });
                return lista;
            }
        }
        public List<PEEDPanelLaboratorioMaterialBioquimica> ObtenerMaterialesEvaluadoBioquimica(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                var lista = db.Query<PEEDPanelLaboratorioMaterialBioquimica>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();

                lista.ForEach(datos =>
                {
                    datos.nombreAnalitoEvaluado = int.Parse(datos.NroCodigo) > 0 ? db.SingleById<PEEDAnalito>(int.Parse(datos.NroCodigo)).nombreAnalito : "";
                    datos.nombreEquipoEvaluado = datos.idEquipoEvaluado > 0 ? db.SingleById<PEEDEquipo>(datos.idEquipoEvaluado).nombreEquipo : "";
                    datos.nombreAnalizadorEvaluado = datos.idAnalizadorEvaluado > 0 ? db.SingleById<PEEDAnalizador>(datos.idAnalizadorEvaluado).nombreAnalizador : "";
                    datos.nombreReactivoEvaluado = datos.idReactivoEvaluado > 0 ? db.SingleById<PEEDReactivo>(datos.idReactivoEvaluado).nombreReactivo : "";
                    datos.nombreMetodoEvaluado = datos.idMetodoEvaluado > 0 ? db.SingleById<PEEDMetodo>(datos.idMetodoEvaluado).nombreMetodo : "";
                });
                return lista;
            }
        }
        public PEEDPanelLaboratorioMaterialBioquimica ObtenerMaterialEvaluadoBioqPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialBioquimica>()
                    .Where(x => x.IdPanelLaboratorioMaterialBioquimica == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public PEEDPanelLaboratorioMaterialBioquimica ObtenerPrimerMaterialEvaluadoBioq(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialBioquimica>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public PEEDPanelLaboratorioMaterialBioquimica ObtenerSiguienteMaterialPorIdAnteriorEvaluadoBioquimica(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialBioquimica>(idMaterial);
                int nuevoOrden = ultimoMaterial.Orden == 18 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialBioquimica>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }

        public List<PEEDEquipo> GetEquipos()
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDEquipo>().ToList();
            }
        }

        public List<VMPEED.PEEDAnalizadorVM> GetAnalizador(int idAnalito)
        {
            using (var db = DBContext.GetInstance())
            {
                List<VM.PEEDAnalizadorVM> ListaReturn = new List<VM.PEEDAnalizadorVM>();
                var AnalitoAnalizador = db.Query<PEEDAnalitoReactivoMetodo>().Where(x => x.idAnalito == idAnalito).ToList();
                AnalitoAnalizador.ForEach(Analizador =>
                {
                    var item = new VM.PEEDAnalizadorVM
                    {
                        idAnalizador = Analizador.idAnalizador,
                        nombreAnalizador = db.SingleById<PEEDAnalizador>(Analizador.idAnalizador).nombreAnalizador
                    };
                    ListaReturn.Add(item);
                });


                return ListaReturn;
            }
        }

        public List<VMPEED.PEEDReactivoVM> GetReactivo(int idAnalito, int idAnalizador)
        {
            using (var db = DBContext.GetInstance())
            {
                List<VM.PEEDReactivoVM> ListaReturn = new List<VM.PEEDReactivoVM>();
                var AnalitoAnalizadorReactivo = db.Query<PEEDAnalitoReactivoMetodo>().Where(x => x.idAnalito == idAnalito && x.idAnalizador == idAnalizador).ToList();
                AnalitoAnalizadorReactivo.ForEach(Reactivo =>
                {
                    var item = new VM.PEEDReactivoVM
                    {
                        idReactivo = Reactivo.idReactivo,
                        nombreReactivo = db.SingleById<PEEDReactivo>(Reactivo.idReactivo).nombreReactivo
                    };
                    ListaReturn.Add(item);
                });


                return ListaReturn;
            }
        }
        public List<VMPEED.PEEDMetodoVM> GetMetodo(int idAnalito, int idAnalizador, int idReactivo)
        {
            using (var db = DBContext.GetInstance())
            {
                List<VM.PEEDMetodoVM> ListaReturn = new List<VM.PEEDMetodoVM>();
                var AnalitoAnalizadorReactivo = db.Query<PEEDAnalitoReactivoMetodo>().Where(x => x.idAnalito == idAnalito && x.idAnalizador == idAnalizador && x.idReactivo == idReactivo).ToList();
                AnalitoAnalizadorReactivo.ForEach(Metodo =>
                {
                    var item = new VM.PEEDMetodoVM
                    {
                        idMetodo = Metodo.idMetodo,
                        nombreMetodo = db.SingleById<PEEDMetodo>(Metodo.idMetodo).nombreMetodo
                    };
                    ListaReturn.Add(item);
                });


                return ListaReturn;
            }
        }
        public List<VMPEED.PEEDMetodoVM> GetMetodo()
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<VMPEED.PEEDMetodoVM>().ToList();
            }
        }

        List<PEEDReactivo> IRepositorioPEED.GetReactivo()
        {
            throw new NotImplementedException();
        }

        List<PEEDMetodo> IRepositorioPEED.GetMetodo()
        {
            throw new NotImplementedException();
        }
        public void EditarMaterialEvaluadoBiquimica(PEEDPanelLaboratorioMaterialBioquimica material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialBioquimica>(material.IdPanelLaboratorioMaterialBioquimica);
                dbmaterial.Respuesta = material.Respuesta;
                dbmaterial.idAnalitoEvaluado = material.idAnalitoEvaluado;
                dbmaterial.idAnalizadorEvaluado = material.idAnalizadorEvaluado;
                dbmaterial.idReactivoEvaluado = material.idReactivoEvaluado;
                dbmaterial.idMetodoEvaluado = material.idMetodoEvaluado;
                dbmaterial.idEquipoEvaluado = material.idEquipoEvaluado;
                db.Update(dbmaterial);
            }
        }
        public void FinalizarPanelEvaluadoBioquimica(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = fecharecepcionpanel ?? DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                item.Concordancia = 0;

                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia });
            }
        }
        public Tuple<VM.PEEDConcordancia, List<VM.PEEDBioquimicaResultados>, List<PEEDPanelLaboratorioMaterialBioquimica>> ObtenerResultadosDePanelBioquimica(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialBioquimica>();
            var resultados = new List<VM.PEEDBioquimicaResultados>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;
            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;

                materiales = db.Query<PEEDPanelLaboratorioMaterialBioquimica>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();

                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
                strevaluacion = evaluacion.Nombre;
                fecharrecepcionPanelLab = panelalboratoriorecepcion.FechaRecepcion;
                materiales.ForEach(material =>
                {
                    var item = new VM.PEEDBioquimicaResultados
                    {
                        PanelResultado = material.Respuesta,
                        PanelAnalito = db.SingleById<PEEDAnalito>(material.idAnalitoEvaluado).nombreAnalito,
                        PanelEquipo = material.idEquipoEvaluado == 0 ? "" : db.SingleById<PEEDEquipo>(material.idEquipoEvaluado).nombreEquipo,

                        PanelAnalizador = material.idAnalizadorEvaluado == 0 ? "" : db.SingleById<PEEDAnalizador>(material.idAnalizadorEvaluado).nombreAnalizador,
                        PanelReactivo = material.idReactivoEvaluado == 0 ? "" : db.SingleById<PEEDReactivo>(material.idReactivoEvaluado).nombreReactivo,
                        PanelMetodo = material.idMetodoEvaluado == 0 ? "" : db.SingleById<PEEDMetodo>(material.idMetodoEvaluado).nombreMetodo
                    };

                    resultados.Add(item);
                });
            }
            //Concordancia
            VM.PEEDConcordancia concordancia = new VM.PEEDConcordancia();
            concordancia.FechaRecepcion = fecharrecepcionPanelLab.HasValue ? fecharrecepcionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.FechaRegistroResultadosEvaluado = fecharegistroresultadosPanelLab.Value.ToString("dd/MM/yyyy");
            concordancia.Analista = analista;
            concordancia.ResponsableLabDiagnostico = resp1;
            concordancia.ResponsableLabReferenciaRegional = resp2;
            concordancia.nombreEvaluacion = strevaluacion;
            return new Tuple<VM.PEEDConcordancia, List<VM.PEEDBioquimicaResultados>, List<PEEDPanelLaboratorioMaterialBioquimica>>(concordancia, resultados, materiales);
        }
        public void RetirarPanelBioquimica(PEEDPanelLaboratorioRecepcion panellabrecepcion)
        {
            var hora = DateTime.Now;
            panellabrecepcion.FechaRecepcion = panellabrecepcion.FechaRecepcion.Add(new TimeSpan(hora.Hour, hora.Minute, hora.Second));
            panellabrecepcion.FechaRegistro = DateTime.Now;
            using (var db = DBContext.GetInstance())
            {
                var panellab = db.SingleById<PEEDPanelLaboratorio>(panellabrecepcion.IdPanelLaboratorio);
                panellab.EstadoEvaluacion = EstadoEvaluacion.NoParticipa;
                panellab.FechaEdicion = DateTime.Now;
                panellab.UsuarioEdicion = panellabrecepcion.IdUsuarioRegistro;
                db.Insert(panellabrecepcion);
                db.Update(panellab, x => new { x.EstadoEvaluacion, x.FechaEdicion, x.UsuarioEdicion });
            }
        }

        public List<PEEDMaterialRam> ObtenerMaterialesRam(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialRam>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }

        public List<PEEDMaterialRam> ObtenerMaterialesRam(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialRam>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }

        public PEEDMaterialRam ObtenerPrimerMaterialRam(int idPanel)
        {
            var muestra = new PEEDMaterialRam();
            using (var db = DBContext.GetInstance())
            {
                muestra = db.Single<PEEDMaterialRam>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }

            return muestra;
        }

        public PEEDMaterialRam ObtenerSiguienteMaterialPorIdAnteriorRam(int idMaterialRam)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialRam>(idMaterialRam);
                int nuevoOrden = ultimoMaterial.Orden == 5 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialRam>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }
        public void EditarMaterialRam(PEEDMaterialRam materialRam)
        {
            //var Antibiotios = new PEEDPanel().Antibioticos;

            using (var db = DBContext.GetInstance())
            {
                //var antibioticos = ConfigurationManager.AppSettings["Antibioticos"].ToString().Split(',');
                //var Listantibioticos = new List<Antibiotico>();

                var dbmaterial = db.SingleById<PEEDMaterialRam>(materialRam.IdMaterialRam);

                //var dbAntibioticos = db.Fetch<PEEDAntibiotico>("WHERE IdMaterialRam = @0", materialRam.IdMaterialRam);

                // Convertir las listas a conjuntos para facilitar la comparación
                //var nuevosAntibioticos = new HashSet<string>(materialRam.Antibiotico); // lista de antibióticos del material
                //var antiguosAntibioticos = new HashSet<string>(dbAntibioticos.Select(a => a.Nombre));

                //// Eliminar antibióticos que ya no están en la nueva lista
                //foreach (var antibiotico in antiguosAntibioticos)
                //{
                //    if (!nuevosAntibioticos.Contains(antibiotico))
                //    {
                //        // Eliminar el antibiótico de la base de datos
                //        db.Execute("DELETE FROM PEEDAntibiotico WHERE IdMaterialRam = @0 AND Nombre = @1", materialRam.IdMaterialRam, antibiotico);
                //    }
                //}


                dbmaterial.tipoIdentificacion = materialRam.tipoIdentificacion;
                dbmaterial.especie = materialRam.especie;
                dbmaterial.genero = materialRam.genero;
                dbmaterial.Antibiotico = materialRam.Antibiotico;
                dbmaterial.mecanismoResistencia = materialRam.mecanismoResistencia;
                dbmaterial.resumen = materialRam.resumen;
                dbmaterial.observaciones = materialRam.observaciones;
                dbmaterial.identificacionBioquimica = materialRam.identificacionBioquimica;

                dbmaterial.otroTipoIdentiicacion = materialRam.otroTipoIdentiicacion;


                db.Update(dbmaterial);
            }
        }
        public List<PEEDRamGenero> ObtenerGenero()
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDRamGenero>().Where(x => x.Estado == 1).ToList();
            }
        }
        public List<PEEDRamGenero> ObtenerGenero(int id)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDRamGenero>().Where(x => x.Id == id && x.Estado == 1).ToList();
            }
        }
        public List<PEEDRamEspecie> ObtenerGeneroEspecie(int id)
        {
            var a = new PEEDRamEspecie();
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDRamEspecie>()
                     .Where(x => x.GeneroId == id && x.Estado == 1)
                     .Distinct()
                     .ToList();
            }
        }
        public List<PEEDRamEspecie> ObtenerGeneroEspecie(int idEspecie, int idGenero)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDRamEspecie>()
                     .Where(x => x.GeneroId == idGenero && x.Id == idEspecie && x.Estado == 1)
                     .Distinct()
                     .ToList();
            }
        }
        public List<PEEDMecanismo> ObtenerMecanismo()
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMecanismo>().Where(x => x.Estado == 1).ToList();
            }
        }
        //public PEEDRamGenero ObtenerGeneroConEspecies(int generoId)
        //{
        //    PEEDRamGenero genero = new PEEDRamGenero();
        //    using (var db = DBContext.GetInstance())
        //    {
        //        var sql = @"SELECT g.IdGenero, g.Nombre AS GeneroNombre, 
        //               e.EspecieId, e.Nombre AS EspecieNombre  FROM PEEDRamGenero g INNER JOIN PEEDRamEspecie e ON g.IdGenero = e.IdGenero WHERE g.IdGenero = @0";


        //        //var results = db.FetchOneToMany<PEEDRamGenero, PEEDRamEspecie>(x => x.Especies, sql, generoId);

        //        var lookup = new Dictionary<int, PEEDRamGenero>();

        //        db.Fetch<PEEDRamGenero, PEEDRamEspecie, PEEDRamGenero>((g, e) =>
        //        {
        //            // Si el genero aún no está en el diccionario, lo agregamos
        //            if (!lookup.TryGetValue(g.IdGenero, out var genero))
        //            {
        //                genero = g;
        //                genero.Especies = new List<PEEDRamEspecie>(); // Inicializamos la lista de especies
        //                lookup.Add(g.IdGenero, genero);
        //            }

        //            // Si la especie no es nula, la añadimos a la lista de especies del genero
        //            if (e != null)
        //            {
        //                genero.Especies.Add(e);
        //            }

        //            return genero; // El valor de retorno no es muy importante aquí
        //        }, sql, generoId);

        //    }


        //    // Usamos `FetchOneToMany` para mapear la relación uno a muchos
        //    return genero;
        //}
        public PEEDMaterialRam ObtenerMaterialPorIdRam(int idMaterialRam)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDMaterialRam>(idMaterialRam);
            }
        }

        public void AsignarLaboratorioAPanelRam(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    FechaFinRegistro = panelLab.FechaFinRegistro,
                    FechaInicioRegistro = panelLab.FechaInicioRegistro
                };

                db.Insert(nuevoPanelLab);

                List<PEEDMaterialRam> materialesEvaluador = new List<PEEDMaterialRam>();
                materialesEvaluador = db.Query<PEEDMaterialRam>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialRam> materiales = new List<PEEDPanelLaboratorioMaterialRam>();

                for (int i = 1; i <= 5; i++)
                {
                    materiales.Add(new PEEDPanelLaboratorioMaterialRam
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialRam = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialRam : 0,
                        NroCodigo = materialesEvaluador.First(x => x.Orden == i).NroCodigo,
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i,
                        especie = "-1",
                        genero = "-1",
                        tipoIdentificacion = -1,

                        Antibiotico = materialesEvaluador.Any(x => x.Orden == i) ? AntibioticoInicialEvaluado(materialesEvaluador.First(x => x.Orden == i).Antibiotico) :
                        AntibioticoInicial(db),
                        mecanismoResistenciajs = MecanismoInicial(db)
                    });
                }
                try
                {
                    db.InsertBatch(materiales);
                }
                catch (Exception ex)
                {
                    throw ex;
                }

            }

            //
        }
        string AntibioticoInicialEvaluado(string strAntibioticos)
        { // Deserializamos el JSON en una lista de objetos
            List<Antibiotico> listaAntibioticos = JsonConvert.DeserializeObject<List<Antibiotico>>(strAntibioticos);

            // Reemplazamos el valor de Interpretacion para que quede vacío
            foreach (var antibiotico in listaAntibioticos)
            {
                antibiotico.valorCIM = "";
                antibiotico.valorDD = "";
                antibiotico.interpretacion = "";
            }

            return JsonConvert.SerializeObject(listaAntibioticos.Where(x => x.selected == 1).ToList(), Formatting.Indented);
        }
        string AntibioticoInicial(Database db)
        {
            var Listantibioticos = new List<Antibiotico>();
            foreach (var item in db.Query<PEEDAntibiotico>().ToList())
            {
                Listantibioticos.Add(new Antibiotico { nombreAntibiotico = item.Nombre, valorDD = "", valorCIM = "", interpretacion = "", selected = 0 });
            }

            return JsonConvert.SerializeObject(Listantibioticos, Formatting.Indented);
        }
        string MecanismoInicial(Database db)
        {
            var ListaMecanismo = new List<Mecanismo>();

            foreach (var item in db.Query<PEEDMecanismo>().ToList())
            {
                ListaMecanismo.Add(new Mecanismo { Id = item.Id, Glosa = item.Glosa, selected = 0 });
            }
            return JsonConvert.SerializeObject(ListaMecanismo, Formatting.Indented);
        }
        public PEEDPanelLaboratorioMaterialRam ObtenerSiguienteMaterialRamPorIdAnteriorEvaluado(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialRam>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDPanelLaboratorioMaterialRam();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialRam>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public PEEDPanelLaboratorioMaterialRam ObtenerPrimerMaterialRamEvaluado(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialRam>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public string ObtenerResumenMaterial(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDMaterialRam>(" where idMaterialRam = @0", idMaterial).resumen;
            }
        }
        public List<PEEDPanelLaboratorioMaterialRam> ObtenerMaterialesRamEvaluado(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialRam>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialRam> ObtenerMaterialesRamEvaluado(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialRam>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialRam ObtenerMaterialRamEvaluadoPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialRam>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterialRam == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public void EditarMaterialRamEvaluado(PEEDPanelLaboratorioMaterialRam material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialRam>(material.IdPanelLaboratorioMaterialRam);

                dbmaterial.tipoIdentificacion = material.tipoIdentificacion;
                dbmaterial.especie = material.especie;
                dbmaterial.genero = material.genero;
                dbmaterial.Antibiotico = material.Antibiotico;
                dbmaterial.mecanismoResistenciajs = material.mecanismoResistenciajs;
                dbmaterial.tipoIdentificacionAutomatizada = material.tipoIdentificacionAutomatizada;
                dbmaterial.otroTipoIdentiicacion = material.otroTipoIdentiicacion;
                dbmaterial.observaciones = material.observaciones;

                dbmaterial.Spot_Colistin = material.Spot_Colistin;
                dbmaterial.Inmunolateralidad = material.Inmunolateralidad;
                dbmaterial.Blue_Carba = material.Blue_Carba;

                dbmaterial.EDTA_SMA = material.EDTA_SMA;
                dbmaterial.APB = material.APB;
                dbmaterial.Test_Modificado_Hodge = material.Test_Modificado_Hodge;
                dbmaterial.BLEE = material.BLEE;

                dbmaterial.FechaRegistroEvaluado = material.FechaRegistroEvaluado;

                db.Update(dbmaterial);
            }
        }
        public bool VerificarIngresoResultadosRamEvaluado(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialRam>(" where IdPanelLaboratorio = @0 and especie is null and genero = 0 and mecanismoResistencia is null", idPanel);
                return materiales.Any();
            }
        }
        public void FinalizarPanelEvaluadoRam(int IdPanelLaboratorio, int usuarioFinalizacion, DateTime? fecharecepcionpanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;
                item.FechaRecepcion = fecharecepcionpanel ?? DateTime.Now;
                item.FechaFinalizacion = DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;

                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion });
            }
        }
        /*
        public PEEDResultadoCabeceraRam ObtenerResultadosRam(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialRam>();
            var resultados = new List<VM.PEEDResultadosRam>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;
            var resultado = new PEEDResultadoCabeceraRam();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabeceraRam>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);
                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosListaRam>().Where(x => x.IdCabeceraRam == resultado.IdCabeceraRam && x.Estado == 1).ToList();
                }
            }
            //Concordancia
            if (resultado.IdPanelLaboratorio == 0)
            {
                var tuple = ObtenerResultadosDePanelRam(idPanelLaboratorio);
                //resultado = RegistrarResultadosReporteRam(idPanelLaboratorio, tuple);
            }

            return resultado;
        }
        */
        public Tuple<VM.PEEDConcordanciaRam, List<VM.PEEDResultadosRam>, List<PEEDPanelLaboratorioMaterialRam>> ObtenerResultadosDePanelRam(int idPanelLaboratorio)
        {
            return null;
            //var materiales = new List<PEEDPanelLaboratorioMaterialRam>();
            //var resultados = new List<VM.PEEDResultadosRam>();
            //string labEvaluado = string.Empty;
            //string labEvaluadoCodigoEess = string.Empty;//abreviatura para reporte general
            //string labEvaluadoCodigo = string.Empty;
            //DateTime? fechafinalizacionPanel = null;
            //DateTime? fechafinalizacionPanelLab = null;
            //string codigoPanel = string.Empty;
            //string analista = string.Empty;
            //string resp1 = string.Empty;
            //string resp2 = string.Empty;
            //int peec = 0;
            //bool evaluacionInternacional = false;
            //using (var db = DBContext.GetInstance())
            //{
            //    var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

            //    var evaluacion = db.Query<PEEDEvaluacion>().Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
            //    labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;// + " - " + panelLaboratorio.LaboratorioEvaluado.Direccion;
            //    labEvaluadoCodigoEess = panelLaboratorio.LaboratorioEvaluado.CodigoEess;
            //    labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;
            //    materiales = db.Query<PEEDPanelLaboratorioMaterialRam>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            //    fechafinalizacionPanelLab = panelLaboratorio.FechaFinalizacion;
            //    fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
            //    codigoPanel = panelLaboratorio.Panel.NroCodigo;
            //    analista = panelLaboratorio.Analista;
            //    resp1 = panelLaboratorio.ResponsableLabDiagnostico;
            //    resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
            //    peec = db.SingleById<Establecimiento>(panelLaboratorio.IdLaboratorioEvaluado).Peec ?? 0;
            //    evaluacionInternacional = evaluacion.EsInternacional;
            //}

            //materiales.ForEach(material =>
            //{
            //    var item = new VM.PEEDResultadosRam///
            //    {
            //        NroCodigo = material.NroCodigo,
            //ResultadoMatch =

            //!string.IsNullOrEmpty(material.MaterialEvaluador.especie.ToString()) ?

            //(material.MaterialEvaluador.especie == material.especie ? "NN" : "PN") :

            //(material.MaterialEvaluador.EspecieF == material.EspecieFEvaluado && material.MaterialEvaluador.EspecieV == material.EspecieVEvaluado ? "PP" :

            //(!material.MaterialEvaluador.EspecieNegativo && !material.EspecieNegativoEvaluado ? "PP" : "NP")),


            //CEtVA = material.MaterialEvaluador.EstadioVA && material.EstadioVAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioVA ? "NP" : (material.EstadioVAEvaluado ? "PN" : "NN")),

            //CEtVS = material.MaterialEvaluador.EstadioVS && material.EstadioVSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioVS ? "NP" : (material.EstadioVSEvaluado ? "PN" : "NN")),

            //CEtFA = material.MaterialEvaluador.EstadioFA && material.EstadioFAEvaluado ? "PP" : (material.MaterialEvaluador.EstadioFA ? "NP" : (material.EstadioFAEvaluado ? "PN" : "NN")),

            //CEtFS = material.MaterialEvaluador.EstadioFS && material.EstadioFSEvaluado ? "PP" : (material.MaterialEvaluador.EstadioFS ? "NP" : (material.EstadioFSEvaluado ? "PN" : "NN")),

            //EspeciePV = material.EstadioVAEvaluado || material.EstadioVSEvaluado ?
            //(material.MaterialEvaluador.EstadioVA || material.MaterialEvaluador.EstadioVS ? "PP" : "PN")
            //:
            //(material.MaterialEvaluador.EstadioVA || material.MaterialEvaluador.EstadioVS ? "NP" : "NN"),

            //EspeciePF = material.EstadioFAEvaluado || material.EstadioFSEvaluado ?
            //(material.MaterialEvaluador.EstadioFA || material.MaterialEvaluador.EstadioFS ? "PP" : "PN")
            //:
            //(material.MaterialEvaluador.EstadioFA || material.MaterialEvaluador.EstadioFS ? "NP" : "NN")
            //    };

            //    if (item.ResultadoMatch == "PP")
            //    {
            //        if (material.MaterialEvaluador.DensidadVA == 0)
            //        {
            //            item.DensidadPV = material.DensidadVAEvaluado == 0 ? 0.5m : 0;
            //        }
            //        else
            //        {
            //            if (material.MaterialEvaluador.DensidadVA >= 1 && material.MaterialEvaluador.DensidadVA <= 50)
            //            {
            //                item.DensidadPV = material.DensidadVAEvaluado >= 1 && material.DensidadVAEvaluado <= 75 ? 0.5m : 0;
            //            }
            //            else
            //            {
            //                item.DensidadPV = material.DensidadVAEvaluado <= (material.MaterialEvaluador.DensidadVA * 1.25) && material.DensidadVAEvaluado >= material.MaterialEvaluador.DensidadVA * 0.75 ? 0.5m : 0;
            //            }
            //        }

            //        if (material.MaterialEvaluador.DensidadFA == 0)
            //        {
            //            item.DensidadPF = material.DensidadFAEvaluado == 0 ? 0.5m : 0;
            //        }
            //        else
            //        {
            //            if (material.MaterialEvaluador.DensidadFA >= 1 && material.MaterialEvaluador.DensidadFA <= 50)
            //            {
            //                item.DensidadPF = material.DensidadFAEvaluado >= 1 && material.DensidadFAEvaluado <= 75 ? 0.5m : 0;
            //            }
            //            else
            //            {
            //                item.DensidadPF = material.DensidadFAEvaluado <= (material.MaterialEvaluador.DensidadFA * 1.25) && material.DensidadFAEvaluado >= material.MaterialEvaluador.DensidadFA * 0.75 ? 0.5m : 0;
            //            }
            //        }
            //    }

            //    resultados.Add(item);
            //});

            ////Concordancia
            //VM.PEEDConcordanciaRam concordancia = new VM.PEEDConcordanciaRam();
            //concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            //concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            //concordancia.PanelCodigo = codigoPanel;
            //concordancia.LaboratorioEvaluado = labEvaluado;
            //concordancia.LaboratorioEvaluadoCodigoEess = labEvaluadoCodigoEess;//abreviatura para reporte general
            //concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            //concordancia.Resultado = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.ResultadoValor ? 1 : 0)) / 20, 4);
            //concordancia.Estadio = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.CEtValor.HasValue ? x.CEtValor.Value : 0)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
            //concordancia.Especie = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.EspecieValor.HasValue ? x.EspecieValor.Value : 0)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
            //concordancia.Densidad = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.DensidadValor.HasValue ? x.DensidadValor.Value : 0)) / (20 - materiales.Count(x => x.MaterialEvaluador.EspecieNegativo)), 4);
            ////

            ////
            //decimal resultadoNN = resultados.Count(x => x.ResultadoMatch == "NN");
            //decimal resultadoNP = resultados.Count(x => x.ResultadoMatch == "NP");
            //decimal resultadoPN = resultados.Count(x => x.ResultadoMatch == "PN");
            //decimal resultadoPP = resultados.Count(x => x.ResultadoMatch == "PP");

            //////Sumatorias Horizontales
            //decimal resultadoSumNNNPH = resultadoNN + resultadoNP;
            //decimal resultadoSumPNPPH = resultadoPN + resultadoPP;

            //////Sumatorias Verticales
            //decimal resultadoSumNNNPV = resultadoNN + resultadoPN;
            //decimal resultadoSumPNPPV = resultadoNP + resultadoPP;

            //////Sumatoria Diagonal
            //decimal resultadoSumPNPPD = resultadoSumNNNPV + resultadoSumPNPPV;

            //decimal p0 = resultadoSumPNPPD == 0 ? 0 : Math.Round((resultadoNN + resultadoPP) / resultadoSumPNPPD, 4);
            //decimal p1 = resultadoSumPNPPD == 0 ? 0 : (Math.Round((resultadoSumNNNPH / resultadoSumPNPPD), 4) * Math.Round((resultadoSumNNNPV / resultadoSumPNPPD), 4)) + (Math.Round((resultadoSumPNPPH / resultadoSumPNPPD), 4) * Math.Round((resultadoSumPNPPV / resultadoSumPNPPD), 4));

            //concordancia.ResultadoVPN = resultadoNN + resultadoNP == 0 ? 0 : Math.Round(resultadoNN / (resultadoNN + resultadoNP), 4);
            //concordancia.ResultadoVPP = resultadoPN + resultadoPP == 0 ? 0 : Math.Round(resultadoPP / (resultadoPN + resultadoPP), 4);
            //concordancia.ResultadoKappa = Math.Round((p0 - p1) / (1 - p1), 1);

            ////Concordancia P.Vivax
            //decimal resultadoPVNN = resultados.Count(x => x.EspeciePV == "NN");
            //decimal resultadoPVNP = resultados.Count(x => x.EspeciePV == "NP");
            //decimal resultadoPVPN = resultados.Count(x => x.EspeciePV == "PN");
            //decimal resultadoPVPP = resultados.Count(x => x.EspeciePV == "PP");

            //////Sumatorias Horizontales
            //decimal resultadoSumPVNNNPH = resultadoPVNN + resultadoPVNP;
            //decimal resultadoSumPVPNPPH = resultadoPVPN + resultadoPVPP;

            //////Sumatorias Verticales
            //decimal resultadoSumPVNNNPV = resultadoPVNN + resultadoPVPN;
            //decimal resultadoSumPVPNPPV = resultadoPVNP + resultadoPVPP;

            //////Sumatoria Diagonal
            //decimal resultadoSumPVPNPPD = resultadoSumPVNNNPV + resultadoSumPVPNPPV;

            //decimal pPV0 = resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoPVNN + resultadoPVPP) / resultadoSumPVPNPPD, 4);
            //decimal pPV1 = resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoSumPVNNNPH / resultadoSumPVPNPPD), 4) * Math.Round((resultadoSumPVNNNPV / resultadoSumPVPNPPD), 4) + Math.Round((resultadoSumPVPNPPH / resultadoSumPVPNPPD), 4) * Math.Round((resultadoSumPVPNPPV / resultadoSumPVPNPPD), 4);

            //concordancia.PVVPN = resultadoPVNN + resultadoPVNP == 0 ? 0 : Math.Round(resultadoPVNN / (resultadoPVNN + resultadoPVNP), 4);
            //concordancia.PVVPP = resultadoPVPN + resultadoPVPP == 0 ? 0 : Math.Round(resultadoPVPP / (resultadoPVPN + resultadoPVPP), 4);
            //concordancia.PVKappa = Math.Round((pPV0 - pPV1) / (1 - pPV1), 1);

            ////Concordancia por Especies
            //concordancia.ConcordanciaV = resultadoPVNN + resultadoPVPP == 0 || resultadoSumPVPNPPD == 0 ? 0 : Math.Round((resultadoPVNN + resultadoPVPP) / resultadoSumPVPNPPD, 4);

            ////Concordancia P.Falciparum
            //decimal resultadoPFNN = resultados.Count(x => x.EspeciePF == "NN");
            //decimal resultadoPFNP = resultados.Count(x => x.EspeciePF == "NP");
            //decimal resultadoPFPN = resultados.Count(x => x.EspeciePF == "PN");
            //decimal resultadoPFPP = resultados.Count(x => x.EspeciePF == "PP");

            //////Sumatorias Horizontales
            //decimal resultadoSumPFNNNPH = resultadoPFNN + resultadoPFNP;
            //decimal resultadoSumPFPNPPH = resultadoPFPN + resultadoPFPP;

            //////Sumatorias Verticales
            //decimal resultadoSumPFNNNPV = resultadoPFNN + resultadoPFPN;
            //decimal resultadoSumPFPNPPV = resultadoPFNP + resultadoPFPP;

            //////Sumatoria Diagonal
            //decimal resultadoSumPFPNPPD = resultadoSumPFNNNPV + resultadoSumPFPNPPV;

            //decimal pPF0 = resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoPFNN + resultadoPFPP) / resultadoSumPFPNPPD, 4);
            //decimal pPF1 = resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoSumPFNNNPH / resultadoSumPFPNPPD), 4) * Math.Round((resultadoSumPFNNNPV / resultadoSumPFPNPPD), 4) + Math.Round((resultadoSumPFPNPPH / resultadoSumPFPNPPD), 4) * Math.Round((resultadoSumPFPNPPV / resultadoSumPFPNPPD), 4);

            //concordancia.PFVPN = resultadoPFNN + resultadoPFNP == 0 ? 0 : Math.Round(resultadoPFNN / (resultadoPFNN + resultadoPFNP), 4);
            //concordancia.PFVPP = resultadoPFPN + resultadoPFPP == 0 ? 0 : Math.Round(resultadoPFPP / (resultadoPFPN + resultadoPFPP), 4);
            //concordancia.PFKappa = Math.Round((pPF0 - pPF1) / (1 - pPF1), 1);

            ////Concordancia por Especies
            //concordancia.ConcordanciaF = resultadoPFNN + resultadoPFPP == 0 || resultadoSumPFPNPPD == 0 ? 0 : Math.Round((resultadoPFNN + resultadoPFPP) / resultadoSumPFPNPPD, 4);
            ////////////////////////////////Estadio

            //// Vivax Asexuado
            //decimal vaNN = resultados.Count(x => x.CEtVA == "NN");
            //decimal vaNP = resultados.Count(x => x.CEtVA == "NP");
            //decimal vaPN = resultados.Count(x => x.CEtVA == "PN");
            //decimal vaPP = resultados.Count(x => x.CEtVA == "PP");

            //concordancia.EstadioVAsexualVPN = vaNN + vaNP == 0 ? 0 : Math.Round(vaNN / (vaNN + vaNP), 4);
            //concordancia.EstadioVAsexualVPP = vaPN + vaPP == 0 ? 0 : Math.Round(vaPP / (vaPN + vaPP), 4);

            //////Sumatoria Diagonal
            //decimal vaSumDiagonal = vaNN + vaNP + vaPN + vaPP;

            //decimal p0EVA = vaSumDiagonal == 0 ? 0 : Math.Round((vaNN + vaPP) / vaSumDiagonal, 4);
            //decimal p1EVA = vaSumDiagonal == 0 ? 0 : Math.Round(((vaNN + vaNP) / vaSumDiagonal), 4) * Math.Round(((vaNN + vaPN) / vaSumDiagonal), 4) + Math.Round(((vaPN + vaPP) / vaSumDiagonal), 4) * Math.Round(((vaNP + vaPP) / vaSumDiagonal), 4);

            //concordancia.EstadioKVAsexual = Math.Round((p0EVA - p1EVA) / (1 - p1EVA), 1);

            //// Vivax Sexuado
            //decimal vsNN = resultados.Count(x => x.CEtVS == "NN");
            //decimal vsNP = resultados.Count(x => x.CEtVS == "NP");
            //decimal vsPN = resultados.Count(x => x.CEtVS == "PN");
            //decimal vsPP = resultados.Count(x => x.CEtVS == "PP");

            //concordancia.EstadioVSexualVPN = vsNN + vsNP == 0 ? 0 : Math.Round(vsNN / (vsNN + vsNP), 4);
            //concordancia.EstadioVSexualVPP = vsPN + vsPP == 0 ? 0 : Math.Round(vsPP / (vsPN + vsPP), 4);

            //////Sumatoria Diagonal
            //decimal vsSumDiagonal = vsNN + vsNP + vsPN + vsPP;
            //decimal p0EVS = vsSumDiagonal == 0 ? 0 : Math.Round((vsNN + vsPP) / vsSumDiagonal, 4);
            //decimal p1EVS = vsSumDiagonal == 0 ? 0 : Math.Round(((vsNN + vsNP) / vsSumDiagonal), 4) * Math.Round(((vsNN + vsPN) / vsSumDiagonal), 4) + Math.Round(((vsPN + vsPP) / vsSumDiagonal), 4) * Math.Round(((vsNP + vsPP) / vsSumDiagonal), 4);

            //concordancia.EstadioKVSexual = Math.Round((p0EVS - p1EVS) / (1 - p1EVS), 1);

            //// Falciparum Asexuado
            //decimal faNN = resultados.Count(x => x.CEtFA == "NN");
            //decimal faNP = resultados.Count(x => x.CEtFA == "NP");
            //decimal faPN = resultados.Count(x => x.CEtFA == "PN");
            //decimal faPP = resultados.Count(x => x.CEtFA == "PP");

            //concordancia.EstadioFAsexualVPN = faNN + faNP == 0 ? 0 : Math.Round(faNN / (faNN + faNP), 4);
            //concordancia.EstadioFAsexualVPP = faPN + faPP == 0 ? 0 : Math.Round(faPP / (faPN + faPP), 4);

            //////Sumatoria Diagonal
            //decimal faSumDiagonal = faNN + faNP + faPN + faPP;

            //decimal p0EFA = faSumDiagonal == 0 ? 0 : Math.Round((faNN + faPP) / faSumDiagonal, 4);
            //decimal p1EFA = faSumDiagonal == 0 ? 0 : Math.Round(((faNN + faNP) / faSumDiagonal), 4) * Math.Round(((faNN + faPN) / faSumDiagonal), 4) + Math.Round(((faPN + faPP) / faSumDiagonal), 4) * Math.Round(((faNP + faPP) / faSumDiagonal), 4);

            //concordancia.EstadioKFAsexual = 1 - p1EFA == 0 ? 0 : Math.Round((p0EFA - p1EFA) / (1 - p1EFA), 1);

            //// Falciparum Sexuado
            //decimal fsNN = resultados.Count(x => x.CEtFS == "NN");
            //decimal fsNP = resultados.Count(x => x.CEtFS == "NP");
            //decimal fsPN = resultados.Count(x => x.CEtFS == "PN");
            //decimal fsPP = resultados.Count(x => x.CEtFS == "PP");

            //concordancia.EstadioFSexualVPN = fsNN + fsNP == 0 ? 0 : Math.Round(fsNN / (fsNN + fsNP), 4);
            //concordancia.EstadioFSexualVPP = fsPN + fsPP == 0 ? 0 : Math.Round(fsPP / (fsPN + fsPP), 4);

            //////Sumatoria Diagonal
            //decimal fsSumDiagonal = fsNN + fsNP + fsPN + fsPP;
            //decimal p0EFS = fsSumDiagonal == 0 ? 0 : Math.Round((fsNN + fsPP) / fsSumDiagonal, 4);
            //decimal p1EFS = fsSumDiagonal == 0 ? 0 : Math.Round(((fsNN + fsNP) / fsSumDiagonal), 4) * Math.Round(((fsNN + fsPN) / fsSumDiagonal), 4) + Math.Round(((fsPN + fsPP) / fsSumDiagonal), 4) * Math.Round(((fsNP + fsPP) / fsSumDiagonal), 4);

            //concordancia.EstadioKFSexual = Math.Round((p0EFS - p1EFS) / (1 - p1EFS), 1);

            //concordancia.Analista = analista;
            //concordancia.ResponsableLabDiagnostico = resp1;
            //concordancia.ResponsableLabReferenciaRegional = resp2;
            //concordancia.Peec = peec;
            //concordancia.ConcordanciaM = -1;
            //concordancia.ConcordanciaX = -1;
            //concordancia.EvaluacionInternacional = evaluacionInternacional;
            //return new Tuple<VM.PEEDConcordancia, List<VM.PEEDResultados>, List<PEEDPanelLaboratorioMaterial>>(concordancia, resultados, materiales);
        }

        public Tuple<VM.PEEDConcordanciaRam, List<VM.PEEDResultadosRam>, List<PEEDPanelLaboratorioMaterialRam>> ObtenerResultadosPanelRam(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialRam>();
            var resultados = new List<VM.PEEDResultadosRam>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;

            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                //var items = db.Fetch<PEEDResultadoCabeceraRam>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);
                ////si existe, retornar esos valores
                //if (items.Any())
                //{
                //    resultado = items.First();
                //    resultado.Lista = db.Fetch<PEEDResultadosListaRam>().Where(x => x.IdCabeceraRam == resultado.IdCabeceraRam && x.Estado == 1).ToList();
                //}

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;

                materiales = db.Query<PEEDPanelLaboratorioMaterialRam>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();

                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
                strevaluacion = evaluacion.Nombre;
                //fecharrecepcionPanelLab = panelalboratoriorecepcion.FechaRecepcion;//Error no existe el campo
                List<PEEDRamGenero> generoList = ObtenerGenero();
                materiales.ForEach(material =>
                {
                    List<VMPEED.Antibiotico> antibioticoEvaluado = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.Antibiotico);
                    List<VMPEED.Antibiotico> antibioticoEvaluador = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(material.MaterialEvaluador.Antibiotico);
                    List<VMPEED.PEEDMecanismo> mecanismoEvaluado = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.mecanismoResistenciajs);
                    List<VMPEED.PEEDMecanismo> mecanismoEvaluador = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(material.MaterialEvaluador.mecanismoResistencia);
                    string identificacionEvaluado = material.genero == "-1" ? "": generoList.FirstOrDefault(x => x.Id == int.Parse(material.genero)).Codigo;
                    string identificacionEvaluador = generoList.FirstOrDefault(x => x.Id == int.Parse(material.MaterialEvaluador.genero)).Codigo;
                    string especieEvaluado = string.IsNullOrEmpty(material.especie) || material.genero == "-1" ? "" : ObtenerGeneroEspecie(int.Parse(material.genero)).FirstOrDefault(x => x.Id == int.Parse(material.especie)).Codigo;
                    string especieEvaluador = ObtenerGeneroEspecie(int.Parse(material.MaterialEvaluador.genero)).FirstOrDefault(x => x.Id == int.Parse(material.MaterialEvaluador.especie)).Codigo;
                    var item = new VM.PEEDResultadosRam
                    {
                        NroCodigo = material.NroCodigo,
                        antibioticoEvaluado = antibioticoEvaluado.Where(x => x.selected == 1).ToList(),
                        antibioticoEvaluador = antibioticoEvaluador.Where(x => x.selected == 1).ToList(),
                        mecanismoEvaluado = mecanismoEvaluado.Where(x => x.selected == 1).ToList(),
                        mecanismoEvaluador = mecanismoEvaluador.Where(x => x.selected == 1).ToList(),
                        identificacionEvaluado = identificacionEvaluado,
                        identificacionEvaluador = identificacionEvaluador,
                        especieEvaluado = especieEvaluado,
                        especieEvaluador = especieEvaluador
                    };

                    resultados.Add(item);
                });
            }

            //Concordancia
            resultados.ForEach(material =>
            {
                //concordancia genero y especie (ge)
                //baumani y baumani complex 
                if ((material.identificacionEvaluado.Contains("baumannii complex") && material.identificacionEvaluador.Contains("baumannii")) ||
                    (material.identificacionEvaluador.Contains("baumannii complex") && material.identificacionEvaluado.Contains("baumannii")))
                {
                    material.concordanciaGeneroEspecie = 100;
                }

                material.concordanciaGeneroEspecie = material.identificacionEvaluado == material.identificacionEvaluador && material.especieEvaluado == material.especieEvaluador ? 100 :
                material.identificacionEvaluado == material.identificacionEvaluador ? 50 : 0;

                if (material.concordanciaGeneroEspecie == 0)
                {
                    material.concordanciaAntibiotico = 0;
                    material.concordanciaMecanismo = 0;
                }
                else
                {
                    //concordancia antibiotico (ca)
                    int sumaAntibiotico = 0; // Suma de respuestas acertadas.
                                             // material.concordanciaAntibiotico = 100;
                    foreach (VMPEED.Antibiotico item in material.antibioticoEvaluador)
                    {
                        if (material.antibioticoEvaluado.Any(x => x.nombreAntibiotico == item.nombreAntibiotico && x.selected.ToString() == "1"))
                        {
                            sumaAntibiotico = sumaAntibiotico + retornaPuntajeAntibiotico(material.antibioticoEvaluado.Where(x => x.nombreAntibiotico == item.nombreAntibiotico).FirstOrDefault().interpretacion, item.interpretacion);
                        }
                    }
                    material.concordanciaAntibiotico = sumaAntibiotico / material.antibioticoEvaluador.Count();
                    //concordancia mecanismo (cm)
                    material.concordanciaMecanismo = 100;
                    int sumaMecanismo = 0;
                    foreach (VMPEED.PEEDMecanismo item in material.mecanismoEvaluador)
                    {
                        if (material.mecanismoEvaluado.Any(x => x.Glosa == item.Glosa))
                        {
                            sumaMecanismo = sumaMecanismo + 1;
                        }
                    }

                    if (sumaMecanismo == 0)
                    {
                        material.concordanciaMecanismo = 0;
                    }
                    else
                    {
                        int errores = 0;
                        errores = sumaMecanismo - material.mecanismoEvaluador.Count();
                        if (errores == 1)
                        {
                            material.concordanciaMecanismo = 75;
                        }
                        if (errores >= 2)
                        {
                            material.concordanciaMecanismo = 50;
                        }
                    }
                }
            });
            VM.PEEDConcordanciaRam concordancia = new VM.PEEDConcordanciaRam();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigoEess = "";//abreviatura para reporte general
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.Suceptibilidad = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaAntibiotico)) / 5, 4);//80
            concordancia.Identificacion = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaGeneroEspecie)) / 5, 4);//70
            concordancia.Mecanismo = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaMecanismo)) / 5, 4);//60


            concordancia.Resultado = Math.Round(Convert.ToDecimal(concordancia.Mecanismo + concordancia.Suceptibilidad + concordancia.Identificacion) / 3, 4);


            return new Tuple<VM.PEEDConcordanciaRam, List<VM.PEEDResultadosRam>, List<PEEDPanelLaboratorioMaterialRam>>(concordancia, resultados, materiales);
        } 
        private int retornaPuntajeAntibiotico(string respuestaEvaluado, string respuestaEvaluador)
        {
            int valorInicial = 100;
            string valorEvaluado = respuestaEvaluado.Replace("/", "").ToString();
            if (respuestaEvaluador.Contains(valorEvaluado))
            {
                valorInicial = valorInicial - 0;
            }
            //Restar -25 si cumple con las condiciones 
            else if ((valorEvaluado == "S" && respuestaEvaluador.Contains("I")) || (valorEvaluado == "R" && respuestaEvaluador.Contains("I")) || (valorEvaluado == "I" && respuestaEvaluador.Contains("S")) || (valorEvaluado == "I" && respuestaEvaluador.Contains("R")))
            {
                valorInicial = valorInicial - 25;
            }
            //Restar -50 si cumple con las condiciones 
            else if (respuestaEvaluador.Contains("S") && valorEvaluado == "R")
            {
                valorInicial = valorInicial - 50;
            }
            else if (respuestaEvaluador.Contains("R") && valorEvaluado == "S")
            {
                valorInicial = valorInicial - 100;
            }
            return valorInicial;
        }
        public PEEDResultadoCabeceraRam ObtenerResultadosRam(int idPanelLaboratorio)
        {
            var resultado = new PEEDResultadoCabeceraRam();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabeceraRam>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosListaRam>().Where(x => x.IdCabeceraRam == resultado.IdCabeceraRam && x.Estado == 1).ToList();
                    resultado.Lista.ForEach(x =>
                    {
                        x.ListaAntibioticoEvaluado = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(x.AntibioticoEvaluado);
                        x.ListaAntibioticoEvaluador = JsonConvert.DeserializeObject<List<VMPEED.Antibiotico>>(x.AntibioticoEvaluador);
                        x.ListamecanismosEvaluado = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(x.MecanismoEvaluado);
                        x.ListamecanismosEvaluador = JsonConvert.DeserializeObject<List<VMPEED.PEEDMecanismo>>(x.MecanismoEvaluador);
                    });
                }
            }

            if (resultado.IdPanelLaboratorio == 0)
            {
                var tuple = ObtenerResultadosPanelRam(idPanelLaboratorio);
                resultado = RegistrarResultadosRamReporte(idPanelLaboratorio, tuple);
            }

            return resultado;
        }
        private PEEDResultadoCabeceraRam RegistrarResultadosRamReporte(int idPanelLaboratorio, Tuple<VM.PEEDConcordanciaRam, List<VM.PEEDResultadosRam>, List<PEEDPanelLaboratorioMaterialRam>> model)
        {
            var lista = new List<PEEDResultadosListaRam>();

            var rrcabecera = new PEEDResultadoCabeceraRam
            {
                IdPanelLaboratorio = idPanelLaboratorio,
                LaboratorioEvaluado = model.Item1.LaboratorioEvaluado,
                LaboratorioEvaluadoCodigo = model.Item1.LaboratorioEvaluadoCodigo,
                LaboratorioEvaluadoCodigoEess = model.Item1.LaboratorioEvaluadoCodigoEess,
                FechaRecepcion = model.Item1.FechaRecepcion,
                PanelCodigo = model.Item1.PanelCodigo,
                FechaFinalizacionEvaluado = model.Item1.FechaFinalizacionEvaluado ?? DateTime.Now.ToShortDateString(),
                Lista = lista,
                ConcordanciaFinalResultado = string.Format("{0:0.##} %", model.Item1.Resultado),
                ConcordanciaIdentificacion = string.Format("{0:0.##} %", model.Item1.Identificacion),
                ConcordanciaSusceptibilidad = string.Format("{0:0.##} %", model.Item1.Suceptibilidad),
                ConcordanciaMecanismo = string.Format("{0:0.##} %", model.Item1.Mecanismo),
                Estado = 1
            };

            for (int i = 0; i < 5; i++)
            {
                var item2 = model.Item2[i];
                var item3 = model.Item3[i];
                lista.Add(new PEEDResultadosListaRam
                {
                    Orden = i + 1,
                    NroCodigo = item3.NroCodigo,

                    IdentificacionEvaluado = item2.identificacionEvaluado + '-' + item2.especieEvaluado,
                    IdentificacionEvaluador = item2.identificacionEvaluador + '-' + item2.especieEvaluador,
                    AntibioticoEvaluado = JsonConvert.SerializeObject(item2.antibioticoEvaluado),
                    AntibioticoEvaluador = JsonConvert.SerializeObject(item2.antibioticoEvaluador),
                    MecanismoEvaluado = JsonConvert.SerializeObject(item2.mecanismoEvaluado),
                    MecanismoEvaluador = JsonConvert.SerializeObject(item2.mecanismoEvaluador),
                    ListaAntibioticoEvaluado = item2.antibioticoEvaluado,
                    ListaAntibioticoEvaluador = item2.antibioticoEvaluador,
                    ListamecanismosEvaluado = item2.mecanismoEvaluado,
                    ListamecanismosEvaluador = item2.mecanismoEvaluador,
                    concordanciaGeneroEspecie = item2.concordanciaGeneroEspecie.ToString(),
                    concordanciaAntibiotico = item2.concordanciaAntibiotico.ToString(),
                    concordanciaMecanismo = item2.concordanciaMecanismo.ToString(),
                    Estado = 1
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(rrcabecera);

                lista.ForEach(item => { item.IdCabeceraRam = rrcabecera.IdCabeceraRam; item.Estado = 1; });
                db.InsertBatch(lista);
            }

            return rrcabecera;
        }

        public List<PEEDResultadoCabeceraRam> ObtenerPEEDResultadoCabeceraRam()
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDResultadoCabeceraRam>().ToList();
            }
        }

        public List<PEEDMaterialBaciloscopia> ObtenerMaterialesBaciloscopia(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialBaciloscopia>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialBaciloscopia> ObtenerMaterialesBaciloscopia(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialBaciloscopia>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialBaciloscopia ObtenerPrimerMaterialBaciloscopia(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDMaterialBaciloscopia>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }
        }
        public void EditarMaterialBaciloscopia(PEEDMaterialBaciloscopia material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialBaciloscopia>(material.IdMaterialBk);
                dbmaterial.ObservacionMicroscopica = material.ObservacionMicroscopica;
                dbmaterial.Resultado = material.Resultado;
                db.Update(dbmaterial);
            }
        }
        public PEEDMaterialBaciloscopia ObtenerMaterialBaciloscopiaPorId(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var material = db.SingleById<PEEDMaterialBaciloscopia>(idMaterial);
                return material;
            }
        }
        public PEEDMaterialBaciloscopia ObtenerSiguienteMaterialBaciloscopiaPorIdAnterior(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialBaciloscopia>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDMaterialBaciloscopia();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialBaciloscopia>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }

        public void AsignarLaboratorioAPanelBaciloscopia(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    Version = panelLab.Version
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialBaciloscopia> materialesEvaluador = new List<PEEDMaterialBaciloscopia>();
                materialesEvaluador = db.Query<PEEDMaterialBaciloscopia>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialBaciloscopia> materialesBk = new List<PEEDPanelLaboratorioMaterialBaciloscopia>();
                for (int i = 1; i < 11; i++)
                {
                    materialesBk.Add(new PEEDPanelLaboratorioMaterialBaciloscopia
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialBk = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialBk : 0,
                        NroCodigo = $"PEED-BK-{i:00}",
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }

                db.InsertBatch(materialesBk);
            }
        }
        public List<PEEDPanelLaboratorioMaterialBaciloscopia> ObtenerMaterialesEvaluadoBaciloscopia(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialBaciloscopia>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialBaciloscopia> ObtenerMaterialesEvaluadoBaciloscopia(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialBaciloscopia>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialBaciloscopia ObtenerPrimerMaterialEvaluadoBaciloscopia(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialBaciloscopia>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public void EditarMaterialEvaluadoBaciloscopia(PEEDPanelLaboratorioMaterialBaciloscopia material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialBaciloscopia>(material.IdPanelLaboratorioMaterialBk);
                dbmaterial.ObservacionMicroscopicaEvaluado = material.ObservacionMicroscopicaEvaluado;
                dbmaterial.ResultadoEvaluado = material.ResultadoEvaluado;
                db.Update(dbmaterial);
            }
        }
        public PEEDPanelLaboratorioMaterialBaciloscopia ObtenerMaterialEvaluadoBaciloscopiaPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialBaciloscopia>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterialBk == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public bool VerificarIngresoResultadosEvaluadoBaciloscopia(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialBaciloscopia>(" where IdPanelLaboratorio = @0 and ObservacionMicroscopicaEvaluado is null", idPanel);
                return materiales.Any();
            }
        }
        public PEEDPanelLaboratorioMaterialBaciloscopia ObtenerSiguienteMaterialBaciloscopiaPorIdAnteriorEvaluado(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialBaciloscopia>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDPanelLaboratorioMaterialBaciloscopia();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialBaciloscopia>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public void FinalizarPanelEvaluadoBaciloscopia(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = fecharecepcionpanel ?? DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                //item.Plataforma = !string.IsNullOrWhiteSpace(otrosdatos.plataformavalue) ? Convert.ToInt32(otrosdatos.plataformavalue) : 0;
                //item.PSemiAutomatica = !string.IsNullOrWhiteSpace(otrosdatos.psavalue) ? Convert.ToInt32(otrosdatos.psavalue) : 0;
                //item.KitExtraccion = !string.IsNullOrWhiteSpace(otrosdatos.kitextractorvalue) ? Convert.ToInt32(otrosdatos.kitextractorvalue) : 0;
                //item.KitAmplificador = !string.IsNullOrWhiteSpace(otrosdatos.kitamplificadorvalue) ? Convert.ToInt32(otrosdatos.kitamplificadorvalue) : 0;
                item.Analista = analista;
                item.ResponsableLabDiagnostico = resp1;
                item.ResponsableLabReferenciaRegional = resp2;
                //item.OtrosEquipo = otrosdatos.optequipootros;
                //item.OtrosExtractor = otrosdatos.optsemiautoeotros;
                //item.OtrosTermociclador = otrosdatos.optsemiautototros;
                //item.OtrosKitExtraccion = otrosdatos.optextraccionotros;
                //item.OtrosKitAmplificacion = otrosdatos.optamplificacionotros;
                item.Concordancia = ObtenerPorcentajeConcordanciaBaciloscopia(IdPanelLaboratorio);
                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Plataforma, x.PSemiAutomatica, x.KitExtraccion, x.KitAmplificador, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia, x.OtrosEquipo, x.OtrosExtractor, x.OtrosKitAmplificacion, x.OtrosKitExtraccion, x.OtrosTermociclador });
            }
        }
        private decimal ObtenerPorcentajeConcordanciaBaciloscopia(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialBaciloscopia>();
            using (var db = DBContext.GetInstance())
            {
                materiales = db.Query<PEEDPanelLaboratorioMaterialBaciloscopia>().Include(x => x.MaterialEvaluador).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }

            var valorPorcentajeConcordancia = 100 / (materiales.Count * 2);
            decimal PorcentajeConcordancia = 0;

            materiales.ForEach(material =>
            {
                if (material.ObservacionMicroscopicaEvaluado == material.MaterialEvaluador.ObservacionMicroscopica)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.ResultadoEvaluado == material.MaterialEvaluador.Resultado)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
            });

            PorcentajeConcordancia = Math.Round(PorcentajeConcordancia, 2);

            return PorcentajeConcordancia;
        }
        public PEEDResultadoCabeceraBaciloscopia ObtenerResultadosBaciloscopia(int idPanelLaboratorio)
        {
            var resultado = new PEEDResultadoCabeceraBaciloscopia();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabeceraBaciloscopia>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosListaBaciloscopia>().Where(x => x.IdCabeceraBk == resultado.IdCabeceraBk && x.Estado == 1).ToList();

                }
            }

            if (resultado.IdPanelLaboratorio == 0)
            {
                var tuple = ObtenerResultadosPanelBaciloscopia(idPanelLaboratorio);
                resultado = RegistrarResultadosBaciloscopiaReporte(idPanelLaboratorio, tuple);
            }

            return resultado;
        }

        public Tuple<VM.PEEDConcordanciaBaciloscopia, List<VM.PEEDResultadosBaciloscopia>, List<PEEDPanelLaboratorioMaterialBaciloscopia>> ObtenerResultadosPanelBaciloscopia(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialBaciloscopia>();
            var resultados = new List<VM.PEEDResultadosBaciloscopia>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;

            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;

                materiales = db.Query<PEEDPanelLaboratorioMaterialBaciloscopia>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();

                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
                strevaluacion = evaluacion.Nombre;
                //fecharrecepcionPanelLab = panelalboratoriorecepcion.FechaRecepcion;//Error no existe el campo
                materiales.ForEach(material =>
                {
                    var item = new VM.PEEDResultadosBaciloscopia
                    {
                        NroCodigo = material.NroCodigo,
                        ObservacionMicroscopicaEvaluado = material.ObservacionMicroscopicaEvaluado,
                        ObservacionMicroscopicaEvaluador = material.MaterialEvaluador.ObservacionMicroscopica,
                        ResultadoEvaluado = material.ResultadoEvaluado,
                        ResultadoEvaluador = material.MaterialEvaluador.Resultado,
                        concordanciaObsMicroscopica = (material.ObservacionMicroscopicaEvaluado == material.MaterialEvaluador.ObservacionMicroscopica)?100:0,
                        concordanciaResultado = (material.ResultadoEvaluado == material.MaterialEvaluador.Resultado)?100:0
                    };

                    resultados.Add(item);
                });
            }

            //Concordancia
            VM.PEEDConcordanciaBaciloscopia concordancia = new VM.PEEDConcordanciaBaciloscopia();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.ObservacionMicroscopica = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaObsMicroscopica)) / (resultados.Count * 2), 4);//70
            concordancia.Resultado = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaResultado)) / (resultados.Count * 2), 4);//70

            return new Tuple<VM.PEEDConcordanciaBaciloscopia, List<VM.PEEDResultadosBaciloscopia>, List<PEEDPanelLaboratorioMaterialBaciloscopia>>(concordancia, resultados, materiales);
        }

        private PEEDResultadoCabeceraBaciloscopia RegistrarResultadosBaciloscopiaReporte(int idPanelLaboratorio, Tuple<VM.PEEDConcordanciaBaciloscopia, List<VM.PEEDResultadosBaciloscopia>, List<PEEDPanelLaboratorioMaterialBaciloscopia>> model)
        {
            var lista = new List<PEEDResultadosListaBaciloscopia>();

            var rrcabecera = new PEEDResultadoCabeceraBaciloscopia
            {
                IdPanelLaboratorio = idPanelLaboratorio,
                LaboratorioEvaluado = model.Item1.LaboratorioEvaluado,
                LaboratorioEvaluadoCodigo = model.Item1.LaboratorioEvaluadoCodigo,
                FechaRecepcion = model.Item1.FechaRecepcion,
                PanelCodigo = model.Item1.PanelCodigo,
                FechaFinalizacionEvaluado = model.Item1.FechaFinalizacionEvaluado ?? DateTime.Now.ToShortDateString(),
                Lista = lista,
                ConcordanciaFinalResultado = string.Format("{0:0.##} %", model.Item1.Resultado),
                ConcordanciaFinalObsMicroscopica = string.Format("{0:0.##} %", model.Item1.ObservacionMicroscopica),
                Estado = 1
            };

            for (int i = 0; i < model.Item2.Count; i++)
            {
                var item2 = model.Item2[i];
                var item3 = model.Item3[i];
                lista.Add(new PEEDResultadosListaBaciloscopia
                {
                    Orden = i + 1,
                    NroCodigo = item3.NroCodigo,
                    ObservacionMicroscopicaEvaluado = item2.ObservacionMicroscopicaEvaluado,
                    ResultadoEvaluado = item2.ResultadoEvaluado,
                    ObservacionMicroscopicaEvaluador = item2.ObservacionMicroscopicaEvaluador,
                    ResultadoEvaluador = item2.ResultadoEvaluador,
                    ConcordanciaObsMicroscopica = item2.concordanciaObsMicroscopica.ToString(),
                    ConcordanciaResultado = item2.concordanciaResultado.ToString(),
                    Estado = 1
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(rrcabecera);

                lista.ForEach(item => { item.IdCabeceraBk = rrcabecera.IdCabeceraBk; item.Estado = 1; });
                db.InsertBatch(lista);
            }

            return rrcabecera;
        }

        #region Dengue
        public List<PEEDMaterialDengue> ObtenerMaterialesDengue(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialDengue>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialDengue> ObtenerMaterialesDengue(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialDengue>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialDengue ObtenerSiguienteMaterialPorIdAnteriorDengue(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialDengue>(idMaterial);
                int nuevoOrden = ultimoMaterial.Orden == 18 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialDengue>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }
        public PEEDMaterialDengue ObtenerMaterialPorIdDengue(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.SingleById<PEEDMaterialDengue>(idMaterial);
            }
        }
        public PEEDMaterialDengue ObtenerPrimerMaterialDengue(int idPanel)
        {
            var muestra = new PEEDMaterialDengue();
            using (var db = DBContext.GetInstance())
            {
                muestra = db.Single<PEEDMaterialDengue>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }

            return muestra;
        }
        public void EditarMaterialDengue(PEEDMaterialDengue material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialDengue>(material.IdMaterialDengue);
                dbmaterial.Resultado = material.Resultado;
                dbmaterial.Observaciones = material.Observaciones;

                db.Update(dbmaterial);
            }
        }
        public void AsignarLaboratorioAPanelDengue(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    FechaFinRegistro = panelLab.FechaFinRegistro,
                    FechaInicioRegistro = panelLab.FechaInicioRegistro
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialDengue> materialesEvaluador = new List<PEEDMaterialDengue>();
                materialesEvaluador = db.Query<PEEDMaterialDengue>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialDengue> materiales = new List<PEEDPanelLaboratorioMaterialDengue>();
                for (int i = 1; i <= 5; i++)
                {
                    materiales.Add(new PEEDPanelLaboratorioMaterialDengue
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialDengue = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialDengue : 0,
                        NroCodigo = i.ToString(),
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }
                try
                {
                    db.InsertBatch(materiales);
                }
                catch (Exception ex)
                {
                    throw ex;
                }

            }

            //
        }
        public bool VerificarIngresoResultadosEvaluadoDengue(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialDengue>(" where IdPanelLaboratorio = @0 and Respuesta is null", idPanel);
                return materiales.Any();
            }
        }
        public List<PEEDPanelLaboratorioMaterialDengue> ObtenerMaterialesEvaluadoDengue(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialDengue>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialDengue> ObtenerMaterialesEvaluadoDengue(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialDengue>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialDengue ObtenerMaterialEvaluadoDenguePorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialDengue>()
                    .Where(x => x.IdPanelLaboratorioMaterialDengue == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public PEEDPanelLaboratorioMaterialDengue ObtenerPrimerMaterialEvaluadoDengue(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialDengue>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public PEEDPanelLaboratorioMaterialDengue ObtenerSiguienteMaterialPorIdAnteriorEvaluadoDengue(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialDengue>(idMaterial);
                int nuevoOrden = ultimoMaterial.Orden == 18 ? 1 : ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialDengue>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public void RecepcionarPanelDengue(PEEDPanelLaboratorioRecepcion panellabrecepcion)
        {
            var hora = DateTime.Now;
            panellabrecepcion.FechaRecepcion = panellabrecepcion.FechaRecepcion.Add(new TimeSpan(hora.Hour, hora.Minute, hora.Second));
            panellabrecepcion.FechaRegistro = DateTime.Now;

            using (var db = DBContext.GetInstance())
            {
                var panellab = db.SingleById<PEEDPanelLaboratorio>(panellabrecepcion.IdPanelLaboratorio);
                panellab.EstadoEvaluacion = EstadoEvaluacion.Recepcionado;
                panellab.FechaEdicion = DateTime.Now;
                panellab.UsuarioEdicion = panellabrecepcion.IdUsuarioRegistro;
                db.Insert(panellabrecepcion);
                db.Update(panellab, x => new { x.EstadoEvaluacion, x.FechaEdicion, x.UsuarioEdicion });
            }
        }
        public void FinalizarPanelEvaluadoDengue(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = fecharecepcionpanel ?? DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                item.Concordancia = 0;

                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia });
            }
        }
        public void EditarMaterialEvaluadoDengue(PEEDPanelLaboratorioMaterialDengue material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialDengue>(material.IdPanelLaboratorioMaterialDengue);
                dbmaterial.Resultado = material.Resultado;
                dbmaterial.DensidadOpcion = material.DensidadOpcion;
                dbmaterial.ValorCorte = material.ValorCorte;
                dbmaterial.DO_VC = material.DO_VC;
                db.Update(dbmaterial);
            }
        }

        public PEEDResultadoCabeceraDengue ObtenerResultadoDengue(int idPanelLaboratorio)
        {
            throw new NotImplementedException();
        }
        #endregion

        #region Leptospirosis
        public List<PEEDMaterialLeptospirosis> ObtenerMaterialesLeptospirosis(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialLeptospirosis>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialLeptospirosis> ObtenerMaterialesLeptospirosis(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialLeptospirosis>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialLeptospirosis ObtenerPrimerMaterialLeptospirosis(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDMaterialLeptospirosis>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }
        }
        public void EditarMaterialLeptospirosis(PEEDMaterialLeptospirosis material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialLeptospirosis>(material.IdMaterialBk);
                dbmaterial.ObservacionMicroscopica = material.ObservacionMicroscopica;
                dbmaterial.Resultado = material.Resultado;
                db.Update(dbmaterial);
            }
        }
        public PEEDMaterialLeptospirosis ObtenerMaterialLeptospirosisPorId(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var material = db.SingleById<PEEDMaterialLeptospirosis>(idMaterial);
                return material;
            }
        }
        public PEEDMaterialLeptospirosis ObtenerSiguienteMaterialLeptospirosisPorIdAnterior(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialLeptospirosis>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDMaterialLeptospirosis();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialLeptospirosis>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }

        public void AsignarLaboratorioAPanelLeptospirosis(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    Version = panelLab.Version
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialLeptospirosis> materialesEvaluador = new List<PEEDMaterialLeptospirosis>();
                materialesEvaluador = db.Query<PEEDMaterialLeptospirosis>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialLeptospirosis> materialesBk = new List<PEEDPanelLaboratorioMaterialLeptospirosis>();
                for (int i = 1; i < 6; i++)
                {
                    materialesBk.Add(new PEEDPanelLaboratorioMaterialLeptospirosis
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialBk = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialBk : 0,
                        NroCodigo = $"PEED-BK-{i:00}",
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }

                db.InsertBatch(materialesBk);
            }
        }
        public List<PEEDPanelLaboratorioMaterialLeptospirosis> ObtenerMaterialesEvaluadoLeptospirosis(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialLeptospirosis>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialLeptospirosis> ObtenerMaterialesEvaluadoLeptospirosis(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialLeptospirosis>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialLeptospirosis ObtenerPrimerMaterialEvaluadoLeptospirosis(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialLeptospirosis>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public void EditarMaterialEvaluadoLeptospirosis(PEEDPanelLaboratorioMaterialLeptospirosis material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialLeptospirosis>(material.IdPanelLaboratorioMaterialBk);
                dbmaterial.ObservacionMicroscopicaEvaluado = material.ObservacionMicroscopicaEvaluado;
                dbmaterial.ResultadoEvaluado = material.ResultadoEvaluado;
                db.Update(dbmaterial);
            }
        }
        public PEEDPanelLaboratorioMaterialLeptospirosis ObtenerMaterialEvaluadoLeptospirosisPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialLeptospirosis>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterialBk == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public bool VerificarIngresoResultadosEvaluadoLeptospirosis(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialLeptospirosis>(" where IdPanelLaboratorio = @0 and ObservacionMicroscopicaEvaluado is null", idPanel);
                return materiales.Any();
            }
        }
        public PEEDPanelLaboratorioMaterialLeptospirosis ObtenerSiguienteMaterialLeptospirosisPorIdAnteriorEvaluado(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialLeptospirosis>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDPanelLaboratorioMaterialLeptospirosis();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialLeptospirosis>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public void FinalizarPanelEvaluadoLeptospirosis(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = fecharecepcionpanel ?? DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                //item.Plataforma = !string.IsNullOrWhiteSpace(otrosdatos.plataformavalue) ? Convert.ToInt32(otrosdatos.plataformavalue) : 0;
                //item.PSemiAutomatica = !string.IsNullOrWhiteSpace(otrosdatos.psavalue) ? Convert.ToInt32(otrosdatos.psavalue) : 0;
                //item.KitExtraccion = !string.IsNullOrWhiteSpace(otrosdatos.kitextractorvalue) ? Convert.ToInt32(otrosdatos.kitextractorvalue) : 0;
                //item.KitAmplificador = !string.IsNullOrWhiteSpace(otrosdatos.kitamplificadorvalue) ? Convert.ToInt32(otrosdatos.kitamplificadorvalue) : 0;
                item.Analista = analista;
                item.ResponsableLabDiagnostico = resp1;
                item.ResponsableLabReferenciaRegional = resp2;
                //item.OtrosEquipo = otrosdatos.optequipootros;
                //item.OtrosExtractor = otrosdatos.optsemiautoeotros;
                //item.OtrosTermociclador = otrosdatos.optsemiautototros;
                //item.OtrosKitExtraccion = otrosdatos.optextraccionotros;
                //item.OtrosKitAmplificacion = otrosdatos.optamplificacionotros;
                item.Concordancia = ObtenerPorcentajeConcordanciaLeptospirosis(IdPanelLaboratorio);
                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Plataforma, x.PSemiAutomatica, x.KitExtraccion, x.KitAmplificador, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia, x.OtrosEquipo, x.OtrosExtractor, x.OtrosKitAmplificacion, x.OtrosKitExtraccion, x.OtrosTermociclador });
            }
        }
        private decimal ObtenerPorcentajeConcordanciaLeptospirosis(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialLeptospirosis>();
            using (var db = DBContext.GetInstance())
            {
                materiales = db.Query<PEEDPanelLaboratorioMaterialLeptospirosis>().Include(x => x.MaterialEvaluador).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }

            var valorPorcentajeConcordancia = 100 / (materiales.Count * 2);
            decimal PorcentajeConcordancia = 0;

            materiales.ForEach(material =>
            {
                if (material.ObservacionMicroscopicaEvaluado == material.MaterialEvaluador.ObservacionMicroscopica)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.ResultadoEvaluado == material.MaterialEvaluador.Resultado)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
            });

            PorcentajeConcordancia = Math.Round(PorcentajeConcordancia, 2);

            return PorcentajeConcordancia;
        }
        public PEEDResultadoCabeceraLeptospirosis ObtenerResultadosLeptospirosis(int idPanelLaboratorio)
        {
            var resultado = new PEEDResultadoCabeceraLeptospirosis();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabeceraLeptospirosis>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosListaLeptospirosis>().Where(x => x.IdCabeceraBk == resultado.IdCabeceraBk && x.Estado == 1).ToList();

                }
            }

            if (resultado.IdPanelLaboratorio == 0)
            {
                var tuple = ObtenerResultadosPanelLeptospirosis(idPanelLaboratorio);
                resultado = RegistrarResultadosLeptospirosisReporte(idPanelLaboratorio, tuple);
            }

            return resultado;
        }

        public Tuple<VM.PEEDConcordanciaLeptospirosis, List<VM.PEEDResultadosLeptospirosis>, List<PEEDPanelLaboratorioMaterialLeptospirosis>> ObtenerResultadosPanelLeptospirosis(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialLeptospirosis>();
            var resultados = new List<VM.PEEDResultadosLeptospirosis>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;

            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;

                materiales = db.Query<PEEDPanelLaboratorioMaterialLeptospirosis>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();

                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
                strevaluacion = evaluacion.Nombre;
                //fecharrecepcionPanelLab = panelalboratoriorecepcion.FechaRecepcion;//Error no existe el campo
                materiales.ForEach(material =>
                {
                    var item = new VM.PEEDResultadosLeptospirosis
                    {
                        NroCodigo = material.NroCodigo,
                        ObservacionMicroscopicaEvaluado = material.ObservacionMicroscopicaEvaluado,
                        ObservacionMicroscopicaEvaluador = material.MaterialEvaluador.ObservacionMicroscopica,
                        ResultadoEvaluado = material.ResultadoEvaluado,
                        ResultadoEvaluador = material.MaterialEvaluador.Resultado,
                        concordanciaObsMicroscopica = (material.ObservacionMicroscopicaEvaluado == material.MaterialEvaluador.ObservacionMicroscopica) ? 100 : 0,
                        concordanciaResultado = (material.ResultadoEvaluado == material.MaterialEvaluador.Resultado) ? 100 : 0
                    };

                    resultados.Add(item);
                });
            }

            //Concordancia
            VM.PEEDConcordanciaLeptospirosis concordancia = new VM.PEEDConcordanciaLeptospirosis();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.ObservacionMicroscopica = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaObsMicroscopica)) / (resultados.Count * 2), 4);//70
            concordancia.Resultado = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaResultado)) / (resultados.Count * 2), 4);//70

            return new Tuple<VM.PEEDConcordanciaLeptospirosis, List<VM.PEEDResultadosLeptospirosis>, List<PEEDPanelLaboratorioMaterialLeptospirosis>>(concordancia, resultados, materiales);
        }

        private PEEDResultadoCabeceraLeptospirosis RegistrarResultadosLeptospirosisReporte(int idPanelLaboratorio, Tuple<VM.PEEDConcordanciaLeptospirosis, List<VM.PEEDResultadosLeptospirosis>, List<PEEDPanelLaboratorioMaterialLeptospirosis>> model)
        {
            var lista = new List<PEEDResultadosListaLeptospirosis>();

            var rrcabecera = new PEEDResultadoCabeceraLeptospirosis
            {
                IdPanelLaboratorio = idPanelLaboratorio,
                LaboratorioEvaluado = model.Item1.LaboratorioEvaluado,
                LaboratorioEvaluadoCodigo = model.Item1.LaboratorioEvaluadoCodigo,
                FechaRecepcion = model.Item1.FechaRecepcion,
                PanelCodigo = model.Item1.PanelCodigo,
                FechaFinalizacionEvaluado = model.Item1.FechaFinalizacionEvaluado ?? DateTime.Now.ToShortDateString(),
                Lista = lista,
                ConcordanciaFinalResultado = string.Format("{0:0.##} %", model.Item1.Resultado),
                ConcordanciaFinalObsMicroscopica = string.Format("{0:0.##} %", model.Item1.ObservacionMicroscopica),
                Estado = 1
            };

            for (int i = 0; i < model.Item2.Count; i++)
            {
                var item2 = model.Item2[i];
                var item3 = model.Item3[i];
                lista.Add(new PEEDResultadosListaLeptospirosis
                {
                    Orden = i + 1,
                    NroCodigo = item3.NroCodigo,
                    ObservacionMicroscopicaEvaluado = item2.ObservacionMicroscopicaEvaluado,
                    ResultadoEvaluado = item2.ResultadoEvaluado,
                    ObservacionMicroscopicaEvaluador = item2.ObservacionMicroscopicaEvaluador,
                    ResultadoEvaluador = item2.ResultadoEvaluador,
                    ConcordanciaObsMicroscopica = item2.concordanciaObsMicroscopica.ToString(),
                    ConcordanciaResultado = item2.concordanciaResultado.ToString(),
                    Estado = 1
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(rrcabecera);

                lista.ForEach(item => { item.IdCabeceraBk = rrcabecera.IdCabeceraBk; item.Estado = 1; });
                db.InsertBatch(lista);
            }

            return rrcabecera;
        }

        #endregion

        #region GenexpertRif
        public List<PEEDMaterialGenexpertRif> ObtenerMaterialesGenexpertRif(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialGenexpertRif>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialGenexpertRif> ObtenerMaterialesGenexpertRif(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialGenexpertRif>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialGenexpertRif ObtenerPrimerMaterialGenexpertRif(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDMaterialGenexpertRif>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }
        }
        public void EditarMaterialGenexpertRif(PEEDMaterialGenexpertRif material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialGenexpertRif>(material.IdMaterialGenexpertRif);
                dbmaterial.MycobacteriumTuberculosis = material.MycobacteriumTuberculosis;
                dbmaterial.NivelDetectado = material.NivelDetectado;
                dbmaterial.Resistencia = material.Resistencia;
                db.Update(dbmaterial);
            }
        }
        public PEEDMaterialGenexpertRif ObtenerMaterialGenexpertRifPorId(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var material = db.SingleById<PEEDMaterialGenexpertRif>(idMaterial);
                return material;
            }
        }
        public PEEDMaterialGenexpertRif ObtenerSiguienteMaterialGenexpertRifPorIdAnterior(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialGenexpertRif>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDMaterialGenexpertRif();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialGenexpertRif>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }

        public void AsignarLaboratorioAPanelGenexpertRif(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    Version = panelLab.Version
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialGenexpertRif> materialesEvaluador = new List<PEEDMaterialGenexpertRif>();
                materialesEvaluador = db.Query<PEEDMaterialGenexpertRif>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialGenexpertRif> materialesGenexpertRif = new List<PEEDPanelLaboratorioMaterialGenexpertRif>();
                for (int i = 1; i < 6; i++)
                {
                    materialesGenexpertRif.Add(new PEEDPanelLaboratorioMaterialGenexpertRif
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialGenexpertRif = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialGenexpertRif : 0,
                        NroCodigo = $"PEED-GRIF-{i:00}",
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }

                db.InsertBatch(materialesGenexpertRif);
            }
        }
        public List<PEEDPanelLaboratorioMaterialGenexpertRif> ObtenerMaterialesEvaluadoGenexpertRif(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialGenexpertRif>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialGenexpertRif> ObtenerMaterialesEvaluadoGenexpertRif(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialGenexpertRif>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialGenexpertRif ObtenerPrimerMaterialEvaluadoGenexpertRif(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialGenexpertRif>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public void EditarMaterialEvaluadoGenexpertRif(PEEDPanelLaboratorioMaterialGenexpertRif material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialGenexpertRif>(material.IdPanelLaboratorioMaterialGenexpertRif);
                dbmaterial.MycobacteriumTuberculosisEvaluado = material.MycobacteriumTuberculosisEvaluado;
                dbmaterial.NivelDetectadoEvaluado = material.NivelDetectadoEvaluado;
                dbmaterial.ResistenciaEvaluado = material.ResistenciaEvaluado;
                db.Update(dbmaterial);
            }
        }
        public PEEDPanelLaboratorioMaterialGenexpertRif ObtenerMaterialEvaluadoGenexpertRifPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialGenexpertRif>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterialGenexpertRif == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public bool VerificarIngresoResultadosEvaluadoGenexpertRif(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialGenexpertRif>(" where IdPanelLaboratorio = @0 and MycobacteriumTuberculosisEvaluado is null", idPanel);
                return materiales.Any();
            }
        }
        public PEEDPanelLaboratorioMaterialGenexpertRif ObtenerSiguienteMaterialGenexpertRifPorIdAnteriorEvaluado(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialGenexpertRif>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDPanelLaboratorioMaterialGenexpertRif();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialGenexpertRif>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public void FinalizarPanelEvaluadoGenexpertRif(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                item.Analista = analista;
                item.ResponsableLabDiagnostico = resp1;
                item.ResponsableLabReferenciaRegional = resp2;
                item.FechaEdicion = DateTime.Now;
                item.UsuarioEdicion = usuarioFinalizacion;
                item.Concordancia = ObtenerPorcentajeConcordanciaGenexpertRif(IdPanelLaboratorio);
                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Plataforma, x.PSemiAutomatica, x.KitExtraccion, x.KitAmplificador, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia, x.OtrosEquipo, x.OtrosExtractor, x.OtrosKitAmplificacion, x.OtrosKitExtraccion, x.OtrosTermociclador, x.FechaEdicion, x.UsuarioEdicion });

                //recepcion
                PEEDPanelLaboratorioRecepcion panellabrecepcion = new PEEDPanelLaboratorioRecepcion();
                panellabrecepcion.IdPanelLaboratorio = item.IdPanelLaboratorio;
                panellabrecepcion.FechaRecepcion = (DateTime)fecharecepcionpanel;
                panellabrecepcion.CriterioRecepcion = 0;
                panellabrecepcion.IdUsuarioRecepcion = item.UsuarioFinalizacion;
                panellabrecepcion.FechaRegistro = DateTime.Now;
                panellabrecepcion.IdUsuarioRegistro = item.UsuarioFinalizacion;
                db.Insert(panellabrecepcion);  
            }
        }
        private decimal ObtenerPorcentajeConcordanciaGenexpertRif(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialGenexpertRif>();
            using (var db = DBContext.GetInstance())
            {
                materiales = db.Query<PEEDPanelLaboratorioMaterialGenexpertRif>().Include(x => x.MaterialEvaluador).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }

            double valorPorcentajeConcordancia = 0; 
            valorPorcentajeConcordancia = 100.00 / (materiales.Count * 3);
            double PorcentajeConcordancia = 0;

            materiales.ForEach(material =>
            {
                if (material.MycobacteriumTuberculosisEvaluado == material.MaterialEvaluador.MycobacteriumTuberculosis)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.NivelDetectadoEvaluado == material.MaterialEvaluador.NivelDetectado)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.ResistenciaEvaluado == material.MaterialEvaluador.Resistencia)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
            });

            PorcentajeConcordancia = Math.Round(PorcentajeConcordancia, 2);

            return Convert.ToDecimal(PorcentajeConcordancia);
        }
        public PEEDResultadoCabeceraGenexpertRif ObtenerResultadosGenexpertRif(int idPanelLaboratorio)
        {
            var resultado = new PEEDResultadoCabeceraGenexpertRif();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabeceraGenexpertRif>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosListaGenexpertRif>().Where(x => x.IdCabeceraGenexpertRif == resultado.IdCabeceraGenexpertRif && x.Estado == 1).ToList();

                }
            }

            if (resultado.IdPanelLaboratorio == 0)
            {
                var tuple = ObtenerResultadosPanelGenexpertRif(idPanelLaboratorio);
                resultado = RegistrarResultadosGenexpertRifReporte(idPanelLaboratorio, tuple);
            }

            return resultado;
        }

        public Tuple<VM.PEEDConcordanciaGenexpertRif, List<VM.PEEDResultadosGenexpertRif>, List<PEEDPanelLaboratorioMaterialGenexpertRif>> ObtenerResultadosPanelGenexpertRif(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialGenexpertRif>();
            var resultados = new List<VM.PEEDResultadosGenexpertRif>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;

            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;

                materiales = db.Query<PEEDPanelLaboratorioMaterialGenexpertRif>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();

                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
                strevaluacion = evaluacion.Nombre;
                //fecharrecepcionPanelLab = panelalboratoriorecepcion.FechaRecepcion;//Error no existe el campo
                materiales.ForEach(material =>
                {
                    var item = new VM.PEEDResultadosGenexpertRif
                    {
                        NroCodigo = material.NroCodigo,
                        MycobacteriumTuberculosisEvaluado = material.MycobacteriumTuberculosisEvaluado,
                        MycobacteriumTuberculosisEvaluador = material.MaterialEvaluador.MycobacteriumTuberculosis,
                        NivelDetectadoEvaluado = material.NivelDetectadoEvaluado,
                        NivelDetectadoEvaluador = material.MaterialEvaluador.NivelDetectado,
                        ResistenciaEvaluado = material.ResistenciaEvaluado,
                        ResistenciaEvaluador = material.MaterialEvaluador.Resistencia,
                        concordanciaMycobacteriumTuberculosis = (material.MycobacteriumTuberculosisEvaluado == material.MaterialEvaluador.MycobacteriumTuberculosis) ? 100 : 0,
                        concordanciaNivelDetectado = (material.NivelDetectadoEvaluado == material.MaterialEvaluador.NivelDetectado) ? 100 : 0,
                        concordanciaResistencia = (material.ResistenciaEvaluado == material.MaterialEvaluador.Resistencia) ? 100 : 0
                    };
                    resultados.Add(item);
                });
            }

            //Concordancia
            VM.PEEDConcordanciaGenexpertRif concordancia = new VM.PEEDConcordanciaGenexpertRif();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.MycobacteriumTuberculosis = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaMycobacteriumTuberculosis)) / (resultados.Count), 2);//70
            concordancia.NivelDetectado = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaNivelDetectado)) / (resultados.Count), 2);//70
            concordancia.Resistencia = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaResistencia)) / (resultados.Count), 2);//70

            return new Tuple<VM.PEEDConcordanciaGenexpertRif, List<VM.PEEDResultadosGenexpertRif>, List<PEEDPanelLaboratorioMaterialGenexpertRif>>(concordancia, resultados, materiales);
        }

        private PEEDResultadoCabeceraGenexpertRif RegistrarResultadosGenexpertRifReporte(int idPanelLaboratorio, Tuple<VM.PEEDConcordanciaGenexpertRif, List<VM.PEEDResultadosGenexpertRif>, List<PEEDPanelLaboratorioMaterialGenexpertRif>> model)
        {
            var lista = new List<PEEDResultadosListaGenexpertRif>();

            var rrcabecera = new PEEDResultadoCabeceraGenexpertRif
            {
                IdPanelLaboratorio = idPanelLaboratorio,
                LaboratorioEvaluado = model.Item1.LaboratorioEvaluado,
                LaboratorioEvaluadoCodigo = model.Item1.LaboratorioEvaluadoCodigo,
                FechaRecepcion = model.Item1.FechaRecepcion,
                PanelCodigo = model.Item1.PanelCodigo,
                FechaFinalizacionEvaluado = DateTime.Now.ToShortDateString(),
                Lista = lista,
                ConcordanciaFinalMycobacteriumTuberculosis = string.Format("{0:0.##} %", model.Item1.MycobacteriumTuberculosis),
                ConcordanciaFinalNivelDetectado = string.Format("{0:0.##} %", model.Item1.NivelDetectado),
                ConcordanciaFinalResistencia = string.Format("{0:0.##} %", model.Item1.Resistencia),
                Estado = 1
            };

            for (int i = 0; i < model.Item2.Count; i++)
            {
                var item2 = model.Item2[i];
                var item3 = model.Item3[i];
                lista.Add(new PEEDResultadosListaGenexpertRif
                {
                    Orden = i + 1,
                    NroCodigo = item3.NroCodigo,
                    MycobacteriumTuberculosisEvaluado = item2.MycobacteriumTuberculosisEvaluado,
                    NivelDetectadoEvaluado = item2.NivelDetectadoEvaluado,
                    ResistenciaEvaluado = item2.ResistenciaEvaluado,
                    MycobacteriumTuberculosisEvaluador = item2.MycobacteriumTuberculosisEvaluador,
                    NivelDetectadoEvaluador = item2.NivelDetectadoEvaluador,
                    ResistenciaEvaluador = item2.ResistenciaEvaluador,
                    ConcordanciaMycobacteriumTuberculosis = item2.concordanciaMycobacteriumTuberculosis.ToString(),
                    ConcordanciaNivelDetectado = item2.concordanciaNivelDetectado.ToString(),
                    ConcordanciaResistencia = item2.concordanciaResistencia.ToString(),
                    Estado = 1
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(rrcabecera);

                lista.ForEach(item => { item.IdCabeceraGenexpertRif = rrcabecera.IdCabeceraGenexpertRif; item.Estado = 1; });
                db.InsertBatch(lista);
            }

            return rrcabecera;
        }
        //PEEDResultadoCabeceraGenexpertRif IRepositorioPEED.ObtenerResultadosPanelGenexpertRif(int idPanelLaboratorio)
        //{
        //    throw new NotImplementedException();
        //}
        #endregion

        #region Genexpert XDR
        public List<PEEDMaterialGenexpertXDR> ObtenerMaterialesGenexpertXDR(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialGenexpertXDR>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialGenexpertXDR> ObtenerMaterialesGenexpertXDR(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialGenexpertXDR>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialGenexpertXDR ObtenerPrimerMaterialGenexpertXDR(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDMaterialGenexpertXDR>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }
        }
        public void EditarMaterialGenexpertXDR(PEEDMaterialGenexpertXDR material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialGenexpertXDR>(material.IdMaterialGenexpertXDR);
                dbmaterial.MTB = material.MTB;
                dbmaterial.Antibiotico = material.Antibiotico;
                dbmaterial.Resistencia = material.Resistencia;
                db.Update(dbmaterial);
            }
        }
        public PEEDMaterialGenexpertXDR ObtenerMaterialGenexpertXDRPorId(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var material = db.SingleById<PEEDMaterialGenexpertXDR>(idMaterial);
                return material;
            }
        }
        public PEEDMaterialGenexpertXDR ObtenerSiguienteMaterialGenexpertXDRPorIdAnterior(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialGenexpertXDR>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDMaterialGenexpertXDR();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialGenexpertXDR>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }

        public void AsignarLaboratorioAPanelGenexpertXDR(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    Version = panelLab.Version
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialGenexpertXDR> materialesEvaluador = new List<PEEDMaterialGenexpertXDR>();
                materialesEvaluador = db.Query<PEEDMaterialGenexpertXDR>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialGenexpertXDR> materialesGenexpertXDR = new List<PEEDPanelLaboratorioMaterialGenexpertXDR>();
                for (int i = 1; i < 6; i++)
                {
                    materialesGenexpertXDR.Add(new PEEDPanelLaboratorioMaterialGenexpertXDR
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialGenexpertXDR = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialGenexpertXDR : 0,
                        NroCodigo = $"PEED-GXDR-{i:00}",
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }

                db.InsertBatch(materialesGenexpertXDR);
            }
        }
        public List<PEEDPanelLaboratorioMaterialGenexpertXDR> ObtenerMaterialesEvaluadoGenexpertXDR(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialGenexpertXDR>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialGenexpertXDR> ObtenerMaterialesEvaluadoGenexpertXDR(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialGenexpertXDR>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialGenexpertXDR ObtenerPrimerMaterialEvaluadoGenexpertXDR(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialGenexpertXDR>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public void EditarMaterialEvaluadoGenexpertXDR(PEEDPanelLaboratorioMaterialGenexpertXDR material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialGenexpertXDR>(material.IdPanelLaboratorioMaterialGenexpertXDR);
                dbmaterial.MTBEvaluado = material.MTBEvaluado;
                dbmaterial.AntibioticoEvaluado = material.AntibioticoEvaluado;
                dbmaterial.ResistenciaEvaluado = material.ResistenciaEvaluado;
                db.Update(dbmaterial);
            }
        }
        public PEEDPanelLaboratorioMaterialGenexpertXDR ObtenerMaterialEvaluadoGenexpertXDRPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialGenexpertXDR>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterialGenexpertXDR == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public bool VerificarIngresoResultadosEvaluadoGenexpertXDR(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialGenexpertXDR>(" where IdPanelLaboratorio = @0 and MTBEvaluado is null", idPanel);
                return materiales.Any();
            }
        }
        public PEEDPanelLaboratorioMaterialGenexpertXDR ObtenerSiguienteMaterialGenexpertXDRPorIdAnteriorEvaluado(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialGenexpertXDR>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDPanelLaboratorioMaterialGenexpertXDR();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialGenexpertXDR>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public void FinalizarPanelEvaluadoGenexpertXDR(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = fecharecepcionpanel ?? DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                item.Analista = analista;
                item.ResponsableLabDiagnostico = resp1;
                item.ResponsableLabReferenciaRegional = resp2;
                item.Concordancia = ObtenerPorcentajeConcordanciaGenexpertXDR(IdPanelLaboratorio);
                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Plataforma, x.PSemiAutomatica, x.KitExtraccion, x.KitAmplificador, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia, x.OtrosEquipo, x.OtrosExtractor, x.OtrosKitAmplificacion, x.OtrosKitExtraccion, x.OtrosTermociclador });
            }
        }
        private decimal ObtenerPorcentajeConcordanciaGenexpertXDR(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialGenexpertXDR>();
            using (var db = DBContext.GetInstance())
            {
                materiales = db.Query<PEEDPanelLaboratorioMaterialGenexpertXDR>().Include(x => x.MaterialEvaluador).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }

            var valorPorcentajeConcordancia = 100 / (materiales.Count * 3);
            decimal PorcentajeConcordancia = 0;

            materiales.ForEach(material =>
            {
                if (material.MTBEvaluado == material.MaterialEvaluador.MTB)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.AntibioticoEvaluado == material.MaterialEvaluador.Antibiotico)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.ResistenciaEvaluado == material.MaterialEvaluador.Resistencia)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
            });

            PorcentajeConcordancia = Math.Round(PorcentajeConcordancia, 2);

            return PorcentajeConcordancia;
        }
        public PEEDResultadoCabeceraGenexpertXDR ObtenerResultadosGenexpertXDR(int idPanelLaboratorio)
        {
            var resultado = new PEEDResultadoCabeceraGenexpertXDR();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabeceraGenexpertXDR>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosListaGenexpertXDR>().Where(x => x.IdCabeceraGenexpertXDR == resultado.IdCabeceraGenexpertXDR && x.Estado == 1).ToList();

                }
            }

            if (resultado.IdPanelLaboratorio == 0)
            {
                var tuple = ObtenerResultadosPanelGenexpertXDR(idPanelLaboratorio);
                resultado = RegistrarResultadosGenexpertXDRReporte(idPanelLaboratorio, tuple);
            }

            return resultado;
        }

        public Tuple<VM.PEEDConcordanciaGenexpertXDR, List<VM.PEEDResultadosGenexpertXDR>, List<PEEDPanelLaboratorioMaterialGenexpertXDR>> ObtenerResultadosPanelGenexpertXDR(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialGenexpertXDR>();
            var resultados = new List<VM.PEEDResultadosGenexpertXDR>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;

            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;

                materiales = db.Query<PEEDPanelLaboratorioMaterialGenexpertXDR>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();

                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
                strevaluacion = evaluacion.Nombre;
                //fecharrecepcionPanelLab = panelalboratoriorecepcion.FechaRecepcion;//Error no existe el campo
                materiales.ForEach(material =>
                {
                    var item = new VM.PEEDResultadosGenexpertXDR
                    {
                        NroCodigo = material.NroCodigo,
                        MTBEvaluado = material.MTBEvaluado,
                        MTBEvaluador = material.MaterialEvaluador.MTB,
                        AntibioticoEvaluado = material.AntibioticoEvaluado,
                        AntibioticoEvaluador = material.MaterialEvaluador.Antibiotico,
                        ResistenciaEvaluado = material.ResistenciaEvaluado,
                        ResistenciaEvaluador = material.MaterialEvaluador.Resistencia,
                        concordanciaMTB = (material.MTBEvaluado == material.MaterialEvaluador.MTB) ? 100 : 0,
                        concordanciaAntibiotico = (material.AntibioticoEvaluado == material.MaterialEvaluador.Antibiotico) ? 100 : 0,
                        concordanciaResistencia = (material.ResistenciaEvaluado == material.MaterialEvaluador.Resistencia) ? 100 : 0
                    };
                    resultados.Add(item);
                });
            }

            //Concordancia
            VM.PEEDConcordanciaGenexpertXDR concordancia = new VM.PEEDConcordanciaGenexpertXDR();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.MTB = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaMTB)) / (resultados.Count), 2);//70
            concordancia.Antibiotico = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaAntibiotico)) / (resultados.Count), 2);//70
            concordancia.Resistencia = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaResistencia)) / (resultados.Count), 2);//70

            return new Tuple<VM.PEEDConcordanciaGenexpertXDR, List<VM.PEEDResultadosGenexpertXDR>, List<PEEDPanelLaboratorioMaterialGenexpertXDR>>(concordancia, resultados, materiales);
        }

        private PEEDResultadoCabeceraGenexpertXDR RegistrarResultadosGenexpertXDRReporte(int idPanelLaboratorio, Tuple<VM.PEEDConcordanciaGenexpertXDR, List<VM.PEEDResultadosGenexpertXDR>, List<PEEDPanelLaboratorioMaterialGenexpertXDR>> model)
        {
            var lista = new List<PEEDResultadosListaGenexpertXDR>();

            var rrcabecera = new PEEDResultadoCabeceraGenexpertXDR
            {
                IdPanelLaboratorio = idPanelLaboratorio,
                LaboratorioEvaluado = model.Item1.LaboratorioEvaluado,
                LaboratorioEvaluadoCodigo = model.Item1.LaboratorioEvaluadoCodigo,
                FechaRecepcion = model.Item1.FechaRecepcion,
                PanelCodigo = model.Item1.PanelCodigo,
                FechaFinalizacionEvaluado = model.Item1.FechaFinalizacionEvaluado ?? DateTime.Now.ToShortDateString(),
                Lista = lista,
                ConcordanciaFinalMTB = string.Format("{0:0.##} %", model.Item1.MTB),
                ConcordanciaFinalAntibiotico = string.Format("{0:0.##} %", model.Item1.Antibiotico),
                ConcordanciaFinalResistencia = string.Format("{0:0.##} %", model.Item1.Resistencia),
                Estado = 1
            };

            for (int i = 0; i < model.Item2.Count; i++)
            {
                var item2 = model.Item2[i];
                var item3 = model.Item3[i];
                lista.Add(new PEEDResultadosListaGenexpertXDR
                {
                    Orden = i + 1,
                    NroCodigo = item3.NroCodigo,
                    MTBEvaluado = item2.MTBEvaluado,
                    AntibioticoEvaluado = item2.AntibioticoEvaluado,
                    ResistenciaEvaluado = item2.ResistenciaEvaluado,
                    MTBEvaluador = item2.MTBEvaluador,
                    AntibioticoEvaluador = item2.AntibioticoEvaluador,
                    ResistenciaEvaluador = item2.ResistenciaEvaluador,
                    ConcordanciaMTB = item2.concordanciaMTB.ToString(),
                    ConcordanciaAntibiotico = item2.concordanciaAntibiotico.ToString(),
                    ConcordanciaResistencia = item2.concordanciaResistencia.ToString(),
                    Estado = 1
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(rrcabecera);

                lista.ForEach(item => { item.IdCabeceraGenexpertXDR = rrcabecera.IdCabeceraGenexpertXDR; item.Estado = 1; });
                db.InsertBatch(lista);
            }

            return rrcabecera;
        }
        #endregion

        #region CargaViralVih
        public List<PEEDMaterialCargaViralVih> ObtenerMaterialesCargaViralVih(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialCargaViralVih>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel).ToList();
            }
        }
        public List<PEEDMaterialCargaViralVih> ObtenerMaterialesCargaViralVih(int idPanel, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDMaterialCargaViralVih>().Include(x => x.Panel).Where(x => x.IdPanel == idPanel && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDMaterialCargaViralVih ObtenerPrimerMaterialCargaViralVih(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDMaterialCargaViralVih>(" where IdPanel = @0 and orden = @1", idPanel, 1);
            }
        }
        public void EditarMaterialCargaViralVih(PEEDMaterialCargaViralVih material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDMaterialCargaViralVih>(material.IdMaterialCargaViralVih);
                dbmaterial.ArnVih = material.ArnVih;
                dbmaterial.CopiasArnCpMl = material.CopiasArnCpMl;
                dbmaterial.CopiasArnLog10 = material.CopiasArnLog10;
                db.Update(dbmaterial);
            }
        }
        public PEEDMaterialCargaViralVih ObtenerMaterialCargaViralVihPorId(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var material = db.SingleById<PEEDMaterialCargaViralVih>(idMaterial);
                return material;
            }
        }
        public PEEDMaterialCargaViralVih ObtenerSiguienteMaterialCargaViralVihPorIdAnterior(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDMaterialCargaViralVih>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDMaterialCargaViralVih();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDMaterialCargaViralVih>(" where idPanel = @0 and orden = @1", ultimoMaterial.IdPanel, nuevoOrden);
            }
        }

        public void AsignarLaboratorioAPanelCargaViralVih(VMPEED.PEEDPanelLaboratorioVM panelLab)
        {
            using (var db = DBContext.GetInstance())
            {
                var panel = db.Query<PEEDPanel>().Where(x => x.NroCodigo.ToLower().Trim() == panelLab.NroCodigo.ToLower().Trim() && x.Ordenamiento == panelLab.Ordenamiento && x.Estado == 1).FirstOrDefault();
                var nuevoPanelLab = new PEEDPanelLaboratorio
                {
                    IdLaboratorioEvaluado = panelLab.IdLaboratorioEvaluado,
                    IdPanel = panel.IdPanel,
                    UsuarioRegistro = panelLab.UsuarioRegistro,
                    FechaRegistro = DateTime.Now,
                    Estado = 1,
                    EstadoEvaluacion = EstadoEvaluacion.Registrado,
                    Version = panelLab.Version
                };

                db.Insert(nuevoPanelLab);
                List<PEEDMaterialCargaViralVih> materialesEvaluador = new List<PEEDMaterialCargaViralVih>();
                materialesEvaluador = db.Query<PEEDMaterialCargaViralVih>().Where(x => x.IdPanel == nuevoPanelLab.IdPanel).ToList();
                List<PEEDPanelLaboratorioMaterialCargaViralVih> materialesCargaViralVih = new List<PEEDPanelLaboratorioMaterialCargaViralVih>();
                for (int i = 1; i < 6; i++)
                {
                    materialesCargaViralVih.Add(new PEEDPanelLaboratorioMaterialCargaViralVih
                    {
                        IdPanelLaboratorio = nuevoPanelLab.IdPanelLaboratorio,
                        IdMaterialCargaViralVih = materialesEvaluador.Any(x => x.Orden == i) ? materialesEvaluador.First(x => x.Orden == i).IdMaterialCargaViralVih : 0,
                        NroCodigo = $"PEED-CV-VIH-{i:00}",
                        FechaRegistro = nuevoPanelLab.FechaRegistro,
                        UsuarioRegistro = nuevoPanelLab.UsuarioRegistro,
                        Orden = i
                    });
                }

                db.InsertBatch(materialesCargaViralVih);
            }
        }
        public List<PEEDPanelLaboratorioMaterialCargaViralVih> ObtenerMaterialesEvaluadoCargaViralVih(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialCargaViralVih>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }
        }
        public List<PEEDPanelLaboratorioMaterialCargaViralVih> ObtenerMaterialesEvaluadoCargaViralVih(int idPanelLaboratorio, string nroCodigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialCargaViralVih>().Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.NroCodigo.ToLower().Contains(nroCodigo.ToLower())).ToList();
            }
        }
        public PEEDPanelLaboratorioMaterialCargaViralVih ObtenerPrimerMaterialEvaluadoCargaViralVih(int idPanelLaboratorio)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Single<PEEDPanelLaboratorioMaterialCargaViralVih>(" where IdPanelLaboratorio = @0 and orden = @1", idPanelLaboratorio, 1);
            }
        }
        public void EditarMaterialEvaluadoCargaViralVih(PEEDPanelLaboratorioMaterialCargaViralVih material)
        {
            using (var db = DBContext.GetInstance())
            {
                var dbmaterial = db.SingleById<PEEDPanelLaboratorioMaterialCargaViralVih>(material.IdPanelLaboratorioMaterialCargaViralVih);
                dbmaterial.ArnVihEvaluado = material.ArnVihEvaluado;
                dbmaterial.CopiasArnCpMlEvaluado = material.CopiasArnCpMlEvaluado;
                dbmaterial.CopiasArnLog10Evaluado = material.CopiasArnLog10Evaluado;
                db.Update(dbmaterial);
            }
        }
        public PEEDPanelLaboratorioMaterialCargaViralVih ObtenerMaterialEvaluadoCargaViralVihPorId(int idPanelLaboratorioMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Query<PEEDPanelLaboratorioMaterialCargaViralVih>()
                    .Include(x => x.MaterialEvaluador)
                    .Where(x => x.IdPanelLaboratorioMaterialCargaViralVih == idPanelLaboratorioMaterial).FirstOrDefault();
            }
        }
        public bool VerificarIngresoResultadosEvaluadoCargaViralVih(int idPanel)
        {
            using (var db = DBContext.GetInstance())
            {
                var materiales = db.Fetch<PEEDPanelLaboratorioMaterialCargaViralVih>(" where IdPanelLaboratorio = @0 and ArnVihEvaluado is null", idPanel);
                return materiales.Any();
            }
        }
        public PEEDPanelLaboratorioMaterialCargaViralVih ObtenerSiguienteMaterialCargaViralVihPorIdAnteriorEvaluado(int idMaterial)
        {
            using (var db = DBContext.GetInstance())
            {
                var ultimoMaterial = db.SingleById<PEEDPanelLaboratorioMaterialCargaViralVih>(idMaterial);
                if (ultimoMaterial.Orden == 5)
                {
                    return new PEEDPanelLaboratorioMaterialCargaViralVih();
                }

                int nuevoOrden = ultimoMaterial.Orden + 1;

                return db.Single<PEEDPanelLaboratorioMaterialCargaViralVih>(" where IdPanelLaboratorio = @0 and orden = @1", ultimoMaterial.IdPanelLaboratorio, nuevoOrden);
            }
        }
        public void FinalizarPanelEvaluadoCargaViralVih(int IdPanelLaboratorio, int usuarioFinalizacion, string analista, string resp1, string resp2, DateTime? fecharecepcionpanel = null)
        {
            using (var db = DBContext.GetInstance())
            {
                var item = db.SingleById<PEEDPanelLaboratorio>(IdPanelLaboratorio);
                item.EstadoEvaluacion = EstadoEvaluacion.Finalizado;

                item.FechaFinalizacion = fecharecepcionpanel ?? DateTime.Now;
                item.UsuarioFinalizacion = usuarioFinalizacion;
                item.Analista = analista;
                item.ResponsableLabDiagnostico = resp1;
                item.ResponsableLabReferenciaRegional = resp2;
                item.Concordancia = ObtenerPorcentajeConcordanciaCargaViralVih(IdPanelLaboratorio);
                db.Update(item, x => new { x.EstadoEvaluacion, x.FechaFinalizacion, x.UsuarioFinalizacion, x.Plataforma, x.PSemiAutomatica, x.KitExtraccion, x.KitAmplificador, x.Analista, x.ResponsableLabDiagnostico, x.ResponsableLabReferenciaRegional, x.Concordancia, x.OtrosEquipo, x.OtrosExtractor, x.OtrosKitAmplificacion, x.OtrosKitExtraccion, x.OtrosTermociclador });
            }
        }
        private decimal ObtenerPorcentajeConcordanciaCargaViralVih(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialCargaViralVih>();
            using (var db = DBContext.GetInstance())
            {
                materiales = db.Query<PEEDPanelLaboratorioMaterialCargaViralVih>().Include(x => x.MaterialEvaluador).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();
            }

            var valorPorcentajeConcordancia = 100 / (materiales.Count * 3);
            decimal PorcentajeConcordancia = 0;

            materiales.ForEach(material =>
            {
                if (material.ArnVihEvaluado == material.MaterialEvaluador.ArnVih)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.CopiasArnCpMlEvaluado == material.MaterialEvaluador.CopiasArnCpMl)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
                if (material.CopiasArnLog10Evaluado == material.MaterialEvaluador.CopiasArnLog10)
                {
                    PorcentajeConcordancia = PorcentajeConcordancia + valorPorcentajeConcordancia;
                }
            });

            PorcentajeConcordancia = Math.Round(PorcentajeConcordancia, 2);

            return PorcentajeConcordancia;
        }
        public PEEDResultadoCabeceraCargaViralVih ObtenerResultadosCargaViralVih(int idPanelLaboratorio)
        {
            var resultado = new PEEDResultadoCabeceraCargaViralVih();
            var panelLaboratorio = new PEEDPanelLaboratorio();
            using (var db = DBContext.GetInstance())
            {
                panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();
                var items = db.Fetch<PEEDResultadoCabeceraCargaViralVih>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio && x.Estado == 1);

                //si existe, retornar esos valores
                if (items.Any())
                {
                    resultado = items.First();
                    resultado.Lista = db.Fetch<PEEDResultadosListaCargaViralVih>().Where(x => x.IdCabeceraCargaViralVih == resultado.IdCabeceraCargaViralVih && x.Estado == 1).ToList();

                }
            }

            if (resultado.IdPanelLaboratorio == 0)
            {
                var tuple = ObtenerResultadosPanelCargaViralVih(idPanelLaboratorio);
                resultado = RegistrarResultadosCargaViralVihReporte(idPanelLaboratorio, tuple);
            }

            return resultado;
        }

        public Tuple<VM.PEEDConcordanciaCargaViralVih, List<VM.PEEDResultadosCargaViralVih>, List<PEEDPanelLaboratorioMaterialCargaViralVih>> ObtenerResultadosPanelCargaViralVih(int idPanelLaboratorio)
        {
            var materiales = new List<PEEDPanelLaboratorioMaterialCargaViralVih>();
            var resultados = new List<VM.PEEDResultadosCargaViralVih>();
            string labEvaluado = string.Empty;
            string labEvaluadoCodigo = string.Empty;
            DateTime? fechafinalizacionPanel = null;
            DateTime? fechafinalizacionPanelLab = null;
            DateTime? fecharegistroresultadosPanelLab = null;
            DateTime? fecharrecepcionPanelLab = null;
            string codigoPanel = string.Empty;
            string analista = string.Empty;
            string resp1 = string.Empty;
            string resp2 = string.Empty;
            string strevaluacion = string.Empty;

            using (var db = DBContext.GetInstance())
            {
                var panelLaboratorio = db.Query<PEEDPanelLaboratorio>().Include(x => x.Panel).Include(x => x.LaboratorioEvaluado).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var panelalboratoriorecepcion = db.Query<PEEDPanelLaboratorioRecepcion>().Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).FirstOrDefault();

                var evaluacion = db.Query<PEEDEvaluacion>()
                        .Where(x => x.IdEvaluacion == panelLaboratorio.Panel.IdEvaluacion).FirstOrDefault();
                labEvaluado = panelLaboratorio.LaboratorioEvaluado.Nombre;
                labEvaluadoCodigo = panelLaboratorio.LaboratorioEvaluado.CodigoUnico;

                materiales = db.Query<PEEDPanelLaboratorioMaterialCargaViralVih>().Include(x => x.MaterialEvaluador).Include(x => x.PanelLaboratorio).Where(x => x.IdPanelLaboratorio == idPanelLaboratorio).ToList();

                fechafinalizacionPanelLab = panelalboratoriorecepcion == null ? (DateTime?)null : panelalboratoriorecepcion.FechaRecepcion;//panelLaboratorio.FechaFinalizacion;
                fechafinalizacionPanel = panelLaboratorio.Panel.FechaFinalizacion;
                codigoPanel = panelLaboratorio.Panel.NroCodigo;
                analista = panelLaboratorio.Analista;
                resp1 = panelLaboratorio.ResponsableLabDiagnostico;
                resp2 = panelLaboratorio.ResponsableLabReferenciaRegional;
                fecharegistroresultadosPanelLab = panelLaboratorio.FechaFinalizacion;//.FechaFinRegistro;
                strevaluacion = evaluacion.Nombre;
                //fecharrecepcionPanelLab = panelalboratoriorecepcion.FechaRecepcion;//Error no existe el campo
                materiales.ForEach(material =>
                {
                    var item = new VM.PEEDResultadosCargaViralVih
                    {
                        NroCodigo = material.NroCodigo,
                        ArnVihEvaluado = material.ArnVihEvaluado,
                        ArnVihEvaluador = material.MaterialEvaluador.ArnVih,
                        CopiasArnCpMlEvaluado = material.CopiasArnCpMlEvaluado,
                        CopiasArnCpMlEvaluador = material.MaterialEvaluador.CopiasArnCpMl,
                        CopiasArnLog10Evaluado = material.CopiasArnLog10Evaluado,
                        CopiasArnLog10Evaluador = material.MaterialEvaluador.CopiasArnLog10,
                        concordanciaArnVih = (material.ArnVihEvaluado == material.MaterialEvaluador.ArnVih) ? 100 : 0,
                        concordanciaCopiasArnCpMl = (material.CopiasArnCpMlEvaluado == material.MaterialEvaluador.CopiasArnCpMl) ? 100 : 0,
                        concordanciaCopiasArnLog10 = (material.CopiasArnLog10Evaluado == material.MaterialEvaluador.CopiasArnLog10) ? 100 : 0
                    };
                    resultados.Add(item);
                });
            }

            //Concordancia
            VM.PEEDConcordanciaCargaViralVih concordancia = new VM.PEEDConcordanciaCargaViralVih();
            concordancia.FechaRecepcion = fechafinalizacionPanel.HasValue ? fechafinalizacionPanel.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.FechaFinalizacionEvaluado = fechafinalizacionPanelLab.HasValue ? fechafinalizacionPanelLab.Value.ToString("dd/MM/yyyy") : string.Empty;
            concordancia.PanelCodigo = codigoPanel;
            concordancia.LaboratorioEvaluado = labEvaluado;
            concordancia.LaboratorioEvaluadoCodigo = labEvaluadoCodigo;
            concordancia.ArnVih = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaArnVih)) / (resultados.Count), 2);//70
            concordancia.CopiasArnCpMl = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaCopiasArnCpMl)) / (resultados.Count), 2);//70
            concordancia.CopiasArnLog10 = Math.Round(Convert.ToDecimal(resultados.Sum(x => x.concordanciaCopiasArnLog10)) / (resultados.Count), 2);//70

            return new Tuple<VM.PEEDConcordanciaCargaViralVih, List<VM.PEEDResultadosCargaViralVih>, List<PEEDPanelLaboratorioMaterialCargaViralVih>>(concordancia, resultados, materiales);
        }

        private PEEDResultadoCabeceraCargaViralVih RegistrarResultadosCargaViralVihReporte(int idPanelLaboratorio, Tuple<VM.PEEDConcordanciaCargaViralVih, List<VM.PEEDResultadosCargaViralVih>, List<PEEDPanelLaboratorioMaterialCargaViralVih>> model)
        {
            var lista = new List<PEEDResultadosListaCargaViralVih>();

            var rrcabecera = new PEEDResultadoCabeceraCargaViralVih
            {
                IdPanelLaboratorio = idPanelLaboratorio,
                LaboratorioEvaluado = model.Item1.LaboratorioEvaluado,
                LaboratorioEvaluadoCodigo = model.Item1.LaboratorioEvaluadoCodigo,
                FechaRecepcion = model.Item1.FechaRecepcion,
                PanelCodigo = model.Item1.PanelCodigo,
                FechaFinalizacionEvaluado = model.Item1.FechaFinalizacionEvaluado ?? DateTime.Now.ToShortDateString(),
                Lista = lista,
                ConcordanciaFinalArnVih = string.Format("{0:0.##} %", model.Item1.ArnVih),
                ConcordanciaFinalCopiasArnCpMl = string.Format("{0:0.##} %", model.Item1.CopiasArnCpMl),
                ConcordanciaFinalCopiasArnLog10 = string.Format("{0:0.##} %", model.Item1.CopiasArnLog10),
                Estado = 1
            };

            for (int i = 0; i < model.Item2.Count; i++)
            {
                var item2 = model.Item2[i];
                var item3 = model.Item3[i];
                lista.Add(new PEEDResultadosListaCargaViralVih
                {
                    Orden = i + 1,
                    NroCodigo = item3.NroCodigo,
                    ArnVihEvaluado = item2.ArnVihEvaluado,
                    CopiasArnCpMlEvaluado = item2.CopiasArnCpMlEvaluado,
                    CopiasArnLog10Evaluado = item2.CopiasArnLog10Evaluado,
                    ArnVihEvaluador = item2.ArnVihEvaluador,
                    CopiasArnCpMlEvaluador = item2.CopiasArnCpMlEvaluador,
                    CopiasArnLog10Evaluador = item2.CopiasArnLog10Evaluador,
                    ConcordanciaArnVih = item2.concordanciaArnVih.ToString(),
                    ConcordanciaCopiasArnCpMl = item2.concordanciaCopiasArnCpMl.ToString(),
                    ConcordanciaCopiasArnLog10 = item2.concordanciaCopiasArnLog10.ToString(),
                    Estado = 1
                });
            }

            using (var db = DBContext.GetInstance())
            {
                db.Insert(rrcabecera);

                lista.ForEach(item => { item.IdCabeceraCargaViralVih = rrcabecera.IdCabeceraCargaViralVih; item.Estado = 1; });
                db.InsertBatch(lista);
            }

            return rrcabecera;
        }
        #endregion
        
        public bool RetornaIdEstablecimientoAgrupado(int IdLaboratorioEvaluado)
        {
            var ListEstablecimientoAgrupado = new List<EstablecimientoAgrupado>();
            bool existeEstablecimientoAgrupado = false;

            using (var db = DBContext.GetInstance())
            {
                ListEstablecimientoAgrupado = db.Query<EstablecimientoAgrupado>().Where(x => x.idEstablecimiento == IdLaboratorioEvaluado).ToList();
                if (!ListEstablecimientoAgrupado.Any())
                {
                    var EstablecimientoAgrupado = new EstablecimientoAgrupado()
                    {
                        idEstablecimiento = IdLaboratorioEvaluado,
                        idEstablecimientoAgrupado = IdLaboratorioEvaluado,
                        estado = 1,
                        fechaRegistro = DateTime.Now,
                        idUsuarioRegistro = 190
                        //fechaEdicion = null,
                        //idUsuarioEdicion = null
                    };
                    try
                    {
                        db.Insert(EstablecimientoAgrupado);
                        existeEstablecimientoAgrupado = true;
                    }
                    catch(Exception ex)
                    {
                        throw ex;
                    }
                }
                else
                {
                    existeEstablecimientoAgrupado = true;
                }
            }
            return existeEstablecimientoAgrupado;
        }
    }
}