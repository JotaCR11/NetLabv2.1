using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataLayer.Encuesta
{
    public class EncuestaDal : DaoBase
    {
        public EncuestaDal(IDalSettings settings) : base(settings)
        {
        }
        public EncuestaDal() : this(new NetlabSettings())
        {
        }

        public List<EvaluacionCategoriaPregunta> GetListaCategoriaPregunta()
        {
            var objCommand = GetSqlCommand("pNLS_ListaCategoriaPreguntas");
            return Execute(objCommand).AsEnumerable().Select(row => new EvaluacionCategoriaPregunta()
            {
                IdCategoria = Converter.GetInt(row, "IdCategoria"),
                NombreCategoria = Converter.GetString(row, "NombreCategoria"),
                IdSubCategoria = Converter.GetInt(row, "IdSubCategoria"),
                NombreSubCategoria = Converter.GetString(row, "NombreSubCategoria"),
                IdPregunta = Converter.GetInt(row, "IdPregunta"),
                ItemPregunta = Converter.GetInt(row, "ItemPregunta"),
                NombrePregunta = Converter.GetString(row, "NombrePregunta"),
                NumeralNTP = Converter.GetString(row, "NumeralNTP")
            }).ToList();
        }

        public List<Laboratorio> GetListaLaboratorioReferencial()
        {
            var objCommand = GetSqlCommand("pNLS_ListaLaboratorioReferencial");
            return Execute(objCommand).AsEnumerable().Select(row => new Laboratorio()
            {
                IdLaboratorio = Converter.GetInt(row, "idEstablecimiento"),
                CodigoUnico = Converter.GetString(row, "codigoUnico"),
                Nombre = Converter.GetString(row, "establecimiento"),
                nombreDisa = Converter.GetString(row, "nombreDISA")
            }).ToList();
        }
    }
}