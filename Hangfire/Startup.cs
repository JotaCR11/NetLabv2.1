using BusinessLayer.Hangfire;
using Owin;
using System;
using System.Configuration;

namespace Hangfire
{
    public class Startup
    {
        public void Configuration(IAppBuilder app)
        {
            var isprod = (bool)Convert.ChangeType(ConfigurationManager.AppSettings["useConnectionProd"], typeof(bool));
            string connectionstring = isprod ? "DefaultConnectionProd" : "DefaultConnectionQA";
            GlobalConfiguration.Configuration.UseSqlServerStorage(connectionstring);
            GlobalJobFilters.Filters.Add(new AutomaticRetryAttribute { Attempts = 0 });
            Encolador enq = new Encolador();
            app.UseHangfireDashboard("/nltareas");

            int workercount = 5;
            //Int32.TryParse(ConfigurationManager.AppSettings["workercount"], out workercount);
            var options = new BackgroundJobServerOptions
            {
                WorkerCount = workercount,
                Queues = new[] { "default", "validacionresultados", "reniec" }
            };

            //var server = new BackgroundJobServer(options);
            app.UseHangfireServer(options);

            RecurringJob.AddOrUpdate(() => enq.EnviarResultadosaMINSA(), cronExpression: "0 0,12 * * *", queue: "validacionresultados");
            //BackgroundJob.ContinueJobWith("validarresultadosId", () => enq.EliminarRegistrosEnviados());
            RecurringJob.AddOrUpdate(() => enq.ActivarValidacionReniec(), Cron.Never);
            RecurringJob.AddOrUpdate(() => enq.DesactivarValidacionReniec(), Cron.Never);
        }
    }
}
