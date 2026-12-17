using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;
using System.Web;
using static NetLab.Models.EnvioEmailViewModel;

namespace NetLab.Helpers
{
    public class EmailService
    {
        /// <summary>
        /// Separa un texto con correos (separados por ; , espacio o salto de línea) en válidos e inválidos.
        /// Los repetidos se descartan sin distinguir mayúsculas.
        /// </summary>
        public static void ParsearDestinatarios(string texto, out List<string> validos, out List<string> invalidos)
        {
            validos = new List<string>();
            invalidos = new List<string>();

            if (string.IsNullOrWhiteSpace(texto)) return;

            var vistos = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

            foreach (var parte in texto.Split(new[] { ';', ',', ' ', '\r', '\n', '\t' }, StringSplitOptions.RemoveEmptyEntries))
            {
                var correo = parte.Trim();

                if (!vistos.Add(correo)) continue;

                if (EsCorreoValido(correo)) validos.Add(correo.ToLowerInvariant());
                else invalidos.Add(correo);
            }
        }

        public static bool EsCorreoValido(string correo)
        {
            try
            {
                var m = new MailAddress(correo);
                // MailAddress acepta formatos como "Nombre <a@b.c>"; aquí solo se acepta la dirección sola.
                return m.Address == correo && m.Host.Contains(".");
            }
            catch (FormatException)
            {
                return false;
            }
        }

        /// <summary>
        /// Envía un correo INDIVIDUAL a cada destinatario (así nadie ve las direcciones de los demás).
        /// </summary>
        public List<ResultadoEnvio> Enviar(IEnumerable<string> destinatarios, string asunto, string cuerpoHtml)
        {
            var resultados = new List<ResultadoEnvio>();

            // SmtpClient toma servidor, puerto y credenciales de <system.net><mailSettings>.
            using (var smtp = new SmtpClient())
            {
                foreach (var destino in destinatarios)
                {
                    try
                    {
                        string correo, contraseña, server;
                        correo = "avisosinformaticos@ins.gob.pe";
                        contraseña = "N3tL@v#S3gUR1d@d";
                        server = "mailserver.ins.gob.pe";
                        smtp.Host = server;
                        smtp.Credentials = new System.Net.NetworkCredential(correo, contraseña);
                        smtp.Port = 587;
                        smtp.EnableSsl = true;

                        using (var mensaje = new MailMessage())
                        {
                            mensaje.From = new MailAddress(correo);
                            mensaje.To.Add(destino);          
                            mensaje.Subject = asunto;
                            mensaje.Body = cuerpoHtml;
                            mensaje.IsBodyHtml = true;

                            smtp.Send(mensaje);
                        }

                        resultados.Add(new ResultadoEnvio { Email = destino, Ok = true });
                    }
                    catch (Exception ex)
                    {
                        // El detalle técnico va al log, no a la pantalla del usuario.
                        System.Diagnostics.Trace.TraceError("Error enviando correo a " + destino + ": " + ex);

                        resultados.Add(new ResultadoEnvio
                        {
                            Email = destino,
                            Ok = false,
                            Error = "No se pudo enviar."
                        });
                    }
                }
            }

            return resultados;
        }
    }
}