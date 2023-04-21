using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System;
using Model;
using Model.Temp;

namespace DataLayer
{
    public class TempOrdenDal : DaoBase
    {
        public TempOrdenDal(IDalSettings settings) : base(settings)
        {
        }

        public TempOrdenDal() : this(new NetlabSettings())
        {

        }
        public Guid InsertTempOrden(TempModel.TempOrden oTempOrden)
        {
            var objCommand = GetSqlCommand("pNLI_TempOrden");
            InputParameterAdd.Guid(objCommand, "idOrden", oTempOrden.IdOrden);
            InputParameterAdd.Guid(objCommand, "idPaciente", oTempOrden.IdPaciente);
            InputParameterAdd.Int(objCommand, "idProyecto", oTempOrden.IdProyecto);
            InputParameterAdd.Int(objCommand, "estatus", oTempOrden.estatus);
            InputParameterAdd.Int(objCommand, "estado", oTempOrden.estado);
            InputParameterAdd.Varchar(objCommand, "observacion", oTempOrden.observacion);
            InputParameterAdd.Int(objCommand, "idUsuario", oTempOrden.idUsuario);
            ExecuteNonQuery(objCommand);
            return oTempOrden.IdOrden;
        }
        public void UpdateTempOrden(TempModel.TempOrden oTempOrden)
        {
            var objCommand = GetSqlCommand("pNLU_TempOrden");
            InputParameterAdd.Guid(objCommand, "idPaciente", oTempOrden.IdPaciente);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", oTempOrden.IdEstablecimiento);
            InputParameterAdd.Int(objCommand, "idUsuario", oTempOrden.idUsuario);
            InputParameterAdd.Varchar(objCommand, "nroCelular", oTempOrden.nroCelularPaciente);
            
            ExecuteNonQuery(objCommand);
        }
        public void InsertTempOrdenDatoClinico(OrdenDatoClinico ordenDatoClinico, Guid idPaciente)
        {
            var objCommand = GetSqlCommand("pNLI_TempOrdenDatoClinico");
            InputParameterAdd.Guid(objCommand, "idPaciente", idPaciente);
            InputParameterAdd.Int(objCommand, "idDato", ordenDatoClinico.Dato.IdDato);
            InputParameterAdd.Int(objCommand, "idCategoriaDato", ordenDatoClinico.idCategoriaDato);
            InputParameterAdd.Varchar(objCommand, "valor", ordenDatoClinico.ValorString);
            InputParameterAdd.Int(objCommand, "estado", 0);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", ordenDatoClinico.IdUsuarioRegistro);
            InputParameterAdd.Int(objCommand, "idEnfermedad", ordenDatoClinico.Enfermedad.idEnfermedad);
            InputParameterAdd.Int(objCommand, "noPrecisa", ordenDatoClinico.noPrecisa ? 1 : 0);
            InputParameterAdd.Int(objCommand, "estatus", ordenDatoClinico.estatus);
            ExecuteNonQuery(objCommand);
        }
        public void InsertTempOrdenMuestra(TempModel.TempOrdenMuestra oTempOrdenMuestra, Guid idPaciente, Guid idExamen, int idtipoMuestra)
        {
            var objCommand = GetSqlCommand("pNLI_TempOrdenMuestra");
            InputParameterAdd.Guid(objCommand, "idPaciente", idPaciente);
            InputParameterAdd.Guid(objCommand, "idExamen", idExamen);
            InputParameterAdd.Int(objCommand, "idTIpoMuestra", oTempOrdenMuestra.IdTipoMuestra);
            InputParameterAdd.DateTime(objCommand, "fechaColeccion", oTempOrdenMuestra.FechaColeccion);
            InputParameterAdd.Int(objCommand, "idusuario", oTempOrdenMuestra.idusuario);

            ExecuteNonQuery(objCommand);
        }
        public void DeleteTempOrden(Guid idPaciente, int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLD_TempOrden");
            InputParameterAdd.Guid(objCommand, "idPaciente", idPaciente);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            ExecuteNonQuery(objCommand);
        }
        public void DeleteTempOrdenbyNroDocumento(Guid idOrden, int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLD_TempOrdenbyNroDocumento");
            InputParameterAdd.Guid(objCommand, "idOrden", idOrden);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            ExecuteNonQuery(objCommand);
        }
        public void DeleteTempOrden(int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLD_TempOrdenbyIdUsuario");
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            ExecuteNonQuery(objCommand);
        }
        //public void InsertPreRecepcion(string tipoValidacion, string Nombres, string apePaterno, string apeMaterno, string nroDocumento, string tipoDocumento, int idusuario)
        //{
        //    var objCommand = GetSqlCommand("pNLI_MuestraPreRecepcion");
        //    InputParameterAdd.Varchar(objCommand, "tipoValidacion", tipoValidacion);
        //    InputParameterAdd.Varchar(objCommand, "Nombre", Nombres);
        //    InputParameterAdd.Varchar(objCommand, "apePaterno", apePaterno);
        //    InputParameterAdd.Varchar(objCommand, "apeMaterno", apeMaterno);
        //    InputParameterAdd.Varchar(objCommand, "nroDocumento", nroDocumento);
        //    InputParameterAdd.Varchar(objCommand, "tipoDocumento", tipoDocumento);
        //    InputParameterAdd.Int(objCommand, "idUsuarioRegistro", idusuario);

