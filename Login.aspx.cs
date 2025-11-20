using MongoDB.Driver;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows.Forms;

namespace Taller_Pràctico_con_ASP.NET_Samuel
{
    public partial class Login : System.Web.UI.Page
    {
        private IMongoCollection<Usuario> coleccionUsuarios =
            MongoDBConnection.GetCollection<Usuario>("Usuarios");

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string correo = txtCorreo.Text.Trim();
            string contrasena = txtContrasena.Text.Trim();

            var usuario = coleccionUsuarios
                .Find(u => u.Correo == correo && u.Contrasena == contrasena)
                .FirstOrDefault();

            if (usuario == null)
            {
                Response.Write("<script>alert('Usuario o contraseña incorrectos');</script>");
                return;
            }

            Session["correo"] = usuario.Correo;
            Session["rol"] = usuario.Rol;

            // 🔥 dependiendo del rol redirige
            if (usuario.Rol == "Administrador")
            {
                Response.Redirect("PanelAdministrador.aspx");
            }
            else if (usuario.Rol == "Cliente")
            {
                Response.Redirect("Cliente.aspx");
            }
        }

        protected void LinkButton1_Click1(object sender, EventArgs e)
        {
            Response.Redirect("Registro.aspx");
        }
    }
}