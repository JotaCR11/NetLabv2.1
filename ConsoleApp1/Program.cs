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
        }

        //static void Main(string[] args)
        //{
        //    SqlConnection conn1 = new SqlConnection("Data Source=S2K17STD01;Initial Catalog=NetlabDiarioCNSP;user=usernetlabv2; password=n3tlab2016*; Persist Security Info=false;MultipleActiveResultSets=True; Connect Timeout=9000");
        //    SqlConnection conn2 = new SqlConnection("Data Source=200.123.21.193;Initial Catalog=Netlab_Nuevo; user=userSisNetlab; password=$N3tlabv2$*; Persist Security Info=false;MultipleActiveResultSets=True; Connect Timeout=9000");
        //    SqlConnection conn3 = new SqlConnection("Data Source=200.123.21.198;Initial Catalog=Netlab_Consultas; user=userSisNetlab; password=$N3tlabv2$*; Persist Security Info=false;MultipleActiveResultSets=True; Connect Timeout=9000");
        //    string sql = "delete from TblPruebaRegistro";
        //    var netlab = new List<netlab>
        //    {
        //        new netlab{ version = 1, conexion = conn1, idEnfermedad = 13, stored = "pNLS_DescargaBasexEnfermedadNetlabv1" },
        //        new netlab{ version = 2, conexion = conn2, idEnfermedad = 1005683, stored = "pNLS_DescargaDatosArbovirosisArnold" }
        //    };
        //    SqlCommand cmd = new SqlCommand(sql, conn3);
        //    cmd.ExecuteNonQuery();

        //    for (int i = 0; i < netlab.Count; i++)
        //    {
        //        netlab[i].conexion.Open();
        //        conn3.Open();

        //        using (SqlCommand comando = new SqlCommand(netlab[i].stored, netlab[i].conexion))
        //        {
        //            comando.Parameters.Add(new SqlParameter("@idEnfermedad", System.Data.SqlDbType.Int)).Value = netlab[i].idEnfermedad;
        //            comando.Parameters.Add(new SqlParameter("@fechaInicio", System.Data.SqlDbType.Date)).Value = "18-04-2022";
        //            comando.Parameters.Add(new SqlParameter("@fechafin", System.Data.SqlDbType.Date)).Value = "19-04-2022";
        //            comando.CommandType = CommandType.StoredProcedure;
        //            try
        //            {
        //                var reader = comando.ExecuteReader();
        //                while (reader.Read())
        //                {
        //                    using (SqlCommand comando3 = new SqlCommand("usp_InsertTlbPruebaRegistro", conn3))
        //                    {
        //                        comando3.Parameters.AddWithValue("@FechaSolicitud", reader[0].ToString());
        //                        comando3.Parameters.AddWithValue("@codigoOrden", reader[1].ToString());
        //                        comando3.Parameters.AddWithValue("@codificacion", reader[2].ToString());
        //                        comando3.Parameters.AddWithValue("@codigolineal", reader[3].ToString());
        //                        comando3.Parameters.AddWithValue("@Oficio", reader[4].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSDepOrigen", reader[5].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSProvOrigen", reader[6].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSDistOrigen", reader[7].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSSubSector", reader[8].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSDisaOrigen", reader[9].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSRedOrigen", reader[10].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSMicroRedOrigen", reader[11].ToString());
        //                        comando3.Parameters.AddWithValue("@CodigoRenipressOrigen", reader[12].ToString());
        //                        comando3.Parameters.AddWithValue("@EstablecimientoOrigen", reader[13].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSDepDestino", reader[14].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSProvDestino", reader[15].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSDistDestino", reader[16].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSDisaDestino", reader[17].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSRedDestino", reader[18].ToString());
        //                        comando3.Parameters.AddWithValue("@EESSMicroRedDestino", reader[19].ToString());
        //                        comando3.Parameters.AddWithValue("@CodigoRenipressDestino", reader[20].ToString());
        //                        comando3.Parameters.AddWithValue("@EESS_LAB_Destino", reader[21].ToString());
        //                        comando3.Parameters.AddWithValue("@DocIdentidad", reader[22].ToString());
        //                        comando3.Parameters.AddWithValue("@DepartamentoPacienteReniec", reader[23].ToString());
        //                        comando3.Parameters.AddWithValue("@ProvinciaPacienteReniec", reader[24].ToString());
        //                        comando3.Parameters.AddWithValue("@DistritoPacienteReniec", reader[25].ToString());
        //                        comando3.Parameters.AddWithValue("@DepartamentoPacienteActual", reader[26].ToString());
        //                        comando3.Parameters.AddWithValue("@ProvinciaPacienteActual", reader[27].ToString());
        //                        comando3.Parameters.AddWithValue("@DistritoPacienteActual", reader[28].ToString());
        //                        comando3.Parameters.AddWithValue("@DireccionReniec", reader[29].ToString());
        //                        comando3.Parameters.AddWithValue("@DireccionActual", reader[30].ToString());
        //                        comando3.Parameters.AddWithValue("@fechaNacimiento", reader[31].ToString());
        //                        comando3.Parameters.AddWithValue("@idPaciente", reader[32].ToString());
        //                        comando3.Parameters.AddWithValue("@nombrePaciente", reader[33].ToString());
        //                        comando3.Parameters.AddWithValue("@ocupacion", reader[34].ToString());
        //                        comando3.Parameters.AddWithValue("@edad", reader[35].ToString());
        //                        comando3.Parameters.AddWithValue("@SexoPaciente", reader[36].ToString());
        //                        comando3.Parameters.AddWithValue("@TipoMuestra", reader[37].ToString());
        //                        comando3.Parameters.AddWithValue("@Enfermedad", reader[38].ToString());
        //                        comando3.Parameters.AddWithValue("@nombreExamen", reader[39].ToString());
        //                        comando3.Parameters.AddWithValue("@Componente", reader[40].ToString());
        //                        comando3.Parameters.AddWithValue("@FechaRegistro", reader[41].ToString());
        //                        comando3.Parameters.AddWithValue("@FechaHoraColeccion", reader[42].ToString());
        //                        comando3.Parameters.AddWithValue("@FechaRecepcionROM", reader[43].ToString());
        //                        comando3.Parameters.AddWithValue("@FechaHoraRecepcionLAB", reader[44].ToString());
        //                        comando3.Parameters.AddWithValue("@FechaHoraValidado", reader[45].ToString());
        //                        comando3.Parameters.AddWithValue("@MuestraConforme", reader[46].ToString());
        //                        comando3.Parameters.AddWithValue("@CriteriosRechazo", reader[47].ToString());
        //                        comando3.Parameters.AddWithValue("@convResultado", reader[48].ToString());
        //                        comando3.Parameters.AddWithValue("@EstatusResultado", reader[49].ToString());
        //                        if (netlab[i].version == 1)
        //                        {
        //                            comando3.Parameters.AddWithValue("@AislamientoTipificacionViral", reader[50].ToString());
        //                            comando3.Parameters.AddWithValue("@DiagnosticoMolecular", reader[51].ToString());
        //                            comando3.Parameters.AddWithValue("@ElisaIgm", reader[52].ToString());
        //                            comando3.Parameters.AddWithValue("@ElisaCapturaIga", reader[53].ToString());
        //                            comando3.Parameters.AddWithValue("@ElisaCapturaIgg", reader[54].ToString());
        //                            comando3.Parameters.AddWithValue("@ElisaNS1", reader[55].ToString());
        //                            comando3.Parameters.AddWithValue("@FechaResultado", reader[56].ToString());
        //                            comando3.Parameters.AddWithValue("@InmunocromatograficaIgG", reader[57].ToString());
        //                            comando3.Parameters.AddWithValue("@InmunocromatograficaIgM", reader[58].ToString());
        //                            comando3.Parameters.AddWithValue("@InmunocromatograficaNS1", reader[59].ToString());
        //                            comando3.Parameters.AddWithValue("@Observaciones", reader[60].ToString());
        //                            comando3.Parameters.AddWithValue("@RTPCRentiemporeal", reader[61].ToString());
        //                        }
        //                        else
        //                        {
        //                            comando3.Parameters.AddWithValue("@Dengue", reader[50].ToString());
        //                            comando3.Parameters.AddWithValue("@Chikungunya", reader[51].ToString());
        //                            comando3.Parameters.AddWithValue("@Zika", reader[52].ToString());
        //                            comando3.Parameters.AddWithValue("@Serotipo", reader[53].ToString());
        //                        }
        //                        comando3.CommandType = CommandType.StoredProcedure;
        //                        comando3.ExecuteNonQuery();
        //                    }
        //                }
        //                reader.Close();
        //            }
        //            catch (SqlException ex)
        //            {
        //                throw ex;
        //            }
        //        }
        //        netlab[i].conexion.Close();
        //        conn3.Close();
        //    } 
        //}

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
            var archivos = info.GetFiles().Where(x => x.CreationTime >= fechainicio && x.CreationTime <= fechafin).OrderBy(x => x.CreationTime);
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
