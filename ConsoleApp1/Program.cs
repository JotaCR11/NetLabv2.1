using LINQtoCSV;
using NetLab.Helpers;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;
using System.Web;

namespace FichasNetLab
{
    class Program
    {
        public class csvoutput
        {
            public string Nombre { get; set; }
            public DateTime Fecha { get; set; }
        }
        static void Main(string[] args)
        {
            var newguid = Guid.NewGuid();
            var guidencriptado = Encriptacion.Encriptar(newguid.ToString());
            string url = @"https://verificacion.netlabv2.ins.gob.pe/verifica/" + HttpUtility.UrlEncode(Encriptacion.Encriptar(newguid.ToString()));

            string guidencrypt = Encriptacion.Desencriptar(guidencriptado);
            var testr = Guid.Parse(guidencrypt);
            string fileNameExtemsion = ".PDF";
            string sourcePath = @"\\10.120.12.60\reposit$\";
            string targetPath = @"D:\fichas";
            string[] Files = { "06733AAIDH" };

            DateTime fechainicio = new DateTime(2022, 01, 21);
            DateTime fechafin = DateTime.Today;
            DirectoryInfo info = new DirectoryInfo(sourcePath);
            var cantidad = info.GetFiles().Length;
            var archivos = info.GetFiles().Where(x => x.CreationTime >= fechainicio && x.CreationTime <= fechafin).OrderBy(x=> x.CreationTime);
            //FileInfo[] files = info.GetFiles().OrderBy(p => p.CreationTime).ToArray();
            
            List<csvoutput> resultado = new List<csvoutput>();
            foreach (FileInfo file in archivos)
            {
                resultado.Add(new csvoutput { Nombre = file.Name, Fecha = file.CreationTime });
            }

            CsvContext cc = new CsvContext();

            CsvFileDescription fileDescription_namesNl2 = new CsvFileDescription
            {
                SeparatorChar = ',',
                FirstLineHasColumnNames = true,
                EnforceCsvColumnAttribute = false,
                TextEncoding = Encoding.Unicode
            };

            //List<MemberDM> errorList = result.GetErrorList();
            string csPathout = System.IO.Path.ChangeExtension("arjoan", "csv");
            
            cc.Write<csvoutput>(
                    resultado,
                    csPathout,
                    fileDescription_namesNl2);
            

            //var test = 0;

            //foreach (var item in Files)
            //{
            //    string sourceFile = Path.Combine(sourcePath, item + fileNameExtemsion);
            //    if (File.Exists(sourceFile))
            //    {
            //        string destFile = Path.Combine(targetPath, item + fileNameExtemsion);

            //        FileInfo fi = new FileInfo(sourceFile);
            //        fi.CopyTo(destFile, true);
            //        Console.WriteLine("copiado: " + destFile);
            //    }
            //    else
            //    {
            //        Console.WriteLine("Source path does not exist!");
            //    }
            //}
            //foreach (string f in Directory.GetFiles(sourcePath))
            //{
            //    var str = (Path.GetFileName(f));
            //    //Directory.CreateDirectory(sourcePathLog);
            //    if (!Directory.Exists(sourcePathLog))
            //    {
            //        Directory.CreateDirectory(sourcePathLog);
            //    }
            //    string filepath = sourcePathLog + "ServiceLog_" + DateTime.Now.Date.ToShortDateString().Replace('/', '_') + ".txt";
            //    if (!File.Exists(filepath))
            //    {
            //        // Create a file to write to.   
            //        using (StreamWriter sw = File.CreateText(filepath))
            //        {
            //            sw.WriteLine(str);
            //        }
            //    }
            //    else
            //    {
            //        using (StreamWriter sw = File.AppendText(filepath))
            //        {
            //            sw.WriteLine(str);
            //        }
            //    }
            //    Console.WriteLine(str);
            //}
            //var str = "";
            //string dir = "D:\\PEED MALARIA CERTIFICADOS\\Resultados Anteriores PEEC MALARIA\\Internacionales\\SURINAM\\";
            //string dest = "D:\\PEED MALARIA CERTIFICADOS\\bkp\\";
            ////string[] files = Directory.GetFiles(dir);
            ////foreach (string file in files)
            ////    Console.WriteLine(file + " nombre: " + (Path.GetFileName(file)));

            //var str = "";
            //string dir = "D:\\PEED MALARIA CERTIFICADOS\\Resultados Anteriores PEEC MALARIA\\Internacionales\\SURINAM\\";
            //string dest = "D:\\PEED MALARIA CERTIFICADOS\\bkp\\";
            ////string[] files = Directory.GetFiles(dir);
            ////foreach (string file in files)
            ////    Console.WriteLine(file + " nombre: " + (Path.GetFileName(file)));

            ////File.Copy(dest, destFile, true);
            ////File.Delete(rutaArchivoResultado);
            //string sourceFile = System.IO.Path.Combine(dir, "SUR 4Ronda.pdf");
            //string destFile = System.IO.Path.Combine(dest, "SUR 4Ronda.pdf");

            //File.Move(sourceFile, destFile);
            //var str = "";
            //string dir = "D:\\PEED MALARIA CERTIFICADOS\\Resultados Anteriores PEEC MALARIA\\Internacionales\\SURINAM\\";
            //try
            //{
            //    foreach (string f in Directory.GetFiles(dir))
            //    {
            //        str = (Path.GetFileName(f)) + "\r\n";
            //        Console.WriteLine(dir + str);
            //    }

            //}
            //catch (System.Exception ex)
            //{
            //    Console.WriteLine(ex.Message);
            //}
            // Keep console window open in debug mode.
            Console.WriteLine("Press any key to exit.");
            Console.ReadKey();
        }
        void DirectorySearch(string dir)
        {
            var str = "";
            try
            {
                foreach (string f in Directory.GetFiles(dir))
                {
                    str = (Path.GetFileName(f)) + "\r\n";
                }
                Console.WriteLine("copiado: " + str);

            }
            catch (System.Exception ex)
            {
                Console.WriteLine(ex.Message);
            }
        }
    }
}

