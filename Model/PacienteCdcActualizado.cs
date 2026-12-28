using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
    public class DatoPacienteCDC
    {
        public PacienteCdcActualizado MyProperty { get; set; }
    }
    [System.Serializable] // se guarda en sesión (StateServer/SQLServer lo exige)
    public class PacienteCdcActualizado
    {
        public string IdPaciente { get; set; }
        public string TipoDocumento { get; set; }
        public string NumeroDocumento { get; set; }
        public string NombreCompleto { get; set; }
        public string hist_clinica_pac { get; set; }
        public string gestante_diag { get; set; }
        public string fecha_ini_sint { get; set; }
        public string fecha_ini_def { get; set; }
        public string fecha_hosp { get; set; }
        public string fecha_not { get; set; }
        public string establecimiento { get; set; }
        public string CodigoEstablecimiento { get; set; }
        public string idEnfermedad { get; set; }
        public string examen { get; set; }
        public string gestante { get; set; }
        public string idEstablecimiento { get; set; }
        public DateTime? FechaActualizacionCdc { get; set; }
    }
    public class DetalleExamenCdc
    {
        public string idExamen { get; set; }
        public string nombreExamen { get; set; }
        public int idTIpoMuestra { get; set; }
        public string nombreTipoMuestra { get; set; }
        public int idMaterial { get; set; }
        public int idPresentacion { get; set; }
        public int idReactivo { get; set; }
        public string volumen { get; set; }
    }
}
