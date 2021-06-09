using Model.InventarioMTV;
using System;

namespace NetLab.Models
{
    [Serializable()]
    public class DespachoViewModels
    {
        public SolicitudMTV xSolicitudMTV { get; set; }
        public byte[] InsertarimgDocumentoIdentidadRecojo { get; set; }
        public byte[] InsertarimgSolicitudRecojo { get; set; }
    }
}