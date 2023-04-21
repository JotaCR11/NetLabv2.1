using DataLayer;
using System;
using Model;
using System.Linq;
using Model.Temp;

namespace BusinessLayer
{
    public class TempOrdenBl
    {
        public Guid InsertTempOrden(TempModel.TempOrden oTempOrden)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                return TempordenDal.InsertTempOrden(oTempOrden);
            }
        }
        public void UpdateTempOrden(TempModel.TempOrden oTempOrden)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                TempordenDal.UpdateTempOrden(oTempOrden);
            }
        }
        public void InsertTempOrdenMuestra(TempModel.TempOrdenMuestra oTempOrdenMuestra, Guid idPaciente, Guid idExamen, int idtipoMuestra)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                TempordenDal.InsertTempOrdenMuestra(oTempOrdenMuestra, idPaciente, idExamen, idtipoMuestra);
            }
        }
        public void DeleTempOrden(Guid idPaciente, int idUsuario)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                TempordenDal.DeleteTempOrden(idPaciente, idUsuario);
            }

        }
        public void DeleteOrden(Guid idOrden, int idUsuario)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                TempordenDal.DeleteTempOrdenbyNroDocumento(idOrden, idUsuario);
            }

        }
        public void DeleTempOrden(int idUsuario)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                TempordenDal.DeleteTempOrden(idUsuario);
            }

        }
        public void InsertTempOrdenDatoClinico(TempModel.TempOrden oTempOrden)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                //return ordenDal.InsertTempOrden(oTempOrden);
                if (oTempOrden.enfermedadList != null) //orden.enfermedadList puede venir null? en que casos?
                {
                    foreach (var enfermedad in oTempOrden.enfermedadList)
                    {
                        foreach (var ordenDatoClinico in enfermedad.categoriaDatoList.Where(
                            categoriaDato => categoriaDato.OrdenDatoClinicoList != null &&
                            categoriaDato.OrdenDatoClinicoList.Count != 0).SelectMany(
                            categoriaDato => categoriaDato.OrdenDatoClinicoList))
                        {
                            ordenDatoClinico.idOrden = oTempOrden.IdOrden;
                            ordenDatoClinico.IdUsuarioEdicion = oTempOrden.idUsuario;
                            ordenDatoClinico.estatus = 1;
                            ordenDatoClinico.Enfermedad = new Enfermedad { idEnfermedad = enfermedad.idEnfermedad };
                            TempordenDal.InsertTempOrdenDatoClinico(ordenDatoClinico, oTempOrden.IdPaciente);
                        }

                    }
                }
            }
        }
        //public void InsertPreRecepcion (string tipoValidacion, string Nombres, string apePaterno, string apeMaterno, string nroDocumento, string tipoDocumento, int idusuario)
        //{
        //    using (var TempordenDal = new TempOrdenDal())
        //    {
        //        TempordenDal.InsertPreRecepcion(tipoValidacion, Nombres, apePaterno, apeMaterno, nroDocumento, tipoDocumento,idusuario);
        //    }

        //}

        public string InsertPreRecepcion(int idTipoMuestra, Guid idPaciente, string codificacion, int idusuario, string nroOficio, string observacion, int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRomINS, string fechaIniSintomas, string fechaObtencion, string fechasolicitud)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                string res = "";

                string valor = TempordenDal.InsertPreRecepcion(idTipoMuestra, idPaciente, codificacion, idusuario, nroOficio, observacion, idEstablecimientoEnvio, idEstablecimientoOrigen, fechaRecepcionRomINS, fechaIniSintomas, fechaObtencion, fechasolicitud);

                if (valor == "0")
                {
                    res = "No se pudo recepcionar la muestra, código de muestra ya fue utilizado en una orden.";
                }
                if (valor == "1")
                {
                    res = "Registro Correcto.";
                }
                if (valor == "-1")
                {
                    res = "Error no controlado, por favor comunicarse con soporte NetLabv2.";
                }
                return res;
            }
        }
        public string InsertPreRecepcion(int idTipoMuestra, Guid idPaciente, string codificacion, int idusuario, string nroOficio, string observacion, int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRomINS, string fechaIniSintomas, string fechaObtencion, string fechasolicitud, string PersonalSalud, string ContactoCovid, string Tos, string MalGeneral, string Cefalea, string DolorPecho, string DolorGarganta, string DificultadResp, string IrritConfusion, string DolorArticular, string CongNasal, string DolorMuscular, string NauseasVomito, string Diarrea, string DolorAbdominal, string fiebre, string Solicitante, string lugarMuestra)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                string res = "";

                string valor = TempordenDal.InsertPreRecepcion(idTipoMuestra, idPaciente, codificacion, idusuario, nroOficio, observacion, idEstablecimientoEnvio, idEstablecimientoOrigen, fechaRecepcionRomINS, fechaIniSintomas, fechaObtencion, fechasolicitud, PersonalSalud, ContactoCovid,
                    Tos, MalGeneral, Cefalea, DolorPecho, DolorGarganta, DificultadResp, IrritConfusion, DolorArticular, CongNasal, DolorMuscular, NauseasVomito, Diarrea, DolorAbdominal, fiebre, Solicitante, lugarMuestra);

                if (valor == "0")
                {
                    res = "No se pudo recepcionar la muestra, código de muestra ya fue utilizado en una orden.";
                }
                if (valor == "1")
                {
                    res = "Registro Correcto.";
                }
                if (valor == "-1")
                {
                    res = "Error no controlado, por favor comunicarse con soporte NetLabv2.";
                }
                return res;
            }
        }
        public string InsertPreRecepcionDengue(int idTipoMuestra, Guid idPaciente, string codificacion, int idusuario, string nroOficio, string observacion,
                int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRomINS, string fechaIniSintomas, string fechaObtencion, string fechasolicitud,
                string Gestante, string EdadGestacional, string EpisodioAnterior, string fechaEpisodioAnterior, string VacunaAntimalarica, string fechaVacunaAntimalarica, string Temperatura,
                string Conjuntivitis,
                string Vomitos, string DolorOcular, string cefalea, string DolorLumbar, string DolorArticular, string Nauseas, string ArtralgiaPies, string ArtralgiaManos,
                string Hospitalizado, string Referido, string Fallecido,
                string Solicitante, string lugarMuestra,string mialgia)
        {
            using (var TempordenDal = new TempOrdenDal())
            {
                string res = "";

                string valor = TempordenDal.InsertPreRecepcionDengue(idTipoMuestra, idPaciente, codificacion, idusuario, nroOficio, observacion,
                 idEstablecimientoEnvio, idEstablecimientoOrigen, fechaRecepcionRomINS, fechaIniSintomas, fechaObtencion, fechasolicitud,
                 Gestante, EdadGestacional, EpisodioAnterior, fechaEpisodioAnterior, VacunaAntimalarica, fechaVacunaAntimalarica, Temperatura,
                 Conjuntivitis,
                 Vomitos, DolorOcular, cefalea, DolorLumbar, DolorArticular, Nauseas, ArtralgiaPies, ArtralgiaManos,
                 Hospitalizado, Referido, Fallecido,
                 Solicitante, lugarMuestra, mialgia);

                if (valor == "0")
                {
                    res = "No se pudo recepcionar la muestra, código de muestra ya fue utilizado en una orden.";
                }
                if (valor == "1")
                {
                    res = "Registro Correcto.";
                }
                if (valor == "-1")
                {
                    res = "Error no controlado, por favor comunicarse con soporte NetLabv2.";
                }
                return res;
            }
        }
    }
}
