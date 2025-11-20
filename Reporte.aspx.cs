using MongoDB.Driver;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Taller_Pràctico_con_ASP.NET_Samuel
{
    public partial class Reporte : System.Web.UI.Page
    {
        public class ProductoReporte
        {
            public string Nombre { get; set; }
            public string Categoria { get; set; }
            public decimal Precio { get; set; }
            public int CantidadDisponible { get; set; }
            public decimal ValorTotal { get; set; }
            public string EstadoStock { get; set; }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["correo"] == null || Session["rol"]?.ToString() != "Administrador")
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    CargarReporte();
                }
            }
        }

        private void CargarReporte()
        {
            try
            {
                // Obtener productos de la base de datos
                var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                var productos = collection.Find(FilterDefinition<Producto>.Empty).ToList();

                if (productos == null || productos.Count == 0)
                {
                    Response.Redirect("PanelAdministrador.aspx");
                    return;
                }

                // Configurar información del reporte
                string numeroReporte = "REP-" + DateTime.Now.ToString("yyyyMMdd-HHmmss");
                lblNumeroReporte.Text = numeroReporte;
                lblFecha.Text = DateTime.Now.ToString("dd/MM/yyyy HH:mm");
                lblAdministrador.Text = Session["correo"]?.ToString() ?? "Administrador";
                lblProximaRevision.Text = DateTime.Now.AddDays(30).ToString("dd/MM/yyyy");

                // Preparar datos para el GridView
                var productosReporte = new List<ProductoReporte>();
                int totalProductos = 0;
                int stockTotal = 0;
                decimal valorInventario = 0;
                int productosStockBajo = 0;

                foreach (var producto in productos)
                {
                    decimal valorTotal = producto.Precio * producto.CantidadDisponible;
                    string estadoStock = producto.CantidadDisponible >= 10 ? "Alto" :
                                        producto.CantidadDisponible >= 5 ? "Medio" : "Bajo";

                    productosReporte.Add(new ProductoReporte
                    {
                        Nombre = producto.Nombre,
                        Categoria = producto.Categoria,
                        Precio = producto.Precio,
                        CantidadDisponible = producto.CantidadDisponible,
                        ValorTotal = valorTotal,
                        EstadoStock = estadoStock
                    });

                    totalProductos++;
                    stockTotal += producto.CantidadDisponible;
                    valorInventario += valorTotal;

                    if (producto.CantidadDisponible < 5)
                    {
                        productosStockBajo++;
                    }
                }

                // Cargar datos en los GridViews
                gvDetallesReporte.DataSource = productosReporte;
                gvDetallesReporte.DataBind();

                // Cargar productos con stock bajo
                var stockBajo = productos.FindAll(p => p.CantidadDisponible < 5);
                gvStockBajo.DataSource = stockBajo;
                gvStockBajo.DataBind();

                // Mostrar estadísticas
                lblTotalProductos.Text = totalProductos.ToString();
                lblStockTotal.Text = stockTotal.ToString();
                lblValorInventario.Text = valorInventario.ToString("C");
                lblProductosStockBajo.Text = productosStockBajo.ToString();

                lblTotalProductosFinal.Text = totalProductos.ToString();
                lblTotalUnidades.Text = stockTotal.ToString();
                lblValorTotalFinal.Text = valorInventario.ToString("C");
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('Error al generar reporte: {ex.Message}');", true);
            }
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("PanelAdministrador.aspx");
        }

        protected void btnExportarPDF_Click(object sender, EventArgs e)
        {
            // Para exportar a PDF necesitarías una librería como iTextSharp
            // Por ahora solo mostramos un mensaje
            ClientScript.RegisterStartupScript(this.GetType(), "alert",
                "alert('Funcionalidad de exportación a PDF en desarrollo. Use el botón Imprimir para guardar como PDF desde el navegador.');", true);

            // Alternativa: Redirigir a una versión para imprimir
            // Response.Redirect("ReporteImprimir.aspx");
        }

        protected void btnImprimir_Click(object sender, EventArgs e)
        {

        }
    }
}