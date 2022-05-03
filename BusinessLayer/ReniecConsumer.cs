using System;
using Framework.WebCommon;
using Reniec;
using Reniec.Entities;
using Reniec.Interfaces;

namespace BusinessLayer
{
    public class ReniecConsumer : IReniecConsumer
    {
        private readonly IReniecProxy _reniecProxy;
        public string ErrorMessage { get; set; }

        public ReniecConsumer(IReniecProxy reniecProxy)
        {
            _reniecProxy = reniecProxy;
        }

        public ReniecConsumer() : this(GetInstance())
        {
        }

        private static IReniecProxy GetInstance()
        {
            var useReniecService = WebConfig.GetSetting<bool>("useReniecService");

            if (!useReniecService) return new ReniecProxyMock();

            return new ReniecProxy();
        }
        public Persona getReniec(string dni)
        {
            try
            {
                return _reniecProxy.getReniec(dni);
            }
            catch (Exception ex)
            {
                ErrorMessage = "Hubieron problemas al conectarse al servicio de la Reniec.";
                return null;
            }
            
        }
    }
}
