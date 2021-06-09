using System;
using Model.GestionPersonal;

namespace BusinessLayer.Interfaces
{
    public interface IGestionPersonal
    {
        Personal getPersonalbyId(int idUsuario);
        string Adjuntararchivo(Archivo oArchivo, int tipo);
        Personal insertPersonalDatoPersonal(Personal oPersonal);
        Personal UpdatePersonalDatoPersonalbyId(Personal oPersonal);
        PersonalConocimiento insertPersonalConocimiento(PersonalGradoInstruccion oPersonalGradoInstruccion);
        PersonalConocimiento UpdatePersonalConocimientobyId(PersonalConocimiento oPersonalConocimiento);
    }
}
