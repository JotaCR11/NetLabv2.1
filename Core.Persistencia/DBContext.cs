using NPoco;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Persistencia
{
    public class DBContext
    {
        public static Database GetInstance()
        {
            return new Database("Netlabv2Entities");
        }
    }
}
