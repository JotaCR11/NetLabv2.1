using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace FichasNetLab
{
    class Program
    {
        static void Main(string[] args)
        {
            string fileNameExtemsion = ".txt";
            //string sourcePath = @"\\10.120.12.60\reposit$\";
            string sourcePath = @"D:\Quimio\";
            string sourcePathLog = @"D:\Quimio\log\";
            string targetPath = @"D:\fichas";
            string[] Files = { "06733AAIDH" };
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
            foreach (string f in Directory.GetFiles(sourcePath))
            {
                var str = (Path.GetFileName(f));
                //Directory.CreateDirectory(sourcePathLog);
                if (!Directory.Exists(sourcePathLog))
                {
                    Directory.CreateDirectory(sourcePathLog);
                }
                string filepath = sourcePathLog + "ServiceLog_" + DateTime.Now.Date.ToShortDateString().Replace('/', '_') + ".txt";
                if (!File.Exists(filepath))
                {
                    // Create a file to write to.   
                    using (StreamWriter sw = File.CreateText(filepath))
                    {
                        sw.WriteLine(str);
                    }
                }
                else
                {
                    using (StreamWriter sw = File.AppendText(filepath))
                    {
                        sw.WriteLine(str);
                    }
                }
                Console.WriteLine(str);
            }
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

            ////File.Move(sourceFile, destFile);

            //if (Directory.Exists(dest))
            //{
            //    if (File.Exists(destFile))
            //    {
            //        //File.Move(sourceFile, Path.Combine(destFile, "SUR 4Ronda.pdf"));
            //        File.Move(sourceFile, destFile);
            //    }
            //}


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
