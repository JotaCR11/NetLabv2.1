using System;
using System.Collections.Generic;
using NPoco;
using Core.Comun;
using static Core.Comun.Enums;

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
            public int sede { get; set; }
            public int idEstablecimientoOrigen { get; set; }
            public int idEstablecimientoDestino { get; set; }
            public int origenMuestra { get; set; } // Anmial/humano/ambiental/Vectores
            public string enfermedad { get; set; }
            public int tipoIngreso { get; set; }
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
            [Ignore]
            public List<Establecimiento> EstablecimientoOrigen { get; set; }
            [Ignore]
            public List<Establecimiento> EstablecimientoDestino { get; set; }
            [Ignore]
            public List<Sede> Sede { get; set; }
            [Ignore]
            public List<TipoMuestraColeccion> TipoMuestraColeccion { get; set; }
            [Ignore]
            public List<motivoMuestra> motivoMuestra { get; set; }
            [Ignore]
            public List<tipoEmpaque> tipoEmpaque { get; set; }
        }

    }
}
