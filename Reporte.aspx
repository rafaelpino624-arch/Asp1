<%@ Page Title="Reporte de Inventario" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Reporte.aspx.cs" Inherits="Taller_Pràctico_con_ASP.NET_Samuel.Reporte" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .reporte-container {
            max-width: 1000px;
            margin: 20px auto;
            padding: 20px;
            border: 2px solid #333;
            background-color: #f9f9f9;
        }
        .reporte-header {
            text-align: center;
            border-bottom: 2px solid #333;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .reporte-datos {
            margin-bottom: 20px;
        }
        .reporte-totales {
            background-color: #e9e9e9;
            padding: 15px;
            border-radius: 5px;
            margin-top: 20px;
        }
        .btn-imprimir {
            margin-top: 20px;
        }
        .estadisticas-grid {
            margin: 20px 0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container reporte-container">
        <!-- Encabezado del reporte -->
        <div class="reporte-header">
            <h1>REPORTE DE INVENTARIO</h1>
            <h3>Tienda Tecnológica</h3>
            <p>NIT: 900.123.456-7</p>
        </div>

        <!-- Datos del reporte -->
        <div class="reporte-datos row">
            <div class="col-md-6">
                <p><strong>No. Reporte:</strong> <asp:Label ID="lblNumeroReporte" runat="server" Text=""></asp:Label></p>
                <p><strong>Fecha Generación:</strong> <asp:Label ID="lblFecha" runat="server" Text=""></asp:Label></p>
            </div>
            <div class="col-md-6">
                <p><strong>Generado por:</strong> <asp:Label ID="lblAdministrador" runat="server" Text=""></asp:Label></p>
                <p><strong>Tipo Reporte:</strong> <asp:Label ID="lblTipoReporte" runat="server" Text="Inventario Completo"></asp:Label></p>
            </div>
        </div>

        <!-- Estadísticas resumen -->
        <div class="estadisticas-grid">
            <h4>Resumen de Estadísticas</h4>
            <div class="row text-center">
                <div class="col-md-3">
                    <div class="card bg-primary text-white">
                        <div class="card-body">
                            <h4><asp:Label ID="lblTotalProductos" runat="server" Text="0"></asp:Label></h4>
                            <p>Total Productos</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-success text-white">
                        <div class="card-body">
                            <h4><asp:Label ID="lblStockTotal" runat="server" Text="0"></asp:Label></h4>
                            <p>Unidades en Stock</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-warning text-dark">
                        <div class="card-body">
                            <h4><asp:Label ID="lblValorInventario" runat="server" Text="$0.00"></asp:Label></h4>
                            <p>Valor del Inventario</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-info text-white">
                        <div class="card-body">
                            <h4><asp:Label ID="lblProductosStockBajo" runat="server" Text="0"></asp:Label></h4>
                            <p>Stock Bajo (<5 unidades)</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Detalles del inventario -->
        <h4>Detalles del Inventario</h4>
        <asp:GridView ID="gvDetallesReporte" runat="server" AutoGenerateColumns="False" 
            CssClass="table table-bordered" ShowHeader="True" Height="190px" Width="1012px">
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Producto" />
                <asp:BoundField DataField="Categoria" HeaderText="Categoría" />
                <asp:BoundField DataField="Precio" HeaderText="Precio Unitario" DataFormatString="{0:C}" />
                <asp:BoundField DataField="CantidadDisponible" HeaderText="Cantidad" />
                <asp:BoundField DataField="ValorTotal" HeaderText="Valor Total" DataFormatString="{0:C}" />
                <asp:BoundField DataField="EstadoStock" HeaderText="Estado Stock" />
            </Columns>
        </asp:GridView>

        <!-- Productos con stock bajo -->
        <h4>Productos con Stock Bajo (Menos de 5 unidades)</h4>
        <asp:GridView ID="gvStockBajo" runat="server" AutoGenerateColumns="False" 
            CssClass="table table-danger" ShowHeader="True" Height="221px" Width="879px">
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Producto" />
                <asp:BoundField DataField="Categoria" HeaderText="Categoría" />
                <asp:BoundField DataField="CantidadDisponible" HeaderText="Stock Actual" />
                <asp:BoundField DataField="Precio" HeaderText="Precio" DataFormatString="{0:C}" />
            </Columns>
        </asp:GridView>

        <!-- Totales -->
        <div class="reporte-totales">
            <div class="row">
                <div class="col-md-6 offset-md-6">
                    <p><strong>Total Productos Diferentes: </strong><asp:Label ID="lblTotalProductosFinal" runat="server" Text="0"></asp:Label></p>
                    <p><strong>Total Unidades en Inventario: </strong><asp:Label ID="lblTotalUnidades" runat="server" Text="0"></asp:Label></p>
                    <p><strong>VALOR TOTAL INVENTARIO: </strong><asp:Label ID="lblValorTotalFinal" runat="server" Text="$0.00" style="font-size: 1.2em; font-weight: bold;"></asp:Label></p>
                </div>
            </div>
        </div>

        <!-- Mensaje final -->
        <div class="text-center mt-4">
            <p><strong>Reporte generado automáticamente por el sistema</strong></p>
            <p>Fecha de próxima revisión recomendada: <asp:Label ID="lblProximaRevision" runat="server" Text=""></asp:Label></p>
        </div>

        <!-- Botones de acción -->
        <div class="text-center mt-3">
            <asp:Button ID="btnImprimir" runat="server" Text="Imprimir Reporte" 
                CssClass="btn btn-primary btn-imprimir" OnClientClick="window.print();" OnClick="btnImprimir_Click" />
            <asp:Button ID="btnVolver" runat="server" Text="Volver al Panel" 
                CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
        </div>
    </div>
</asp:Content>