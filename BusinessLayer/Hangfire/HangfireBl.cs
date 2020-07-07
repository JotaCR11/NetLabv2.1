using DataLayer.Hangfire;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLayer.Hangfire
{
    public class HangfireBl
    {
        public void RegistrarEjecucionHangfire(string nombretarea)
        {
            using (var bl = new HangfireDal())
            {
                bl.RegistrarEjecucionHangfire(nombretarea);
            }
        }

        public void ActivarValidacionReniec()
        {
            using(var bl = new HangfireDal())
            {
                bl.ActivarValidacionReniec();
            }
        }

        public void DesactivarValidacionReniec()
        {
            using (var bl = new HangfireDal())
            {
                bl.DesactivarValidacionReniec();
            }
        }
    }
}
