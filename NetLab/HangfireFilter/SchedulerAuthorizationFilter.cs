using Hangfire.Annotations;
using Hangfire.Dashboard;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

namespace NetLab.HangfireFilter
{
    public class SchedulerAuthorizationFilter : Hangfire.Dashboard.IDashboardAuthorizationFilter
    {
        public bool Authorize([NotNull] DashboardContext context)
        {
            //bool boolAuthorizeCurrentUserToAccessHangFireDashboard = false;

            //if (ConfigurationManager.AppSettings["HangfireIps"] != null && ConfigurationManager.AppSettings["HangfireIps"].Contains(HttpContext.Current.Request.UserHostAddress))
            //{
            //    boolAuthorizeCurrentUserToAccessHangFireDashboard = true;
            //}

            //return boolAuthorizeCurrentUserToAccessHangFireDashboard;
            return true;
        }
    }
}