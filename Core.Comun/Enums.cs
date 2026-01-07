using System.Configuration;

namespace Core.Comun
{
    public static class Enums
    {
        public enum PEEDOrdenamiento
        {
            Az = 0,
            Za = 1
        }

        public enum Ordenamiento
        {
            A = 1,
            B = 2,
            C = 3,
            D,
            E,
            F,
            G,
            H,
            I,
            J,
            K,
            L,
            M,
            N,
            O,
            P,
            Q,
            R,
            S,
            T,
            U,
            V,
            W,
            X,
            Y,
            Z,
            AA,
            AB,
            AC,
            AD,
            AE,
            AF,
            AG,
            AH,
            AI,
            AJ,
            AK
        }

        public enum EstadoEvaluacion
        {
            Registrado = 2,
            Finalizado = 3,
            NoParticipa = 4,
            Recepcionado = 21
        }

        public enum PEEDEnfermedad
        {
            Malaria = 1005682,
            Covid = 1005680,//Enf. Respiratoria (ER) ... si se crea peed para otra ER, cambiar estrategia
            Bioquimica = 1005684,
            RAM = 1005699
        }

        public enum GenOpciones
        {
            SinSeleccionar = -1,
            N = 0,
            RdRp = 1,
            S = 2,
            ORF = 3,
            E = 4
        }

        public enum GenControlInternoOpciones
        {
            SinSeleccionar = 0,
            Ninguno = -1,
            RNasaP = 1,
            GAPDH = 2,
            Exogeno = 3
        }
        public enum IdentificacionBioquimica
        {
            Seleccionar = -1,
            Vitek = 0,
            Microscan = 1,
            Phoenix = 2,
            Api = 3,
            Cristal = 4,
            Otro = 5,
            Convencional = 6
        }
        public enum TipoMuestraColeccion
        {
            Seleccionar = 0,
            Huamno = 1,
            Animal = 2,
            Ambiental = 3,
            Vectores = 4
        }
        public enum Sede
        {
            Seleccionar = 0,
            JesusMaria = 1,
            Chorrillos = 2,
            Covid19 = 3
        }
        public enum motivoMuestra
        {
            Seleccionar = 0,
            Diagnostico = 1,
            Investigacion = 2,
            ControlCalidad = 3,
            Vigilancia = 4,
            Confirmación = 5,
            PEED_PEEC = 6
        }
        public enum tipoEmpaque
        {
            Seleccionar = 0,
            Tecnopor = 1,
            Biopack = 2,
            Cooler = 3,
            Kst = 4,
            Otros = 5
        }
        public enum SeleccionSiNo
        {
            Seleccionar = 0,
            Si = 1,
            No = 2
        }
        public enum Condicion
        {
            Seleccionar = 0,
            Buena = 1,
            Mala = 2
        } 
    }
}
