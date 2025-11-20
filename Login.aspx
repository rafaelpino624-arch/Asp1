<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Taller_Pràctico_con_ASP.NET_Samuel.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            position: absolute;
            top: 442px;
            left: 650px;
            z-index: 1;
            }
        .auto-style3 {
            position: absolute;
            top: 215px;
            left: 568px;
            z-index: 1;
        }
        .auto-style5 {
            position: absolute;
            top: 333px;
            left: 568px;
            z-index: 1;
            right: 813px;
        }
        .auto-style6 {
            position: absolute;
            top: 211px;
            left: 678px;
            z-index: 1;
        }
        .auto-style7 {
            position: absolute;
            top: 323px;
            left: 682px;
            z-index: 1;
        }
        .auto-style8 {
            height: 694px;
            width: 1393px;
        }
        .auto-style9 {
            position: absolute;
            top: 441px;
            left: 811px;
            z-index: 1;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Button ID="Button1" runat="server" CssClass="auto-style1" OnClick="Button1_Click" Text="Ingresar" />
    <p class="auto-style8">
        <asp:Label ID="Label2" runat="server" CssClass="auto-style3" Text="Correo"></asp:Label>
        <asp:Label ID="Label1" runat="server" CssClass="auto-style5" Text="Contraseña"></asp:Label>
        <asp:TextBox ID="txtCorreo" runat="server" CssClass="auto-style6"></asp:TextBox>
        <asp:TextBox ID="txtContrasena" runat="server" CssClass="auto-style7"></asp:TextBox>
        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="auto-style9" OnClick="LinkButton1_Click1">Registrarse</asp:LinkButton>
    </p>
    </asp:Content>
