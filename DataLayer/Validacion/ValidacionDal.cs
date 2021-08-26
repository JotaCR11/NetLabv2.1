using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System.Collections.Generic;
using DataLayer.DalConverter;
using Model;

namespace DataLayer
{
    public class ValidacionDal : DaoBase
    {
        public ValidacionDal(IDalSettings settings) : base(settings)
        {

        }

        public ValidacionDal() : this(new NetlabSettings())
        {

        }

        //public List<Validacion> ObtenerValidaciones() { }
        //{
        //    var objcommand = GetSqlCommand("pNLS_Validaciones");

        //}
    }
}
