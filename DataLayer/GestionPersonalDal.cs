using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using DataLayer.DalConverter;
using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model.GestionPersonal;

namespace DataLayer
{
    public class GestionPersonalDal : DaoBase
    {
        public GestionPersonalDal(IDalSettings settings) : base(settings)
        {
        }

        public GestionPersonalDal() : this(new NetlabSettings())
        {
        }
        public Personal GetDatosPersonal(int idUsuario)
        {
            var objCommand = GetSqlCommand("pNLS_PersonalId");
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);

            DataSet dataSet = ExecuteDataSet(objCommand);

            DataTable dtpersonal = dataSet.Tables[0];
            DataTable dtpersonalConocimiento = dataSet.Tables[1];
            DataTable dtpersonalExperienciaLaboral = dataSet.Tables[2];
            DataTable dtpersonalGradoInstruccion = dataSet.Tables[3];
            DataTable dtpersonalAdjunto = dataSet.Tables[4];
            //DataTable dtpersonalConocimientoAdjunto = dataSet.Tables[5];
            //DataTable dtpersonalExperienciaLaboralAdjunto = dataSet.Tables[6];
            //DataTable dtpersonalGradoInstruccionAdjunto = dataSet.Tables[7];

            Personal oPersonal = new Personal();
            foreach (DataRow item in dtpersonal.Rows)
            {
                oPersonal.idPersonal = Converter.GetGuid(item, "idPersonal");
                //oPersonal.idArchivoPersonal = Converter.GetGuid(item, "idArchivoPersonal");
                oPersonal.nombres = Converter.GetString(item, "nombres");
                oPersonal.apellidoPaterno = Converter.GetString(item, "apellidoPaterno");
                oPersonal.apellidoMaterno = Converter.GetString(item, "apellidoMaterno");
                oPersonal.estadoCivil = Converter.GetInt(item, "estadoCivil");
                oPersonal.nacionalidad = Converter.GetString(item, "nacionalidad");

                Model.Ubigeo oUbigeo = new Model.Ubigeo();
                oUbigeo.Id = string.IsNullOrEmpty(Converter.GetString(item, "ubigeo")) ? "      " : Converter.GetString(item, "ubigeo");

                oPersonal.Ubigeo = oUbigeo;
                oPersonal.nroDocumento = Converter.GetString(item, "nroDocumento");
                oPersonal.nroRuc = Converter.GetString(item, "nroRuc");
                oPersonal.direccionActual = Converter.GetString(item, "direccionActual");
                oPersonal.nroTelefonoFijo = Converter.GetString(item, "nroTelefonoFijo");
                oPersonal.nroTelefonoCelular = Converter.GetString(item, "nroTelefonoCelular");
                oPersonal.email = Converter.GetString(item, "email");
            }

            oPersonal.listaArchivoPersonal = new List<ArchivoPersonal>();
            foreach (DataRow item in dtpersonalAdjunto.Rows)
            {
                var _archivo = new ArchivoPersonal();
                _archivo.idArchivoPersonal = Converter.GetGuid(item, "idArchivoPersonal");
                _archivo.idPersonal = Converter.GetGuid(item, "idPersonal");
                _archivo.nombreArchivo = Converter.GetString(item, "nombreArchivo");
                _archivo.ruta = Converter.GetString(item, "ruta");
                oPersonal.listaArchivoPersonal.Add(_archivo);
            }

