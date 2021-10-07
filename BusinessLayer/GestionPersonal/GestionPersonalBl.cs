using BusinessLayer.Interfaces;
using DataLayer;
using Model.GestionPersonal;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLayer.GestionPersonal
{
    public class GestionPersonalBl : IGestionPersonal
    {
        public Personal getPersonalbyId(int idUsuario)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.GetDatosPersonal(idUsuario);
            }
        }

        public Personal insertPersonalDatoPersonal(Personal oPersonal)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.insertPersonalDatoPersonal(oPersonal);
            }
        }

        public Personal UpdatePersonalDatoPersonalbyId(Personal oPersonal)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.updatePersonalDatoPersonal(oPersonal);
            }
        }

        public PersonalConocimiento insertPersonalConocimiento(PersonalConocimiento oPersonalConocimiento)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.insertPersonalConocimiento(oPersonalConocimiento);
            }
        }

        public PersonalConocimiento UpdatePersonalConocimientobyId(PersonalConocimiento oPersonalConocimiento)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.updatePersonalConocimiento(oPersonalConocimiento);
            }
        }

        public string Adjuntararchivo(Archivo oArchivo, int tipo)
        {
            throw new NotImplementedException();
        }

        public PersonalConocimiento insertPersonalConocimiento(PersonalGradoInstruccion oPersonalGradoInstruccion)
        {
            throw new NotImplementedException();
        }
        public List<ArchivoPersonal> AdjuntarArchivoPersonal(ArchivoPersonal oArchivo)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.AdjuntarArchivoPersonal(oArchivo);
            }
        }
        public List<ArchivoPersonal> GetArchivoPersonal(ArchivoPersonal oArchivo)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.GetArchivoPersonal(oArchivo);
            }
        }
        public List<ArchivoPersonal> EliminarArchivoPersonal(string idArchivo)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.EliminarArchivoPersonal(idArchivo);
            }
        }
    }
}
