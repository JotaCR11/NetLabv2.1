using System;
using System.ComponentModel.DataAnnotations;


namespace Model
{
    [Serializable]
    public class AnalitoOpcionResultado : General
    {
        public Guid IdAnalito { get; set; }
        public int IdAnalitoOpcionResultado { get; set; }
        public string Glosa { get; set; }
        public int Orden { get; set; }
        //sotero bustamante
        public string IdAnalitoOpcionParent { get; set; }

        [Display(Name = "Tipo")]
        public int Tipo { get; set; }

        public ListaDetalle TipoRespuesta { get; set; }

        public Guid? IdOrdenResultadoAnalito { get; set; }
        public string GlosaParent { get; set; }
        public Guid? IdOrdenExamen { get; set; }
        public int idAnalitoCabeceraVariable { get; set; }
        public int idPlataforma { get; set; }
    }
}
