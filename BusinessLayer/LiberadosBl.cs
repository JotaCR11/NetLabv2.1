using BusinessLayer.Interfaces;
using DataLayer;
using System.Collections.Generic;
using System;
using Model;
using Model.ViewData;

namespace BusinessLayer
{
    public class LiberadosBl 
    {
        /// <summary>
        /// Descripción: Obtiene las ordenes por Codigo de Orden
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios, no se utiliza esta opcion.
        /// </summary>
        /// <param name="idOrden"></param>
        /// <returns></returns>
        public OrdenLiberacionVd GetOrdenById(Guid idOrden)
        {
            using (var liberadoDal = new LiberadosDal())
            {
                return liberadoDal.GetOrdenById(idOrden);
            }
        }
        /// <summary>
        /// Descripción: ACtualiza los datos de la orden liberada.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios, no se utiliza esta opcion.
        /// </summary>
        /// <param name="libera"></param>
        public void UpdateDatosLiberados(Liberados libera)
        {
            using (LiberadosDal liberadosDal = new LiberadosDal())
            {
                liberadosDal.UpdateLiberado(libera);
            }
        }

        public void LiberarMasivo(string ordenexamenIds, int idUsuario)
        {
            using (LiberadosDal liberadosDal = new LiberadosDal())
            {
                liberadosDal.LiberarMasivo(ordenexamenIds, idUsuario);
            }
        }
    }
}
