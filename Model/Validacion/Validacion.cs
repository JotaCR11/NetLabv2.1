using Model.Enums;
using System;
using System.ComponentModel.DataAnnotations.Schema;

namespace Model
{
    [Serializable]
    public class Validacion
    {
        public int Id { get; set; }
        public Guid IdExamen { get; set; }
        public TipoAlerta TipoAlerta { get; set; }
        public string ColumnaComparacion01 { get; set; }
        public TipoComparacion TipoComparacion { get; set; }
        public HorasComparacion HorasComparacion { get; set; }
        public string ColumnaComparacion02 { get; set; }
        public ProcesoValidacion ProcesoValidacion { get; set; }
        public string MensajeValidacion { get; set; }
        [NotMapped]
        public string SignoComparacion
        {
            get
            {
                string signo = string.Empty;
                switch (TipoComparacion)
                {
                    case TipoComparacion.MayorA:
                        signo = ">";
                        break;
                    case TipoComparacion.MayorIgualA:
                        signo = ">=";
                        break;
                    case TipoComparacion.MenorA:
                        signo = "<";
                        break;
                    case TipoComparacion.MenorIgualA:
                        signo = "<=";
                        break;
                    default:
                        break;
                }

                return signo;
            }
            set { }
        }
    }
}
/*
 
idExamen uniqueidentifier,
TipoAlerta int,--informativo, restrictivo,etc
ColumnaComparacion01 varchar(50),--Orden.FechaRecepcionROMINS, ordenMuestra.FechaColeccion, etc
TipoComparacion int,-- >, >=, <, <= Enum
HorasComparacion int,--24,48,etc Enum
ColumnaComparacion02 varchar(50),--Orden.FechaRecepcionROMINS, ordenMuestra.FechaColeccion, etc
ProcesoValidacion int, --CrearOrden, RecepcionMuestra, etc Enum
MensajeValidacion varchar(200),
Campo01 varchar(200),
Campo02 varchar(200)
 
 */