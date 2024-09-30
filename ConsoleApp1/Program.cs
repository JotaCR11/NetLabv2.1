using LINQtoCSV;
using NetLab.Helpers;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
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

        class netlab
        {
            public int version { get; set; }
            public SqlConnection conexion { get; set; }
            public int idEnfermedad { get; set; }
            public string stored { get; set; }
            public string select { get; set; }
            public string insert { get; set; }
        }

        //static void Main(string[] args)
        //{
        //    string conn2 = "Data Source=10.120.12.72;Initial Catalog=MINSA_VIH; user=UsrMinsaSis01; password=$Minsa*2022*vPbA$*; Persist Security Info=false;MultipleActiveResultSets=True; Connect Timeout=9000";
        //    string conn3 = "Data Source=10.120.12.20;Initial Catalog=Netlab_Nuevo; user=userSisNetlab; password=$N3tlabv2$*; Persist Security Info=false;MultipleActiveResultSets=True; Connect Timeout=9000";
        //    string select = "select codigoUnico, nombre, ubigeo, i.nombreInstitucion,d.nombreDISA,r.nombreRed,mr.nombreMicroRed from Establecimiento w inner join Institucion i (nolock) on w.codigoInstitucion = i.codigoInstitucion inner join Disa d (nolock) on w.idDISA = d.idDISA    inner join Red r (nolock) on w.idRed = r.idred and w.iddisa = r.idDISA inner join MicroRed mr (nolock) on w.idMicroRed = mr.idMicroRed and w.iddisa = mr.idDISA and w.idRed = mr.idred where w.estado  = 1 and w.codigounico in('LABDIAND','LDIRISLS','LRCUNMSM','LRRPIURA','LRSPCUSC','LRTBCDLN','LRSPAPUR','POCOCRMC','POLRETAB')";
        //    string insert = "Insert into EstablecimientoINS (codigoUnico,nombre,ubigeo,nombreInstitucion,nombreDISA,nombreRed,nombreMicroRed) values (@codigoUnico,@nombre,@ubigeo,@nombreInstitucion,@nombreDISA,@nombreRed,@nombreMicroRed)";
        //    //
        //    //
        //    using (SqlConnection connection = new SqlConnection(conn3))
        //    {
        //        SqlCommand cmd = new SqlCommand();
        //        cmd.CommandText = select;
        //        cmd.Connection = connection;
        //        connection.Open();

        //        SqlDataReader sdr = cmd.ExecuteReader();
        //        while (sdr.Read())
        //        {
        //            using (SqlConnection connection2 = new SqlConnection(conn2))
        //            {
        //                connection2.Open();
        //                SqlCommand cmd2 = new SqlCommand();
        //                cmd2.CommandText = insert;
        //                cmd2.Connection = connection2;
        //                cmd2.Parameters.AddWithValue("@codigoUnico", sdr["codigoUnico"]);
        //                cmd2.Parameters.AddWithValue("@nombre", sdr["nombre"]);
        //                cmd2.Parameters.AddWithValue("@ubigeo", sdr["ubigeo"]);
        //                cmd2.Parameters.AddWithValue("@nombreInstitucion", sdr["nombreInstitucion"]);
        //                cmd2.Parameters.AddWithValue("@nombreDISA", sdr["nombreDISA"]);
        //                cmd2.Parameters.AddWithValue("@nombreRed", sdr["nombreRed"]);
        //                cmd2.Parameters.AddWithValue("@nombreMicroRed", sdr["nombreMicroRed"]);
        //                cmd2.ExecuteNonQuery();
        //            }
        //            Console.WriteLine("codigoUnico: " + sdr["codigoUnico"]);
        //        }

        //    }



        //}
        public static string GenerateJwtKey()
        {
            using (var rng = new RNGCryptoServiceProvider())
            {
                var keyBytes = new byte[32]; // 256-bit key
                rng.GetBytes(keyBytes);
                return Convert.ToBase64String(keyBytes);
            }
        }
        static void Main(string[] args)
        {
            //var key = GenerateJwtKey();
            //Console.WriteLine(key);
          
            //bool Exists = false;

            //int[] ints = { -9, 14, 37, 102 };
            //int k = 0;


            //for (int i = 0; i < ints.Length; i++)
            //{
            //    if (ints[i] == k)
            //    {
            //        Exists = true;
            //    }
            //}



            //var newguid = Guid.NewGuid();
            //var guidencriptado = Encriptacion.Encriptar(newguid.ToString());
            //string url = @"https://verificacion.netlabv2.ins.gob.pe/verifica/" + HttpUtility.UrlEncode(Encriptacion.Encriptar(newguid.ToString()));

            //string guidencrypt = Encriptacion.Desencriptar(guidencriptado);
            //var testr = Guid.Parse(guidencrypt);
            string fileNameExtemsion = ".PDF";
            //string sourcePath = @"\\10.120.12.60\Reposit202402$\";
            string targetPath = @"D:\fichas";
            string[] Files = { "07633ACSDV","06211AAWHB","05791AATGT","19049ABNOE","05946AGCIC","07632ABCAJ","06178AAEED","29540AADYB","05962AAPSY","10599AIYZV","29540AADYD",
"18306AAORO","07634ABVCO","07634ABVDP","29540AADYF","29540AADYH","07632ABCGP","06207ABTRO","03358ACBZB","03358ACBZC","29540AAEHZ","10870AAIWJ","08265ABAPA","29540AAEID","00753ABBBK","08502ABJIK","17772AAFFC","06132ABBUP"};

            
            int añoInicio = 2019;
            // Obtener el año actual
            int añoActual = DateTime.Now.Year;

            // Generar la lista de años usando LINQ
            List<int> listaAnios = Enumerable.Range(añoInicio, añoActual - añoInicio + 1).ToList();
            string ruta = "";
            List<string> lstrutas = new List<string>();
            lstrutas.Add(@"\\10.120.12.60\reposit$\");
            foreach (int anio in listaAnios)
            {
                for (int i = 1; i <= 12; i++)
                {
                    ruta = @"\\10.120.12.60\Reposit" + anio.ToString() + ((i <= 10) ? i.ToString("D2") : i.ToString()) + "\\";
                    lstrutas.Add(ruta);
                }
            }
            foreach (var item in Files)
            {
                foreach (string str in lstrutas)
                {
                    string sourceFile = Path.Combine(str, item + fileNameExtemsion);
                    if (File.Exists(sourceFile))
                    {
                        string destFile = Path.Combine(targetPath, item + fileNameExtemsion);

                        FileInfo fi = new FileInfo(sourceFile);
                        fi.CopyTo(destFile, true);
                        Console.WriteLine("copiado: " + destFile);
                    }
                    else
                    {
                        Console.WriteLine(str);
                        Console.WriteLine("Source path does not exist!");
                    }
                }
            }
                
            //DateTime fechainicio = new DateTime(2022, 01, 21);
            //DateTime fechafin = DateTime.Today;
            //DirectoryInfo info = new DirectoryInfo(sourcePath);
            //var cantidad = info.GetFiles().Length;
            //var archivos = info.GetFiles().Where(x => x.CreationTime >= fechainicio && x.CreationTime <= fechafin).OrderBy(x => x.CreationTime);
            //FileInfo[] files = info.GetFiles().OrderBy(p => p.CreationTime).ToArray();

            //List<csvoutput> resultado = new List<csvoutput>();
            //foreach (FileInfo file in archivos)
            //{
            //    resultado.Add(new csvoutput { Nombre = file.Name, Fecha = file.CreationTime });
            //}

            //CsvContext cc = new CsvContext();

            //CsvFileDescription fileDescription_namesNl2 = new CsvFileDescription
            //{
            //    SeparatorChar = ',',
            //    FirstLineHasColumnNames = true,
            //    EnforceCsvColumnAttribute = false,
            //    TextEncoding = Encoding.Unicode
            //};

            ////List<MemberDM> errorList = result.GetErrorList();
            //string csPathout = System.IO.Path.ChangeExtension("arjoan", "csv");

            //cc.Write<csvoutput>(
            //        resultado,
            //        csPathout,
            //        fileDescription_namesNl2);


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
        //void DirectorySearch(string dir)
        //{
        //    var str = "";
        //    try
        //    {
        //        foreach (string f in Directory.GetFiles(dir))
        //        {
        //            str = (Path.GetFileName(f)) + "\r\n";
        //        }
        //        Console.WriteLine("copiado: " + str);

        //    }
        //    catch (System.Exception ex)
        //    {
        //        Console.WriteLine(ex.Message);
        //    }
        //}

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
