using MongoDB.Driver;
using System;
using System.Collections.Generic;
using System.Linq;  
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Taller_Pràctico_con_ASP.NET_Samuel
{
    public partial class Cliente : System.Web.UI.Page
    {
        private List<CarritoItem> Carrito
        {
            get
            {
                if (Session["Carrito"] == null)
                    Session["Carrito"] = new List<CarritoItem>();
                return (List<CarritoItem>)Session["Carrito"];
            }
            set { Session["Carrito"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            CargarProductos();
            ActualizarCarrito(); // Y esta también para inicializar el carrito
        }

        private void CargarProductos(string categoria = "")
        {
            try
            {
                var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                var filter = Builders<Producto>.Filter.Empty;

                if (!string.IsNullOrEmpty(categoria))
                {
                    filter = Builders<Producto>.Filter.Eq(p => p.Categoria, categoria);
                }

                var productos = collection.Find(filter).ToList();
                gvProductos.DataSource = productos;
                gvProductos.DataBind();
            }
            catch (Exception ex)
            {
                // Manejar error de conexión
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('Error al cargar productos: {ex.Message}');", true);
            }
        }

        protected void ddlCategorias_SelectedIndexChanged(object sender, EventArgs e)
        {
            CargarProductos(ddlCategorias.SelectedValue);
        }

        private void AgregarAlCarrito(string productoId, int cantidad)
        {
            try
            {
                var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                var producto = collection.Find(p => p.Id == productoId).FirstOrDefault();

                if (producto != null && producto.CantidadDisponible >= cantidad)
                {
                    var itemExistente = Carrito.Find(item => item.Id == productoId);
                    if (itemExistente != null)
                    {
                        itemExistente.Cantidad += cantidad;
                    }
                    else
                    {
                        Carrito.Add(new CarritoItem
                        {
                            Id = producto.Id,
                            Nombre = producto.Nombre,
                            Precio = producto.Precio,
                            Cantidad = cantidad
                        });
                    }

                    // Mensaje de confirmación
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        $"alert('Producto {producto.Nombre} agregado al carrito');", true);
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        "alert('No hay suficiente stock disponible');", true);
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('Error al agregar al carrito: {ex.Message}');", true);
            }
        }

        private void ActualizarCarrito()
        {
            gvCarrito.DataSource = Carrito;
            gvCarrito.DataBind();
            CalcularTotales();
        }

        private void CalcularTotales()
        {
            decimal subtotal = 0;
            foreach (var item in Carrito)
            {
                subtotal += item.Precio * item.Cantidad;
            }

            decimal iva = subtotal * 0.19m;
            decimal total = subtotal + iva;

            lblSubtotal.Text = subtotal.ToString("C");
            lblIVA.Text = iva.ToString("C");
            lblTotal.Text = total.ToString("C");
        }

        protected void btnVaciarCarrito_Click(object sender, EventArgs e)
        {
            Carrito.Clear();
            ActualizarCarrito();
        }

        protected void btnConfirmarCompra_Click(object sender, EventArgs e)
        {
            if (Carrito.Count == 0)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('El carrito está vacío');", true);
                return;
            }

            try
            {
                // Actualizar inventario
                var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                foreach (var item in Carrito)
                {
                    var filter = Builders<Producto>.Filter.Eq(p => p.Id, item.Id);
                    var update = Builders<Producto>.Update.Inc(p => p.CantidadDisponible, -item.Cantidad);
                    collection.UpdateOne(filter, update);
                }

                // Generar factura
                GenerarFactura();

                // Limpiar carrito
                Carrito.Clear();
                ActualizarCarrito();

                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    "alert('Compra realizada exitosamente');", true);
                CargarProductos(); // Recargar productos para actualizar cantidades
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('Error al procesar la compra: {ex.Message}');", true);
            }
        }

        private void GenerarFactura()
        {
            Session["UltimaFactura"] = Carrito;
            Response.Redirect("Factura.aspx");
        }

        protected void gvProductos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "AgregarCarrito")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);

                // Obtener el ID del producto desde DataKeys
                string productoId = gvProductos.DataKeys[rowIndex].Value.ToString();

                GridViewRow row = gvProductos.Rows[rowIndex];
                TextBox txtCantidad = (TextBox)row.FindControl("txtCantidad");

                if (txtCantidad != null && !string.IsNullOrEmpty(txtCantidad.Text))
                {
                    int cantidad = Convert.ToInt32(txtCantidad.Text);
                    AgregarAlCarrito(productoId, cantidad);
                    ActualizarCarrito();
                }
            }
        }

        protected void gvCarrito_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Eliminar")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                string productoId = gvCarrito.DataKeys[rowIndex].Value.ToString();

                Carrito.RemoveAll(item => item.Id == productoId);
                ActualizarCarrito();
            }
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            GridViewRow row = (GridViewRow)btn.NamingContainer;

            string productoId = btn.CommandArgument;
            TextBox txtCantidad = (TextBox)row.FindControl("txtCantidad");

            if (txtCantidad != null && !string.IsNullOrEmpty(txtCantidad.Text))
            {
                int cantidad = Convert.ToInt32(txtCantidad.Text);
                AgregarAlCarrito(productoId, cantidad);
                ActualizarCarrito();
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string productoId = btn.CommandArgument;

            Carrito.RemoveAll(item => item.Id == productoId);
            ActualizarCarrito();
        }
    }
}