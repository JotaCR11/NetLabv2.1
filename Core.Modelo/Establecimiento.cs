using NPoco;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Modelo
{
    [PrimaryKey("IdEstablecimiento", AutoIncrement = false)]
    public class Establecimiento
    {
        public int IdEstablecimiento { get; set; }
        public string Nombre { get; set; }
        public string CodigoUnico { get; set; }
        public string Direccion { get; set; }
        public int IdLaboratorio { get; set; }
        public string Clasificacion { get; set; }
        public int? Peec { get; set; }
        [Ignore]
        public bool PEECNacional
        {
            get
            {
                //return Clasificacion == "PEECNACIONAL";
                return Peec.HasValue && (Peec.Value == 1 || Peec.Value == 3);
                //return Peec == 1 || Peec == 3;
            }
        }
        [Ignore]
        public bool PEECInternacional
        {
            get
            {
                //return Clasificacion == "PEECINTERNACIONAL";
                return Peec.HasValue && Peec.Value == 2;
                //return Peec == 2;
            }
        }
        public byte[] logoReg { get; set; }
        public byte[] logo { get; set; }
        public byte[] sello { get; set; }
        public string ubigeo { get; set; }
        public int codigoInstitucion { get; set; }
        public int idDisa { get; set; }
        public int idRed { get; set; }
        public int idMicroRed { get; set; }
        public string Latitud { get; set; }
        public string Longitud { get; set; }
        public int idCategoria { get; set; }
        public int estado { get; set; }
        public string CodigoEess { get; set; }
    }
}