            oPersonal.personalConocimientoList = new List<PersonalConocimiento>();
            foreach (DataRow item in dtpersonalConocimiento.Rows)
            {
                var _conocimiento = new PersonalConocimiento();
                _conocimiento.idPersonalConocimiento = Converter.GetGuid(item, "idPersonalConocimiento");
                //_conocimiento.idArchivoConocimiento = Converter.GetGuid(item, "idArchivoConocimiento");
                _conocimiento.IdPersonal = Converter.GetGuid(item, "IdPersonal");
                _conocimiento.nombreCurso = Converter.GetString(item, "nombreCurso");
                _conocimiento.nombreInstitucion = Converter.GetString(item, "nombreInstitucion");
                _conocimiento.inicioMesAnio = Converter.GetString(item, "inicioMesAnio");
                _conocimiento.finMesAnio = Converter.GetString(item, "finMesAnio");
                _conocimiento.tipoParticipacion = Converter.GetString(item, "tipoParticipacion");

                oPersonal.personalConocimientoList.Add(_conocimiento);
            }
            oPersonal.personalExperienciaLaboralList = new List<PersonalExperienciaLaboral>();
            foreach (DataRow item in dtpersonalExperienciaLaboral.Rows)
            {
                var _experienciaLaboral = new PersonalExperienciaLaboral();
                _experienciaLaboral.idPersonalExperienciaLaboral = Converter.GetGuid(item, "idPersonalConocimiento");
                //_experienciaLaboral.idArchivoExperienciaLaboral = Converter.GetGuid(item, "idArchivoConocimiento");
                _experienciaLaboral.IdPersonal = Converter.GetGuid(item, "IdPersonal");
                _experienciaLaboral.nombreInstitucion = Converter.GetString(item, "nombreInstitucion");
                _experienciaLaboral.cargoInstitucion = Converter.GetString(item, "cargoInstitucion");
                _experienciaLaboral.inicioMesAnio = Converter.GetString(item, "inicioMesAnio");
                _experienciaLaboral.finMesAnio = Converter.GetString(item, "finMesAnio");
                _experienciaLaboral.actividadEspecifica = Converter.GetString(item, "actividadEspecifica");

                oPersonal.personalExperienciaLaboralList.Add(_experienciaLaboral);
            }
            oPersonal.personalGradoInstruccionList = new List<PersonalGradoInstruccion>();
            foreach (DataRow item in dtpersonalGradoInstruccion.Rows)
            {
                var _gradoInstruccion = new PersonalGradoInstruccion();
                _gradoInstruccion.idPersonalGradoInstruccion = Converter.GetGuid(item, "idPersonalGradoInstruccion");
                //_gradoInstruccion.idArchivoGradoInstruccion = Converter.GetGuid(item, "idArchivoGradoInstruccion");
                _gradoInstruccion.IdPersonal = Converter.GetGuid(item, "IdPersonal");
                _gradoInstruccion.grado = Converter.GetString(item, "grado");
                _gradoInstruccion.nombreInstitucion = Converter.GetString(item, "nombreInstitucion");
                _gradoInstruccion.inicioMesAnio = Converter.GetString(item, "inicioMesAnio");
                _gradoInstruccion.finMesAnio = Converter.GetString(item, "finMesAnio");
                _gradoInstruccion.nivelAcademico = Converter.GetString(item, "nivelAcademico");

                oPersonal.personalGradoInstruccionList.Add(_gradoInstruccion);
            }

