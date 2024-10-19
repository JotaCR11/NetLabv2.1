using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using NPoco;
using System.IO;
using static Core.Comun.Enums;
using static Core.Modelo.PEED;

using Core.Dominio.Interfaces;
using Core.Modelo;
using Core.Persistencia;

namespace Core.Dominio.Repositorios
{
    public class RepositorioRom : IRepositorioRecepcionRom
    {
        private readonly IDatabase _db; 

        // Constructor para la inyección de dependencia de la base de datos
        public RepositorioRom(IDatabase db)
        {
            _db = db;
        }
        public void EliminarRecepcion(int idRecepcionRom)
        {
            var sql = "DELETE FROM RecepcionRomIns WHERE idRecepcionRomIns = @0";
            _db.Execute(sql, idRecepcionRom);
        }

        public List<RecepcionRom> ObtenerRecepcionRom()
        {
            var sql = "SELECT * FROM RecepcionRomIns";
            return _db.Fetch<RecepcionRom>(sql);
        }

        public void ModificarRecepcion(RecepcionRom entity)
        {
            _db.Update(entity);
        }

        public RecepcionRom ObtenerRecepcionRomporCodigo(int idRecepcionRom)
        {
            var sql = "SELECT * FROM RecepcionRomIns WHERE idRecepcionRomIns = @0";
            return _db.SingleOrDefault<RecepcionRom>(sql, idRecepcionRom);
        }

        public void RegistrarRecepcion(RecepcionRom entity)
        {
            _db.Insert(entity);
        }
    }
}
