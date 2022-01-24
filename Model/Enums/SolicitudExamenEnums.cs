using System;
using System.ComponentModel;
using System.Linq;
using System.Reflection;

namespace Model.Enums
{
    [Serializable]
    public enum ConsumoDroga
    {
        [Description("No Seleccionado")]
        SinSeleccion = 0,
        [Description("Recibe Actualmente")]
        RecibeActualmente = 1,
        [Description("Ha Recibido Antes")]
        HaRecibidoAntes = 2,
        [Description("Ha Recibido y Recibe Actualmente")]
        Ambos = 3
    }

    //public static class EnumExtensionMethods
    //{
    //    public static string GetDescription(this Enum GenericEnum)
    //    {
    //        Type genericEnumType = GenericEnum.GetType();
    //        MemberInfo[] memberInfo = genericEnumType.GetMember(GenericEnum.ToString());
    //        if ((memberInfo != null && memberInfo.Length > 0))
    //        {
    //            var _Attribs = memberInfo[0].GetCustomAttributes(typeof(System.ComponentModel.DescriptionAttribute), false);
    //            if ((_Attribs != null && _Attribs.Count() > 0))
    //            {
    //                return ((System.ComponentModel.DescriptionAttribute)_Attribs.ElementAt(0)).Description;
    //            }
    //        }
    //        return GenericEnum.ToString();
    //    }
    //}
}
