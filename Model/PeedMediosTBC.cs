using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.ComponentModel.DataAnnotations;


namespace Model
{
    [Serializable]
    public class PeedMediosTBC
    {

    }
    [Serializable]
    public class PeedEvaluacionMediosTBC : General
    {
        public Guid idEvaluacionMediosTBC { get; set; }
        public string nombre { get; set; }
        public int tipoEvaluacion { get; set; }
    }
    [Serializable]
    public class PeedInvitacionMediosTBC : General
    {
        public Guid idInvitacionMediosTBC { get; set; }
        public Guid idEvaluacionMediosTBC { get; set; }
        public DateTime fechaEnvioInvitacion { get; set; }
        public int idEstablecimiento { get; set; }
        public string Establecimiento { get; set; }
        public string Ronda { get; set; }
        public string Tipo { get; set; }
        public string Comentario { get; set; }
    }
    [Serializable]
    public class PeedEnvioMediosTBC : General
    {
        public Guid idEnvioMediosTBC { get; set; }
        public Guid idInvitacionMediosTBC { get; set; }
        [Display(Name = "N° de tubos enviados:")]
        public int nroTubos { get; set; }
        [Display(Name = "Fecha de Preparación:")]
        public DateTime fechaPreparacion { get; set; }
        [Display(Name = "Fecha de Vencimiento:")]
        public DateTime fechaVencimiento { get; set; }
        [Display(Name = "Fecha de Envío      :")]
        public DateTime fechaEnvio { get; set; }
        [Display(Name = "marca:")]
        public string glutamato_marca { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string glutamato_lugar { get; set; }

        [Display(Name = "marca:")]
        public string malaquita_marca { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string malaquita_lugar { get; set; }

        [Display(Name = "marca:")]
        public string fosfato_marca { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string fosfato_lugar { get; set; }

        [Display(Name = "marca:")]
        public string fosfato_diso_marca { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string fosfato_diso_lugar { get; set; }
        [Display(Name = "marca:")]
        public string sulfato_marca { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string sulfato_lugar { get; set; }
        [Display(Name = "marca:")]
        public string citrato_marca { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string citrato_lugar { get; set; }
        [Display(Name = "marca:")]
        public string glicerina_marca { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string glicerina_lugar { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string agua_lugar { get; set; }
        [Display(Name = "¿Dónde lo adquiere?:")]
        public string huevo_lugar { get; set; }
        [Display(Name = "marca:")]
        public string autoclave_marca { get; set; }
        [Display(Name = "Tiempo:")]
        public string autoclave_tiempo { get; set; }
        [Display(Name = "Temmperatura:")]
        public string autoclave_temperatura { get; set; }
        [Display(Name = "marca:")]
        public string banio_marca { get; set; }
        [Display(Name = "Tiempo:")]
        public string banio_tiempo { get; set; }
        [Display(Name = "Temmperatura:")]
        public string banio_temperatura { get; set; }
        [Display(Name = "marca:")]
        public string otro_marca { get; set; }
        [Display(Name = "Tiempo:")]
        public string otro_tiempo { get; set; }
        [Display(Name = "Temmperatura:")]
        public string otro_temperatura { get; set; }
        [Display(Name = "marca:")]
        public string balanzaDigital_marca { get; set; }
        [Display(Name = "marca:")]
        public string balanzaMecanica_marca { get; set; }
        [Display(Name = "marca:")]
        public string potenciometro_marca { get; set; }
        [Display(Name = "marca:")]
        public string tirasPH_marca { get; set; }
        [Display(Name = "marca:")]
        public string valorPH_marca { get; set; }
        [Display(Name = "marca:")]
        public string coagulador_marca { get; set; }
        [Display(Name = "tiempo:")]
        public string coagulador_tiempo { get; set; }
        [Display(Name = "Temmperatura:")]
        public string coagulador_temperatura { get; set; }
        [Display(Name = "marca:")]
        public string autoclaveCoa_marca { get; set; }
        [Display(Name = "Tiempo:")]
        public string autoclaveCoa_tiempo { get; set; }
        [Display(Name = "Temmperatura:")]
        public string autoclaveCoa_temperatura { get; set; }
        [Display(Name = "marca:")]
        public string estufa_marca { get; set; }
        [Display(Name = "Tiempo:")]
        public string estufa_tiempo { get; set; }
        [Display(Name = "Temmperatura:")]
        public string estufa_temperatura { get; set; }
        [Display(Name = "Tiempo:")]
        public string otroCoa_tiempo { get; set; }
        [Display(Name = "Temmperatura:")]
        public string otroCoa_temperatura { get; set; }

        [Display(Name = "¿Qué control de calidad realiza a cada lote de medio de cultivo que prepara?:")]
        public string cc_MedioCultivo { get; set; }        //--Desarrollo Esterilidad Sensibilidad Consistencias
        [Display(Name = "Si su respuesta es si, detalle ¿en que consitió el control?")]
        public string cc_Detalle { get; set; }
        //[Display(Name = "¿De qué forma conserva los medios preparados?:")]
        //public string ca_temperatura { get; set; }
        [Display(Name = "¿De qué forma conserva los medios preparados?:")]
        public string ca_Conserva { get; set; }        //--TemperaturaAmbiente Refrigerador Estufa Freezer 
        [Display(Name = "¿Cuánto tiempo, conserva los medios después de preparados?:")]
        public string ca_Detalle { get; set; }
        [Display(Name = "¿Provee a algún laboratorio? (marca con una 'X' correspondiente:")]
        public string am_prevee { get; set; }
        [Display(Name = "Si su respuesta es si, detalle ¿a cuales?")]
        public string am_detalle { get; set; }
        [Display(Name = "1. Nombre y Apellidos:")]
        public string per_NombreApellido { get; set; }
        [Display(Name = "2. Telefono:")]
        public string per_telefono { get; set; }
        [Display(Name = "3. Cargo:")]
        public string per_cargo { get; set; }
        [Display(Name = "4. E-mail:")]
        public string per_mail { get; set; }
    }
    [Serializable]
    public class UsuarioPeedTbc
    {
        public int IdUsuarioEstablecimientotbc { get; set; }
        public string NombreUsuario { get;set; }
        public string CorreoContacto { get; set; }
    }
    [Serializable]
    public class PeedEvaluarMediosTBC
    {
        public Guid idInvitacionMediosTBC { get; set; }
        public Guid idEnvioMediosTBC { get; set; }


        [Display(Name = "1. Medida de tubos:")]
        public string MediaTubos { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacionMediaTubos { get; set; }
        [Display(Name = "2. Tapas empleadas:")]
        public string TapasEmpleadas { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacionTapasEmpleadas { get; set; }
        [Display(Name = "3. Volumen del medio:")]
        public string VolumenMedio { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacionVolumenMedio { get; set; }
        [Display(Name = "4. Medio desecado:")]
        public string MedioDesecado { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacionMedioDesecado { get; set; }
        [Display(Name = "5. Tiene excesiva humedad: (agua de condensacion)")]
        public string ExcesivaHumedad { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacionExcesivaHumedad { get; set; }
        [Display(Name = "6. Se observa burbuja")]
        public string burbuja { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacionburbuja { get; set; }
        [Display(Name = "7. Presenta Contaminación:")]
        public string contaminacion { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacioncontaminacion { get; set; }
        [Display(Name = "8. Color del medio:")]
        public string colorMedio { get; set; }
        [Display(Name = "Observaciones: ")]
        public string observacioncolorMedio { get; set; }
        [Display(Name = "Homogeinidad")]
        public string Homogeneidad { get; set; }

        [Display(Name = "1. Nombre y Apellidos:")]
        public string NombresApellidos { get; set; }
        [Display(Name = "2. Cargo:")]
        public string Cargo { get; set; }
        [Display(Name = "3. Fecha de Procesamiento:")]
        public string fechaProcesamiento { get; set; }
    }
}
