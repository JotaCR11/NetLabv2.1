using DataLayer;
using Model;
using System.Collections.Generic;

namespace BusinessLayer
{
    public class PeedMediosTBCBl
    {
        public string InsertarRonda(string nombre, int tipoEval, int idUsuario)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.InsertarRonda(nombre, tipoEval, idUsuario);
            }
        }
        public List<PeedEvaluacionMediosTBC> obtenerRonda()
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.obtenerRonda();
            }
        }
        public List<Establecimiento> obtenerLaboratorioPeedMediosTBC()
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.obtenerLaboratorioPeedMediosTBC();
            }
        }
        public void InsertarInvitacion(PeedInvitacionMediosTBC xPeedInvitacionMediosTBC)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                PeedMediosTBCDal.InsertarInvitacion(xPeedInvitacionMediosTBC);
            }
        }
        public List<PeedInvitacionMediosTBC> obtenerInvitacionesPeedMediosTBC(int idEstablecimiento)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.obtenerInvitacionesPeedMediosTBC(idEstablecimiento);
            }
        }
        public void InsertarEnvioMedios(PeedEnvioMediosTBC xPeedEnvioMediosTBC)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                //PeedMediosTBCDal.InsertarEnvioMedios(xPeedEnvioMediosTBC);
            }
        }
    }
}
