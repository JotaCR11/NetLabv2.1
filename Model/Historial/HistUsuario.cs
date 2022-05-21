using System;
using System.Collections.Generic;

namespace Model
{
    [Serializable]
    public class HistUsuario
    {
        public int idUsuario { get; set; }
        public int idTipoUsuario { get; set; }
        public int idProfesion { get; set; }
        public string codigoColegio { get; set; }
        public string RNE { get; set; }
        public string cargo { get; set; }
        public string telefonoContacto { get; set; }
        public string correo { get; set; }
        //public byte[] firmadigital { get; set; }
        public int tiempoCaducidad { get; set; }
        public DateTime fechaCaducidad { get; set; }
        public DateTime? fechaRenovacion { get; set; }
        public int idComponente { get; set; }
        public int idTipoAcceso { get; set; }
        public int idNivelAprobacion { get; set; }
        public DateTime FechaRegistro { get; set; }
        public int? estatus { get; set; }
        public int? estado { get; set; }
        public string NombreUsuario { get; set; }//Usuario que hizo el cambio
        public string MotivoInactivacion { get; set; }
        public string NombreUsuarioInactivacion { get; set; }
        public DateTime? FechaInactivacion { get; set; }
    }

    [Serializable]
    public class HistUsuarioAgrupado
    {
        public HistUsuario Anterior { get; set; }
        public HistUsuario Actual { get; set; }
    }

    [Serializable]
    public class HistUsuarioCambios
    {
        public DateTime FechaCambio { get; set; }
        public string Columna { get; set; }
        public string ValorAnterior { get; set; }
        public string ValorActual { get; set; }
        public string NombreUsuario { get; set; }
    }

    [Serializable]
    public class HistUsuarioRol
    {
        public DateTime FechaCambio { get; set; }
        public string NombreRol { get; set; }
        public bool Activo { get; set; }//true: nuevo rol, false: dado de baja
        public string NombreUsuario { get; set; }//Usuario que hizo el cambio
    }
    [Serializable]
    public class HistUsuarioRolAgrupado
    {
        public string FechaCambio { get; set; }
        public List<string> Agregados { get; set; }
        public List<string> Removidos { get; set; }
        public string NombreUsuario { get; set; }
    }

    [Serializable]
    public class HistUsuarioItem
    {
        public DateTime FechaCambio { get; set; }
        //item puede ser: rol, area procesamiento, etc
        public string NombreItem { get; set; }
        public bool Activo { get; set; }//true: nuevo rol, false: dado de baja
        public string NombreUsuario { get; set; }//Usuario que hizo el cambio
    }
    [Serializable]
    public class HistUsuarioItemAgrupado
    {
        public string FechaCambio { get; set; }
        public List<string> Agregados { get; set; }
        public List<string> Removidos { get; set; }
        public string NombreUsuario { get; set; }
    }
}
