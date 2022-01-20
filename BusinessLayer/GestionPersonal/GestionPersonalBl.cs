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
    public class GestionPersonalBl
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

        public List<PersonalConocimiento> insertPersonalConocimiento(PersonalConocimiento oPersonalConocimiento)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.insertPersonalConocimiento(oPersonalConocimiento);
            }
        }
        public List<PersonalConocimiento> EliminarPersonalConocimiento(string idPersonalConocimiento, string idPersonal)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.EliminarPersonalConocimiento(idPersonalConocimiento, idPersonal);
            }
        }
        public PersonalConocimiento UpdatePersonalConocimientobyId(PersonalConocimiento oPersonalConocimiento)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.updatePersonalConocimiento(oPersonalConocimiento);
            }
        }

        public List<PersonalGradoInstruccion> insertPersonalGradoInstruccion(PersonalGradoInstruccion oPersonalGradoInstruccion)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.insertPersonalGrado(oPersonalGradoInstruccion);
            }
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
        public List<PersonalExperienciaLaboral> insertPersonalExperiencia(PersonalExperienciaLaboral oPersonalExperienciaLaboral)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.insertPersonalExperiencia(oPersonalExperienciaLaboral);
            }
        }
        public List<PersonalExperienciaLaboral> EliminarPersonalExperiencia(string idPersonalExperiencia, string idPersonal)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.EliminarPersonalExperiencia(idPersonalExperiencia, idPersonal);
            }
        }
        public List<PersonalGradoInstruccion> EliminarPersonalGrado(string idPersonalGradoInstruccion, string idPersonal)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.EliminarPersonalGrado(idPersonalGradoInstruccion, idPersonal);
            }
        }

        public List<BandejaInduccion> GetBandejaInduccions(string nroDocumento, string apePat, string apeMat, string nombres, DateTime? fechaInicio, DateTime? fechaFin, int idEstablecimientoLogin)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.GetBandejaInduccions(nroDocumento, apePat, apeMat, nombres, fechaInicio, fechaFin, idEstablecimientoLogin);
            }
        }
        public string updatePersonalInduccion(Induccion oInduccion)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.updatePersonalInduccion(oInduccion);
            }
        }
        public string updatePersonalInduccionEspecifica(Induccion oInduccion)
        {
            using (var GestionPersonalDal = new GestionPersonalDal())
            {
                return GestionPersonalDal.updatePersonalInduccionEspecifica(oInduccion);
            }
        }
    }
}
