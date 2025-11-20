<%@ Page Title="Panel Administrador" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="PanelAdministrador.aspx.cs" Inherits="Taller_Pràctico_con_ASP.NET_Samuel.PanelAdministrador" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-panel {
            margin: 20px 0;
        }
        .section-title {
            border-bottom: 2px solid #007bff;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container admin-panel">
        <h1 class="text-center">Panel de Administración</h1>
        
        <!-- Sección: Registrar Nuevo Producto -->
        <div class="card mb-4">
            <div class="card-header bg-primary text-white">
                <h3 class="section-title">Registrar Nuevo Producto</h3>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label>Nombre del Producto:</label>
                            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ingrese nombre del producto"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Descripción:</label>
                            <asp:TextBox ID="txtDescripcion" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Ingrese descripción del producto"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label>Precio:</label>
                            <asp:TextBox ID="txtPrecio" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="0.00"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Cantidad Disponible:</label>
                            <asp:TextBox ID="txtCantidad" runat="server" CssClass="form-control" TextMode="Number" placeholder="0"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Categoría:</label>
                            <asp:DropDownList ID="ddlCategoria" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">Seleccione categoría</asp:ListItem>
                                <asp:ListItem Value="Laptops">Laptops</asp:ListItem>
                                <asp:ListItem Value="Smartphones">Smartphones</asp:ListItem>
                                <asp:ListItem Value="Tablets">Tablets</asp:ListItem>
                                <asp:ListItem Value="Accesorios">Accesorios</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
                <div class="text-center">
                    <asp:Button ID="btnRegistrar" runat="server" Text="Registrar Producto" 
                        CssClass="btn btn-success" OnClick="btnRegistrar_Click" />
                    <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar Campos" 
                        CssClass="btn btn-secondary" OnClick="btnLimpiar_Click" />
                </div>
                <asp:Label ID="lblMensaje" runat="server" CssClass="text-success font-weight-bold" Visible="false"></asp:Label>
            </div>
        </div>

        <!-- Sección: Gestión de Productos Existentes -->
        <div class="card mb-4">
            <div class="card-header bg-warning text-dark">
                <h3 class="section-title">Gestión de Productos Existentes</h3>
            </div>
            <div class="card-body">
                <asp:GridView ID="gvProductos" runat="server" AutoGenerateColumns="False" 
                    CssClass="table table-striped table-bordered" DataKeyNames="Id"
                    OnRowEditing="gvProductos_RowEditing" OnRowUpdating="gvProductos_RowUpdating"
                    OnRowCancelingEdit="gvProductos_RowCancelingEdit" OnRowDeleting="gvProductos_RowDeleting"
                    OnRowDataBound="gvProductos_RowDataBound" OnSelectedIndexChanged="gvProductos_SelectedIndexChanged" Width="1145px">
                    <Columns>
                        <asp:BoundField DataField="Nombre" HeaderText="Producto" ReadOnly="true" />
                        <asp:BoundField DataField="Descripcion" HeaderText="Descripción" ReadOnly="true" />
                        <asp:TemplateField HeaderText="Precio">
                            <ItemTemplate>
                                <asp:Label ID="lblPrecio" runat="server" Text='<%# Eval("Precio", "{0:C}") %>'></asp:Label>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtPrecioEdit" runat="server" Text='<%# Eval("Precio") %>' CssClass="form-control" TextMode="Number" step="0.01"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Cantidad">
                            <ItemTemplate>
                                <asp:Label ID="lblCantidad" runat="server" Text='<%# Eval("CantidadDisponible") %>'></asp:Label>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtCantidadEdit" runat="server" Text='<%# Eval("CantidadDisponible") %>' CssClass="form-control" TextMode="Number"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Descripción (Editar)">
                            <ItemTemplate>
                                <asp:Label ID="lblDescripcion" runat="server" Text='<%# Eval("Descripcion") %>'></asp:Label>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtDescripcionEdit" runat="server" Text='<%# Eval("Descripcion") %>' CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Categoría">
                            <ItemTemplate>
                                <asp:Label ID="lblCategoria" runat="server" Text='<%# Eval("Categoria") %>'></asp:Label>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlCategoriaEdit" runat="server" CssClass="form-control" SelectedValue='<%# Eval("Categoria") %>'>
                                    <asp:ListItem Value="Laptops">Laptops</asp:ListItem>
                                    <asp:ListItem Value="Smartphones">Smartphones</asp:ListItem>
                                    <asp:ListItem Value="Tablets">Tablets</asp:ListItem>
                                    <asp:ListItem Value="Accesorios">Accesorios</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:CommandField ShowEditButton="True" ButtonType="Button" EditText="Editar" UpdateText="Actualizar" CancelText="Cancelar" 
                            ControlStyle-CssClass="btn btn-primary btn-sm" />
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Delete" 
                                    CssClass="btn btn-danger btn-sm" OnClientClick="return confirm('¿Está seguro de eliminar este producto?');" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- Sección: Reportes -->
        <div class="card">
            <div class="card-header bg-info text-white">
                <h3 class="section-title">Reportes y Estadísticas</h3>
            </div>
            <div class="card-body">
                <div class="row text-center">
                    <div class="col-md-4">
                        <div class="card bg-light">
                            <div class="card-body">
                                <h4><asp:Label ID="lblTotalProductos" runat="server" Text="0"></asp:Label></h4>
                                <p>Total Productos</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card bg-light">
                            <div class="card-body">
                                <h4><asp:Label ID="lblStockTotal" runat="server" Text="0"></asp:Label></h4>
                                <p>Unidades en Stock</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card bg-light">
                            <div class="card-body">
                                <h4><asp:Label ID="lblValorInventario" runat="server" Text="$0.00"></asp:Label></h4>
                                <p>Valor del Inventario</p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="text-center mt-3">
                    <asp:Button ID="btnGenerarReporte" runat="server" Text="Generar Reporte Completo" 
                        CssClass="btn btn-info" OnClick="btnGenerarReporte_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>