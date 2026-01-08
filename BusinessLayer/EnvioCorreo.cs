using NPoco.ArrayExtensions;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Net.Mail;
using System.Threading.Tasks;

namespace BusinessLayer
{
    public class EnvioCorreo
    {
        /// Descripción: Método donde se configura el servicio de correo.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 30/04/2018
        public void EnviarCorreo(string Destinatario, string Asunto, string Contenido, string ccDestinatario = null)
        {
            try
            {
                SmtpClient servidor = new SmtpClient();
                MailMessage msg = new MailMessage();
                List<MailAddress> bcc = new List<MailAddress>();
                string correo, contraseña, server;
                correo = "avisosinformaticos@ins.gob.pe";
                //ConfigurationManager.AppSettings["Correo"];
                contraseña = "N3tL@b#S3gUR1d@d!2026*Xq9$FvR&KpZ^mA";
                server = "mailserver.ins.gob.pe";

                msg.From = new System.Net.Mail.MailAddress(correo);
                //if (Destinatario == "")
                //{
                //    Destinatario = "Sistema de Resultados de Laboratorio <netlab@ins.gob.pe>";
                //}
                
                msg.To.Add(Destinatario);
                try
                {
                    if (!string.IsNullOrEmpty(ccDestinatario))
                    {
                        msg.CC.Add(ccDestinatario);
                        var cLstBcc = ccDestinatario.Split(',');

                        foreach (var item in cLstBcc)
                        {
                            msg.Bcc.Add(item);
                        }
                    }
                }
                catch (Exception)
                {
                 //prueba de nuevo
                }
                
                msg.Subject = Asunto;
                msg.Body = Contenido;
                msg.IsBodyHtml = true;
                servidor.Host = server;
                servidor.Credentials = new System.Net.NetworkCredential(correo, contraseña);
                servidor.Port = 587;
                servidor.EnableSsl = true;
                servidor.Send(msg);
            }
            catch (Exception e)
            {
                Console.WriteLine("{0} Exception caught.", e);
            }
        }

        public async Task SendEmail(string toEmailAddress, string emailSubject, string emailMessage, string CC)
        {
            try
            {
                var message = new MailMessage();
                string correo, contraseña, server;
                correo = "avisosinformaticos@ins.gob.pe";
                    //ConfigurationManager.AppSettings["Correo"];
                contraseña = "N3tL@b#S3gUR1d@d!2026*Xq9$FvR&KpZ^mA";
                server = "mailserver.ins.gob.pe";
                message.From = new System.Net.Mail.MailAddress(correo);
                message.To.Add(toEmailAddress);
                message.CC.Add(CC);
                message.Bcc.Add(correo);
                message.Subject = emailSubject;
                message.Body = emailMessage;
                message.IsBodyHtml = true;

                using (var smtpClient = new SmtpClient())
                {
                    smtpClient.Host = server;
                    smtpClient.Credentials = new System.Net.NetworkCredential(correo, contraseña);
                    smtpClient.Port = 587;
                    smtpClient.EnableSsl = true;
                    await smtpClient.SendMailAsync(message);
                }
            }
            catch (Exception e)
            {
                
            }
            
        }

        public string NewSendAlertaPaciente(string phone, string message)
        {
            string api, codapi;
            api = ConfigurationManager.AppSettings["ApiSMS"];
            codapi = ConfigurationManager.AppSettings["codapi"];
            string resul = string.Empty;
            var json = "{\r\n" +
                       "\"codapi\": \"" + codapi + "\",\r\n" +
                       "\"mensajes\": {\r\n" +
                            "\"mensaje\": [\r\n" +
                                "{\r\n" +
                                    "\"destinatario\": \""+ phone + "\",\r\n" +
                                    "\"texto\": \"" + message + "\"\r\n" +
                                "}" +
                                "]\r\n" +
                            "}\r\n" +
                       "}";
            var client = new RestClient(api);
            client.Timeout = 10;
            var request = new RestRequest(Method.POST);
            request.AddHeader("Content-Type", "application/json");
            request.AddParameter("application/json", json, ParameterType.RequestBody);
            var response = client.Execute(request);
            resul = response.ToString();
            return resul;
        }


        
    }
}
