using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System.Collections.Generic;
using DataLayer.DalConverter;
using System;
using System.Data;
using Model;
using Model.ViewData;

namespace DataLayer
{
    public class LiberadosDal : DaoBase
    {
        
        public LiberadosDal(IDalSettings settings) : base(settings)
        {
        }

        public LiberadosDal() : this(new NetlabSettings())
        {
        }
        /// <summary>
        /// Descripción: Obtiene las ordenes por Codigo de Orden a ser liberados.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios, no se utiliza esta opcion.
        /// </summary>
        /// <param name="idOrden"></param>
        /// <returns></returns>
        public OrdenLiberacionVd GetOrdenById(Guid idOrdenExamen)
        {
            var objCommand = GetSqlCommand("pNLS_LiberarResultados");
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", idOrdenExamen);
            DataSet dataSet = ExecuteDataSet(objCommand);

            DataTable ordenDataTable = dataSet.Tables[0];
            DataTable resultadosDataTable = dataSet.Tables[1];
            DataTable motivoLiberacionDataTable = dataSet.Tables[2];
            DataTable informeDataTable = dataSet.Tables[3];

            #region Orden

            OrdenLiberacionVd resultado = new OrdenLiberacionVd();
            foreach (DataRow row in ordenDataTable.Rows)
            {
                resultado.CodigoOrden = Converter.GetString(row, "codigoOrden");
                //paciente
                resultado.PacienteNroDocumento = Converter.GetString(row, "paciente_nrodocumento");
                resultado.PacienteNombres = Converter.GetString(row, "paciente_nombres");
                resultado.PacienteFechaNacimiento = Converter.GetDateTime(row, "paciente_fechNac");
                resultado.PacienteEdadAnios = Converter.GetInt(row, "edadAnios");
                resultado.PacienteEdadMeses = Converter.GetInt(row, "edadMeses");
                resultado.PacienteCodificacion = Converter.GetInt(row, "paciente_codificacion");
                //proyecto
                resultado.ProyectoNombre = Converter.GetString(row, "proyecto_nombre");
                resultado.ProyectoIdProyecto = Converter.GetInt(row, "proyecto_idProyecto");
                //establecimiento
                resultado.EstablecimientoNombre = Converter.GetString(row, "establecimiento_nombre");
                resultado.IdEstablecimiento = Converter.GetInt(row, "idEstablecimiento");
                resultado.NroOficio = Converter.GetString(row, "nroOficio");
                resultado.Observacion = Converter.GetString(row, "observacion");
                resultado.Estatus = Converter.GetInt(row, "estatus");
                resultado.IdOrden = Converter.GetGuid(row, "idOrden");
            }

            #endregion

            #region Resultados
            if (resultado != null)
                resultado.LiberadosList = LiberadosConvertTo.ListLiberados(resultadosDataTable);

            #endregion

            #region Motivo Liberar Resultados + Informe
            foreach (DataRow row in motivoLiberacionDataTable.Rows)
            {
                //orden.ordenExamenList.Add(new OrdenExamen
                //{
                resultado.LRComentarioAdicional = Converter.GetString(row, "LRComentarioAdicional");
                resultado.LRFechaRegistro = Converter.GetDateTime(row, "LRFechaRegistro");
                resultado.LRMotivo = Converter.GetInt(row, "LRMotivo");
                resultado.LROtroMotivo = Converter.GetString(row, "LROtroMotivo");
                resultado.LRUsuarioRegistro = Converter.GetString(row, "LRUsuarioRegistro");
                resultado.LRUsuarioTelefono = Converter.GetString(row, "LRUsuarioTelefono");
                //});
            }

            foreach (DataRow row in informeDataTable.Rows)
            {
                resultado.Informes.Add(new OrdenInforme
                {
                    NombreUsuario = Converter.GetString(row, "UsuarioInforme"),
                    FechaImpresion = Converter.GetDateTime(row, "fechaImpresion"),
                    IdUsuario = Converter.GetInt(row, "idUsuario")
                });
            }
            #endregion

            return resultado;
        }
        /// <summary>
        /// Descripción: ACtualiza los datos de la orden liberada.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios, no se utiliza esta opcion.
        ///                SP no compila.
        /// </summary>
        /// <param name="libera"></param>
        public void UpdateLiberado(Liberados libera)
        {
            //var objCommand = GetSqlCommand("pNLU_ResultadosLiberados");
            var objCommand = GetSqlCommand("pNLU_OrdenSolicitaIngresoResultados");
            //InputParameterAdd.Guid(objCommand, "idOrdenExamen", libera.idOrdenExamen);
            //InputParameterAdd.Int(objCommand, "idUsuarioLiberado", libera.idUsuarioLiberado);
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", libera.idOrdenExamen);
            InputParameterAdd.Int(objCommand, "idUsuario", libera.idUsuarioLiberado);
            InputParameterAdd.Int(objCommand, "estatusSol", libera.liberado);
            InputParameterAdd.Varchar(objCommand, "observaSol", libera.observacion);
            ExecuteNonQuery(objCommand);

        }

        public void LiberarMasivo(string ordenexamenIds, int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLU_OrdenSolicitaIngresoResultadosMasivo");
            InputParameterAdd.Varchar(objCommand, "IdOrdenExamen", ordenexamenIds);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            ExecuteNonQuery(objCommand);
        }
    }
}
