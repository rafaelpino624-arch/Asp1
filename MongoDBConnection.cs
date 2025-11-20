using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MongoDB.Bson;
using MongoDB.Driver;
using System.Windows.Forms;


namespace Taller_Pràctico_con_ASP.NET_Samuel
{
    public class MongoDBConnection
    {
        private static readonly IMongoDatabase database;

        static MongoDBConnection()
        {
            var client = new MongoClient("mongodb://localhost:27017");
            database = client.GetDatabase("Tienda");

        }

        public static IMongoCollection<T> GetCollection<T>(string collectionName)
        {
            return database.GetCollection<T>(collectionName);
        }
    }
}