using System;
using System.Collections.Generic;
using NPoco;
using Core.Comun;
using static Core.Comun.Enums;
using System.ComponentModel.DataAnnotations.Schema;
using Newtonsoft.Json;
using System.Linq;

namespace Core.Modelo
{
    public class RecepcionBase
    {
        public int idUsuarioRegistro { get; set; }
        public DateTime? fechaRegistro { get; set; }
        public int idUsuarioEdicion { get; set; }
        public DateTime? fechaEdicion { get; set; }
    }

    public class Usuario
    {
        public int idUsuario { get; set; }
        public string login { get; set; }
        public string Nombres { get; set; }
    }
    [TableName("RecepcionRomIns")]
    [PrimaryKey("idRecepcionRomIns", AutoIncrement = true)]
    public class RecepcionRomIns : RecepcionBase
    {
        public int idRecepcionRomIns { get; set; }
        public string codigoRecepcion { get; set; }
        public int sede { get; set; }
        public int idEstablecimientoOrigen { get; set; }
        public string laboratorio { get; set; }
        public int origenMuestra { get; set; } // Anmial/humano/ambiental/Vectores
        public string enfermedad { get; set; }
        public string sindrome { get; set; }
        public int tipoIngreso { get; set; }
        //public string nroComprobante { get; set; }
        public string fechaSolicitud { get; set; }
        public string nroOficio { get; set; }
        public int idMotivo { get; set; }
        public int idTipoMuestra { get; set; }
        public int idSolicitante { get; set; }
        public string conservacion { get; set; }
        public int totalFichas { get; set; }
        public int totalMuestras { get; set; }
        public string fechaRecepcion { get; set; }
        public string horaRecepcion { get; set; }
        public string comentarios { get; set; }
        public string temperatura { get; set; }
        public string TipoEmpaque { get; set; }
        public string tripleEmbalaje { get; set; }
        public int dejaEmpaque { get; set; }
        public bool estatusDigitacion { get; set; }
        public string codigoInicio { get; set; }
        public string codigoFin { get; set; }
        public int idUsuarioDigitacion { get; set; }
        public string fechaDigitacion { get; set; }

        public bool estatusR2 { get; set; }
        public string sedeR2 { get; set; }
        public int idUsuarioR2 { get; set; }
        public string fechaR2 { get; set; }
        public bool estatusR3 { get; set; }
        public string sedeR3 { get; set; }
        public int idUsuarioR3 { get; set; }
        public string fechaR3 { get; set; }

        public int idUsuarioRecepcion { get; set; }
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

    public class RecepcionRequest
    {
        public string codigoRecepcion { get; set; }
        public string Sede { get; set; }
        public string UsuarioRecepcion { get; set; }
        public string NroOficio { get; set; }
        public string FechaSolicitud { get; set; }
        public string MotivoMuestra { get; set; }
        public string HddProcedencia { get; set; }
        public string HddEnfermedad { get; set; }
        public int solicitante { get; set; }
        public string Laboratorio { get; set; }
        public string TipoMuestra { get; set; }
        public string TipoMuestraColeccion { get; set; }
        public string Temperatura { get; set; }
        public int TotalPacientes { get; set; }
        public int TotalMuestras { get; set; }
        public string FechaRecepcion { get; set; }
        public string HoraRecepcion { get; set; }
        public string TipoEmpaque { get; set; }
        public string TripleEmbalaje { get; set; }
        public string CondicionEmpaque { get; set; }
        public string DejaEmpaque { get; set; }
        public string Comentarios { get; set; }
        public string TipoPago { get; set; }
        public string EnfermedadSindrome { get; set; }
        public List<EnfermedadSindrome> LstEnfermedadSindrome { get; set; }
    }
    public class EnfermedadSindrome
    {
        public string enfermedad { get; set; }
        public string tipoMuestra { get; set; }
        public string cantidad { get; set; }
    }
    public class UsuarioEstablecimiento
    {
        public int idUsuario { get; set; }
        public int idEstablecimiento { get; set; }
    }
    public class VMRecpecionRom
    {
        public class Usuariodto
        {
            public int idUsuario { get; set; }
            public string login { get; set; }
            public string Nombres { get; set; }
        }
        public class TipoMuestradto
        {
            public int idTipoMuestra { get; set; }
            public string Nombre { get; set; }
            public string estado { get; set; }
        }
        public class EnfermedadDestinoSedeDTO
        {
            public int Id { get; set; }
            public string Enfermedad { get; set; }
            public string LaboratorioDestino { get; set; }

            public int idSede { get; set; }
            public string Sede { get; set; }
        }
        public class RecepcionAdicionalDTO
        {
            public int idRecepcionRomIns { get; set; }
            public string codigoRecepcion { get; set; }
            public string Sede { get; set; }
            public string Procedencia { get; set; }
            public string Disa { get; set; }
            public string Destino { get; set; }
            public string tipoMuestra { get; set; }
            public string origen { get; set; }
            public string enfermedad { get; set; }
            public string sindrome { get; set; }
            public string nroOficio { get; set; }
            public string Motivo { get; set; }
            public string conservacion { get; set; }
            public int totalFichas { get; set; }
            public int totalMuestras { get; set; }
            public string comentarios { get; set; }
            public string temperatura { get; set; }
            public string tipoEmpaque { get; set; }
            public int estatusR2 { get; set; }
            public int sedeR2 { get; set; }
            public int idUsuarioR2 { get; set; }
            public string fechaR2 { get; set; }
            public int estatusR3 { get; set; }
            public int sedeR3 { get; set; }
            public int idUsuarioR3 { get; set; }
            public string fechaR3 { get; set; }
            public List<EnfermedadSindrome> LstEnfermedadSindrome
            {
                get
                {
                    var x = new List<EnfermedadSindrome>();
                    if (!string.IsNullOrEmpty(sindrome))
                    {  
                        x = JsonConvert.DeserializeObject<List<EnfermedadSindrome>>(sindrome);
                    }
                    return x.Where(a => a.enfermedad != "Varios").ToList();
                }
            }

        }
    }
}
