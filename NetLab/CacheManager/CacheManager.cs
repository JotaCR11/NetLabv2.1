using StackExchange.Redis;
using System;
using System.Configuration;

namespace NetLab.CacheManager
{
    public class CacheManager
    {
        //private readonly RedisEndpoint _redisEndopoint;
        //static CacheManager()
        //{
        //    CacheManager.RedisConnection = new Lazy<ConnectionMultiplexer>(() =>
        //    {
        //        return ConnectionMultiplexer.Connect(ConfigurationManager.AppSettings["RedisKey"]);
        //    });
        //}

        //private static Lazy<ConnectionMultiplexer> RedisConnection;

        //public static ConnectionMultiplexer RedisConnectionHelper
        //{
        //    get
        //    {
        //        return RedisConnection.Value;
        //    }
        //}
    }
}