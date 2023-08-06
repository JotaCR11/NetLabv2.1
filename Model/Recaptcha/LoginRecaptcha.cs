using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
    public class LoginRecaptcha
    {
        [Required]
        public string NroDocumento { get; set; }
        [Required]
        public DateTime FechaEmision { get; set; }
    }
}
