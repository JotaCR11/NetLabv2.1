using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataLayer.Encuesta
{
    public class EncuestaDal : DaoBase
    {
        public EncuestaDal(IDalSettings settings) : base(settings)
        {
        }
        public EncuestaDal() : this(new NetlabSettings())
        {
        }

        public List<EvaluacionCategoriaPregunta> GetListaCategoriaPregunta(int IdUsuarioResponsable)
        {
            var objCommand = GetSqlCommand("pNLS_ListaCategoriaPreguntasPorUsuario");
            InputParameterAdd.Int(objCommand, "IdUsuarioResponsable", IdUsuarioResponsable);
            return Execute(objCommand).AsEnumerable().Select(row => new EvaluacionCategoriaPregunta()
            {
                IdCategoria = Converter.GetInt(row, "IdCategoria"),
                NombreCategoria = Converter.GetString(row, "NombreCategoria"),
                IdSubCategoria = Converter.GetInt(row, "IdSubCategoria"),
                NombreSubCategoria = Converter.GetString(row, "NombreSubCategoria"),
                IdPregunta = Converter.GetInt(row, "IdPregunta"),
                ItemPregunta = Converter.GetInt(row, "ItemPregunta"),
                NombrePregunta = Converter.GetString(row, "NombrePregunta"),
                NumeralNTP = Converter.GetString(row, "NumeralNTP"),
                nombreDisa = Converter.GetString(row, "nombreDisa"),
                Establecimiento = Converter.GetString(row, "Establecimiento"),
                IdProgramacion = Converter.GetInt(row, "IdProgramacion"),
                tmpEvaluacion = new TmpEvaluacion
                {
                    NombreGerenteSalud = Converter.GetString(row, "NombreGerenteSalud"),
                    NombreResponsableLaboratorio = Converter.GetString(row, "NombreResponsableLaboratorio"),
                    NombreEntrevistado = Converter.GetString(row, "NombreEntrevistado"),
                    CargoEntrevistado = Converter.GetString(row, "CargoEntrevistado"),
                    Telefono = Converter.GetString(row, "Telefono"),
                    Correo = Converter.GetString(row, "Correo"),
                    ValorRespuesta = Converter.GetInt(row, "ValorRespuesta"),
                    Observaciones = Converter.GetString(row, "Observaciones")
                },
                Obligatorio = Converter.GetBool(row, "Obligatorio"),
                tipoConsulta = Converter.GetInt(row, "tipoConsulta"),
                IdEvaluacion = Converter.GetInt(row, "IdEvaluacion")
            //ValorRespuesta = Converter.GetInt(row, "ValorRespuesta"),
            //Observaciones = Converter.GetString(row, "Observaciones")
        }).ToList();
        }

        public List<Laboratorio> GetListaLaboratorioReferencial()
        {
            var objCommand = GetSqlCommand("pNLS_ListaLaboratorioReferencial");
            return Execute(objCommand).AsEnumerable().Select(row => new Laboratorio()
            {
                IdLaboratorio = Converter.GetInt(row, "idEstablecimiento"),
                CodigoUnico = Converter.GetString(row, "codigoUnico"),
                Nombre = Converter.GetString(row, "establecimiento"),
                nombreDisa = Converter.GetString(row, "nombreDISA")
            }).ToList();
        }

        public int InsertEncuestaEvaluacion(Evaluacion evalua)
        {
            evalua.IdEvaluacion = 0;
            var objCommand = GetSqlCommand("pNLI_EncuestaEvaluacion");
            InputParameterAdd.Int(objCommand, "IdProgramacion", evalua.IdProgramacion);
            InputParameterAdd.Varchar(objCommand, "NombreGerenteSalud", evalua.NombreGerenteSalud);
            InputParameterAdd.Varchar(objCommand, "NombreResponsableLaboratorio", evalua.NombreResponsableLaboratorio);
            InputParameterAdd.Varchar(objCommand, "NombreEntrevistado", evalua.NombreEntrevistado);
            InputParameterAdd.Varchar(objCommand, "CargoEntrevistado", evalua.CargoEntrevistado);
            InputParameterAdd.Varchar(objCommand, "Telefono", evalua.Telefono);
            InputParameterAdd.Varchar(objCommand, "Correo", evalua.Correo);
            InputParameterAdd.Int(objCommand, "Puntaje", evalua.Puntaje);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", evalua.IdUsuarioRegistro);
            OutputParameterAdd.Int(objCommand, "IdEvaluacion");
            ExecuteNonQuery(objCommand);
            evalua.IdEvaluacion = (int)objCommand.Parameters["@IdEvaluacion"].Value;
            return evalua.IdEvaluacion;
        }

        public void InsertEncuestaEvaluacionRespuesta(int IdEvaluacion,EvaluacionRespuesta respuesta,int idUsuarioRegistro)
        {
            var objCommand = GetSqlCommand("pNLI_EncuestaEvaluacionRespuesta");
            InputParameterAdd.Int(objCommand, "IdEvaluacion", IdEvaluacion);
            InputParameterAdd.Int(objCommand, "IdPregunta", respuesta.IdPregunta);
            InputParameterAdd.Int(objCommand, "ValorRespuesta", respuesta.ValorRespuesta);
            InputParameterAdd.Varchar(objCommand, "Observaciones", respuesta.Observaciones);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", idUsuarioRegistro);
            ExecuteNonQuery(objCommand);
        }

        public List<Evaluacion> GetListaEvaluaciones(DateTime fechaDesde, DateTime fechaHasta)
        {
            var objCommand = GetSqlCommand("pNLS_ListaEvaluaciones");
            InputParameterAdd.DateTime(objCommand, "fechaDesde", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechaHasta", fechaHasta);
            return Execute(objCommand).AsEnumerable().Select(row => new Evaluacion()
            {
                IdEvaluacion = Converter.GetInt(row, "IdEvaluacion"),
                nombreDisa = Converter.GetString(row, "nombreDisa"),
                Establecimiento = Converter.GetString(row, "Establecimiento"),
                NombreGerenteSalud = Converter.GetString(row, "NombreGerenteSalud"),
                NombreResponsableLaboratorio = Converter.GetString(row, "NombreResponsableLaboratorio"),
                NombreEntrevistado = Converter.GetString(row, "NombreEntrevistado"),
                Puntaje = Converter.GetInt(row, "Puntaje"),
                estado = Converter.GetInt(row, "estado"),
                FechaRegistro = Converter.GetDateTime(row, "FechaRegistro")
            }).ToList();
        }

        public int SolicitarEdicion(int IdEvaluacion, int IdUsuario)
        {
            var objCommand = GetSqlCommand("pNLU_SolicitaEdicionEvaluacion");
            InputParameterAdd.Int(objCommand, "IdEvaluacion", IdEvaluacion);
            InputParameterAdd.Int(objCommand, "IdUsuario", IdUsuario);
            return ExecuteEscalar(objCommand);
        }

        public Evaluacion GetEvaluacionPorId(int IdEvaluacion)
        {
            //var objCommand = GetSqlCommand("pNLS_EvaluacionPorId");
            //InputParameterAdd.Int(objCommand, "IdEvaluacion", IdEvaluacion);
            //return Execute(objCommand).AsEnumerable().Select(row => new Evaluacion()
            //{
            //    IdEvaluacion = Converter.GetInt(row, "IdEvaluacion"),
            //    IdEstablecimiento = Converter.GetInt(row, "IdEstablecimiento"),
            //    NombreGerenteSalud = Converter.GetString(row, "NombreGerenteSalud"),
            //    NombreResponsableLaboratorio = Converter.GetString(row, "NombreResponsableLaboratorio"),
            //    NombreEntrevistado = Converter.GetString(row, "NombreEntrevistado"),
            //    CargoEntrevistado = Converter.GetString(row, "CargoEntrevistado"),
            //    Telefono = Converter.GetString(row, "Telefono"),
            //    Correo = Converter.GetString(row, "Correo"),
            //    Puntaje = Converter.GetInt(row, "Puntaje"),
            //    FechaRegistro = Converter.GetDateTime(row, "FechaRegistro"),
            //    Establecimiento = Converter.GetString(row, "Establecimiento"),
            //    nombreDisa = Converter.GetString(row, "nombreDISA"),
            //    usuario = Converter.GetString(row, "usuario")
            //}).ToList().FirstOrDefault();
            var objCommand = GetSqlCommand("pNLS_EvaluacionPorId");
            InputParameterAdd.Int(objCommand, "IdEvaluacion", IdEvaluacion);
            var obj = new Evaluacion();
            try
            {
                var reader = objCommand.ExecuteReader();
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        obj.IdEvaluacion = (int)reader["IdEvaluacion"];
                        //obj.IdEstablecimiento = (int)reader["IdEstablecimiento"];
                        obj.NombreGerenteSalud = reader["NombreGerenteSalud"].ToString();
                        obj.NombreResponsableLaboratorio = reader["NombreResponsableLaboratorio"].ToString();
                        obj.NombreEntrevistado = reader["NombreEntrevistado"].ToString();
                        obj.CargoEntrevistado = reader["CargoEntrevistado"].ToString();
                        obj.Telefono = reader["Telefono"].ToString();
                        obj.Correo = reader["Correo"].ToString();
                        obj.Puntaje = (int)reader["Puntaje"];
                        obj.FechaRegistro = (DateTime)reader["FechaRegistro"];
                        obj.Establecimiento = reader["Establecimiento"].ToString();
                        obj.nombreDisa = reader["nombreDISA"].ToString();
                        obj.usuario = reader["usuario"].ToString();
                    }
                    reader.NextResult();
                    obj.respuestas = new List<EvaluacionRespuesta>();
                    while (reader.Read())
                    {
                        var res = new EvaluacionRespuesta();
                        res.IdPregunta = (int)reader["IdPregunta"];
                        res.ValorRespuesta = (int)reader["ValorRespuesta"];
                        res.Observaciones = reader["Observaciones"].ToString();
                        obj.respuestas.Add(res);
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return obj;
        }

        //public Evaluacion GetEvaluacionPorEditar(int idUsuario)
        //{
        //    var objCommand = GetSqlCommand("pNLS_EvaluacionEditarPorUsuario");
        //    InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
        //    var obj = new Evaluacion();
        //    try
        //    {
        //        var reader = objCommand.ExecuteReader();
        //        if (reader.HasRows)
        //        {
        //            while (reader.Read())
        //            {
        //                obj.IdEvaluacion = (int)reader["IdEvaluacion"];
        //                //obj.IdEstablecimiento = (int)reader["IdEstablecimiento"];
        //                obj.NombreGerenteSalud = reader["NombreGerenteSalud"].ToString();
        //                obj.NombreResponsableLaboratorio = reader["NombreResponsableLaboratorio"].ToString();
        //                obj.NombreEntrevistado = reader["NombreEntrevistado"].ToString();
        //                obj.CargoEntrevistado = reader["CargoEntrevistado"].ToString();
        //                obj.Telefono = reader["Telefono"].ToString();
        //                obj.Correo = reader["Correo"].ToString();
        //                obj.Puntaje = (int)reader["Puntaje"];
        //                obj.FechaRegistro = (DateTime)reader["FechaRegistro"];
        //                obj.Establecimiento = reader["Establecimiento"].ToString();
        //                obj.nombreDisa = reader["nombreDISA"].ToString();
        //            }
        //            reader.NextResult();
        //            obj.respuestas = new List<EvaluacionRespuesta>();
        //            while (reader.Read())
        //            {
        //                var res = new EvaluacionRespuesta(); 
        //                res.IdPregunta = (int)reader["IdPregunta"];
        //                res.ValorRespuesta = (int)reader["ValorRespuesta"];
        //                res.Observaciones = reader["Observaciones"].ToString();
        //                obj.respuestas.Add(res);
        //            }
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //    return obj;
        //}

        //public int UpdateEncuestaEvaluacion(Evaluacion evalua)
        //{
        //    var objCommand = GetSqlCommand("pNLU_EncuestaEvaluacion");
        //    InputParameterAdd.Int(objCommand, "IdEvaluacion", evalua.IdEvaluacion);
        //    InputParameterAdd.Varchar(objCommand, "NombreGerenteSalud", evalua.NombreGerenteSalud);
        //    InputParameterAdd.Varchar(objCommand, "NombreResponsableLaboratorio", evalua.NombreResponsableLaboratorio);
        //    InputParameterAdd.Varchar(objCommand, "NombreEntrevistado", evalua.NombreEntrevistado);
        //    InputParameterAdd.Varchar(objCommand, "CargoEntrevistado", evalua.CargoEntrevistado);
        //    InputParameterAdd.Varchar(objCommand, "Telefono", evalua.Telefono);
        //    InputParameterAdd.Varchar(objCommand, "Correo", evalua.Correo);
        //    InputParameterAdd.Int(objCommand, "Puntaje", evalua.Puntaje);
        //    InputParameterAdd.Int(objCommand, "idUsuarioEdicion", evalua.IdUsuarioEdicion);
        //    return ExecuteEscalar(objCommand);
        //}

        public void UpdateEvaluacionRespuesta(int IdEvaluacion, EvaluacionRespuesta respuesta)
        {
            var objCommand = GetSqlCommand("pNLU_EncuestaEvaluacionRespuesta");
            InputParameterAdd.Int(objCommand, "IdEvaluacion", IdEvaluacion);
            InputParameterAdd.Int(objCommand, "IdPregunta", respuesta.IdPregunta);
            InputParameterAdd.Int(objCommand, "ValorRespuesta", respuesta.ValorRespuesta);
            InputParameterAdd.Varchar(objCommand, "Observaciones", respuesta.Observaciones);
            ExecuteNonQuery(objCommand);
        }

        public List<Programacion> ListaProgramacion(DateTime fechaDesde, DateTime fechaHasta)
        {
            var objCommand = GetSqlCommand("pNLS_ListaProgramacion");
            InputParameterAdd.DateTime(objCommand, "fechaDesde", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechaHasta", fechaHasta);
            return Execute(objCommand).AsEnumerable().Select(row => new Programacion()
            {
                IdProgramacion = Converter.GetInt(row, "IdProgramacion"),
                CodigoProgramacion = Converter.GetString(row, "CodigoProgramacion"),
                IdEstablecimiento = Converter.GetInt(row, "IdEstablecimiento"),
                Departamento = Converter.GetString(row, "Departamento"),
                Establecimiento = Converter.GetString(row, "Establecimiento"),
                FechaRegistro = Converter.GetDateTime(row, "FechaRegistro"),
                estado = Converter.GetInt(row, "estado"),
                Observacion = Converter.GetString(row, "observacion")
            }).ToList();
        }

        public int InsertEncuestaProgramacion(Programacion prg)
        {
            var objCommand = GetSqlCommand("pNLI_EncuestaProgramacion");
            InputParameterAdd.Varchar(objCommand, "CodigoProgramacion", prg.CodigoProgramacion);
            InputParameterAdd.Int(objCommand, "IdEstablecimiento", prg.IdEstablecimiento);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", prg.IdUsuarioRegistro);
            InputParameterAdd.Varchar(objCommand, "Observacion", prg.Observacion);
            OutputParameterAdd.Int(objCommand, "IdProgramacion");
            ExecuteNonQuery(objCommand);
            prg.IdProgramacion = (int)objCommand.Parameters["@IdProgramacion"].Value;
            return prg.IdProgramacion;
        }

        public List<Usuario> GetListaUsuariosEncuesta(string texto)
        {
            var objCommand = GetSqlCommand("pNLS_ListaUsuariosEncuesta");
            InputParameterAdd.Varchar(objCommand, "texto", texto);
            return Execute(objCommand).AsEnumerable().Select(row => new Usuario()
            {
                idUsuario = Converter.GetInt(row, "idUsuario"),
                documentoIdentidad = Converter.GetString(row, "documentoIdentidad"),
                login = Converter.GetString(row, "login"),
                nombres = Converter.GetString(row, "Usuario")
            }).ToList();
        }

        public int InsertEncuestaProgramacionUsuario(ProgramacionUsuario prgUser)
        {
            var objCommand = GetSqlCommand("pNLI_ProgramacionUsuario");
            InputParameterAdd.Int(objCommand, "IdProgramacion", prgUser.IdProgramacion);
            InputParameterAdd.Int(objCommand, "IdUsuarioResponsable", prgUser.IdUsuarioResponsable);
            InputParameterAdd.Varchar(objCommand, "Rol", prgUser.Rol);
            InputParameterAdd.Int(objCommand, "ItemInicio", prgUser.ItemInicio);
            InputParameterAdd.Int(objCommand, "ItemFin", prgUser.ItemFin);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", prgUser.IdUsuarioRegistro);
            OutputParameterAdd.Int(objCommand, "result");
            ExecuteNonQuery(objCommand);
            return (int)objCommand.Parameters["@result"].Value;
        }

        public List<ProgramacionUsuario> ListaProgramacionUsuario(int IdProgramacion)
        {
            var listPrgUsuario = new List<ProgramacionUsuario>();
            var objCommand = GetSqlCommand("pNLS_ListaProgramacionUsuario");
            InputParameterAdd.Int(objCommand, "IdProgramacion", IdProgramacion);
            return Execute(objCommand).AsEnumerable().Select(row => new ProgramacionUsuario()
            {
                IdProgramacion = Converter.GetInt(row, "IdProgramacion"),
                IdUsuarioResponsable = Converter.GetInt(row, "IdUsuarioResponsable"),
                Usuario = Converter.GetString(row, "Usuario"),
                documentoIdentidad = Converter.GetString(row, "documentoIdentidad"),
                login = Converter.GetString(row, "login"),
                Rol = Converter.GetString(row, "Rol"),
                ItemInicio = Converter.GetInt(row, "ItemInicio"),
                ItemFin = Converter.GetInt(row, "ItemFin"),
                estado = Converter.GetInt(row, "estado"),
                EstadoProgramacion = Converter.GetInt(row, "EstadoProgramacion")
            }).ToList();
        }

        public List<ProgramacionPregunta> GetListaitemPreguntaPorUsuario(int IdProgramacion, int IdUsuarioResponsable)
        {
            var listaPreguntas = new List<ProgramacionPregunta>();
            var objCommand = GetSqlCommand("pNLS_ListaItemPreguntaPorUsuario");
            InputParameterAdd.Int(objCommand, "IdProgramacion", IdProgramacion);
            InputParameterAdd.Int(objCommand, "IdUsuarioResponsable", IdUsuarioResponsable);
            return Execute(objCommand).AsEnumerable().Select(row => new ProgramacionPregunta()
            {
                IdProgramacion = Converter.GetInt(row, "IdProgramacion"),
                IdUsuarioResponsable = Converter.GetInt(row, "IdUsuarioResponsable"),
                IdPregunta = Converter.GetInt(row, "IdPregunta"),
                itemPregunta = Converter.GetInt(row, "ItemPregunta"),
                NombrePregunta = Converter.GetString(row, "NombrePregunta"),
                Obligatorio = Converter.GetBool(row, "Obligatorio"),
                Visible = Converter.GetBool(row, "Visible"),
                estado = Converter.GetInt(row, "Estado")
            }).ToList();
        }

        public void InactivarProgramacion(int IdProgramacion, int IdUsuarioEdicion)
        {
            var objCommand = GetSqlCommand("pNLU_InactivarProgramacion");
            InputParameterAdd.Int(objCommand, "IdProgramacion", IdProgramacion);
            InputParameterAdd.Int(objCommand, "IdUsuarioEdicion", IdUsuarioEdicion);
            ExecuteNonQuery(objCommand);
        }
        public void EliminarProgramacionUsuario(int IdProgramacion, int IdUsuarioResponsable, int IdUsuarioEdicion)
        {
            var objCommand = GetSqlCommand("pNLU_EliminarProgramacionUsuario");
            InputParameterAdd.Int(objCommand, "IdProgramacion", IdProgramacion);
            InputParameterAdd.Int(objCommand, "IdUsuarioResponsable", @IdUsuarioResponsable);
            InputParameterAdd.Int(objCommand, "IdUsuarioEdicion", IdUsuarioEdicion);
            ExecuteNonQuery(objCommand);
        }

        public void InsertEncuestaProgramacionPregunta(ProgramacionPregunta ProgramacionPregunta)
        {
            var objCommand = GetSqlCommand("pNLI_EncuestaProgramacionPregunta");
            InputParameterAdd.Int(objCommand, "IdProgramacion", ProgramacionPregunta.IdProgramacion);
            InputParameterAdd.Int(objCommand, "IdUsuarioResponsable", ProgramacionPregunta.IdUsuarioResponsable);
            InputParameterAdd.Int(objCommand, "IdPregunta", ProgramacionPregunta.IdPregunta);
            InputParameterAdd.Bit(objCommand, "Obligatorio", ProgramacionPregunta.Obligatorio);
            InputParameterAdd.Bit(objCommand, "Visible", ProgramacionPregunta.Visible);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", ProgramacionPregunta.IdUsuarioRegistro);
            ExecuteNonQuery(objCommand);
        }

        public string EstablecimientoPorProgramacion(int IdProgramacion)
        {
            var objCommand = GetSqlCommand("pNLS_EstableciemtoByIdProgramacion");
            InputParameterAdd.Int(objCommand, "IdProgramacion", IdProgramacion);
            return objCommand.ExecuteScalar().ToString();
        }

        public bool ValidaTerminoEncuesta(int IdEvaluacion, int tipo)
        {
            var objCommand = GetSqlCommand("pNLS_ValidaTotalRespuestaEncuesta");
            InputParameterAdd.Int(objCommand, "IdEvaluacion", IdEvaluacion);
            InputParameterAdd.Int(objCommand, "tipo", tipo);
            return (bool)objCommand.ExecuteScalar();
        }

        public Evaluacion GetListaCategoriaPreguntasPorEvaluacion(int IdEvaluacion)
        {
            var objCommand = GetSqlCommand("pNLS_ListaCategoriaPreguntasPorEvaluacion");
            InputParameterAdd.Int(objCommand, "IdEvaluacion", IdEvaluacion);
            var obj = new Evaluacion();
            try
            {
                var reader = objCommand.ExecuteReader();
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        obj.IdEvaluacion = (int)reader["IdEvaluacion"];
                        obj.IdProgramacion = (int)reader["IdProgramacion"];
                        obj.NombreGerenteSalud = reader["NombreGerenteSalud"].ToString();
                        obj.NombreResponsableLaboratorio = reader["NombreResponsableLaboratorio"].ToString();
                        obj.NombreEntrevistado = reader["NombreEntrevistado"].ToString();
                        obj.CargoEntrevistado = reader["CargoEntrevistado"].ToString();
                        obj.Telefono = reader["Telefono"].ToString();
                        obj.Correo = reader["Correo"].ToString();
                        obj.Puntaje = (int)reader["Puntaje"];
                        obj.FechaRegistro = (DateTime)reader["FechaRegistro"];
                        obj.Establecimiento = reader["Establecimiento"].ToString();
                        obj.nombreDisa = reader["nombreDISA"].ToString();
                        obj.PuntajeMaximo = (int)reader["PuntajeMaximo"];
                        obj.observacion = reader["observacion"].ToString();
                    }
                    reader.NextResult();
                    obj.respuestas = new List<EvaluacionRespuesta>();
                    while (reader.Read())
                    {
                        var res = new EvaluacionRespuesta();
                        res.IdEvaluacion = (int)reader["IdEvaluacion"];
                        res.IdPregunta = (int)reader["IdPregunta"];
                        res.ValorRespuesta = (int)reader["ValorRespuesta"];
                        res.Observaciones = reader["Observaciones"].ToString();
                        obj.respuestas.Add(res);
                    }
                    reader.NextResult();
                    while (reader.Read())
                    {
                        obj.usuario = reader["Usuario"].ToString();
                    }
                    reader.NextResult();
                    obj.listaCategeriaPregunta = new List<EvaluacionCategoriaPregunta>();
                    while (reader.Read())
                    {
                        var ecat = new EvaluacionCategoriaPregunta();
                        ecat.IdCategoria = (int)reader["IdCategoria"];
                        ecat.NombreCategoria = reader["NombreCategoria"].ToString();
                        ecat.IdSubCategoria = (int)reader["IdSubCategoria"];
                        ecat.NombreSubCategoria = reader["NombreSubCategoria"].ToString();
                        ecat.IdPregunta = (int)reader["Idpregunta"];
                        ecat.ItemPregunta = (int)reader["ItemPregunta"];
                        ecat.NombrePregunta = reader["NombrePregunta"].ToString();
                        ecat.NumeralNTP = reader["NumeralNTP"].ToString();
                        obj.listaCategeriaPregunta.Add(ecat);
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return obj;
        }

        public void InsertEncuestaTMPEvaluacion(TmpEvaluacion evaluacion)
        {
            var objCommand = GetSqlCommand("pNLI_EncuestaTMPEvaluacion");
            InputParameterAdd.Int(objCommand, "IdProgramacion", evaluacion.IdProgramacion);
            InputParameterAdd.Varchar(objCommand, "NombreGerenteSalud", evaluacion.NombreGerenteSalud);
            InputParameterAdd.Varchar(objCommand, "NombreResponsableLaboratorio", evaluacion.NombreResponsableLaboratorio);
            InputParameterAdd.Varchar(objCommand, "NombreEntrevistado", evaluacion.NombreEntrevistado);
            InputParameterAdd.Varchar(objCommand, "CargoEntrevistado", evaluacion.CargoEntrevistado);
            InputParameterAdd.Varchar(objCommand, "Telefono", evaluacion.Telefono);
            InputParameterAdd.Varchar(objCommand, "Correo", evaluacion.Correo);
            InputParameterAdd.Int(objCommand, "IdPregunta", evaluacion.IdPregunta);
            InputParameterAdd.Int(objCommand, "ValorRespuesta", evaluacion.ValorRespuesta);
            InputParameterAdd.Varchar(objCommand, "Observaciones", evaluacion.Observaciones);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", evaluacion.IdUsuarioRegistro);
            ExecuteNonQuery(objCommand);
        }

        public List<Programacion> ListaCodigoProgramacion(int IdEstablecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_EncuestaListaCodigoProgramacion");
            InputParameterAdd.Int(objCommand, "IdEstablecimiento", IdEstablecimiento);
            return Execute(objCommand).AsEnumerable().Select(row => new Programacion()
            {
                IdProgramacion = Converter.GetInt(row,"IdProgramacion"),
                CodigoProgramacion = Converter.GetString(row, "CodigoProgramacion")
            }).ToList();
        }

        public List<EvaluacionGraficoEstadistico> ResumenPorCategoria(DateTime fechaDesde, DateTime fechaHasta, int IdProgramacion,
                                                                      int IdCategoria, string IdSubCagoria, int estado)
        {
            var objCommand = GetSqlCommand("pNLS_EncuestaResumenPorCategoria");
            InputParameterAdd.DateTime(objCommand, "fechaDesde", fechaDesde);
            InputParameterAdd.DateTime(objCommand, "fechaHasta", fechaHasta);
            InputParameterAdd.Int(objCommand, "IdProgramacion", IdProgramacion);
            InputParameterAdd.Int(objCommand, "IdCategoria", IdCategoria);
            InputParameterAdd.Varchar(objCommand, "IdSubCagoria", IdSubCagoria);
            InputParameterAdd.Int(objCommand, "estado", estado);
            return Execute(objCommand).AsEnumerable().Select(row => new EvaluacionGraficoEstadistico()
            {
                IdEvaluacion = Converter.GetInt(row, "IdEvaluacion"),
                IdCategoria = Converter.GetInt(row, "IdCategoria"),
                NombreCategoria = Converter.GetString(row, "NombreCategoria"),
                Cantidad = Converter.GetInt(row, "Cantidad"),
                IdSubCategoria = Converter.GetInt(row, "IdSubCategoria"),
                NombreSubCategoria = Converter.GetString(row, "NombreSubCategoria"),
                TotalPuntaje = Converter.GetInt(row, "TotalPuntaje"),
                Porcentaje = Converter.GetDouble(row, "Porcentaje"),
                Establecimiento = Converter.GetString(row, "Establecimiento"),
                CodigoProgramacion = Converter.GetString(row, "CodigoProgramacion"),
                PorcentajeCumplimiento = Converter.GetInt(row, "PorcentajeCumplimiento"),
            }).ToList();
        }

        public List<EvaluacionCategoria> ListaGrupoRequisitos(int IdCategoria)
        {
            var objCommand = GetSqlCommand("pNLS_GetListaRequisitosGrupo");
            InputParameterAdd.Int(objCommand, "IdCategoria", IdCategoria);
            return Execute(objCommand).AsEnumerable().Select(row => new EvaluacionCategoria()
            {
                IdSubCategoria = Converter.GetInt(row, "IdSubCategoria"),
                NombreSubCategoria = Converter.GetString(row, "NombreSubCategoria")
            }).ToList();
        }

        public int GetMaximaCantidadPreguntas()
        {
            var objCommand = GetSqlCommand("pNLS_GetMaximaCantidadPreguntas");
            return Convert.ToInt32(objCommand.ExecuteScalar().ToString());
        }
    }
}