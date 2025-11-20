<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="Taller_Pràctico_con_ASP.NET_Samuel.Registro" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            z-index: 1;
            left: 501px;
            top: 61px;
            position: absolute;
            height: 517px;
            width: 375px;
        }
        .auto-style2 {
            left: 44px;
            top: 58px;
            position: absolute;
        }
        .auto-style3 {
            left: 139px;
            top: 58px;
            position: absolute;
        }
        .auto-style4 {
            left: 44px;
            top: 158px;
            position: absolute;
        }
        .auto-style5 {
            left: 29px;
            top: 270px;
            position: absolute;
        }
        .auto-style6 {
            left: 148px;
            top: 149px;
            position: absolute;
        }
        .auto-style7 {
            left: 37px;
            top: 238px;
            position: absolute;
        }
        .auto-style8 {
            left: 166px;
            top: 238px;
            position: absolute;
        }
        .auto-style9 {
            left: 155px;
            top: 359px;
            position: absolute;
            z-index: 1;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:Panel ID="Panel1" runat="server" CssClass="auto-style1">

        <asp:Label ID="Label4" runat="server" Text="Correo" CssClass="auto-style2"></asp:Label>
        <asp:Label ID="Label5" runat="server" Text="Contraseña" CssClass="auto-style4"></asp:Label>
        <asp:Label ID="Label6" runat="server" Text="Tipo de Usuario" CssClass="auto-style7"></asp:Label>

        <asp:TextBox ID="txtCorreo" runat="server" CssClass="auto-style3"></asp:TextBox>
        <asp:TextBox ID="txtContrasena" runat="server" TextMode="Password" CssClass="auto-style6"></asp:TextBox>

        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="auto-style8">
            <asp:ListItem>Administrador</asp:ListItem>
            <asp:ListItem>Cliente</asp:ListItem>
        </asp:DropDownList>

        <asp:Button ID="Button1" runat="server" CssClass="auto-style9" Text="Registrar" OnClick="Button1_Click" />
        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="auto-style5" OnClick="LinkButton1_Click" style="z-index: 1; position: absolute; top: 28px; left: 311px">Salir</asp:LinkButton>

    </asp:Panel>

</asp:Content>
