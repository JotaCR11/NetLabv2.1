using Reniec.Entities;
using Reniec.Interfaces;
using Reniec.ReniecService;
using Reniec.ReniecNewService;

namespace Reniec
{
    public class ReniecProxy : IReniecProxy
    {
        private readonly IReniecConverter _reniecConverter;

        public ReniecProxy(IReniecConverter reniecConverter)
        {
            _reniecConverter = reniecConverter;
        }

        public ReniecProxy() : this(new ReniecConverter())
        {
        }

        public Persona getReniecAnt(string dni)
        {
            var client = new ServiceDNISoapClient();

            var personaArray = client.GetReniec(string.Empty, dni);

            var persona = _reniecConverter.Convert(personaArray);

            return persona;
        }

        public Persona getReniec(string dni)
        {
            var persona = new Persona();
            Credencialmq cm = new Credencialmq
            {
                app = "INS",
                usuario = "41272665",
                //clave = "@56%#.90+Z01"  "2ZTtG4mz4"
                clave = "tfj%dc8j/_@"
            };
            var client = new serviciomqSoapClient();
            var personaArray = client.obtenerDatosBasicos(cm, dni);

            if (personaArray == null || personaArray.Length == 2)
            {
                //return getReniecAnt(dni);
                persona.CodigoRespuesta = personaArray[0].ToString();
                persona.mensajeRespuesta = string.IsNullOrWhiteSpace(personaArray[1].ToString())? "Revisar el numero de documento del paciente": personaArray[1].ToString();
            }
            else
            {
                persona = _reniecConverter.ConvertNew(personaArray);
            }

            return persona;
        }
    }
}
