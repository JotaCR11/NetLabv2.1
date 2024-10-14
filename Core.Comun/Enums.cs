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
            Z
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
    }
}
