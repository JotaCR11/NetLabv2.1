using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using DataLayer.DalConverter;
using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;

namespace DataLayer
{
    public class PacienteCdcDal : DaoBase
    {
        public PacienteCdcDal(IDalSettings settings) : base(settings)
        {
        }

        public PacienteCdcDal() : this(new NetlabSettings())
        {
        }
        public List<DetalleExamenCdc> ObtenerDetalleActualizados()
        {
            var objCommand = GetSqlCommand("pNLS_ObtenerDetalleActualizadosCDC");
            var lista = new List<DetalleExamenCdc>();
            DataTable dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                var detalle = new DetalleExamenCdc()
                {
                    idExamen = Converter.GetString(row, "idExamen"),
                    nombreExamen = Converter.GetString(row, "descripcion"),
                    idTIpoMuestra = Converter.GetInt(row, "idTipoMuestra"),
                    nombreTipoMuestra = Converter.GetString(row, "nombreMuestra"),
                    idMaterial = Converter.GetInt(row, "idMaterial"),
                    idPresentacion = Converter.GetInt(row, "idPresentacion"),
                    idReactivo = Converter.GetInt(row, "idReactivo"),
                    volumen = Converter.GetString(row, "volumen")
                };

                 lista.Add(detalle);
            }
            return lista;
        }
        public List<PacienteCdcActualizado> ObtenerActualizados(int idEstablecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_ObtenerPacientesActualizadosCDC");
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimiento);
            var lista = new List<PacienteCdcActualizado>();
           
            DataTable dataTable = Execute(objCommand);

            // Una notificación ya procesada llega dos veces: con codigo_cdc y sin él (NULL).
            // Se excluyen ambas filas para que salga de la bandeja y del contador.
            Func<DataRow, string> notificacion = r => string.Join("|",
                Converter.GetString(r, "IdPaciente"), Converter.GetString(r, "idEnfermedad"),
                Converter.GetString(r, "idEstablecimiento"), Converter.GetString(r, "fecha_not"));
            var procesadas = new HashSet<string>(dataTable.Rows.Cast<DataRow>()
                .GroupBy(notificacion)
                .Where(g => g.Any(r => string.IsNullOrWhiteSpace(Converter.GetString(r, "codigo_cdc")))
                         && g.Any(r => !string.IsNullOrWhiteSpace(Converter.GetString(r, "codigo_cdc"))))
                .Select(g => g.Key));

            foreach (DataRow row in dataTable.Rows)
            {
                if (procesadas.Contains(notificacion(row)))
                    continue;

                var resultados = new PacienteCdcActualizado()
                {
                    IdPaciente = Converter.GetString(row, "IdPaciente"),
                    TipoDocumento = Converter.GetString(row, "tipoDocumento"),
                    NumeroDocumento = Converter.GetString(row, "nroDocumento"),
                    NombreCompleto = Converter.GetString(row, "NombreCompleto"),
                    idEnfermedad = Converter.GetString(row, "idEnfermedad"),
                    examen = Converter.GetString(row, "examen"),
                    CodigoEstablecimiento = Converter.GetString(row, "cod_estab_salud_est"),
                    idEstablecimiento = Converter.GetString(row, "idEstablecimiento"),
                    establecimiento = Converter.GetString(row, "Establecimiento"),
                    hist_clinica_pac = Converter.GetString(row, "hist_clinica_pac"),
                    gestante_diag = Converter.GetString(row, "gestante_diag"),
                    fecha_ini_sint = Converter.GetString(row, "fecha_ini_sint"),
                    fecha_ini_def = Converter.GetString(row, "fecha_ini_def"),
                    fecha_hosp = Converter.GetString(row, "fecha_hosp"),
                    gestante = Converter.GetString(row, "gestante_diag"),
                    fecha_not = Converter.GetString(row, "fecha_not")
                };

                lista.Add(resultados);
            }
            return lista;
        }
    }
}
