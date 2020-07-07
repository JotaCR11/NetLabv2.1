using Framework.WebCommon;
using Hangfire;
using Microsoft.Owin;
using NetLab.HangfireFilter;
using Owin;
using System;
using System.Configuration;

[assembly: OwinStartup(typeof(NetLab.Startup))]
namespace NetLab
{
    public class Startup
    {
        public void Configuration(IAppBuilder app)
        {
            var isprod = (bool)Convert.ChangeType(ConfigurationManager.AppSettings["useConnectionProd"], typeof(bool));
            string connectionstring = isprod ? "DefaultConnectionProd" : "DefaultConnectionQA";
            GlobalConfiguration.Configuration.UseSqlServerStorage(connectionstring);
            GlobalJobFilters.Filters.Add(new AutomaticRetryAttribute { Attempts = 0 });
            app.UseHangfireDashboard("/nltareas", new DashboardOptions()
            {
                Authorization = new[] { new SchedulerAuthorizationFilter() }
            })
            .UseHangfireServer(new BackgroundJobServerOptions()
            {
                WorkerCount = 5,
                Activator = JobActivator.Current
            });
            //var mainQOptions = new BackgroundJobServerOptions
            //{
            //    ServerName = String.Format("{0}:mainqueue", Environment.MachineName),
            //    WorkerCount = Environment.ProcessorCount * 5,
            //    Queues = new[] { "mainqueue" },
            //    Activator = JobActivator.Current//
            //};
            //var sequentialQOptions = new BackgroundJobServerOptions
            //{
            //    ServerName = String.Format("{0}:sequentialqueue", Environment.MachineName),
            //    WorkerCount = 1,
            //    Queues = new[] { "sequentialqueue" },
            //    Activator = JobActivator.Current//
            //};
            ///*

            //app.UseHangfireDashboard();
            //app.UseHangfire(config =>
            //{
            //    config.UseServer(mainQOptions);
            //    config.UseServer(sequentialQOptions);
            //});

            //*/

            ////app
            ////.UseHangfireServer(new BackgroundJobServerOptions()
            ////{
            ////    Activator = JobActivator.Current
            ////})
            //app
            //.UseHangfireServer(mainQOptions)
            //.UseHangfireServer(sequentialQOptions)
            //.UseHangfireDashboard("/dash", new DashboardOptions()
            //{
            //    Authorization = new[] { new SchedulerAuthorizationFilter() }
            //});

        }
    }
}