using DataLayer;
using System;
using System.Collections.Generic;
using Model;
using Model.ViewData;
using System.Data;

namespace BusinessLayer
{
    public class ConsultaResultadosBl
    {
        /// <summary>
        /// Descripción: Metodo para obtener información de consultas externas.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idUsuario"></param>
        /// <param name="esFechaRegistro"></param>
        /// <param name="fechaDesde"></param>
        /// <param name="fechaHasta"></param>
        /// <param name="nroDocumento"></param>
        /// <param name="nombrePaciente"></param>
        /// <param name="apellidoPaciente"></param>
        /// <param name="apellidoPaciente2"></param>
        /// <param name="codigoMuestra"></param>
        /// <param name="codigoOrden"></param>
        /// <param name="enfermedades"></param>
        /// <param name="nroOficio"></param>
        /// <param name="esTipoEstablecimiento"></param>
        /// <param name="examen"></param>
        /// <param name="tipoPaciente"></param>
        /// <param name="esTipoUbigueo"></param>
        /// <param name="actualDepartamento"></param>
        /// <param name="actualProvincia"></param>
        /// <param name="actualDistrito"></param>
        /// <param name="estadoResultado"></param>
        /// <param name="ordenarPor"></param>
        /// <param name="tipoOrdenacion"></param>
        /// <param name="EstablecimientoCadena"></param>
        /// <param name="hdnInstitucion"></param>
        /// <param name="hdnDisa"></param>
        /// <param name="hdnRed"></param>
        /// <param name="hdnMicroRed"></param>
        /// <param name="hdnEstablecimiento"></param>
        /// <returns></returns>
        public List<OrdenIngresarResultadoVd> GetOrdenMuestraResultadosByUser(int idUsuario, int esFechaRegistro, string fechaDesde, string fechaHasta,
                                                                              string nroDocumento, string nombrePaciente, string apellidoPaciente, string apellidoPaciente2,
                                                                              string codigoMuestra, string codigoOrden, string enfermedades, string nroOficio, int? esTipoEstablecimiento,
                                                                              string examen, int? tipoPaciente, int? esTipoUbigueo, string actualDepartamento, string actualProvincia,
                                                                              string actualDistrito, int? estadoResultado, int? ordenarPor, int? tipoOrdenacion, string EstablecimientoCadena,
                                                                              string hdnInstitucion, string hdnDisa, string hdnRed, string hdnMicroRed, string hdnEstablecimiento)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.GetOrdenesConsultaExterna(idUsuario, esFechaRegistro, fechaDesde, fechaHasta, nroDocumento, nombrePaciente, apellidoPaciente,
                                                          apellidoPaciente2, codigoMuestra, codigoOrden, enfermedades, nroOficio, esTipoEstablecimiento, examen,
                                                          tipoPaciente, esTipoUbigueo, actualDepartamento, actualProvincia, actualDistrito,
                                                          estadoResultado, ordenarPor, tipoOrdenacion, EstablecimientoCadena,
                                                          hdnInstitucion, hdnDisa, hdnRed, hdnMicroRed, hdnEstablecimiento);
            }
        }

        /// <summary>
        /// Descripción: Obtener informacion de la orden
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrden"></param>
        /// <returns></returns>
        public OrdenIngresarResultadoVd DatosOrden(Guid idOrden)
        {
            using (var ordenMuestraDal = new OrdenMuestraDal())
            {
                return ordenMuestraDal.DatosOrden(idOrden);
            }
        }
        /// <summary>
        /// Descripción: Metodo para obtener la informacion de los datos clinicos.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idUsuario"></param>
        /// <param name="esFechaRegistro"></param>
        /// <param name="fechaDesde"></param>
        /// <param name="fechaHasta"></param>
        /// <param name="nroDocumento"></param>
        /// <param name="nombrePaciente"></param>
        /// <param name="apellidoPaciente"></param>
        /// <param name="apellidoPaciente2"></param>
        /// <param name="codigoMuestra"></param>
        /// <param name="codigoOrden"></param>
        /// <param name="enfermedades"></param>
        /// <param name="nroOficio"></param>
        /// <param name="esTipoEstablecimiento"></param>
        /// <param name="examen"></param>
        /// <param name="tipoPaciente"></param>
        /// <param name="esTipoUbigueo"></param>
        /// <param name="actualDepartamento"></param>
        /// <param name="actualProvincia"></param>
        /// <param name="actualDistrito"></param>
        /// <param name="estadoResultado"></param>
        /// <param name="ordenarPor"></param>
        /// <param name="tipoOrdenacion"></param>
        /// <param name="EstablecimientoCadena"></param>
        /// <param name="hdnInstitucion"></param>
        /// <param name="hdnDisa"></param>
        /// <param name="hdnRed"></param>
        /// <param name="hdnMicroRed"></param>
        /// <param name="hdnEstablecimiento"></param>
        /// <returns></returns>
        public DataTable dtDatosClinicos(int idUsuario, int esFechaRegistro, string fechaDesde, string fechaHasta,
            string nroDocumento, string nombrePaciente, string apellidoPaciente, string apellidoPaciente2, string codigoMuestra, string codigoOrden,
            string enfermedades, string nroOficio, int? esTipoEstablecimiento, string examen, int? tipoPaciente, int? esTipoUbigueo, string actualDepartamento,
            string actualProvincia, string actualDistrito, int? estadoResultado, int? ordenarPor, int? tipoOrdenacion, string EstablecimientoCadena,
            string hdnInstitucion, string hdnDisa, string hdnRed, string hdnMicroRed, string hdnEstablecimiento)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.DatosClinicos(idUsuario, esFechaRegistro, fechaDesde, fechaHasta, nroDocumento, nombrePaciente, apellidoPaciente, apellidoPaciente2, codigoMuestra,
                                              codigoOrden, enfermedades, nroOficio, esTipoEstablecimiento, examen, tipoPaciente, esTipoUbigueo, actualDepartamento, actualProvincia,
                                              actualDistrito, estadoResultado, ordenarPor, tipoOrdenacion, EstablecimientoCadena, hdnInstitucion, hdnDisa, hdnRed, hdnMicroRed,
                                              hdnEstablecimiento);
            }

        }
        /// <summary>
        /// Descripción: Metodo para obtener información de consultas de resultados de un paciente.
        /// Autor: Marcos Mejia.
        /// Fecha Creacion: 15/07/2018
        public List<OrdenIngresarResultadoVd> ConsultaReporteResultado(string fechaDesde, string fechaHasta, string nroDocumento, string codigoOrden, int idUsuario)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.ConsultaReporteResultado(fechaDesde, fechaHasta, nroDocumento, codigoOrden, idUsuario);
            }
        }




        //public List<OrdenIngresarResultadoVd> GetOrdenMuestraResultadosByUser(int idUsuario, int esFechaRegistro, DateTime fechaDesdeA, DateTime fechaHastaA,
        //    string nroDocumento, string nombrePaciente, string apellidoPaciente, string apellidoPaciente2, string codigoMuestra, string codigoOrden,
        //    string enfermedades, string nroOficio, int? esTipoEstablecimiento, string examen, int? tipoPaciente, int? esTipoUbigueo, string actualDepartamento,
        //    string actualProvincia, string actualDistrito, int? estadoResultado, int? ordenarPor, int? tipoOrdenacion)
        //{
        //    throw new NotImplementedException();
        //}
        /*
public List<OrdenExamenResultadosVd> ExamenesResultadosAnalito(Guid idOrden, int idAreaProcesamiento, int idUsuario, int edad, int genero)
{
   using (var ordenMuestraDal = new OrdenMuestraDal())
   {
       return ordenMuestraDal.MuestraResultadosValidar(idOrden, idAreaProcesamiento, idUsuario, edad, genero);
   }
}*/
        public DataTable GetPruebaDatosClinicos(int idUsuario, int esFechaRegistro, string fechaDesde, string fechaHasta,
                                                                              string nroDocumento, string nombrePaciente, string apellidoPaciente, string apellidoPaciente2,
                                                                              string codigoMuestra, string codigoOrden, string enfermedades, string nroOficio, int? esTipoEstablecimiento,
                                                                              string examen, int? tipoPaciente, int? esTipoUbigueo, string actualDepartamento, string actualProvincia,
                                                                              string actualDistrito, int? estadoResultado, int? ordenarPor, int? tipoOrdenacion, string EstablecimientoCadena,
                                                                              string hdnInstitucion, string hdnDisa, string hdnRed, string hdnMicroRed, string hdnEstablecimiento)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.GetPruebaDatosClinicos(idUsuario, esFechaRegistro, fechaDesde, fechaHasta, nroDocumento, nombrePaciente, apellidoPaciente,
                                                          apellidoPaciente2, codigoMuestra, codigoOrden, enfermedades, nroOficio, esTipoEstablecimiento, examen,
                                                          tipoPaciente, esTipoUbigueo, actualDepartamento, actualProvincia, actualDistrito,
                                                          estadoResultado, ordenarPor, tipoOrdenacion, EstablecimientoCadena,
                                                          hdnInstitucion, hdnDisa, hdnRed, hdnMicroRed, hdnEstablecimiento);
            }
        }

        /// Descripción: Permite realizar la busqueda de resultados según el Semáforo
        /// Author: Terceros.
        /// Fecha Creacion: 10/06/2019
        /// Modificación: Se agregaron comentarios.
        public List<OrdenIngresarResultadoVd> ConsultaSemaforoResultados(int tipoConsulta, int idEstablecimiento, string fechaDesde, string fechaHasta, string codigoOrden,
        string codigoMuestra, string nroOficio, int idEnfermedad, string idExamen, string nroDocumento, string nombre, string apellidoPaterno, string apellidoMaterno,
        int tipoOrden, int Semaforo, int idUsuario)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.ConsultaSemaforoResultados(tipoConsulta, idEstablecimiento, fechaDesde, fechaHasta, codigoOrden, codigoMuestra, nroOficio, idEnfermedad, idExamen,
                    nroDocumento, nombre, apellidoPaterno, apellidoMaterno, tipoOrden, Semaforo, idUsuario);
            }
        }

        //public List<EnfermedadResultados> GetOrdenesConsultaResultados(int tipoFecha, string fechaDesde, string fechaHasta, int idEnfermedad, int idExamenAgrupado, int estado)
        //{
        //    var resultado = new List<EnfermedadResultados>();
        //    using (var ordenDal = new OrdenDal())
        //    {
        //        return ordenDal.GetOrdenesConsultaResultados(tipoFecha, fechaDesde, fechaHasta, idEnfermedad, idExamenAgrupado, estado);
        //    }

        //}

        public DataTable GetOrdenesConsultaResultadosDC(int tipoFecha, string fechaDesde, string fechaHasta, string esDatoClinico, int idEnfermedad, int idExamenAgrupado, int estado)
        {
            var resultado = new List<EnfermedadResultados>();
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.GetOrdenesConsultaResultadosDC(tipoFecha, fechaDesde, fechaHasta, esDatoClinico, idEnfermedad, idExamenAgrupado, estado);
            }

        }

        public List<ConsultaDatosOCI> ObtenerDatosNominalesCovidPorUsuario(int idUsuario, int esFechaRegistro, string fechaDesde, string fechaHasta)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.ObtenerDatosNominalesCovidPorUsuarioOCI(idUsuario, esFechaRegistro, fechaDesde, fechaHasta);
            }
        }

        //public List<ResultadosINS> GetConsultaResultadosRecepcionINS(string idEnfermedad, string fechaDesde, string fechaHasta)
        //{
        //    using (var ordenDal = new OrdenDal())
        //    {
        //        return ordenDal.GetConsultaResultadosRecepcionINS(idEnfermedad, fechaDesde, fechaHasta);
        //    }
        //}
        public DataTable GetConsultaResultadosRecepcionINS(string idEnfermedad, string fechaDesde, string fechaHasta)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.GetConsultaResultadosRecepcionINS(idEnfermedad, fechaDesde, fechaHasta);
            }
        }

        public List<EnfermedadResultados> OrdenConsultaResultadoCovid(int idUsuario, Guid idPaciente)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.OrdenConsultaResultadoCovid(idUsuario, idPaciente);
            }
        }

        public DataTable GetOrdenesConsultaExternaLabDestino(int idUsuario, int idEstablecimiento, int tipoFecha,
            string fechaDesde, string fechaHasta, string codigoOrden, string codigoMuestra, string nroDocumento, int idEnfermedad, string idExamen,
            string nombrePaciente, string apellidoPaterno, string apellidoMaterno, int esDatoClinico)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.GetOrdenesConsultaExternaLabDestino(idUsuario, idEstablecimiento, tipoFecha, fechaDesde, fechaHasta,
                codigoOrden, codigoMuestra, nroDocumento, idEnfermedad, idExamen, nombrePaciente, apellidoPaterno, apellidoMaterno, esDatoClinico);
            }
        }

        public List<Enfermedad> GetListaEnfermedadByLaboratorio(int idLaboratorio)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.GetListaEnfermedadByLaboratorio(idLaboratorio);
            }

        }

        public List<ConsultaDatosOCI_VIH> ObtenerDatosNominalesOCI_VIH(int esFechaRegistro,int idUsuario, string fechaDesde, string fechaHasta, int idEnferemdad, string idExamen)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.ObtenerDatosNominalesOCI_VIH(esFechaRegistro, idUsuario, fechaDesde, fechaHasta, idEnferemdad, idExamen);
            }
        }
        public List<EnfermedadExamenVd> GetExamenesVih(int idenfermedadVih)
        {
            var listaEnfermedadExamenVd = new List<EnfermedadExamenVd>();
            switch (idenfermedadVih)
            {
                case 1005635:
                    listaEnfermedadExamenVd.Add(
                        new EnfermedadExamenVd()
                        {
                            IdEnfermedad = idenfermedadVih,
                            examenes = new List<Examen>()
                            {
                                new Examen()
                                {
                                    idExamen = Guid.Parse("2A7E0060-A147-40A2-86B9-0B2DD3C1BAD1"),
                                    nombre = "Inmunoblot para Ac de VIH 1 y 2"
                                },
                                new Examen()
                                {
                                    idExamen =  Guid.Parse("9D236239-C1E2-49A0-946A-1A58D578A921"),
                                    nombre = "ELISA PARA Antigeno (Ag) p24 de VIH1/ 2"
                                },
                                new Examen()
                                {
                                    idExamen =  Guid.Parse("0562EA1D-3A2F-4A80-B1F5-552D826B22F7"),
                                    nombre = "DIAGNOSTICO MOLECULAR DE INFECCION POR VIH - ADN Y ARN"
                                },
                                new Examen()
                                {
                                    idExamen = Guid.Parse("D432629C-D876-486A-BBCC-59A562C49ED3"),
                                    nombre = "Inmunofluorescencia para Ac de VIH 1"
                                },

                                new Examen()
                                {
                                    idExamen = Guid.Parse("D7CE6B34-5861-48F7-8F9C-99A262FDC7D5"),
                                    nombre = "ELISA PARA antigeno y anticuerpo (Ag-Ac) de VIH 1/ 2"
                                }, new Examen()
                                {
                                    idExamen = Guid.Parse("5A4A5684-6FF5-48BC-AD05-79C12B66490D"),
                                    nombre = "Cuantificación de carga viral VIH-1"
                                }
                                //new Examen()
                                //{
                                //    idExamen = Guid.Parse("53FE349A-44EE-4255-A5F3-B792F9F229DD"),
                                //    nombre = "Prueba rápida para Ac de VIH 1 + 2 y Ag p24 VIH1"
                                //}, 
                                //new Examen()
                                //{
                                //    idExamen = Guid.Parse("E14AA7F9-7AA3-42A6-A305-87E01064AED5"),
                                //    nombre = "Deteccion de Ac de VIH 1 y 2 (presencia) en suero, plasma o sangre por inmunoensayo rapido"
                                //}, new Examen()
                                //{
                                //    idExamen = Guid.Parse("67A43177-870D-4DEA-9AF4-8FACAA3384E8"),
                                //    nombre = "Identificacion de Ac de VIH 1 y 2 en suero, plasma o sangre por inmunoensayo rapido"
                                //}, new Examen()
                                //{
                                //    idExamen = Guid.Parse("D4C8424B-F44C-4205-AE67-928A28B803E1"),
                                //    nombre = "ELISA PARA ANTICUERPOS (Ac) VIH 1/ 2"
                                //},
                            }
                        }
                    );
                    break;
                case 1005690:
                    listaEnfermedadExamenVd.Add(
                        new EnfermedadExamenVd()
                        {
                            IdEnfermedad = idenfermedadVih,
                            examenes = new List<Examen>()
                            {
                                //new Examen()
                                //{
                                //    idExamen = Guid.Parse("7C43B8A6-15B2-4D37-9B17-154903636F56"),
                                //    nombre = "Prueba rapida Anti-VHC"
                                //}, 
                                new Examen()
                                {
                                    idExamen =  Guid.Parse("9D82BB42-0547-4129-AF7D-1FA9F4C222E7"),
                                    nombre = "LIA VHC"
                                },
                                new Examen()
                                {
                                    idExamen =  Guid.Parse("DEAF1339-9B6F-493D-9AEB-427D916A7618"),
                                    nombre = "Carga viral del virus de la hepatitis C"
                                },
                                new Examen()
                                {
                                    idExamen =  Guid.Parse("EA42C6BE-3222-4307-BE6D-518EF29F59B1"),
                                    nombre = "ELISA Anti VHC"
                                }
                            }
                        });
                    break;
                case 1005689:
                    listaEnfermedadExamenVd.Add(
                    new EnfermedadExamenVd()
                    {
                        IdEnfermedad = 1005689,
                        examenes = new List<Examen>()
                        {
                            new Examen()
                            {
                                idExamen = Guid.Parse("A2F07868-CF33-4439-9B0E-107B074467DD"),
                                nombre = "ELISA HBeAg"
                            }, new Examen()
                            {
                                idExamen = Guid.Parse("DFC3C23E-0037-4B23-BC9B-C458898B2CAF"),
                                nombre = "ELISA HBsAg"
                            },
                            new Examen()
                            {
                                idExamen =  Guid.Parse("e2e7dd49-b3e0-4ec3-af98-4b9d0ca8a1a5"),
                                nombre = "ELISA HBeAb"
                            }, new Examen()
                            {
                                idExamen = Guid.Parse("CAC2A587-51F1-408C-893D-78B9309442F8"),
                                nombre = "ELISA HBcIgM"
                            }, new Examen()
                            {
                                idExamen = Guid.Parse("B7888E3C-EB73-47C7-AA2E-F77AB555E92E"),
                                nombre = "ELISA HBcAb total"
                            }
                            , new Examen()
                            {
                                idExamen =  Guid.Parse("ACE0EB3D-1D97-45BB-988E-1F160E1B48DC"),
                                nombre = "ELISA Cualitativa HBsAb"
                            }
                            , new Examen()
                            {
                                idExamen =  Guid.Parse("29DE265C-D482-4631-9B48-A7A768A762A9"),
                                nombre = "Carga viral del virus de la hepatitis B"
                            }
                            //, new Examen()
                            //{
                            //    idExamen =  Guid.Parse("92813AF0-2460-4494-932C-20164E248ECC"),
                            //    nombre = "ELISA Cuantitativa HBsAb"
                            //}
                            //, new Examen()
                            //{
                            //    idExamen = Guid.Parse("7A89CCE3-15C2-4F39-B8D8-993743E81687"),
                            //    nombre = "Prueba rapida HBsAg"
                            //},
                        }
                    });

                    break;
                default:
                    break;
            }

            return listaEnfermedadExamenVd;
        }

        public List<ConsultaDatoCitologia> GetListaDatosCitologia(int tipo, DateTime fechaDesde, DateTime fechaHasta, int IdLaboratorioDestino)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.GetListaDatosCitologia(tipo, fechaDesde, fechaHasta, IdLaboratorioDestino);
            }
        }

        public List<Enfermedad> ListaEnfermedadOci()
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.ListaEnfermedadOci();
            }
        }

        public List<Examen> ListaExamenOci(int idEnfermedad)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.ListaExamenOci(idEnfermedad);
            }
        }

        public List<ConsultaDatosOCI_VIH> ObtenerDatosNominalesOCI(int esFechaRegistro, int idUsuario, string fechaDesde, string fechaHasta, int idEnferemdad, string idExamen)
        {
            using (var ordenDal = new OrdenDal())
            {
                return ordenDal.ObtenerDatosNominalesOCI(esFechaRegistro, idUsuario, fechaDesde, fechaHasta, idEnferemdad, idExamen);
            }
        }
    }
}
