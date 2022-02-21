using System;

namespace Model
{
    [Serializable]
    public class UsuarioEESSPEEC : General
    {
        public int IdUsuario { get; set; }
        public int IdEstablecimiento { get; set; }
        public int Peec { get; set; }//1: malaria, 3: covid
        public bool Administrador { get; set; }
        public bool Evaluador { get; set; }//No: Evaluado
    }
}