            return oPersonal;
        }
        public Personal insertPersonalDatoPersonal(Personal oPaciente)
        {

            var objCommand = GetSqlCommand("pNLU_PersonalDatoPersonal");
            InputParameterAdd.Varchar(objCommand, "nombres", oPaciente.nombres);
            InputParameterAdd.Varchar(objCommand, "apellidoPaterno", oPaciente.apellidoPaterno);
            InputParameterAdd.Varchar(objCommand, "apellidoMaterno", oPaciente.apellidoMaterno);
            InputParameterAdd.Int(objCommand, "estadoCivil", oPaciente.estadoCivil);
            InputParameterAdd.Varchar(objCommand, "nacionalidad", oPaciente.nacionalidad);
            InputParameterAdd.Varchar(objCommand, "ubigeo", oPaciente.codigoUbigeo);
            InputParameterAdd.Varchar(objCommand, "nroDocumento", oPaciente.nroDocumento);
            InputParameterAdd.Varchar(objCommand, "nroRuc", oPaciente.nroRuc);
            InputParameterAdd.Varchar(objCommand, "direccionActual", oPaciente.direccionActual);
            InputParameterAdd.Varchar(objCommand, "nroTelefonoFijo", oPaciente.nroTelefonoFijo);
            InputParameterAdd.Varchar(objCommand, "nroTelefonoCelular", oPaciente.nroTelefonoCelular);
            InputParameterAdd.Varchar(objCommand, "email", oPaciente.email);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", 72);
            ExecuteNonQuery(objCommand);
            return oPaciente;
        }
        public Personal updatePersonalDatoPersonal(Personal oPaciente)
        {
            var objCommand = GetSqlCommand("pNLU_PersonalDatoPersonal");
            InputParameterAdd.Guid(objCommand, "IdUsuarioEdicion", oPaciente.idPersonal);
            InputParameterAdd.Varchar(objCommand, "nombres", oPaciente.nombres);
            InputParameterAdd.Varchar(objCommand, "apellidoPaterno", oPaciente.apellidoPaterno);
            InputParameterAdd.Varchar(objCommand, "apellidoMaterno", oPaciente.apellidoMaterno);
            InputParameterAdd.Int(objCommand, "estadoCivil", oPaciente.estadoCivil);
            InputParameterAdd.Varchar(objCommand, "nacionalidad", oPaciente.nacionalidad);
            InputParameterAdd.Varchar(objCommand, "ubigeo", oPaciente.Ubigeo.Id);
            InputParameterAdd.Varchar(objCommand, "nroDocumento", oPaciente.nroDocumento);
            InputParameterAdd.Varchar(objCommand, "nroRuc", oPaciente.nroRuc);
            InputParameterAdd.Varchar(objCommand, "direccionActual", oPaciente.direccionActual);
            InputParameterAdd.Varchar(objCommand, "nroTelefonoFijo", oPaciente.nroTelefonoFijo);
            InputParameterAdd.Varchar(objCommand, "nroTelefonoCelular", oPaciente.nroTelefonoCelular);
            InputParameterAdd.Varchar(objCommand, "email", oPaciente.email);
            InputParameterAdd.Int(objCommand, "IdUsuarioEdicion", oPaciente.UsuarioRegistro.IdUsuarioEdicion);
            ExecuteNonQuery(objCommand);
            return oPaciente;
        }
        public Archivo Adjuntararchivo(Archivo oArchivo, int tipo)
        {
            var objCommand = GetSqlCommand("pNLI_Archivo");
            InputParameterAdd.Varchar(objCommand, "nombreArchivo", oArchivo.nombreArchivo);
            InputParameterAdd.Guid(objCommand, "idPersonal", oArchivo.idPersonal);
            ExecuteNonQuery(objCommand);
            var resArchivo = new Archivo();
            return resArchivo;

        }
        public List<ArchivoPersonal> AdjuntarArchivoPersonal(ArchivoPersonal oArchivo)
        {
            var objCommand = GetSqlCommand("pNLI_Archivo");
            InputParameterAdd.Varchar(objCommand, "nombreArchivo", oArchivo.nombreArchivo);
            InputParameterAdd.Varchar(objCommand, "ruta", oArchivo.ruta);
            InputParameterAdd.Guid(objCommand, "idPersonal", oArchivo.idPersonal);
            InputParameterAdd.Int(objCommand, "idUsuario", oArchivo.IdUsuarioRegistro);
            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new ArchivoPersonal
                    {
                        idArchivoPersonal = Converter.GetGuid(row, "idArchivoPersonal"),
                        idPersonal = Converter.GetGuid(row, "idPersonal"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        ruta = Converter.GetString(row, "ruta")
                    }).ToList();
        }
        public List<ArchivoPersonal> GetArchivoPersonal(ArchivoPersonal oArchivo)
        {
            var objCommand = GetSqlCommand("pNLS_Archivo");
            InputParameterAdd.Guid(objCommand, "idPersonal", oArchivo.idPersonal);
            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new ArchivoPersonal
                    {
                        idArchivoPersonal = Converter.GetGuid(row, "idArchivoPersonal"),
                        idPersonal = Converter.GetGuid(row, "idPersonal"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo")
                    }).ToList();
        }



        
        public PersonalConocimiento insertPersonalConocimiento(PersonalConocimiento oPersonalConocimiento)
        {

            var objCommand = GetSqlCommand("pNLI_PersonalConocimiento");
            InputParameterAdd.Varchar(objCommand, "nombreCurso", oPersonalConocimiento.nombreCurso);
            InputParameterAdd.Varchar(objCommand, "nombreInstitucion", oPersonalConocimiento.nombreInstitucion);
            InputParameterAdd.Varchar(objCommand, "inicioMesAnio", oPersonalConocimiento.inicioMesAnio);
            InputParameterAdd.Varchar(objCommand, "finMesAnio", oPersonalConocimiento.finMesAnio);
            InputParameterAdd.Varchar(objCommand, "tipoParticipacion", oPersonalConocimiento.tipoParticipacion);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", oPersonalConocimiento.UsuarioRegistro.IdUsuarioRegistro);
            ExecuteNonQuery(objCommand);
            return oPersonalConocimiento;
        }
        public PersonalConocimiento updatePersonalConocimiento(PersonalConocimiento oPersonalConocimiento)
        {
            var objCommand = GetSqlCommand("pNLU_PersonalConocimiento");
            InputParameterAdd.Varchar(objCommand, "nombreCurso", oPersonalConocimiento.nombreCurso);
            InputParameterAdd.Varchar(objCommand, "nombreInstitucion", oPersonalConocimiento.nombreInstitucion);
            InputParameterAdd.Varchar(objCommand, "inicioMesAnio", oPersonalConocimiento.inicioMesAnio);
            InputParameterAdd.Varchar(objCommand, "finMesAnio", oPersonalConocimiento.finMesAnio);
            InputParameterAdd.Varchar(objCommand, "tipoParticipacion", oPersonalConocimiento.tipoParticipacion);
            InputParameterAdd.Int(objCommand, "IdUsuarioEdicion", oPersonalConocimiento.UsuarioRegistro.IdUsuarioEdicion);
            ExecuteNonQuery(objCommand);
            return oPersonalConocimiento;
        }
        public List<ArchivoPersonal> EliminarArchivoPersonal(string idArchivo)
        {
            var objCommand = GetSqlCommand("pNLD_Archivo");
            InputParameterAdd.Guid(objCommand, "idArchivoPersonal", Guid.Parse(idArchivo));
            
            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new ArchivoPersonal
                    {
                        idArchivoPersonal = Converter.GetGuid(row, "idArchivoPersonal"),
                        idPersonal = Converter.GetGuid(row, "idPersonal"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        ruta = Converter.GetString(row, "ruta")
                    }).ToList();
        }
    }
}
