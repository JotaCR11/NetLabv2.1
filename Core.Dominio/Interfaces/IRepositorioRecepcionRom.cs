using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Core.Modelo;
using static Core.Comun.Enums;
using static Core.Modelo.PEED;
using VM = Core.Modelo.VMPEED;

namespace Core.Dominio.Interfaces
{
    public interface IRepositorioRecepcionRom
    {
        List<RecepcionRom> ObtenerRecepcionRom();
        RecepcionRom ObtenerRecepcionRomporCodigo(int idRecepcionRom);
        void RegistrarRecepcion(RecepcionRom entity);
        void ModificarRecepcion(RecepcionRom entity);
        void EliminarRecepcion(int idRecepcionRom);
    }
}
