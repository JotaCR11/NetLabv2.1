using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using NPoco;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;

namespace Core.Modelo
{
    public class RecepcionBase
    {
        public int idUsuarioRegistro { get; set; }
        public DateTime? fechaRegistro { get; set; }
        public int idUsuarioEdicion { get; set; }
        public DateTime? fechaEdicion { get; set; }
    }
    public class RecepcionRom
    {
        [TableName("RecepcionRomIns")]
        [PrimaryKey("idRecepcionRomIns", AutoIncrement = true)]
        public class RecepcionRomIns : RecepcionBase
        {
            public int idRecepcionRomIns { get; set; }
            public string codigoRecepcion { get; set; }
            public string sede { get; set; }
            public int idEstablecimientoOrigen { get; set; }
            public int idEstablecimientoDestino { get; set; }
            public int origenMuestra { get; set; } // Anmial/humano/ambiental/Vectores
            public string enfermedad { get; set; }
            public string tipoIngreso { get; set; }
            public string nroComprobante { get; set; }
            public DateTime fechaSolicitud { get; set; }
            public string nroOficio { get; set; }
            public int idMotivo { get; set; }
            public int idTipoMuestra { get; set; }
            public int idSolicitante { get; set; }
            public string conservacion { get; set; }
            public int totalFichas { get; set; }
            public int totalMuestras { get; set; }
            public DateTime fechaRecepcion { get; set; }
            public string comentarios { get; set; }
            public bool estatusDigitacion { get; set; }
            public string codigoInicio { get; set; }
            public string codigoFin { get; set; }
            public int idUsuarioDigitacion { get; set; }
            public DateTime fechaDigitacion { get; set; }
            public bool estatusR2 { get; set; }
            public string sedeR2 { get; set; }
            public int idUsuarioR2 { get; set; }
            public DateTime fechaR2 { get; set; }
            public bool estatusR3 { get; set; }
            public string sedeR3 { get; set; }
            public int idUsuarioR3 { get; set; }
            public DateTime fechaR3 { get; set; }
           
        }

    }
}
