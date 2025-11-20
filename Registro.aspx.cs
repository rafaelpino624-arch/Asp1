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
    public partial class Registro : System.Web.UI.Page
    {
        private IMongoCollection<Usuario> coleccionUsuarios =
            MongoDBConnection.GetCollection<Usuario>("Usuarios");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }

        public void Registrar()
        {
            if (string.IsNullOrWhiteSpace(txtCorreo.Text) ||
               string.IsNullOrWhiteSpace(txtContrasena.Text) ||
               DropDownList1.SelectedItem == null)
            {
                Response.Write("<script>alert('Completa todos los campos');</script>");
                return;
            }
            var usuario = new Usuario
            {
                Correo = txtCorreo.Text,
                Contrasena = txtContrasena.Text,
                Rol = DropDownList1.SelectedItem.Value
            };

            coleccionUsuarios.InsertOne(usuario);

            Response.Write("<script>alert('Usuario registrado correctamente');</script>");

        }

        

        protected void Button2_Click(object sender, EventArgs e)
        {
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Registrar();
        }
    }
}