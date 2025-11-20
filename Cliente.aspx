<%@ Page Title="Cliente" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cliente.aspx.cs" Inherits="Taller_Pràctico_con_ASP.NET_Samuel.Cliente" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2>Catálogo de Productos</h2>
        
        <!-- Filtro por categoría -->
        <div class="row mb-3">
            <div class="col-md-4">
                <asp:DropDownList ID="ddlCategorias" runat="server" CssClass="form-control" AutoPostBack="true" 
                    OnSelectedIndexChanged="ddlCategorias_SelectedIndexChanged">
                    <asp:ListItem Value="">Todas las categorías</asp:ListItem>
                    <asp:ListItem Value="Laptops">Laptops</asp:ListItem>
                    <asp:ListItem Value="Smartphones">Smartphones</asp:ListItem>
                    <asp:ListItem Value="Tablets">Tablets</asp:ListItem>
                    <asp:ListItem Value="Accesorios">Accesorios</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>
        
        <!-- GridView para productos -->
        <asp:GridView ID="gvProductos" runat="server" AutoGenerateColumns="False" 
            CssClass="table table-striped" OnRowCommand="gvProductos_RowCommand"
            DataKeyNames="Id" Height="218px" Width="745px">
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Producto" />
                <asp:BoundField DataField="Descripcion" HeaderText="Descripción" />
                <asp:BoundField DataField="Precio" HeaderText="Precio" DataFormatString="{0:C}" />
                <asp:BoundField DataField="CantidadDisponible" HeaderText="Disponible" />
                <asp:TemplateField HeaderText="Cantidad">
                    <ItemTemplate>
                        <asp:TextBox ID="txtCantidad" runat="server" TextMode="Number" 
                            Text="1" Width="60px" min="1" 
                            max='<%# Eval("CantidadDisponible") %>'></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Acción">
                    <ItemTemplate>
                        <asp:Button ID="btnAgregar" runat="server" Text="Agregar" 
                            CommandName="AgregarCarrito" 
                            CommandArgument='<%# Eval("Id") %>' 
                            CssClass="btn btn-primary btn-sm" 
                            OnClick="btnAgregar_Click" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        
        <!-- Carrito de compras -->
        <h3>Carrito de Compras</h3>
        <asp:GridView ID="gvCarrito" runat="server" AutoGenerateColumns="False" 
            CssClass="table table-bordered" OnRowCommand="gvCarrito_RowCommand"
            DataKeyNames="Id" Height="206px" Width="754px">
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Producto" />
                <asp:BoundField DataField="Precio" HeaderText="Precio Unitario" DataFormatString="{0:C}" />
                <asp:BoundField DataField="Cantidad" HeaderText="Cantidad" />
                <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" />
                <asp:TemplateField HeaderText="Acción">
                    <ItemTemplate>
                        <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" 
                            CommandArgument='<%# Eval("Id") %>' 
                            CssClass="btn btn-danger btn-sm" 
                            OnClick="btnEliminar_Click" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        
        <!-- Totales -->
        <div class="row">
            <div class="col-md-6 offset-md-6">
                <div class="card">
                    <div class="card-body">
                        <p><strong>Subtotal: </strong><asp:Label ID="lblSubtotal" runat="server" Text="$0.00"></asp:Label></p>
                        <p><strong>IVA (19%): </strong><asp:Label ID="lblIVA" runat="server" Text="$0.00"></asp:Label></p>
                        <p><strong>Total: </strong><asp:Label ID="lblTotal" runat="server" Text="$0.00"></asp:Label></p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Botones de acción -->
        <div class="mt-3">
            <asp:Button ID="btnConfirmarCompra" runat="server" Text="Confirmar Compra" 
                CssClass="btn btn-success" OnClick="btnConfirmarCompra_Click" />
            <asp:Button ID="btnVaciarCarrito" runat="server" Text="Vaciar Carrito" 
                CssClass="btn btn-warning" OnClick="btnVaciarCarrito_Click" />
        </div>
    </div>
</asp:Content>