using System;
using System.Data.SqlClient;
using Microsoft.Office.Interop.Excel;

namespace ConsoleApp2
{
    class Program
    {
        static void Main(string[] args)
        {
            //Create COM Objects.
            Application excelApp = new Application();

            if (excelApp == null)
            {
                Console.WriteLine("Excel is not installed!!");
                return;
            }

            Workbook excelBook = excelApp.Workbooks.Open(@"D:\Producto Care - Luis Bustamante\CV Hepatitis.xlsx");
            _Worksheet excelSheet = excelBook.Sheets[1];
            Range excelRange = excelSheet.UsedRange;

            int rows = excelRange.Rows.Count;
            int cols = excelRange.Columns.Count;
            string conn = "Data Source=10.120.12.20;Initial Catalog=NETLAB_NUEVO; user=userSisNetlab; password=$N3tlabv2$*; Persist Security Info=false;MultipleActiveResultSets=True; Connect Timeout=9000";
            string insert = "cargaHptt";
            SqlConnection connection = new SqlConnection(conn);
            connection.Open();

            for (int i = 8592; i <= rows; i++)
            {
            //    Console.Write(excelRange.Cells[i].Value2.ToString() + "\t");

            //    Console.Write(excelRange.Cells[i, 1].Value2.ToString() + "\t");

                SqlCommand cmd2 = new SqlCommand();
                cmd2.CommandText = insert;
                cmd2.CommandType = System.Data.CommandType.StoredProcedure;
                cmd2.Connection = connection;
                //create new line
                cmd2.Parameters.AddWithValue("@CodigoRenipress", excelRange.Cells[i, 1].Value2.ToString());
                if (excelRange.Cells[i, 2] != null && excelRange.Cells[i, 2].Value2 != null)
                {
                    cmd2.Parameters.AddWithValue("@Oficio", string.IsNullOrWhiteSpace(excelRange.Cells[i, 2].Value2.ToString()) ? "" : excelRange.Cells[i, 2].Value2.ToString());
                }
                else
                {
                    cmd2.Parameters.AddWithValue("@Oficio", "");
                }
                
                cmd2.Parameters.AddWithValue("@Paciente", string.IsNullOrWhiteSpace(excelRange.Cells[i, 3].Value2) ? "" : excelRange.Cells[i, 3].Value2.ToString());
                cmd2.Parameters.AddWithValue("@DNI", string.IsNullOrWhiteSpace(excelRange.Cells[i, 4].Value2) ? "" : excelRange.Cells[i, 4].Value2.ToString());
                cmd2.Parameters.AddWithValue("@Fec_Nacimiento", string.IsNullOrWhiteSpace(excelRange.Cells[i, 5].Value2) ? "" : excelRange.Cells[i, 5].Value2.ToString());
                cmd2.Parameters.AddWithValue("@DistritoPaciente", string.IsNullOrWhiteSpace(excelRange.Cells[i, 6].Value2) ? "" : excelRange.Cells[i, 6].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ProvinciaPaciente", string.IsNullOrWhiteSpace(excelRange.Cells[i, 7].Value2) ? "" : excelRange.Cells[i, 7].Value2.ToString());
                cmd2.Parameters.AddWithValue("@DepartamentoPaciente", string.IsNullOrWhiteSpace(excelRange.Cells[i, 8].Value2) ? "" : excelRange.Cells[i, 8].Value2.ToString());
                cmd2.Parameters.AddWithValue("@Medico", string.IsNullOrWhiteSpace(excelRange.Cells[i, 9].Value2) ? "" : excelRange.Cells[i, 9].Value2.ToString());
                cmd2.Parameters.AddWithValue("@codigo_Muestra", string.IsNullOrWhiteSpace(excelRange.Cells[i, 10].Value2) ? "" : excelRange.Cells[i, 10].Value2.ToString());
                cmd2.Parameters.AddWithValue("@FechaMuestra", string.IsNullOrWhiteSpace(excelRange.Cells[i, 11].Value2) ? "" : excelRange.Cells[i, 11].Value2.ToString());
                cmd2.Parameters.AddWithValue("@FechaLabRegional", string.IsNullOrWhiteSpace(excelRange.Cells[i, 12].Value2) ? "" : excelRange.Cells[i, 12].Value2.ToString());
                cmd2.Parameters.AddWithValue("@FechaRecepcionIns", string.IsNullOrWhiteSpace(excelRange.Cells[i, 13].Value2) ? "" : excelRange.Cells[i, 13].Value2.ToString());
                cmd2.Parameters.AddWithValue("@Enfermedad", string.IsNullOrWhiteSpace(excelRange.Cells[i, 14].Value2) ? "" : excelRange.Cells[i, 14].Value2.ToString());
                cmd2.Parameters.AddWithValue("@cCodPrueba", "");
                cmd2.Parameters.AddWithValue("@sNombrePrueba", string.IsNullOrWhiteSpace(excelRange.Cells[i, 16].Value2) ? "" : excelRange.Cells[i, 16].Value2.ToString());
                cmd2.Parameters.AddWithValue("@cCodResultado", string.IsNullOrWhiteSpace(excelRange.Cells[i, 17].Value2.ToString()) ? "" : excelRange.Cells[i, 17].Value2.ToString());
                cmd2.Parameters.AddWithValue("@sNombreEnfermedad", string.IsNullOrWhiteSpace(excelRange.Cells[i, 18].Value2) ? "" : excelRange.Cells[i, 18].Value2.ToString());
                cmd2.Parameters.AddWithValue("@dFechaHoraRegistro", string.IsNullOrWhiteSpace(excelRange.Cells[i, 19].Value2) ? "" : excelRange.Cells[i, 19].Value2.ToString());
                cmd2.Parameters.AddWithValue("@iDiasUtilesEmitirResultado", string.IsNullOrWhiteSpace(excelRange.Cells[i, 20].Value2.ToString()) ? "" : excelRange.Cells[i, 20].Value2.ToString());
                cmd2.Parameters.AddWithValue("@dtFechaRecepcionLaboratorio", string.IsNullOrWhiteSpace(excelRange.Cells[i, 21].Value2) ? "" : excelRange.Cells[i, 21].Value2.ToString());
                cmd2.Parameters.AddWithValue("@cSexo", string.IsNullOrWhiteSpace(excelRange.Cells[i, 22].Value2) ? "" : excelRange.Cells[i, 22].Value2.ToString());
                cmd2.Parameters.AddWithValue("@Tipo_Muestra", string.IsNullOrWhiteSpace(excelRange.Cells[i, 23].Value2) ? "" : excelRange.Cells[i, 23].Value2.ToString());
                cmd2.Parameters.AddWithValue("@sGestante", string.IsNullOrWhiteSpace(excelRange.Cells[i, 24].Value2) ? "" : excelRange.Cells[i, 24].Value2.ToString());
                cmd2.Parameters.AddWithValue("@FechaIngresoMuestra", string.IsNullOrWhiteSpace(excelRange.Cells[i, 25].Value2) ? "" : excelRange.Cells[i, 25].Value2.ToString());
                cmd2.Parameters.AddWithValue("@FechaIngresoPrueba", string.IsNullOrWhiteSpace(excelRange.Cells[i, 26].Value2) ? "" : excelRange.Cells[i, 26].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_IgG_Delta", string.IsNullOrWhiteSpace(excelRange.Cells[i, 27].Value2) ? "" : excelRange.Cells[i, 27].Value2.ToString());
                cmd2.Parameters.AddWithValue("@Anti_IgM_Delta", string.IsNullOrWhiteSpace(excelRange.Cells[i, 28].Value2) ? "" : excelRange.Cells[i, 28].Value2.ToString());
                if (excelRange.Cells[i, 29] != null && excelRange.Cells[i, 29].Value2 != null)
                {
                    var d = excelRange.Cells[i, 29].Value2;
                    cmd2.Parameters.AddWithValue("@Carga_Viral_HVC", Convert.ToString(d));
                }
                else
                {
                    cmd2.Parameters.AddWithValue("@Carga_Viral_HVC", "");
                }
                
                if (excelRange.Cells[i, 30] != null && excelRange.Cells[i, 30].Value2 != null)
                {
                    cmd2.Parameters.AddWithValue("@Dilucion", string.IsNullOrWhiteSpace(excelRange.Cells[i, 30].Value2.ToString()) ? "" : excelRange.Cells[i, 30].Value2.ToString());
                }
                else
                {
                    cmd2.Parameters.AddWithValue("@Dilucion", "");
                }
                    
                cmd2.Parameters.AddWithValue("@DNA", string.IsNullOrWhiteSpace(excelRange.Cells[i, 31].Value2) ? "" : excelRange.Cells[i, 31].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HCV", string.IsNullOrWhiteSpace(excelRange.Cells[i, 32].Value2) ? "" : excelRange.Cells[i, 32].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_ANTI_HAV_IGG", string.IsNullOrWhiteSpace(excelRange.Cells[i, 33].Value2) ? "" : excelRange.Cells[i, 33].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HAV_IgM", string.IsNullOrWhiteSpace(excelRange.Cells[i, 34].Value2) ? "" : excelRange.Cells[i, 34].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HBc_IgM", string.IsNullOrWhiteSpace(excelRange.Cells[i, 35].Value2) ? "" : excelRange.Cells[i, 35].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_ANTI_HBC_TOTAL_CONTROL_CALIDAD", string.IsNullOrWhiteSpace(excelRange.Cells[i, 36].Value2) ? "" : excelRange.Cells[i, 36].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HBc_Total", string.IsNullOrWhiteSpace(excelRange.Cells[i, 37].Value) ? "" : excelRange.Cells[i, 37].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HBe", string.IsNullOrWhiteSpace(excelRange.Cells[i, 38].Value2) ? "" : excelRange.Cells[i, 38].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HBs", string.IsNullOrWhiteSpace(excelRange.Cells[i, 39].Value2) ? "" : excelRange.Cells[i, 39].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HDV", string.IsNullOrWhiteSpace(excelRange.Cells[i, 40].Value2) ? "" : excelRange.Cells[i, 40].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_ANTI_HEV_IGG", string.IsNullOrWhiteSpace(excelRange.Cells[i, 41].Value2) ? "" : excelRange.Cells[i, 41].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_ANTI_HEV_IgM", string.IsNullOrWhiteSpace(excelRange.Cells[i, 42].Value2) ? "" : excelRange.Cells[i, 42].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_Anti_HEV", string.IsNullOrWhiteSpace(excelRange.Cells[i, 43].Value2) ? "" : excelRange.Cells[i, 43].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_HBeAg", string.IsNullOrWhiteSpace(excelRange.Cells[i, 44].Value2) ? "" : excelRange.Cells[i, 44].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_HBSAG_CONTROL_CALIDAD", string.IsNullOrWhiteSpace(excelRange.Cells[i, 45].Value2) ? "" : excelRange.Cells[i, 45].Value2.ToString());
                cmd2.Parameters.AddWithValue("@ELISA_HBsAg", string.IsNullOrWhiteSpace(excelRange.Cells[i, 46].Value2) ? "" : excelRange.Cells[i, 46].Value2.ToString());
                cmd2.Parameters.AddWithValue("@FechaResultado", string.IsNullOrWhiteSpace(excelRange.Cells[i, 47].Value2) ? "" : excelRange.Cells[i, 47].Value2.ToString());
                cmd2.Parameters.AddWithValue("@Genotipo_del_VHB", string.IsNullOrWhiteSpace(excelRange.Cells[i, 48].Value2) ? "" : excelRange.Cells[i, 48].Value2.ToString());
                cmd2.Parameters.AddWithValue("@LIA_prueba_confirmatoria_HCV", string.IsNullOrWhiteSpace(excelRange.Cells[i, 49].Value2) ? "" : excelRange.Cells[i, 49].Value2.ToString());
                cmd2.Parameters.AddWithValue("@PCR_HVC", string.IsNullOrWhiteSpace(excelRange.Cells[i, 50].Value2) ? "" : excelRange.Cells[i, 50].Value2.ToString());
                cmd2.Parameters.AddWithValue("@Prueba_Rapida_HBsAg", string.IsNullOrWhiteSpace(excelRange.Cells[i, 51].Value2) ? "" : excelRange.Cells[i, 51].Value2.ToString());
                if (excelRange.Cells[i, 52] != null && excelRange.Cells[i, 52].Value2 != null)
                {
                    cmd2.Parameters.AddWithValue("@Quimioluminiscencia_para_anti_core_total", string.IsNullOrWhiteSpace(excelRange.Cells[i, 52].Value2) ? "" : excelRange.Cells[i, 52].Value2.ToString());
                }
                else
                {
                    cmd2.Parameters.AddWithValue("@Quimioluminiscencia_para_anti_core_total", string.IsNullOrWhiteSpace(excelRange.Cells[i, 52].Value2) ? "" : excelRange.Cells[i, 52].Value2.ToString());
                }
                
                if (excelRange.Cells[i, 53] != null && excelRange.Cells[i, 53].Value2 != null)
                {
                    cmd2.Parameters.AddWithValue("@Quimioluminiscencia_para_HBsAg", string.IsNullOrWhiteSpace(excelRange.Cells[i, 53].Value2) ? "" : excelRange.Cells[i, 53].Value2.ToString());
                }
                else
                {
                    cmd2.Parameters.AddWithValue("@Quimioluminiscencia_para_HBsAg", "");
                }
                    
                if (excelRange.Cells[i, 54] != null && excelRange.Cells[i, 54].Value2 != null)
                {
                    cmd2.Parameters.AddWithValue("@Unidades_Internacionales", string.IsNullOrWhiteSpace(excelRange.Cells[i, 54].Value2.ToString()) ? "" : excelRange.Cells[i, 54].Value2.ToString());
                }
                else
                {
                    cmd2.Parameters.AddWithValue("@Unidades_Internacionales", "");
                }
                

                cmd2.ExecuteNonQuery();
                Console.WriteLine("i: " + i);
            }
            //after reading, relaase the excel project
            excelApp.Quit();
            System.Runtime.InteropServices.Marshal.ReleaseComObject(excelApp);
            Console.ReadLine();
        }
        void Calculo()
        {
            decimal datos_m = 0;
            int[] lDato = { 42, 28, 35, 30, 28, 26, 30, 32, 34, 39 };
            //calcular media
            for (int i = 0; i < lDato.Length; ++i)
            {
                datos_m += lDato[i];
            }
            decimal tamano_muestra = lDato.Length;
            decimal media = datos_m / tamano_muestra;
            //calcular varianza
            double datos_v = 0;
            for (int i = 0; i < lDato.Length; ++i)
            {
                //conversion explicita a double para emplear el metodo pow
                datos_v += Math.Pow((Convert.ToDouble(lDato[i]) - Convert.ToDouble(media)), 2); ;
            }
            var total_varianza = datos_v / (lDato.Length - 1);
            decimal des = (decimal)Math.Sqrt(total_varianza);
            var f = des / media;
            Console.WriteLine("total: " + tamano_muestra);
            Console.WriteLine("promedio: " + media);
            Console.WriteLine("Desviacion estandar:: " + Math.Sqrt(total_varianza));
            Console.WriteLine("Coeficiente: " + f * 100);
            Console.ReadKey();
            //MessageBox.Show("Desviacion estandar: " + Math.Sqrt(total_varianza));
        }
    }
}
