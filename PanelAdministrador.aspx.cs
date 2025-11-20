using MongoDB.Driver;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Taller_Pràctico_con_ASP.NET_Samuel
{
    public partial class PanelAdministrador : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["correo"] == null || Session["rol"]?.ToString() != "Administrador")
                {
                    Response.Redirect("Login.aspx");
                }

                CargarProductos();
                CalcularEstadisticas();
            }
        }

        private void CargarProductos()
        {
            try
            {
                var collection = MongoDBConnection.GetCollection<Producto>("Productos");

                // Verificar conexión
                var count = collection.CountDocuments(FilterDefinition<Producto>.Empty);
                System.Diagnostics.Debug.WriteLine($"Productos en BD: {count}");

                var productos = collection.Find(FilterDefinition<Producto>.Empty).ToList();

                gvProductos.DataSource = productos;
                gvProductos.DataBind();

                System.Diagnostics.Debug.WriteLine($"Productos cargados en GridView: {productos.Count}");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"ERROR CargarProductos: {ex.ToString()}");
                MostrarMensaje($"Error al cargar productos: {ex.Message}", false);
            }
        }

        // REGISTRAR NUEVO PRODUCTO
        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            try
            {
                if (ValidarCampos())
                {
                    var nuevoProducto = new Producto
                    {
                        Nombre = txtNombre.Text.Trim(),
                        Descripcion = txtDescripcion.Text.Trim(),
                        Precio = decimal.Parse(txtPrecio.Text),
                        CantidadDisponible = int.Parse(txtCantidad.Text),
                        Categoria = ddlCategoria.SelectedValue
                    };

                    var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                    collection.InsertOne(nuevoProducto);

                    MostrarMensaje("Producto registrado exitosamente!", true);
                    LimpiarCampos();
                    CargarProductos();
                    CalcularEstadisticas();
                }
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al registrar producto: {ex.Message}", false);
            }
        }

        private bool ValidarCampos()
        {
            if (string.IsNullOrEmpty(txtNombre.Text) ||
                string.IsNullOrEmpty(txtDescripcion.Text) ||
                string.IsNullOrEmpty(txtPrecio.Text) ||
                string.IsNullOrEmpty(txtCantidad.Text) ||
                string.IsNullOrEmpty(ddlCategoria.SelectedValue))
            {
                MostrarMensaje("Todos los campos son obligatorios", false);
                return false;
            }

            if (!decimal.TryParse(txtPrecio.Text, out decimal precio) || precio <= 0)
            {
                MostrarMensaje("El precio debe ser un número válido mayor a 0", false);
                return false;
            }

            if (!int.TryParse(txtCantidad.Text, out int cantidad) || cantidad < 0)
            {
                MostrarMensaje("La cantidad debe ser un número válido mayor o igual a 0", false);
                return false;
            }

            return true;
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            LimpiarCampos();
        }

        private void LimpiarCampos()
        {
            txtNombre.Text = "";
            txtDescripcion.Text = "";
            txtPrecio.Text = "";
            txtCantidad.Text = "";
            ddlCategoria.SelectedIndex = 0;
            lblMensaje.Visible = false;
        }

        private void MostrarMensaje(string mensaje, bool esExitoso)
        {
            lblMensaje.Text = mensaje;
            lblMensaje.CssClass = esExitoso ? "text-success font-weight-bold" : "text-danger font-weight-bold";
            lblMensaje.Visible = true;
        }

        // EDITAR PRODUCTOS
        protected void gvProductos_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvProductos.EditIndex = e.NewEditIndex;
            CargarProductos();
        }

        protected void gvProductos_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                // Mensaje de debug
                System.Diagnostics.Debug.WriteLine("INICIANDO ACTUALIZACIÓN...");

                string productoId = gvProductos.DataKeys[e.RowIndex].Value.ToString();
                System.Diagnostics.Debug.WriteLine($"Producto ID: {productoId}");

                GridViewRow row = gvProductos.Rows[e.RowIndex];

                // Buscar controles
                TextBox txtPrecioEdit = (TextBox)row.FindControl("txtPrecioEdit");
                TextBox txtCantidadEdit = (TextBox)row.FindControl("txtCantidadEdit");
                TextBox txtDescripcionEdit = (TextBox)row.FindControl("txtDescripcionEdit");
                DropDownList ddlCategoriaEdit = (DropDownList)row.FindControl("ddlCategoriaEdit");

                System.Diagnostics.Debug.WriteLine($"Controles encontrados: Precio={txtPrecioEdit != null}, Cantidad={txtCantidadEdit != null}");

                // Resto del código...
                var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                var filter = Builders<Producto>.Filter.Eq("Id", productoId);
                var update = Builders<Producto>.Update
                    .Set("Precio", decimal.Parse(txtPrecioEdit.Text))
                    .Set("CantidadDisponible", int.Parse(txtCantidadEdit.Text))
                    .Set("Descripcion", txtDescripcionEdit.Text)
                    .Set("Categoria", ddlCategoriaEdit.SelectedValue);

                var result = collection.UpdateOne(filter, update);

                System.Diagnostics.Debug.WriteLine($"Documentos actualizados: {result.ModifiedCount}");

                gvProductos.EditIndex = -1;
                CargarProductos();
                CalcularEstadisticas();
                MostrarMensaje("Producto actualizado exitosamente!", true);

                System.Diagnostics.Debug.WriteLine("ACTUALIZACIÓN COMPLETADA");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"ERROR: {ex.ToString()}");
                MostrarMensaje($"Error al actualizar producto: {ex.Message}", false);
            }
        }

        protected void gvProductos_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvProductos.EditIndex = -1;
            CargarProductos();
        }

        // ELIMINAR PRODUCTOS
        protected void gvProductos_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string productoId = gvProductos.DataKeys[e.RowIndex].Value.ToString();

                var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                var filter = Builders<Producto>.Filter.Eq("Id", productoId);
                collection.DeleteOne(filter);

                CargarProductos();
                CalcularEstadisticas();
                MostrarMensaje("Producto eliminado exitosamente!", true);
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al eliminar producto: {ex.Message}", false);
            }
        }

        // REPORTES Y ESTADÍSTICAS
        private void CalcularEstadisticas()
        {
            try
            {
                var collection = MongoDBConnection.GetCollection<Producto>("Productos");
                var productos = collection.Find(FilterDefinition<Producto>.Empty).ToList();

                int totalProductos = productos.Count;
                int stockTotal = 0;
                decimal valorInventario = 0;

                foreach (var producto in productos)
                {
                    stockTotal += producto.CantidadDisponible;
                    valorInventario += producto.Precio * producto.CantidadDisponible;
                }

                lblTotalProductos.Text = totalProductos.ToString();
                lblStockTotal.Text = stockTotal.ToString();
                lblValorInventario.Text = valorInventario.ToString("C");
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al calcular estadísticas: {ex.Message}", false);
            }
        }

        protected void btnGenerarReporte_Click(object sender, EventArgs e)
        {
            // Redirigir a la página de reporte en lugar de solo recalcular
            Response.Redirect("Reporte.aspx");
        }

        protected void gvProductos_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // Opcional: Puedes agregar lógica adicional cuando se enlazan los datos
        }

        protected void gvProductos_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}