using Microsoft.Owin.Hosting;
using System;
using Topshelf;

namespace Hangfire
{
    class Program
    {
        private const string Endpoint = "localhost";//"http://localhost:58529";
        static void Main(string[] args)
        {
            HostFactory.Run(x =>
            {
                x.Service<Application>(s =>
                {
                    s.ConstructUsing(name => new Application());

                    s.WhenStarted(tc => tc.Start());
                    s.WhenStopped(tc => tc.Stop());
                });

                x.RunAsLocalService();

                x.SetDescription("NetLab Hangfire V1");
                x.SetDisplayName("NetLab Hangfire");
                x.SetServiceName("NetLabHangfireService");
            });
        }

        private class Application
        {
            private IDisposable _host;

            public void Start()
            {
                try
                {
                    _host = WebApp.Start<Startup>(Endpoint);

                    Console.WriteLine();
                    Console.WriteLine("Hangfire Server started.");
                    Console.WriteLine("Dashboard is available at {0}/nltareas", Endpoint);
                    Console.WriteLine();
                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }

            public void Stop()
            {
                _host.Dispose();
            }
        }
    }
}
