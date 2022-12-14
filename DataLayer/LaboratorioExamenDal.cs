using System;
using System.Collections.Generic;
using System.Data;
using DataLayer.DalConverter;
using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;

namespace DataLayer
{
    public class LaboratorioExamenDal : DaoBase
    {
        public LaboratorioExamenDal(IDalSettings settings) : base(settings)
        {
        }

        public LaboratorioExamenDal() : this(new NetlabSettings())
        {
        }
        
        /// <summary>
        /// Descripción: Obtiene informacion de los examene por Id Establecimiento.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idLaboratorio"></param>
        /// <returns></returns>
        public List<ExamenLaboratorio> GetExamenesByLaboratorio(int idLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLS_ExamenByLaboratorioId");
            InputParameterAdd.Int(objCommand, "idLaboratorio", idLaboratorio);

            return ExamenLaboratorioConvertTo.Examenes(Execute(objCommand));
        }
        /// <summary>
        /// Descripción: Obtiene información de los examenes por Codigo de Examen y establecimiento.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idExamen"></param>
        /// <param name="idLaboratorio"></param>
        /// <returns></returns>
        public ExamenLaboratorio GetExamenLaboratorioById(Guid idExamen, int idLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLS_ExamenLaboratorioById");
            InputParameterAdd.Guid(objCommand, "idExamen", idExamen);
            InputParameterAdd.Int(objCommand, "idLaboratorio", idLaboratorio);

            return ExamenLaboratorioConvertTo.ExamenLaboratorio(Execute(objCommand));
        }
        /// <summary>
        /// Descripción: Inserta el establecimiento de un examen
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="examenLaboratorio"></param>
        public void InsertExamenByLaboratorio(ExamenLaboratorio examenLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLI_ExamenLaboratorio");

            InputParameterAdd.Guid(objCommand, "idExamen", examenLaboratorio.IdExamen);
            InputParameterAdd.Int(objCommand, "idLaboratorio", examenLaboratorio.IdLaboratorio);
            InputParameterAdd.Int(objCommand, "diasEmisionResultado", examenLaboratorio.DiasEmision);
            InputParameterAdd.Int(objCommand, "diasEntregaResultado", examenLaboratorio.DiasEntrega);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", examenLaboratorio.IdUsuarioRegistro);

            ExecuteNonQuery(objCommand);
        }
        /// <summary>
        /// Descripción: Actualiza el establecimiento de un examen
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="examenLaboratorio"></param>
        public void UpdateExamenByLaboratorio(ExamenLaboratorio examenLaboratorio)
        {
            var objCommand = GetSqlCommand("pNLU_ExamenLaboratorio");

            InputParameterAdd.Guid(objCommand, "idExamen", examenLaboratorio.IdExamen);
            InputParameterAdd.Int(objCommand, "idLaboratorio", examenLaboratorio.IdLaboratorio);
            InputParameterAdd.Int(objCommand, "diasEmisionResultado", examenLaboratorio.DiasEmision);
            InputParameterAdd.Int(objCommand, "diasEntregaResultado", examenLaboratorio.DiasEntrega);
            InputParameterAdd.Int(objCommand, "estado", examenLaboratorio.Estado);
            InputParameterAdd.Int(objCommand, "idUsuarioEdicion", examenLaboratorio.IdUsuarioEdicion);

            ExecuteNonQuery(objCommand);
        }

        public List<ExamenLaboratorio> InsertExamenByEstablecimiento(int idLaboratorio, string examenes, int emision, int entrega, int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLI_InsertExamenEstablecimiento");

            InputParameterAdd.Varchar(objCommand, "idExamen", examenes);
            InputParameterAdd.Int(objCommand, "idLaboratorio", idLaboratorio);
            InputParameterAdd.Int(objCommand, "diasEmisionResultado", emision);
            InputParameterAdd.Int(objCommand, "diasEntregaResultado", entrega);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", idUsuario);
            DataTable dataExamen = Execute(objCommand);
            if (dataExamen.Rows.Count == 0)
                return null;

            List<ExamenLaboratorio> listaExamen = new List<ExamenLaboratorio>();
            foreach (DataRow row in dataExamen.Rows)
            {
                ExamenLaboratorio examen = new ExamenLaboratorio
                {
                    IdExamen = Converter.GetGuid(row, "idExamen"),
                    IdLaboratorio = Converter.GetInt(row, "idEstablecimiento"),
                    NombreExamen = Converter.GetString(row, "nombre"),
                    DiasEmision = Converter.GetInt(row, "diasEmisionResultado"),
                    DiasEntrega = Converter.GetInt(row, "diasEntregaResultado")
                };
                listaExamen.Add(examen);
            }

            return listaExamen;
        }

        public List<ExamenLaboratorio> UpdateExamenByEstablecimiento(int idLaboratorio, string examenes, int idUsuario, int tipo)
        {
            var objCommand = GetSqlCommand("pNLU_UpdateExamenEstablecimiento");

            InputParameterAdd.Varchar(objCommand, "idExamen", examenes);
            InputParameterAdd.Int(objCommand, "idLaboratorio", idLaboratorio);
            InputParameterAdd.Int(objCommand, "idUsuarioEdicion", idUsuario);
            InputParameterAdd.Int(objCommand, "tipo", tipo);
            DataTable dataExamen = Execute(objCommand);
            if (dataExamen.Rows.Count == 0)
                return null;

            List<ExamenLaboratorio> listaExamen = new List<ExamenLaboratorio>();
            foreach (DataRow row in dataExamen.Rows)
            {
                ExamenLaboratorio examen = new ExamenLaboratorio
                {
                    IdExamen = Converter.GetGuid(row, "idExamen"),
                    IdLaboratorio = Converter.GetInt(row, "idEstablecimiento"),
                    NombreExamen = Converter.GetString(row, "nombre"),
                    DiasEmision = Converter.GetInt(row, "diasEmisionResultado"),
                    DiasEntrega = Converter.GetInt(row, "diasEntregaResultado")
                };
                listaExamen.Add(examen);
            }

            return listaExamen;
        }

        public void InsertExamenEstablecimientoSello(string examenes, int idLaboratorio, string rutaSello, Guid nombreArchivo, int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLI_InsertExamenEstablecimientoSello");

            InputParameterAdd.Varchar(objCommand, "idExamen", examenes);
            InputParameterAdd.Int(objCommand, "idLaboratorio", idLaboratorio);
            InputParameterAdd.Varchar(objCommand, "rutaSello", rutaSello);
            InputParameterAdd.Guid(objCommand, "nombreArchivo", nombreArchivo);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", idUsuario);
            DataTable dataExamen = Execute(objCommand);
            //if (dataExamen.Rows.Count == 0)
            //    return null;

            //List<ExamenLaboratorio> listaExamen = new List<ExamenLaboratorio>();
            //foreach (DataRow row in dataExamen.Rows)
            //{
            //    ExamenLaboratorio examen = new ExamenLaboratorio
            //    {
            //        IdExamen = Converter.GetGuid(row, "idExamen"),
            //        IdLaboratorio = Converter.GetInt(row, "idEstablecimiento"),
            //        NombreExamen = Converter.GetString(row, "nombre"),
            //        DiasEmision = Converter.GetInt(row, "diasEmisionResultado"),
            //        DiasEntrega = Converter.GetInt(row, "diasEntregaResultado"),
            //        rutaSello = Converter.GetString(row, "rutaSello")
            //    };
            //    listaExamen.Add(examen);
            //}

            //return listaExamen;
        }
    }
}