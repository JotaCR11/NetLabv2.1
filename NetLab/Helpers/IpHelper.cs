using System.Web;

namespace NetLab.Helpers
{
    public static class IpHelper
    {
        public static string ObtenerIpCliente(HttpRequestBase request)
        {
            string ip = request.ServerVariables["HTTP_X_FORWARDED_FOR"];

            if (!string.IsNullOrEmpty(ip))
                return ip.Split(',')[0].Trim();

            ip = request.UserHostAddress;

            if (ip == "::1")
                return "127.0.0.1";

            return ip;
        }
    }
}