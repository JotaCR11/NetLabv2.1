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
                oPersonal.profesion = Converter.GetInt(item, "profesion");

                Model.Ubigeo oUbigeo = new Model.Ubigeo();
                oUbigeo.Id = string.IsNullOrEmpty(Converter.GetString(item, "ubigeo")) ? "      " : Converter.GetString(item, "ubigeo");

                oPersonal.Ubigeo = oUbigeo;
                oPersonal.nroDocumento = Converter.GetString(item, "nroDocumento");
                oPersonal.nroRuc = Converter.GetString(item, "nroRuc");
                oPersonal.direccionActual = Converter.GetString(item, "direccionActual");
                oPersonal.nroTelefonoFijo = Converter.GetString(item, "nroTelefonoFijo");
                oPersonal.nroTelefonoCelular = Converter.GetString(item, "nroTelefonoCelular");
                oPersonal.email = Converter.GetString(item, "email");
                oPersonal.fechaIngreso = Converter.GetDateTime(item, "fechaIngreso");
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
                _conocimiento.IdPersonal = Converter.GetGuid(item, "IdPersonal");
                _conocimiento.nombreCurso = Converter.GetString(item, "nombreCurso");
                _conocimiento.nombreInstitucion = Converter.GetString(item, "nombreInstitucion");
                _conocimiento.inicioMesAnio = Converter.GetString(item, "inicioMesAnio");
                _conocimiento.finMesAnio = Converter.GetString(item, "finMesAnio");
                _conocimiento.tipoParticipacion = Converter.GetString(item, "tipoParticipacion");
                _conocimiento.nombreArchivo = Converter.GetString(item, "nombreArchivo");
                _conocimiento.rutaArchivo = Converter.GetString(item, "rutaArchivo");

                oPersonal.personalConocimientoList.Add(_conocimiento);
            }
            oPersonal.personalExperienciaLaboralList = new List<PersonalExperienciaLaboral>();
            foreach (DataRow item in dtpersonalExperienciaLaboral.Rows)
            {
                var _experienciaLaboral = new PersonalExperienciaLaboral();
                _experienciaLaboral.idPersonalExperienciaLaboral = Converter.GetGuid(item, "idExperienciaLaboral");
                _experienciaLaboral.IdPersonal = Converter.GetGuid(item, "IdPersonal");
                _experienciaLaboral.nombreInstitucion = Converter.GetString(item, "nombreInstitucion");
                _experienciaLaboral.cargoInstitucion = Converter.GetString(item, "cargoInstitucion");
                _experienciaLaboral.inicioMesAnio = Converter.GetString(item, "inicioMesAnio");
                _experienciaLaboral.finMesAnio = Converter.GetString(item, "finMesAnio");
                _experienciaLaboral.actividadEspecifica = Converter.GetString(item, "actividadEspecifica");
                _experienciaLaboral.nombreArchivo = Converter.GetString(item, "nombreArchivo");
                _experienciaLaboral.rutaArchivo = Converter.GetString(item, "rutaArchivo");

                oPersonal.personalExperienciaLaboralList.Add(_experienciaLaboral);
            }
            oPersonal.personalGradoInstruccionList = new List<PersonalGradoInstruccion>();
            foreach (DataRow item in dtpersonalGradoInstruccion.Rows)
            {
                var _gradoInstruccion = new PersonalGradoInstruccion();
                _gradoInstruccion.idPersonalGradoInstruccion = Converter.GetGuid(item, "idPersonalGradoInstruccion");
                _gradoInstruccion.IdPersonal = Converter.GetGuid(item, "IdPersonal");
                _gradoInstruccion.ciudadPais = Converter.GetString(item, "ciudadPais");
                _gradoInstruccion.nombreInstitucion = Converter.GetString(item, "nombreInstitucion");
                _gradoInstruccion.inicioMesAnio = Converter.GetString(item, "inicioMesAnio");
                _gradoInstruccion.finMesAnio = Converter.GetString(item, "finMesAnio");
                _gradoInstruccion.conceptoNivelAcademico = Converter.GetString(item, "concepto");
                _gradoInstruccion.especialidad = Converter.GetString(item, "especialidad");
                _gradoInstruccion.horasLectivas = Converter.GetDecimal(item, "horasLectivas");
                _gradoInstruccion.nombreArchivo = Converter.GetString(item, "nombreArchivo");
                _gradoInstruccion.rutaArchivo = Converter.GetString(item, "rutaArchivo");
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
            InputParameterAdd.Int(objCommand, "profesion", oPaciente.profesion);
            InputParameterAdd.Varchar(objCommand, "fechaIngreso", oPaciente.fechaIngreso.ToShortDateString());
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", oPaciente.IdUsuarioRegistro);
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
            InputParameterAdd.Int(objCommand, "profesion", oPaciente.profesion);
            InputParameterAdd.Varchar(objCommand, "fechaIngreso", oPaciente.fechaIngreso.ToShortDateString());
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

        public List<PersonalConocimiento> insertPersonalConocimiento(PersonalConocimiento oPersonalConocimiento)
        {
            var objCommand = GetSqlCommand("pNLI_PersonalConocimiento");
            InputParameterAdd.Guid(objCommand, "idPersonal", oPersonalConocimiento.IdPersonal);
            InputParameterAdd.Varchar(objCommand, "nombreCurso", oPersonalConocimiento.nombreCurso);
            InputParameterAdd.Varchar(objCommand, "nombreInstitucion", oPersonalConocimiento.nombreInstitucion);
            InputParameterAdd.Varchar(objCommand, "inicioMesAnio", oPersonalConocimiento.inicioMesAnio);
            InputParameterAdd.Varchar(objCommand, "finMesAnio", oPersonalConocimiento.finMesAnio);
            InputParameterAdd.Int(objCommand, "tipoParticipacion", int.Parse(oPersonalConocimiento.tipoParticipacion));
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", oPersonalConocimiento.IdUsuarioRegistro);
            InputParameterAdd.Varchar(objCommand, "nombreArchivo", oPersonalConocimiento.nombreArchivo);
            InputParameterAdd.Varchar(objCommand, "rutaArchivo", oPersonalConocimiento.rutaArchivo);
            var dataTable = Execute(objCommand);
            return (from DataRow row in dataTable.Rows
                    select new PersonalConocimiento
                    {
                        idPersonalConocimiento = Converter.GetGuid(row, "idPersonalConocimiento"),
                        nombreCurso = Converter.GetString(row, "nombreCurso"),
                        nombreInstitucion = Converter.GetString(row, "nombreInstitucion"),
                        inicioMesAnio = Converter.GetString(row, "inicioMesAnio"),
                        finMesAnio = Converter.GetString(row, "finMesAnio"),
                        tipoParticipacion = Converter.GetString(row, "tipoParticipacion"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        rutaArchivo = Converter.GetString(row, "rutaArchivo")
                    }).ToList();
        }
        public List<PersonalConocimiento> EliminarPersonalConocimiento(string idPersonalConocimiento, string idPersonal)
        {
            var objCommand = GetSqlCommand("pNLD_PersonalConocimiento");
            InputParameterAdd.Guid(objCommand, "idPersonalConocimiento", Guid.Parse(idPersonalConocimiento));
            InputParameterAdd.Guid(objCommand, "idPersonal", Guid.Parse(idPersonal));

            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new PersonalConocimiento
                    {
                        idPersonalConocimiento = Converter.GetGuid(row, "idPersonalConocimiento"),
                        nombreCurso = Converter.GetString(row, "nombreCurso"),
                        nombreInstitucion = Converter.GetString(row, "nombreInstitucion"),
                        inicioMesAnio = Converter.GetString(row, "inicioMesAnio"),
                        finMesAnio = Converter.GetString(row, "finMesAnio"),
                        tipoParticipacion = Converter.GetString(row, "tipoParticipacion"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        rutaArchivo = Converter.GetString(row, "rutaArchivo")
                    }).ToList();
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
        public List<PersonalExperienciaLaboral> insertPersonalExperiencia(PersonalExperienciaLaboral oPersonalExperienciaLaboral)
        {
            var objCommand = GetSqlCommand("pNLI_PersonalExperiencia");
            InputParameterAdd.Guid(objCommand, "idPersonal", oPersonalExperienciaLaboral.IdPersonal);
            InputParameterAdd.Varchar(objCommand, "nombreInstitucion", oPersonalExperienciaLaboral.nombreInstitucion);
            InputParameterAdd.Varchar(objCommand, "cargoInstitucion", oPersonalExperienciaLaboral.cargoInstitucion);
            InputParameterAdd.Varchar(objCommand, "inicioMesAnio", oPersonalExperienciaLaboral.inicioMesAnio);
            InputParameterAdd.Varchar(objCommand, "finMesAnio", oPersonalExperienciaLaboral.finMesAnio);
            InputParameterAdd.Varchar(objCommand, "actividadEspecifica", oPersonalExperienciaLaboral.actividadEspecifica);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", oPersonalExperienciaLaboral.IdUsuarioRegistro);
            InputParameterAdd.Varchar(objCommand, "nombreArchivo", oPersonalExperienciaLaboral.nombreArchivo);
            InputParameterAdd.Varchar(objCommand, "rutaArchivo", oPersonalExperienciaLaboral.rutaArchivo);
            var dataTable = Execute(objCommand);
            return (from DataRow row in dataTable.Rows
                    select new PersonalExperienciaLaboral
                    {
                        idPersonalExperienciaLaboral = Converter.GetGuid(row, "idExperienciaLaboral"),
                        nombreInstitucion = Converter.GetString(row, "nombreInstitucion"),
                        cargoInstitucion = Converter.GetString(row, "cargoInstitucion"),
                        inicioMesAnio = Converter.GetString(row, "inicioMesAnio"),
                        finMesAnio = Converter.GetString(row, "finMesAnio"),
                        actividadEspecifica = Converter.GetString(row, "actividadEspecifica"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        rutaArchivo = Converter.GetString(row, "rutaArchivo")
                    }).ToList();
        }
        public List<PersonalExperienciaLaboral> EliminarPersonalExperiencia(string idPersonalExperienciaLaboral, string idPersonal)
        {
            var objCommand = GetSqlCommand("pNLD_PersonalExperiencia");
            InputParameterAdd.Guid(objCommand, "idPersonalExperienciaLaboral", Guid.Parse(idPersonalExperienciaLaboral));
            InputParameterAdd.Guid(objCommand, "idPersonal", Guid.Parse(idPersonal));

            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new PersonalExperienciaLaboral
                    {
                        idPersonalExperienciaLaboral = Converter.GetGuid(row, "idExperienciaLaboral"),
                        nombreInstitucion = Converter.GetString(row, "nombreInstitucion"),
                        cargoInstitucion = Converter.GetString(row, "cargoInstitucion"),
                        inicioMesAnio = Converter.GetString(row, "inicioMesAnio"),
                        finMesAnio = Converter.GetString(row, "finMesAnio"),
                        actividadEspecifica = Converter.GetString(row, "actividadEspecifica"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        rutaArchivo = Converter.GetString(row, "rutaArchivo")
                    }).ToList();
        }
        public List<PersonalGradoInstruccion> insertPersonalGrado(PersonalGradoInstruccion oPersonalGradoInstruccion)
        {
            var objCommand = GetSqlCommand("pNLI_PersonalGrado");
            InputParameterAdd.Guid(objCommand, "idPersonal", oPersonalGradoInstruccion.IdPersonal);
            InputParameterAdd.Varchar(objCommand, "nombreInstitucion", oPersonalGradoInstruccion.nombreInstitucion);
            InputParameterAdd.Int(objCommand, "idconceptoNivelAcademico", oPersonalGradoInstruccion.idconceptoNivelAcademico);
            InputParameterAdd.Varchar(objCommand, "especialidad", oPersonalGradoInstruccion.especialidad);
            InputParameterAdd.Varchar(objCommand, "inicioMesAnio", oPersonalGradoInstruccion.inicioMesAnio);
            InputParameterAdd.Varchar(objCommand, "finMesAnio", oPersonalGradoInstruccion.finMesAnio);
            InputParameterAdd.Varchar(objCommand, "ciudadPais", oPersonalGradoInstruccion.ciudadPais);
            InputParameterAdd.Decimal(objCommand, "horasLectivas", oPersonalGradoInstruccion.horasLectivas);
            InputParameterAdd.Int(objCommand, "IdUsuarioRegistro", oPersonalGradoInstruccion.IdUsuarioRegistro);
            InputParameterAdd.Varchar(objCommand, "nombreArchivo", oPersonalGradoInstruccion.nombreArchivo);
            InputParameterAdd.Varchar(objCommand, "rutaArchivo", oPersonalGradoInstruccion.rutaArchivo);
            var dataTable = Execute(objCommand);
            return (from DataRow row in dataTable.Rows
                    select new PersonalGradoInstruccion
                    {
                        idPersonalGradoInstruccion = Converter.GetGuid(row, "idPersonalGradoInstruccion"),
                        nombreInstitucion = Converter.GetString(row, "nombreInstitucion"),
                        especialidad = Converter.GetString(row, "especialidad"),
                        inicioMesAnio = Converter.GetString(row, "inicioMesAnio"),
                        finMesAnio = Converter.GetString(row, "finMesAnio"),
                        ciudadPais = Converter.GetString(row, "ciudadPais"),
                        conceptoNivelAcademico = Converter.GetString(row, "concepto"),
                        horasLectivas = Converter.GetDecimal(row, "horasLectivas"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        rutaArchivo = Converter.GetString(row, "rutaArchivo")
                    }).ToList();
        }
        public List<PersonalGradoInstruccion> EliminarPersonalGrado(string idPersonalGradoInstruccion, string idPersonal)
        {
            var objCommand = GetSqlCommand("pNLD_PersonalGrado");
            InputParameterAdd.Guid(objCommand, "idPersonalGradoInstruccion", Guid.Parse(idPersonalGradoInstruccion));
            InputParameterAdd.Guid(objCommand, "idPersonal", Guid.Parse(idPersonal));

            var dataTable = Execute(objCommand);

            return (from DataRow row in dataTable.Rows
                    select new PersonalGradoInstruccion
                    {
                        idPersonalGradoInstruccion = Converter.GetGuid(row, "idPersonalGradoInstruccion"),
                        nombreInstitucion = Converter.GetString(row, "nombreInstitucion"),
                        especialidad = Converter.GetString(row, "especialidad"),
                        inicioMesAnio = Converter.GetString(row, "inicioMesAnio"),
                        finMesAnio = Converter.GetString(row, "finMesAnio"),
                        ciudadPais = Converter.GetString(row, "ciudadPais"),
                        conceptoNivelAcademico = Converter.GetString(row, "concepto"),
                        horasLectivas = Converter.GetDecimal(row, "horasLectivas"),
                        nombreArchivo = Converter.GetString(row, "nombreArchivo"),
                        rutaArchivo = Converter.GetString(row, "rutaArchivo")
                    }).ToList();
        }

        public List<BandejaInduccion> GetBandejaInduccions(string nroDocumento, string apePat, string apeMat, string nombres, DateTime? fechaInicio, DateTime? fechaFin, int idEstablecimientoLogin)
        {
            var objCommand = GetSqlCommand("PNLS_InduccionPersonal");
            InputParameterAdd.Varchar(objCommand, "nroDocumento", nroDocumento);
            InputParameterAdd.Varchar(objCommand, "apePat", apePat);
            InputParameterAdd.Varchar(objCommand, "apeMat", apeMat);
            InputParameterAdd.Varchar(objCommand, "nombres", nombres);
            InputParameterAdd.DateTime(objCommand, "fechaInicio", fechaInicio);
            InputParameterAdd.DateTime(objCommand, "fechaFin", fechaFin);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimientoLogin);

            var personalList = new List<BandejaInduccion>();
            var dataTable = Execute(objCommand);
            var bandeja = from DataRow row in dataTable.Rows
                          select new BandejaInduccion
                          {
                              idPersonalInduccion = Converter.GetGuid(row, "idPersonalInduccion"),
                              idPersonal = Converter.GetGuid(row, "idPersonal"),
                              estatus = Converter.GetInt(row, "estatus"),
                              pConocimiento = Converter.GetInt(row, "pConocimiento"),
                              pEntrenamiento = Converter.GetInt(row, "pEntrenamiento"),
                              pEvaluacion = Converter.GetInt(row, "pEvaluacion"),
                              pExperienciaLaboral = Converter.GetInt(row, "pExperienciaLaboral"),
                              pGradoInstruccion = Converter.GetInt(row, "pGradoInstruccion"),
                              datosPersonal = Converter.GetString(row, "DatosPersonal"),
                              ResponsableCNSP = Converter.GetString(row, "ResponsableCNSP"),
                              EstablecimientoActivEspecifica = Converter.GetString(row, "EstablecimientoActivEspecifica"),
                              ResponsableActividades = Converter.GetString(row, "ResponsableActividades"),
                              tipo = Converter.GetInt(row, "tipo")
                          };
            personalList = bandeja.ToList();
            return personalList;
        }
        public string updatePersonalInduccion(Induccion oInduccion)
        {
            var objCommand = GetSqlCommand("pnlU_InduccionPersonal");
            InputParameterAdd.Int(objCommand, "idUsuario", oInduccion.idUsuarioInduccion);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", oInduccion.idEstablecimiento);
            InputParameterAdd.Varchar(objCommand, "dato", oInduccion.idsPersonalInduccion);
            ExecuteNonQuery(objCommand);
            return "ok";
        }
        public string updatePersonalInduccionEspecifica(Induccion oInduccion)
        {
            var objCommand = GetSqlCommand("pnlU_InduccionEspecificaPersonal");
            InputParameterAdd.Int(objCommand, "idUsuario", oInduccion.idUsuarioInduccion);
            InputParameterAdd.Varchar(objCommand, "dato", oInduccion.idsPersonalInduccion);
            ExecuteNonQuery(objCommand);
            return "ok";
        }
    }
}