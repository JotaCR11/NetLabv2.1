using DataLayer;
using Model;
using System;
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
                PeedMediosTBCDal.InsertarEnvioMedios(xPeedEnvioMediosTBC);
            }
        }

        public PeedEvaluacionMediosTBC ObtenerRondaPorId(Guid id)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.ObtenerRondaPorId(id);
            }
        }

        public List<UsuarioPeedTbc> ObtenerUsuariosParaInvitacionesPeedMediosTBC(string idsEstablecimiento)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.ObtenerUsuariosParaInvitacionesPeedMediosTBC(idsEstablecimiento);
            }
        }

        public List<PeedInvitacionMediosTBC> obtenerInvitacionesPeedMediosTBCPorUsuario(int idUsuario, int idEstablecimiento)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.obtenerInvitacionesPeedMediosTBCPorUsuario(idUsuario, idEstablecimiento);
            }
        }
        public void ResponderInvitacion(PeedInvitacionMediosTBC xPeedEnvioMediosTBC)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                PeedMediosTBCDal.ResponderInvitacion(xPeedEnvioMediosTBC);
            }
        }
        public void InsertarEnvioMedios1(PeedEnvioMediosTBC xPeedEnvioMediosTBC)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                PeedMediosTBCDal.InsertarEnvioMedios1(xPeedEnvioMediosTBC);
            }
        }

        public PeedEnvioMediosTBC ObtenerInvitacionbyIdInvitacion(Guid idInvitacion)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.ObtenerInvitacionbyIdInvitacion(idInvitacion);
            }
        }
        public void FinalizarRegistroMediosTBC(Guid idInvitacion)
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                PeedMediosTBCDal.FinalizarRegistroMediosTBC(idInvitacion);
            }
        }
        public List<PeedInvitacionMediosTBC> obtenerInvitacionesPeedMediosTBCFinalizado()
        {
            using (var PeedMediosTBCDal = new PEEDMediosTBCDal())
            {
                return PeedMediosTBCDal.obtenerInvitacionesPeedMediosTBCFinalizado();
            }
        }
    }
}
