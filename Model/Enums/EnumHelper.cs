using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Reflection;
using System.Web.Mvc;

namespace Model.Enums
{
    [Serializable]
    public static class EnumHelpers
    {
        /// <summary>
        /// 
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="agregarOpcionOtros">Agregar Opcion Otros en la lista que se va a devolver</param>
        /// <param name="inicio">si agregarOpcionOtros es true, inicio true: opcion Otros se agregará como primero de la lista, inicio false: opcion Otros se agregará al final de la lista</param>
        /// <returns></returns>
        public static List<SelectListItem> ObtenerListaDeEnum<T>(bool agregarOpcionOtros = false, bool inicio = false)
        {
            var lista = new List<SelectListItem>();
            if (agregarOpcionOtros && inicio)
            {
                lista.Add(new SelectListItem
                {
                    Text = "Otros",
                    Value = "0"
                });
            }

            foreach (Enum item in Enum.GetValues(typeof(T)))
            {
                lista.Add(new SelectListItem
                {
                    Text = EnumExtensionMethods.GetDescription(item),
                    Value = (Convert.ToInt32(item)).ToString()
                });
            }

            if (agregarOpcionOtros && !inicio)
            {
                lista.Add(new SelectListItem
                {
                    Text = "Otros",
                    Value = "0"
                });
            }

            return lista;
        }
    }

    public static class EnumExtensionMethods
    {
        public static string GetDescription(this Enum GenericEnum)
        {
            Type genericEnumType = GenericEnum.GetType();
            MemberInfo[] memberInfo = genericEnumType.GetMember(GenericEnum.ToString());
            if ((memberInfo != null && memberInfo.Length > 0))
            {
                var _Attribs = memberInfo[0].GetCustomAttributes(typeof(DescriptionAttribute), false);
                if ((_Attribs != null && _Attribs.Count() > 0))
                {
                    return ((DescriptionAttribute)_Attribs.ElementAt(0)).Description;
                }
            }
            return GenericEnum.ToString();
        }
    }
}
