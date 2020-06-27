
using System.Collections.Generic;
using Model;
using BusinessLayer;
using BusinessLayer.Interfaces;
using System.Web.Mvc;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using System;

namespace NetLab.App_Code
{
    public class StaticCache
    {
        private static List<Establecimiento> _establecimientos = null;
        private static List<SelectListItem> _tiposSeguroSalud = null;
        private static List<Proyecto> _listaProyectos = null;
        private static List<LaboratorioVMSelect> _listaLaboratorios = null;
        /// <summary>
        /// Descripción: Obtiene establecimientos de la base de datos : EstablecimientoCache
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        public static void LoadCache()
        {
            _listaLaboratorios = CargarLaboratorios();
            var establecimientoBl = new EstablecimientoBl();
            _establecimientos = establecimientoBl.GetEstablecimientosCache();
            _tiposSeguroSalud = CargarTipoSeguroSalud();
            _listaProyectos = CargarListaProyectos();
        }
        /// <summary>
        /// Descripción: Obtiene establecimientos de la base de datos : EstablecimientoCache
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <returns></returns>
        public static List<Establecimiento> GetEstablecimientoCache()
        {
            //while(_establecimientos == null)
            //{ }

            return _establecimientos;
        }

        private static List<SelectListItem> CargarTipoSeguroSalud()
        {
            List<SelectListItem> seguroList = new List<SelectListItem>();
            ListaBl listaBl = new ListaBl();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(OpcionLista.TipoSeguroSalud).ListaDetalle)
                seguroList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });

            //Session["OrdenTipoSeguro"] = seguroList;
            return seguroList;
        }

        private static List<Proyecto> CargarListaProyectos()
        {
            IProyectoBl proyectoBl = new ProyectoBl();
            var proyectos = proyectoBl.GetProyectos();
            //Session["OrdenProyectos"] = proyectos;

            return proyectos;
        }

        private static List<LaboratorioVMSelect> CargarLaboratorios()
        {
            var laboratorioBl = new LaboratorioBl();
            var laboratorioList = laboratorioBl.GetLaboratoriossStaticCache();
            return laboratorioList;
        }

        public static List<SelectListItem> ObtenerTipoSeguroSalud()
        {
            return _tiposSeguroSalud;
        }

        public static List<Proyecto> ObtenerListaProyectos()
        {
            return _listaProyectos;
        }

        public static List<LaboratorioVMSelect> ObtenerLaboratorios()
        {
            return _listaLaboratorios;
        }
    }
}