namespace NetLab.Helpers
{
    public static class Encriptacion
    {
        private static byte[] _key = { };
        private static byte[] _iV = { 0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF };
        private static string _encryptionKey = "!5623a#de";

        public static string Desencriptar(string input)
        {
            byte[] dec = Convert.FromBase64String(input);

            System.Text.Encoding enc = System.Text.Encoding.ASCII;
            string aux = enc.GetString(dec);
            input = aux;

            byte[] inputByteArray = new byte[input.Length];

            try
            {
                _key = System.Text.Encoding.UTF8.GetBytes(
                    _encryptionKey.Substring(0, 8));
                DESCryptoServiceProvider des = new DESCryptoServiceProvider();
                inputByteArray = Convert.FromBase64String(input);
                MemoryStream ms = new MemoryStream();
                CryptoStream cs = new CryptoStream(ms, des.CreateDecryptor(_key, _iV), CryptoStreamMode.Write);
                cs.Write(inputByteArray, 0, inputByteArray.Length);
                cs.FlushFinalBlock();
                Encoding encoding = Encoding.UTF8;
                return encoding.GetString(ms.ToArray());
            }
            catch
            {
                return string.Empty;
            }
        }

        public static string Encriptar(string input)
        {
            try
            {
                _key = System.Text.Encoding.UTF8.GetBytes(
                    _encryptionKey.Substring(0, 8));
                DESCryptoServiceProvider des = new DESCryptoServiceProvider();
                byte[] inputByteArray = Encoding.UTF8.GetBytes(input);
                MemoryStream ms = new MemoryStream();
                CryptoStream cs = new CryptoStream(
                    ms, des.CreateEncryptor(_key, _iV), CryptoStreamMode.Write);
                cs.Write(inputByteArray, 0, inputByteArray.Length);
                cs.FlushFinalBlock();
                return Convert.ToBase64String(System.Text.Encoding.ASCII.GetBytes(Convert.ToBase64String(ms.ToArray())));
            }
            catch
            {
                return string.Empty;
            }
        }
    }
}
