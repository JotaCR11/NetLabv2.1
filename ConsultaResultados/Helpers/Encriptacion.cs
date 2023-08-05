using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;

namespace NetLab.Helpers
{
    public static class Encriptacion
    {
        private static byte[] _key = { };
        private static byte[] _iV = { 0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF };
        private static string _encryptionKey = "!5623a#dñ";

        public static string Desencriptar(string input)
        {
            byte[] dec = Convert.FromBase64String(input);

            System.Text.Encoding enc = System.Text.Encoding.ASCII;
            string aux = enc.GetString(dec);
            input = aux;

            byte[] inputByteArray = new byte[input.Length];

            try
            {
                _key = System.Text.Encoding.UTF8.GetBytes(
                    _encryptionKey.Substring(0, 8));
                DESCryptoServiceProvider des = new DESCryptoServiceProvider();
                inputByteArray = Convert.FromBase64String(input);
                MemoryStream ms = new MemoryStream();
                CryptoStream cs = new CryptoStream(ms, des.CreateDecryptor(_key, _iV), CryptoStreamMode.Write);
                cs.Write(inputByteArray, 0, inputByteArray.Length);
                cs.FlushFinalBlock();
                Encoding encoding = Encoding.UTF8;
                return encoding.GetString(ms.ToArray());
            }
            catch
            {
                return string.Empty;
            }
        }

        public static string Encriptar(string input)
        {
            try
            {
                _key = System.Text.Encoding.UTF8.GetBytes(_encryptionKey.Substring(0, 8));
                DESCryptoServiceProvider des = new DESCryptoServiceProvider();
                byte[] inputByteArray = Encoding.UTF8.GetBytes(input);
                MemoryStream ms = new MemoryStream();
                CryptoStream cs = new CryptoStream(
                    ms, des.CreateEncryptor(_key, _iV), CryptoStreamMode.Write);
                cs.Write(inputByteArray, 0, inputByteArray.Length);
                cs.FlushFinalBlock();
                return Convert.ToBase64String(System.Text.Encoding.ASCII.GetBytes(Convert.ToBase64String(ms.ToArray())));
            }
            catch
            {
                return string.Empty;
            }
        }
    }
}