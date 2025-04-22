using System.Collections.Generic;
using Core.Modelo;
using static Core.Modelo.VMRecpecionRom;

namespace Core.Dominio.Interfaces
{
    public interface IRepositorioRecepcionRom
    {
        List<RecepcionRomIns> ObtenerRecepcionRom();
        RecepcionRomIns ObtenerRecepcionRomporCodigo(int idRecepcionRom);
        RecepcionAdicionalDTO ObtenerRecepcionRomporCodigo(string codigo);
        bool ExisteCodigoRecepcion(string codigo);
        void RegistrarRecepcion(RecepcionRomIns entity);
        void ModificarRecepcion(RecepcionRomIns entity);
        void EliminarRecepcion(int idRecepcionRom);
        List<Usuario> ListarUsuarios(string login);
        List<EnfermedadDestinoSedeDTO> ListarEnfermedadDestinoSede(string enfermedad, int idsede);
        List<TipoMuestradto> ListarTipoMuestra(string prefix);
    }
}
