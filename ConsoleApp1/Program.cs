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
            string fileNameExtemsion = ".PDF";
            string sourcePath = @"\\10.120.12.60\reposit$";
            string targetPath = @"D:\fichas";
            string[] Files =
            {
"ISLCEAAYZB","ISLCEAAYZC","ISLCEAAYZD","ISLCEAAZBN","ISLCEAAZBO","ISLCEAAZBP","ISLCEAAZBQ","ISLCEAAZCZ",
"ISLCEAAZDA","ISLCEAAZBR","ISLCEAAZBS","ISLCEAAZBT","ISLCEAAZBU","ISLCEAAZBV","ISLCEAAZDB","ISLCEAAZBW",
"ISLCEAAZDC","ISLCEAAZBX","ISLCEAAZBY","ISLCEAAZDD","ISLCEAAZDE","ISLCEAAZBZ","ISLCEAAZDF","ISLCEAAZCA",
"ISLCEAAZDG","ISLCEAAZDH","ISLCEAAZCB","ISLCEAAZDI","ISLCEAAZCC","ISLCEAAZDJ","ISLCEAAZCD","ISLCEAAZDK",
"ISLCEAAZDL","ISLCEAAZCF","ISLCEAAZDM","ISLCEAAZDN","ISLCEAAZCG","ISLCEAAZCH","ISLCEAAZDO","ISLCEAAZCI",
"ISLCEAAZDP","ISLCEAAZCJ","ISLCEAAZDQ","ISLCEAAZCK","ISLCEAAZDR","ISLCEAAZCL","ISLCEAAZDS","ISLCEAAZCM",
"ISLCEAAZCN","ISLCEAAZCO","ISLCEAAZDT","ISLCEAAZCP","ISLCEAAZCQ","ISLCEAAZDU","ISLCEAAZDV","ISLCEAAZCR",
"ISLCEAAZDW","ISLCEAAZCS","ISLCEAAZDX","ISLCEAAZCT","ISLCEAAZDY","ISLCEAAZCU","ISLCEAAZDZ","ISLCEAAZEA",
"ISLCEAAZEB","ISLCEAAZEC","ISLCEAAZED","ISLCEAAZCV","ISLCEAAZEE","ISLCEAAZCW","ISLCEAAZCX","ISLCEAAZEF",
"ISLCEAAZEG","ISLCEAAZCY","ISLCEAAZEH","ISLCEAAZEI","ISLCEAAZEJ","ISLCEAAZEK","ISLCEAAZCE"

            };
            foreach (var item in Files)
            {
                string sourceFile = Path.Combine(sourcePath, item + fileNameExtemsion);
                if (File.Exists(sourceFile))
                {
                    string destFile = Path.Combine(targetPath, item + fileNameExtemsion);

                    FileInfo fi = new FileInfo(sourceFile);
                    fi.CopyTo(destFile, true); 
                    Console.WriteLine("copiado: " + destFile);
                }
                else
                {
                    Console.WriteLine("Source path does not exist!");
                }
            }


            // Keep console window open in debug mode.
            Console.WriteLine("Press any key to exit.");
            Console.ReadKey();
        }
    }
}
