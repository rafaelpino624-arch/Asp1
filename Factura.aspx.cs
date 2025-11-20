using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Taller_Pràctico_con_ASP.NET_Samuel
{
    public partial class Factura : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            CargarFactura();
        }

        private void CargarFactura()
        {
            try
            {
                // Obtener los datos del carrito desde la sesión
                List<CarritoItem> factura = (List<CarritoItem>)Session["UltimaFactura"];

                if (factura == null || factura.Count == 0)
                {
                    Response.Redirect("Cliente.aspx");
                    return;
                }

                // Generar número de factura único
                string numeroFactura = "FAC-" + DateTime.Now.ToString("yyyyMMdd-HHmmss");
                lblNumeroFactura.Text = numeroFactura;
                lblFecha.Text = DateTime.Now.ToString("dd/MM/yyyy HH:mm");

                // Obtener nombre del cliente desde la sesión
                string nombreCliente = Session["Usuario"]?.ToString() ?? "Cliente";
                lblCliente.Text = nombreCliente;

                // Cargar detalles de la factura
                gvDetallesFactura.DataSource = factura;
                gvDetallesFactura.DataBind();

                // Calcular totales
                CalcularTotales(factura);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('Error al cargar factura: {ex.Message}');", true);
            }
        }

        private void CalcularTotales(List<CarritoItem> factura)
        {
            decimal subtotal = 0;
            foreach (var item in factura)
            {
                subtotal += item.Precio * item.Cantidad;
            }

            decimal iva = subtotal * 0.19m;
            decimal total = subtotal + iva;

            lblSubtotal.Text = subtotal.ToString("C");
            lblIVA.Text = iva.ToString("C");
            lblTotal.Text = total.ToString("C");
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            // Limpiar la factura de la sesión y volver al cliente
            Session["UltimaFactura"] = null;
            Response.Redirect("Cliente.aspx");
        }

        protected void gvDetallesFactura_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}