using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.IO;
using System.Configuration;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Runtime.InteropServices;
using System.Security.Principal;
using Core.Modelo;
using NetLab.App_Code;

namespace NetLab.Helpers
{
    public class FileServer
    {
        private string userName = "jmuga";
        private string password = "$Ñ@cc3S02026.";
        private string dominio = "INSTITUTO";
        public string rutaPEED = @"\\192.168.128.181\reposit\Reposit\PEED MALARIA CERTIFICADOS\Resultados Anteriores PEEC MALARIA\";

        public class UserFile
        {
            public string userName { get; set; }
            public string password { get; set; }
            public string dominio { get; set; }
        }

        public UserFile ObtenerUsuario()
        {
            return new UserFile()
            {
                userName = "jmuga",
                password = "$Ñ@cc3S02026.",
                dominio = "INSTITUTO"
            };
        }

        public bool ExisteFicha(string ficha)
        {
            return String.IsNullOrEmpty(retornaRutaFicha(ficha)) ? false : true;
        }
        public List<VMPEED.ResulatdoAnterior> retornaRutaMalaria(int idEstablecimiento)
        {
            List<VMPEED.ResulatdoAnterior> listaArchivos = new List<VMPEED.ResulatdoAnterior>();
            var EstablecimientoPeed = StaticCache.ObtenerLaboratoriosFiltrado().Where(x => x.IdEstablecimiento == idEstablecimiento).FirstOrDefault();
            var rutaServidor = @"\\192.168.128.181\reposit\Reposit\";
            if (impersonateValidUser(userName, dominio, password))
            {
                foreach (string f in Directory.EnumerateFiles(rutaServidor + EstablecimientoPeed.ruta, "*", SearchOption.AllDirectories))
                {
                    string[] partes = f.Replace(rutaServidor, "").Replace('/', Path.DirectorySeparatorChar).Split(Path.DirectorySeparatorChar);
                    string resultado = Path.Combine(partes[partes.Length - 3], partes[partes.Length - 2]);
                    listaArchivos.Add(new VMPEED.ResulatdoAnterior
                    {
                        ruta = resultado,
                        nombreArchivo = Path.GetFileName(f)
                    });
                }
            }

            return listaArchivos;
        }
        public string retornaRutaFicha(string Ficha)
        {
            int añoInicio = 2019;

            int añoActual = DateTime.Now.Year;

            List<int> listaAnios = Enumerable.Range(añoInicio, añoActual - añoInicio + 1).ToList();
            string ruta = "";
            List<string> lstrutas = new List<string>();
            lstrutas.Add(@"\\192.168.128.181\reposit\reposit\");
            foreach (int anio in listaAnios)
            {
                for (int i = 1; i <= 12; i++)
                {
                    ruta = @"\\192.168.128.181\reposit\" + anio.ToString() + ((i <= 10) ? i.ToString("D2") : i.ToString()) + "\\";
                    lstrutas.Add(ruta);
                }
            }
            ruta = "";
            if (Directory.Exists(@"\\192.168.128.181\reposit\"))
            {
                if (impersonateValidUser(userName, dominio, password))
                {
                    foreach (var itemRuta in lstrutas)
                    {
                        if (File.Exists(Path.Combine(itemRuta, Ficha + ".pdf")))
                        {
                            ruta = Path.Combine(itemRuta, Ficha + ".pdf");
                            break;
                        }
                    }
                }
            }
            else
            {
                ruta = "Destino inaccesible";
            }
            return ruta;
        }

        #region Impersonate
        public const int LOGON32_LOGON_INTERACTIVE = 2;
        public const int LOGON32_PROVIDER_DEFAULT = 0;
        private static WindowsImpersonationContext impersonationContext;

        [DllImport("advapi32.dll")]
        public static extern int LogonUserA(String lpszUserName,
            String lpszDomain,
            String lpszPassword,
            int dwLogonType,
            int dwLogonProvider,
            ref IntPtr phToken);
        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        public static extern int DuplicateToken(IntPtr hToken,
            int impersonationLevel,
            ref IntPtr hNewToken);

        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        public static extern bool RevertToSelf();

        [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
        public static extern bool CloseHandle(IntPtr handle);
        private static bool impersonateValidUser(String userName, String domain, String password)
        {
            WindowsIdentity tempWindowsIdentity;
            IntPtr token = IntPtr.Zero;
            IntPtr tokenDuplicate = IntPtr.Zero;

            if (RevertToSelf())
            {
                if (LogonUserA(userName, domain, password, LOGON32_LOGON_INTERACTIVE,
                    LOGON32_PROVIDER_DEFAULT, ref token) != 0)
                {
                    if (DuplicateToken(token, 2, ref tokenDuplicate) != 0)
                    {
                        tempWindowsIdentity = new WindowsIdentity(tokenDuplicate);
                        impersonationContext = tempWindowsIdentity.Impersonate();
                        if (impersonationContext != null)
                        {
                            CloseHandle(token);
                            CloseHandle(tokenDuplicate);
                            return true;
                        }
                    }
                }
            }
            if (token != IntPtr.Zero)
                CloseHandle(token);
            if (tokenDuplicate != IntPtr.Zero)
                CloseHandle(tokenDuplicate);
            return false;
        }
        #endregion

    }
}