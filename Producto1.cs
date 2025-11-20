using MongoDB.Bson.Serialization.Attributes;
using MongoDB.Bson;

namespace Taller_Pràctico_con_ASP.NET_Samuel
{
    internal class Producto
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string Id { get; set; }

        public string Nombre { get; set; }
        public string Descripcion { get; set; }
        public decimal Precio { get; set; }
        public int CantidadDisponible { get; set; }
        public string Categoria { get; set; }
    }
}