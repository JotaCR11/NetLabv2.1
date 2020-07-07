using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataLayer.Hangfire
{
    public class HangfireDal: DaoBase
    {
        public HangfireDal(IDalSettings settings) :base(settings)
        {}

        public HangfireDal() : this(new NetlabSettings())
        {}
        public void RegistrarEjecucionHangfire(string nombretarea)
        {
            var objCommand = GetSqlCommand("pNLI_RegistroEjecucionHangfire");
            InputParameterAdd.Varchar(objCommand, "nombretarea", nombretarea);
            ExecuteNonQuery(objCommand);
        }

        public void ActivarValidacionReniec()
        {
            var objCommand = GetSqlCommand("pNLU_ActivarValidacionReniec");
            ExecuteNonQuery(objCommand);
        }

        public void DesactivarValidacionReniec()
        {
            var objCommand = GetSqlCommand("pNLU_DesactivarValidacionReniec");
            ExecuteNonQuery(objCommand);
        }
    }
}