        //    ExecuteNonQuery(objCommand);
        //}

        public string InsertPreRecepcion(int idTipoMuestra, Guid idPaciente, string codificacion, int idusuario, string nroOficio, string observacion, int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRomINS, string fechaIniSintomas, string fechaObtencion, string fechasolicitud)
        {
            var objCommand = GetSqlCommand("pNLI_MuestraRecepcionCovid");
            InputParameterAdd.Guid(objCommand, "idPaciente", idPaciente);
            InputParameterAdd.Varchar(objCommand, "codificacion", codificacion);
            InputParameterAdd.Int(objCommand, "idusuario", idusuario);
            InputParameterAdd.Int(objCommand, "idEstablecimientoEnvio", idEstablecimientoEnvio);
            InputParameterAdd.Int(objCommand, "idEstablecimientoOrigen", idEstablecimientoOrigen);
            InputParameterAdd.Varchar(objCommand, "fechaRecepcionRomINS", fechaRecepcionRomINS.Substring(0,10).ToString());
            InputParameterAdd.Varchar(objCommand, "fechaObtencion", fechaObtencion.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "fechaIniSintomas", string.IsNullOrEmpty(fechaIniSintomas)? null: fechaIniSintomas.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "nroOficio", nroOficio);
            InputParameterAdd.Varchar(objCommand, "observacion", observacion);
            InputParameterAdd.Int(objCommand, "idTipoMuestra", idTipoMuestra);
            InputParameterAdd.Varchar(objCommand, "fechasolicitud", fechasolicitud);

            return objCommand.ExecuteScalar().ToString();
        }
        public string InsertPreRecepcion(int idTipoMuestra, Guid idPaciente, string codificacion, int idusuario, string nroOficio, string observacion, int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRomINS, string fechaIniSintomas, string fechaObtencion, string fechasolicitud, string PersonalSalud, string ContactoCovid, string Tos, string MalGeneral, string Cefalea, string DolorPecho, string DolorGarganta, string DificultadResp, string IrritConfusion, string DolorArticular, string CongNasal, string DolorMuscular, string NauseasVomito, string Diarrea, string DolorAbdominal, string fiebre, string Solicitante, string lugarMuestra)
        {
            var objCommand = GetSqlCommand("pNLI_MuestraRecepcionPuntoCovid");
            InputParameterAdd.Guid(objCommand, "idPaciente", idPaciente);
            InputParameterAdd.Varchar(objCommand, "codificacion", codificacion);
            InputParameterAdd.Int(objCommand, "idusuario", idusuario);
            InputParameterAdd.Int(objCommand, "idEstablecimientoEnvio", idEstablecimientoEnvio);
            InputParameterAdd.Int(objCommand, "idEstablecimientoOrigen", idEstablecimientoOrigen);
            InputParameterAdd.Varchar(objCommand, "fechaRecepcionRomINS", fechaRecepcionRomINS.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "fechaObtencion", fechaObtencion.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "fechaIniSintomas", string.IsNullOrEmpty(fechaIniSintomas) ? null : fechaIniSintomas.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "nroOficio", nroOficio);
            InputParameterAdd.Varchar(objCommand, "observacion", observacion);
            InputParameterAdd.Int(objCommand, "idTipoMuestra", idTipoMuestra);
            InputParameterAdd.Varchar(objCommand, "fechasolicitud", fechasolicitud);
            InputParameterAdd.Varchar(objCommand, "PersonalSalud", PersonalSalud);
            InputParameterAdd.Varchar(objCommand, "ContactoCovid", ContactoCovid);


            InputParameterAdd.Varchar(objCommand, "Tos", Tos);
            InputParameterAdd.Varchar(objCommand, "MalGeneral", MalGeneral);
            InputParameterAdd.Varchar(objCommand, "Cefalea", Cefalea);
            InputParameterAdd.Varchar(objCommand, "DolorPecho", DolorPecho);
            InputParameterAdd.Varchar(objCommand, "DolorGarganta", DolorGarganta);
            InputParameterAdd.Varchar(objCommand, "DificultadResp", DificultadResp);
            InputParameterAdd.Varchar(objCommand, "IrritConfusion", IrritConfusion);
            InputParameterAdd.Varchar(objCommand, "DolorArticular", DolorArticular);
            InputParameterAdd.Varchar(objCommand, "CongNasal", CongNasal);
            InputParameterAdd.Varchar(objCommand, "DolorMuscular", DolorMuscular);
            InputParameterAdd.Varchar(objCommand, "NauseasVomito", NauseasVomito);
            InputParameterAdd.Varchar(objCommand, "Diarrea", Diarrea);
            InputParameterAdd.Varchar(objCommand, "DolorAbdominal", DolorAbdominal);
            InputParameterAdd.Varchar(objCommand, "fiebre", fiebre);
            InputParameterAdd.Int(objCommand, "Solicitante", int.Parse(Solicitante.ToString()));
            InputParameterAdd.Varchar(objCommand, "LugarMuestra", lugarMuestra);

            return objCommand.ExecuteScalar().ToString();
        }
        public string InsertPreRecepcionDengue(int idTipoMuestra, Guid idPaciente, string codificacion, int idusuario, string nroOficio, string observacion, 
                int idEstablecimientoEnvio, int idEstablecimientoOrigen, string fechaRecepcionRomINS, string fechaIniSintomas, string fechaObtencion, string fechasolicitud, 
                string Gestante, string EdadGestacional, string EpisodioAnterior, string fechaEpisodioAnterior, string VacunaAntimalarica, string fechaVacunaAntimalarica, string Temperatura, 
                string Conjuntivitis, 
                string Vomitos, string DolorOcular, string cefalea, string DolorLumbar, string DolorArticular, string Nauseas, string ArtralgiaPies, string ArtralgiaManos,
                string Hospitalizado, string Referido, string Fallecido,
                string Solicitante, string lugarMuestra,string mialgia)
        {
            var objCommand = GetSqlCommand("pNLI_MuestraRecepcionDengue");
            InputParameterAdd.Guid(objCommand, "idPaciente", idPaciente);
            InputParameterAdd.Varchar(objCommand, "codificacion", codificacion);
            InputParameterAdd.Int(objCommand, "idusuario", idusuario);
            InputParameterAdd.Int(objCommand, "idEstablecimientoEnvio", idEstablecimientoEnvio);
            InputParameterAdd.Int(objCommand, "idEstablecimientoOrigen", idEstablecimientoOrigen);
            InputParameterAdd.Varchar(objCommand, "fechaRecepcionRomINS", fechaRecepcionRomINS.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "fechaObtencion", fechaObtencion.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "fechaIniSintomas", string.IsNullOrEmpty(fechaIniSintomas) ? null : fechaIniSintomas.Substring(0, 10).ToString());
            InputParameterAdd.Varchar(objCommand, "nroOficio", nroOficio);
            InputParameterAdd.Varchar(objCommand, "observacion", observacion);
            InputParameterAdd.Int(objCommand, "idTipoMuestra", idTipoMuestra);
            InputParameterAdd.Varchar(objCommand, "fechasolicitud", fechasolicitud);


            InputParameterAdd.Varchar(objCommand, "Gestante", Gestante);
            InputParameterAdd.Varchar(objCommand, "EdadGestacional", EdadGestacional);
            InputParameterAdd.Varchar(objCommand, "EpisodioAnterior", EpisodioAnterior);
            InputParameterAdd.Varchar(objCommand, "fechaEpisodioAnterior", fechaEpisodioAnterior);
            InputParameterAdd.Varchar(objCommand, "VacunaAntimalarica", VacunaAntimalarica);
            InputParameterAdd.Varchar(objCommand, "fechaVacunaAntimalarica", fechaVacunaAntimalarica);
            InputParameterAdd.Varchar(objCommand, "Temperatura", Temperatura);
            InputParameterAdd.Varchar(objCommand, "Conjuntivitis", Conjuntivitis);
            InputParameterAdd.Varchar(objCommand, "Vomitos", Vomitos);
            InputParameterAdd.Varchar(objCommand, "Mialgias", mialgia);
            InputParameterAdd.Varchar(objCommand, "DolorOcular", DolorOcular);
            InputParameterAdd.Varchar(objCommand, "cefalea", cefalea);
            InputParameterAdd.Varchar(objCommand, "DolorLumbar", DolorLumbar);
            InputParameterAdd.Varchar(objCommand, "DolorArticular", DolorArticular);
            InputParameterAdd.Varchar(objCommand, "Nauseas", Nauseas);

            InputParameterAdd.Varchar(objCommand, "ArtralgiaPies", ArtralgiaPies);
            InputParameterAdd.Varchar(objCommand, "ArtralgiaManos", ArtralgiaManos);
            InputParameterAdd.Varchar(objCommand, "Hospitalizado", Hospitalizado);
            InputParameterAdd.Varchar(objCommand, "Referido", Referido);
            InputParameterAdd.Varchar(objCommand, "Fallecido", Fallecido);

            InputParameterAdd.Int(objCommand, "Solicitante", int.Parse(Solicitante.ToString()));
            InputParameterAdd.Varchar(objCommand, "LugarMuestra", lugarMuestra);
      

            return objCommand.ExecuteScalar().ToString();
        }
    }
}
