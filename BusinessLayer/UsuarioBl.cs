using BusinessLayer.Interfaces;
using DataLayer;
using System;
using System.Collections.Generic;
using Model;
using System.Reflection;
using System.Linq;
using DataLayer.Compartido;

namespace BusinessLayer
{

    public class UsuarioBl : IUsuarioBl
    {
        public string ErrorMessage { get; set; }
        /// <summary>
        /// Descripcion: Realiza la refernecia con el usuarioDal.SearchUsuario.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="login"></param>
        /// <param name="apellidosMaterno"></param>
        /// <param name="apellidosPaterno"></param>
        /// <param name="nombres"></param>
        /// <param name="dni"></param>
        /// <param name="region"></param>
        /// <returns></returns>
        public List<Usuario> GetUsuarios(string login, string apellidosMaterno, string apellidosPaterno, string nombres, string dni, int region)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.SearchUsuario(login, apellidosPaterno, apellidosMaterno, nombres, dni, region);
            }
        }
        /// <summary>
        /// Descripcion: Realiza la refernecia con el usuarioDal.GetUsuarioById.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="idUsuario"></param>
        /// <returns></returns>
        public Usuario GetUsuarioById(int idUsuario)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.GetUsuarioById(idUsuario);
            }
        }
        /// <summary>
        /// Descripcion: Realiza la refernecia con el usuarioDal.GetTotalCountEstablecimientoByUsuario.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="idUsuario"></param>
        /// <returns></returns>
        public int GetTotalCountEstablecimientoByUsuario(int idUsuario)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.GetTotalCountEstablecimientoByUsuario(idUsuario);
            }
        }
        /// <summary>
        /// Descripcion: Realiza la refernecia con el usuarioDal.GetEstablecimientoByUsuario.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="idUsuario"></param>
        /// <param name="startIndex"></param>
        /// <param name="maximumRows"></param>
        /// <returns></returns>
        public IEnumerable<UsuarioEstablecimiento> GetEstablecimientoByUsuario(int idUsuario, int startIndex, int maximumRows)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.GetEstablecimientoByUsuario(idUsuario, startIndex, maximumRows);
            }
        }
        /// <summary>
        /// Descripcion: Realiza la refernecia con el usuarioDal.InsertUsuario.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="usuario"></param>
        /// <returns></returns>
        public string InsertUsuario(Usuario usuario)
        {
            try
            {
                using (var usuarioDal = new UsuarioDal())
                {
                    return usuarioDal.InsertUsuario(usuario);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        /// <summary>
        /// Descripcion: Realiza la refernecia con el usuarioDal.UpdateUsuario.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="usuario"></param>
        public void UpdateUsuario(Usuario usuario)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                usuarioDal.UpdateUsuario(usuario);
            }
        }
        /// <summary>
        /// Descripcion: Realiza la refernecia con el usuarioDal.GetRolesByIdUser.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="idUsuario"></param>
        /// <returns></returns>
        public List<Rol> GetRolesByIdUser(int idUsuario)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.GetRolesByIdUser(idUsuario);
            }
        }
        /// <summary>
        /// Descripcion: Realiza la validacion del usuario/paciente contra el webservice de la reniec.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="usuario"></param>
        /// <param name="dni"></param>
        /// <returns></returns>
        public Usuario ValidarDatosUsuario(Usuario usuario, string dni)
        {
            var pacienteDal = new PacienteDal();
            Boolean reniec = pacienteDal.EstadoReniec();

            if (reniec)
            {
                IReniecConsumer reniecConsumer = new ReniecConsumer();
                var persona = reniecConsumer.getReniec(dni);
                this.ErrorMessage = reniecConsumer.ErrorMessage;
                new PacienteBl().AuditoriaReniec(persona.CodigoRespuesta, usuario.IdUsuarioRegistro, dni, "UsuarioBL/ValidarDatosUsuarios", persona.mensajeRespuesta);
                /*Si Persona es distina de Null quiere decir que se encontro el Paciente*/
                if (persona != null)
                {
                    if (int.Parse(persona.CodigoRespuesta.ToString()) == 0)
                    {
                        usuario.apellidoPaterno = persona.ApellidoPaterno;
                        usuario.apellidoMaterno = persona.ApellidoMaterno;
                        usuario.nombres = persona.Nombres;
                        usuario.estatus = 1;
                    }

                    if (int.Parse(persona.CodigoRespuesta.ToString()) == 993)
                    {
                        //Activar registro manual                        
                        new CoreBl().DesactivarReniec();
                    }
                }

                if (string.IsNullOrEmpty(ErrorMessage) && persona == null)
                    ErrorMessage = "No se encontraron coincidencias.";
            }
            else
            {
                usuario.nombres = "Servicio de Reniec Inactivo";
            }
            return usuario;
        }
        /// <summary>
        /// Descripcion:  Realiza la refernecia con el usuarioDal.InsertListaUsuarioEstablecimiento.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="listaUsuariosEstablecimientos"></param>
        public void InsertListaUsuarioEstablecimiento(List<UsuarioEstablecimiento> listaUsuariosEstablecimientos)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                usuarioDal.InsertListaUsuarioEstablecimiento(listaUsuariosEstablecimientos);
            }
        }
        /// <summary>
        /// Descripcion:  Realiza la refernecia con el usuarioDal.InsertUsuarioEstablecimiento.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="usuarioEstablecimiento"></param>
        public void InsertUsuarioEstablecimiento(UsuarioEstablecimiento usuarioEstablecimiento)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                usuarioDal.InsertUsuarioEstablecimiento(usuarioEstablecimiento);
            }
        }
        /// <summary>
        /// Descripcion:  Realiza la refernecia con el usuarioDal.ResetearClave.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="id"></param>
        public string ResetearClave(int id)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.ResetearClave(id);
            }

        }
        void IUsuarioBl.InsertUsuario(Usuario usuario)
        {
            throw new NotImplementedException();
        }
        /// <summary>
        /// Descripcion:  Realiza la refernecia con el usuarioDal.ExisteLogin.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="login"></param>
        /// <param name="accion"></param>
        /// <returns></returns>
        public int ExisteLogin(string login, int accion)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.ExisteLogin(login, accion);
            }
        }
        /// <summary>
        /// Descripcion:  Realiza la refernecia con el usuarioDal.getEstablecimientosUsuario.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="idUsuario"></param>
        /// <returns></returns>
        public List<Establecimiento> GetEstablecimientosUsuario(int idUsuario)
        {
            using (var dal = new UsuarioDal())
            {
                return dal.getEstablecimientosUsuario(idUsuario);
            }
        }
        /// <summary>
        /// Descripcion:  Realiza la referencia con el usuarioDal.ExisteDni.
        /// con informacion del menu.
        /// Author: Terceros.
        /// Fecha Creación: 01/01/2017
        /// Modificacion: : Se agrearon Comentarios.
        /// </summary>
        /// <param name="dni"></param>
        /// <returns></returns>
        public bool ExisteDni(string dni)
        {
            if (string.IsNullOrEmpty(dni)) return false;

            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.ExisteDni(dni);
            }
        }

        public SolicitudUsuario InsertarSolicitudUsuario(SolicitudUsuario usuario)
        {
            using (var dal = new UsuarioDal())
            {
                dal.BeginTransaction(System.Data.IsolationLevel.ReadCommitted);
                try
                {
                    dal.InsertarSolicitudUsuario(usuario);
                    for (int i = 0; i < usuario.rol.Count; i++)
                    {
                        usuario._rol = new Rol();
                        usuario._rol.idRol = usuario.rol[i].idRol;
                        dal.InsertarRolSolicitudUsuario(usuario);
                    }
                    if (usuario.examen != null && usuario.examen.Count > 0)
                    {
                        for (int i = 0; i < usuario.examen.Count; i++)
                        {
                            usuario._examen = new Examen();
                            usuario._examen.idExamenAgrupado = usuario.examen[i].idExamenAgrupado;
                            dal.InsertarExamenSolicitudUsuario(usuario);
                        }
                    }
                    dal.Commit();
                }
                catch (Exception ex)
                {
                    dal.Rollback();
                    ValidateOrderStateOnException(ex);
                }
            }
            return usuario;
        }

        private void ValidateOrderStateOnException(Exception ex)
        {
            throw new NotImplementedException();
        }

        public List<SolicitudUsuario> ListaSolicitudUsuario(SolicitudUsuario usuario, string fechaDesde, string fechaHasta, int idEstablecimientoLog, int estado)
        {
            using (var usuarioDal = new UsuarioDal())
            {
                return usuarioDal.ListaSolicitudUsuario(usuario, fechaDesde, fechaHasta, idEstablecimientoLog, estado);
            }
        }

        public SolicitudUsuario GetSolicitudUsuario(int idSolicitudUsuario)
        {
            SolicitudUsuario usuario = new SolicitudUsuario();
            using (var dal = new UsuarioDal())
            {
                usuario = dal.GetSolicitudUsuario(idSolicitudUsuario);
            }
            return usuario;
        }

        public int ValidarSolicitudUsuario(SolicitudUsuario usuario)
        {
            int valor = 0;
            using (var dal = new UsuarioDal())
            {
                valor = dal.ValidarSolicitudUsuario(usuario);
            }
            return valor;
        }

        public List<SolicitudUsuario> GetEstadoSolicitud(string nroDocumento)
        {
            List<SolicitudUsuario> usuario = new List<SolicitudUsuario>();
            using (var dal = new UsuarioDal())
            {
                return dal.GetEstadoSolicitud(nroDocumento);
            }
        }

        public SolicitudUsuario InsertarSolicitudUsuarioNetlab1(SolicitudUsuario usuario)
        {
            using (var dal = new UsuarioDal())
            {
                dal.BeginTransaction(System.Data.IsolationLevel.ReadCommitted);
                try
                {
                    dal.InsertarSolicitudUsuario(usuario);
                    dal.Commit();
                }
                catch (Exception ex)
                {
                    dal.Rollback();
                    ValidateOrderStateOnException(ex);
                }
            }
            return usuario;
        }

        public int DevuelveCorrelativo(string NombreTabla)
        {
            int codigo = 0;
            using (var dal = new UsuarioDal())
            {
                codigo = dal.DevuelveCorrelativo(NombreTabla);
            }
            return codigo;
        }

        public void InsertarSolicitud(SolicitudUsuario net1)
        {
            using (var dal = new UsuarioDal())
            {
                dal.BeginTransaction(System.Data.IsolationLevel.ReadCommitted);
                try
                {
                    dal.InsertarSolicitud(net1);
                    dal.InsertarArchivo(net1);
                    dal.InsertarAuditoria(net1);
                    dal.Commit();
                }
                catch (Exception ex)
                {
                    dal.Rollback();
                    ValidateOrderStateOnException(ex);
                }

            }
        }

        public Usuario GetUsuarioByDocumento(string documentoIdentidad)
        {
            using (var dal = new UsuarioDal())
            {
                return dal.GetUsuarioByDocumento(documentoIdentidad);
            }
        }

        public List<Usuario> ListaDatosUsuariosPorCaducar()
        {
            using (var dal = new UsuarioDal())
            {
                return dal.ListaDatosUsuariosPorCaducar();
            }
        }

        public string GetBodyCorreo(Usuario usuario)
        {
            using (var dal = new UsuarioDal())
            {
                return dal.GetBodyCorreo(usuario);
            }
        }

        public void InactivarUsuario(int idUsuario, int motivo, string otromotivo, int idUsuarioInactivacion)
        {
            using (var dal = new UsuarioDal())
            {
                dal.InactivarUsuario(idUsuario, motivo, otromotivo, idUsuarioInactivacion);
            }
        }

        public List<HistUsuarioCambios> ObtenerHistorialDeUsuario(int idUsuario)
        {
            //datos de lista para componente, nivel de aprobacion, etc
            List<ListaDetalle> tipousuarios = new List<ListaDetalle>();
            List<ListaDetalle> profesiones = new List<ListaDetalle>();
            List<ListaDetalle> componentes = new List<ListaDetalle>();
            List<ListaDetalle> accesos = new List<ListaDetalle>();
            List<ListaDetalle> nivelaprobacion = new List<ListaDetalle>();
            using (var listaDetalleDal = new ListaDetalleDal())
            {
                tipousuarios = listaDetalleDal.GetListaDetalleById(11);
                profesiones = listaDetalleDal.GetListaDetalleById(12);
                componentes = listaDetalleDal.GetListaDetalleById(21);
                accesos = listaDetalleDal.GetListaDetalleById(20);
                nivelaprobacion = listaDetalleDal.GetListaDetalleById(22);
            }

            //objeto que va a regesar al controller
            var resultado = new List<HistUsuarioCambios>();
            //listado de histUsuario de BD por idusuario
            var listageneral = new List<HistUsuario>();
            using (var dal = new UsuarioDal())
            {
                listageneral = dal.ObtenerHistorialDeUsuario(idUsuario);
            }

            if (listageneral != null && listageneral.Any())
            {
                //llenar listageneral - ordenado por fecharegistro descendente
                listageneral = listageneral.OrderByDescending(x => x.FechaRegistro).ToList();

                //Separamos la lista total en grupos de 2
                var listaAgrupada = new List<HistUsuarioAgrupado>();
                for (int i = 0; i < listageneral.Count - 1; i++)
                {
                    listaAgrupada.Add(new HistUsuarioAgrupado
                    {
                        Actual = listageneral[i],
                        Anterior = listageneral[i + 1]
                    });
                }

                //Recorremos cada grupo de 2 para buscar diferencias
                listaAgrupada.ForEach(grupo =>
                {
                    var datosactual = ObtenerValoresDeObjeto(grupo.Actual);
                    var datosanterior = ObtenerValoresDeObjeto(grupo.Anterior);
                    var fecha = datosactual.FirstOrDefault(x => x.Key == "FechaRegistro").Value;
                    var nombreusuario = datosactual.FirstOrDefault(x => x.Key == "NombreUsuario").Value;
                    foreach (var item in datosactual)
                    {
                        if (item.Key != "FechaRegistro" && datosanterior.Any(x => x.Key == item.Key))
                        {
                            var ant = datosanterior.First(x => x.Key == item.Key);
                            if (!Object.Equals(item.Value, ant.Value))
                            {
                                var resultadoitem = new HistUsuarioCambios
                                {
                                    Columna = item.Key,
                                    FechaCambio = Convert.ToDateTime(fecha),
                                    NombreUsuario = nombreusuario.ToString()
                                };
                                switch (item.Key.ToLower())
                                {
                                    case "idtipousuario":
                                        resultadoitem.ValorActual = tipousuarios.Any(x => x.IdDetalleLista == int.Parse(item.Value.ToString())) ? tipousuarios.First(x => x.IdDetalleLista == int.Parse(item.Value.ToString())).Glosa : string.Empty;
                                        resultadoitem.ValorAnterior = tipousuarios.Any(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())) ? tipousuarios.First(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())).Glosa : string.Empty;
                                        break;
                                    case "idprofesion":
                                        resultadoitem.ValorActual = profesiones.Any(x => x.IdDetalleLista == int.Parse(item.Value.ToString())) ? profesiones.First(x => x.IdDetalleLista == int.Parse(item.Value.ToString())).Glosa : string.Empty;
                                        resultadoitem.ValorAnterior = profesiones.Any(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())) ? profesiones.First(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())).Glosa : string.Empty;
                                        break;
                                    case "idcomponente":
                                        resultadoitem.ValorActual = componentes.Any(x => x.IdDetalleLista == int.Parse(item.Value.ToString())) ? componentes.First(x => x.IdDetalleLista == int.Parse(item.Value.ToString())).Glosa : string.Empty;
                                        resultadoitem.ValorAnterior = componentes.Any(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())) ? componentes.First(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())).Glosa : string.Empty;
                                        break;
                                    case "idtipoacceso":
                                        resultadoitem.ValorActual = accesos.Any(x => x.IdDetalleLista == int.Parse(item.Value.ToString())) ? accesos.First(x => x.IdDetalleLista == int.Parse(item.Value.ToString())).Glosa : string.Empty;
                                        resultadoitem.ValorAnterior = accesos.Any(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())) ? accesos.First(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())).Glosa : string.Empty;
                                        break;
                                    case "idnivelaprobacion":
                                        resultadoitem.ValorActual = nivelaprobacion.Any(x => x.IdDetalleLista == int.Parse(item.Value.ToString())) ? nivelaprobacion.First(x => x.IdDetalleLista == int.Parse(item.Value.ToString())).Glosa : string.Empty;
                                        resultadoitem.ValorAnterior = nivelaprobacion.Any(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())) ? nivelaprobacion.First(x => x.IdDetalleLista == int.Parse(ant.Value.ToString())).Glosa : string.Empty;
                                        break;
                                    default:
                                        resultadoitem.ValorActual = item.Value.ToString();
                                        resultadoitem.ValorAnterior = ant.Value == null ? string.Empty : ant.Value.ToString();
                                        break;
                                }

                                resultado.Add(resultadoitem);
                            }
                        }
                    }
                });
            }

            return resultado;
        }

        public List<HistUsuarioRolAgrupado> ObtenerHistorialdeUsuarioRol(int idUsuario)
        {
            var resultado = new List<HistUsuarioRolAgrupado>();
            //listado de histUsuario de BD por idusuario
            var listageneral = new List<HistUsuarioRol>();
            using (var dal = new UsuarioDal())
            {
                listageneral = dal.ObtenerHistorialDeUsuarioRol(idUsuario);
            }

            //llenar listageneral - ordenado por fecharegistro descendente
            listageneral = listageneral.OrderByDescending(x => x.FechaCambio).ToList();
            foreach (var grupo in listageneral.GroupBy(x => new { x.FechaCambio.Date, x.NombreUsuario }))
            {
                var item = new HistUsuarioRolAgrupado
                {
                    FechaCambio = grupo.Key.Date.ToString("dd/MM/yyy"),
                    Agregados = grupo.Where(x => x.Activo).Select(x => x.NombreRol).ToList(),
                    Removidos = grupo.Where(x => !x.Activo).Select(x => x.NombreRol).ToList(),
                    NombreUsuario = grupo.Key.NombreUsuario
                };

                resultado.Add(item);
            }

            return resultado;
        }

        public List<HistUsuarioItemAgrupado> ObtenerHistorialdeUsuarioAreaProcesamiento(int idUsuario)
        {
            var resultado = new List<HistUsuarioItemAgrupado>();
            //listado de histUsuario de BD por idusuario
            var listageneral = new List<HistUsuarioItem>();
            using (var dal = new UsuarioDal())
            {
                listageneral = dal.ObtenerHistorialDeUsuarioAreaProcesamiento(idUsuario);
            }

            //llenar listageneral - ordenado por fecharegistro descendente
            listageneral = listageneral.OrderByDescending(x => x.FechaCambio).ToList();
            foreach (var grupo in listageneral.GroupBy(x => new { x.FechaCambio.Date, x.NombreUsuario }))
            {
                var item = new HistUsuarioItemAgrupado
                {
                    FechaCambio = grupo.Key.Date.ToString("dd/MM/yyy"),
                    Agregados = grupo.Where(x => x.Activo).Select(x => x.NombreItem).ToList(),
                    Removidos = grupo.Where(x => !x.Activo).Select(x => x.NombreItem).ToList(),
                    NombreUsuario = grupo.Key.NombreUsuario
                };

                resultado.Add(item);
            }

            return resultado;
        }

        public List<HistUsuarioItemAgrupado> ObtenerHistorialdeUsuarioExamen(int idUsuario)
        {
            var resultado = new List<HistUsuarioItemAgrupado>();
            //listado de histUsuario de BD por idusuario
            var listageneral = new List<HistUsuarioItem>();
            using (var dal = new UsuarioDal())
            {
                listageneral = dal.ObtenerHistorialDeUsuarioExamen(idUsuario);
            }

            //llenar listageneral - ordenado por fecharegistro descendente
            listageneral = listageneral.OrderByDescending(x => x.FechaCambio).ToList();
            foreach (var grupo in listageneral.GroupBy(x => new { x.FechaCambio.Date, x.NombreUsuario }))
            {
                var item = new HistUsuarioItemAgrupado
                {
                    FechaCambio = grupo.Key.Date.ToString("dd/MM/yyy"),
                    Agregados = grupo.Where(x => x.Activo).Select(x => x.NombreItem).ToList(),
                    Removidos = grupo.Where(x => !x.Activo).Select(x => x.NombreItem).ToList(),
                    NombreUsuario = grupo.Key.NombreUsuario
                };

                resultado.Add(item);
            }

            return resultado;
        }

        public List<HistUsuarioItemAgrupado> ObtenerHistorialdeUsuarioEstablecimiento(int idUsuario)
        {
            var resultado = new List<HistUsuarioItemAgrupado>();
            //listado de histUsuario de BD por idusuario
            var listageneral = new List<HistUsuarioItem>();
            using (var dal = new UsuarioDal())
            {
                listageneral = dal.ObtenerHistorialDeUsuarioEstablecimiento(idUsuario);
            }

            //llenar listageneral - ordenado por fecharegistro descendente
            listageneral = listageneral.OrderByDescending(x => x.FechaCambio).ToList();
            foreach (var grupo in listageneral.GroupBy(x => new { x.FechaCambio.Date, x.NombreUsuario }))
            {
                var item = new HistUsuarioItemAgrupado
                {
                    FechaCambio = grupo.Key.Date.ToString("dd/MM/yyy"),
                    Agregados = grupo.Where(x => x.Activo).Select(x => x.NombreItem).ToList(),
                    Removidos = grupo.Where(x => !x.Activo).Select(x => x.NombreItem).ToList(),
                    NombreUsuario = grupo.Key.NombreUsuario
                };

                resultado.Add(item);
            }

            return resultado;
        }

        public static Dictionary<string, object> ObtenerValoresDeObjeto(object atype)
        {
            if (atype == null) return new Dictionary<string, object>();
            Type t = atype.GetType();
            PropertyInfo[] props = t.GetProperties();
            Dictionary<string, object> dict = new Dictionary<string, object>();
            foreach (PropertyInfo prp in props)
            {
                object value = prp.GetValue(atype, new object[] { });
                dict.Add(prp.Name, value);
            }

            return dict;
        }

        public List<UsuarioEESSPEEC> ObtenerUsuarioEESSPEEC(int idUsuario)
        {
            var resultado = new List<UsuarioEESSPEEC>();
            using (var dal = new UsuarioDal())
            {
                resultado = dal.ObtenerUsuarioEESSPEEC(idUsuario);
            }

            return resultado;
        }

        public bool VerificarUsuarioActivoPorBandeja(int idusuario, int tipoacceso)
        {
            using (var dal = new UsuarioDal())
            {
                return dal.VerificarUsuarioActivoPorBandeja(idusuario, tipoacceso);
            }
        }

        public void RegistrarIntentoAccesoLog(int usuario, string datoadicional)
        {
            using (var dal = new UsuarioDal())
            {
                dal.RegistrarIntentoAccesoLog(usuario, datoadicional);
            }
        }

        public List<UsuarioReporte> GetListaUsuariosPerfil(int idEstablecimiento)
        {
            var listaUsuario = new List<UsuarioReporte>();
            using (var dal = new UsuarioDal())
            {
                listaUsuario = dal.GetListaUsuariosPerfil(idEstablecimiento);
            }
            return listaUsuario;
        }

        public UsuarioCodigoSeguridad ValidaDatosResetPass(int tipo, string cuenta)
        {
            using (var dal = new UsuarioDal())
            {
                return dal.ValidaDatosResetPass(tipo, cuenta);
            }
        }

        public void ActualizaCodigoSeguridadContrasena(UsuarioCodigoSeguridad codigo)
        {
            using (var dal = new UsuarioDal())
            {
                dal.ActualizaCodigoSeguridadContrasena(codigo);
            }
        }

        public void ChangePassword(int idUsuario, string clave)
        {
            using (var dal = new UsuarioDal())
            {
                dal.ChangePassword(idUsuario, "", clave);
            }
        }
    }
}
