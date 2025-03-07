using System;
using System.Collections.Generic;
using NPoco;

using Core.Dominio.Interfaces;
using Core.Modelo;
using Core.Persistencia;

//using Core.Modelo.RecpecionRomDto;
using static Core.Modelo.VMRecpecionRom;

namespace Core.Dominio.Repositorios
{
    public class RepositorioRom : IRepositorioRecepcionRom
    {
        public void EliminarRecepcion(int idRecepcionRom)
        {
            using (IDatabase db = DBContext.GetInstance())
            {
                var sql = "DELETE FROM RecepcionRomIns WHERE idRecepcionRomIns = @0";
                db.Execute(sql, idRecepcionRom);
            }
        }

        public List<RecepcionRomIns> ObtenerRecepcionRom()
        {
            using (var db = DBContext.GetInstance())
            {
                var sql = "SELECT * FROM RecepcionRomIns";
                return db.Fetch<RecepcionRomIns>(sql);
            }

        }

        public void ModificarRecepcion(RecepcionRomIns entity)
        {
            using (var db = DBContext.GetInstance())
            {
                db.Update(entity);
            }

        }

        public RecepcionRomIns ObtenerRecepcionRomporCodigo(string codigo)
        {
            using (var db = DBContext.GetInstance())
            {
                var sql = "SELECT * FROM RecepcionRomIns WHERE codigo = @0";
                return db.SingleOrDefault<RecepcionRomIns>(sql, codigo);
            }

        }
        public bool ExisteCodigoRecepcion(string codigo)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.ExecuteScalar<int>("SELECT COUNT(1) FROM RecepcionRomIns WHERE codigoRecepcion = @0", codigo) > 0;
            }

        }
        public void RegistrarRecepcion(RecepcionRomIns entity)
        {
            using (var db = DBContext.GetInstance())
            {
                db.Insert(entity);
            }

        }
        public List<TipoMuestradto> ListarTipoMuestra(string prefix)
        {
            using (var db = DBContext.GetInstance())
            {
                return db.Fetch<TipoMuestradto>($"Select idTipoMuestra,Nombre,estado from RecepcionRom.TipoMuestra where Nombre like '%{prefix}%' order by nombre asc");
            }
        }
        public List<Usuario> ListarUsuarios(string login)
        {
            List<Usuario> usuarios = new List<Usuario>();
            using (var db = DBContext.GetInstance())
            {
                try
                {
                    var excludedIds = string.Join(", ", new[] { 269, 160, 190, 72});
                    usuarios = db.Fetch<Usuario>($@"SELECT distinct u.idUsuario,u.login,Nombres = u.nombres + ' ' + u.apellidoPaterno + ' ' + u.apellidoMaterno FROM usuario u WITH (NOLOCK) INNER JOIN UsuarioEstablecimiento ue WITH (NOLOCK) ON u.idUsuario = ue.idUsuario WHERE ue.idEstablecimiento = 991 AND u.estado = 1 AND u.estatus = 1 AND ue.estado = 1 AND u.idUsuario NOT IN ({excludedIds}) ORDER BY u.login");
                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }

            return usuarios;
        }
        public List<EnfermedadDestinoSedeDTO> ListarEnfermedadDestinoSede(string enfermedad, int idsede)
        {
            using (var db = DBContext.GetInstance())
            {
                var x = $@"select Id, Enfermedad, LaboratorioDestino,idSede,Sede = case When idSede = 1 then 'Jesús María' When idSede = 2 then 'Chorrillos' When idSede = 3 then 'Lab. Covid' else 'Varios' End from RecepcionRom.EnfermedadDestinoSede With (nolock) where  Enfermedad like '%{enfermedad}%'";
                var lista = db.Fetch<EnfermedadDestinoSedeDTO>(x);
                return lista;
                //return db.Fetch<EnfermedadDestinoSedeDTO>(@"
                //        select Id, Enfermedad, LaboratorioDestino,idSede,
                //        Sede = case When idSede = 1 then 'Jesús María'
                //           When idSede = 2 then 'Chorrillos'
                //           When idSede = 3 then 'Lab. Covid' else 'Varios' End
                //        from RecepcionRom.EnfermedadDestinoSede With (nolock) where idSede = @0 Enfermedad like '%@1%'",idsede,enfermedad);
            }

        }

        public RecepcionRomIns ObtenerRecepcionRomporCodigo(int idRecepcionRom)
        {
            throw new NotImplementedException();
        }
    }
}
