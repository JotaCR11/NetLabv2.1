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
            string sourcePath = @"\\10.120.12.60\reposit$\";
            string targetPath = @"D:\fichas";
            string[] Files =
            {
                "27295AKGAR","08152BANSL","ISLCEAEJTR","ISLCEAEJVY","29802AACLS","ISLCEAEOCI","08152BAFQK","08152BATTY","08152BAKMQ","24367AXRRG","19167AEWKM","08152BASJO",
"24367AXSAK","24367AXSAI","08152BAHVO","08152BAOOC","08152BAFXN","08152BAFXI","23904ACPEO","19167AEWEB","19167AEVFI","27295AKEHT","27295AKHGO","27295AKGME","27295AKGNF","27295AKFJW","27295AKHJS","27295AKHJT",
"27295AKJCE","27295AKGPS","27295AKHAI","27295AKHDZ","27295AKHDF","27295AKHRB","27295AKISF","27295AKKIS","27295AKIDA","27295AKFLI","24367AXSAN","08152BAFZO","19167AEWEC","27295AKICV","26409AFEMG","26409AFEPW","26409AFEWO",
"26409AFEWR","26409AFDBE"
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
