using System.Collections.Generic;
using System.Data;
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
        public List<PacienteCdcActualizado> ObtenerActualizados(int idEstablecimiento)
        {
            var objCommand = GetSqlCommand("pNLS_ObtenerPacientesActualizadosCDC");
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimiento);
            var lista = new List<PacienteCdcActualizado>();
            DataTable dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                var resultados = new PacienteCdcActualizado()
                {
                    IdPaciente = Converter.GetString(row, "IdPaciente"),
                    TipoDocumento = Converter.GetString(row, "tipoDocumento"),
                    NumeroDocumento  = Converter.GetString(row, "nroDocumento"),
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
                    fecha_not = Converter.GetString(row, "fecha_not")
                };

                lista.Add(resultados);
            }
            return lista;
        }
    }
}
