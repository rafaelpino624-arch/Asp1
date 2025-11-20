<%@ Page Title="Factura" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Factura.aspx.cs" Inherits="Taller_Pràctico_con_ASP.NET_Samuel.Factura" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .factura-container {
            max-width: 800px;
            margin: 20px auto;
            padding: 20px;
            border: 2px solid #333;
            background-color: #f9f9f9;
        }
        .factura-header {
            text-align: center;
            border-bottom: 2px solid #333;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .factura-datos {
            margin-bottom: 20px;
        }
        .factura-totales {
            background-color: #e9e9e9;
            padding: 15px;
            border-radius: 5px;
            margin-top: 20px;
        }
        .btn-imprimir {
            margin-top: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container factura-container">
        <!-- Encabezado de la factura -->
        <div class="factura-header">
            <h1>FACTURA ELECTRÓNICA</h1>
            <h3>Tienda Tecnológica</h3>
            <p>NIT: 900.123.456-7</p>
        </div>

        <!-- Datos de la factura -->
        <div class="factura-datos row">
            <div class="col-md-6">
                <p><strong>No. Factura:</strong> <asp:Label ID="lblNumeroFactura" runat="server" Text=""></asp:Label></p>
                <p><strong>Fecha:</strong> <asp:Label ID="lblFecha" runat="server" Text=""></asp:Label></p>
            </div>
            <div class="col-md-6">
                <p><strong>Cliente:</strong> <asp:Label ID="lblCliente" runat="server" Text=""></asp:Label></p>
            </div>
        </div>

        <!-- Detalles de los productos -->
        <h4>Detalles de la Compra</h4>
        <asp:GridView ID="gvDetallesFactura" runat="server" AutoGenerateColumns="False" 
            CssClass="table table-bordered" ShowHeader="True" Height="161px" OnSelectedIndexChanged="gvDetallesFactura_SelectedIndexChanged" Width="679px">
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Producto" />
                <asp:BoundField DataField="Precio" HeaderText="Precio Unitario" DataFormatString="{0:C}" />
                <asp:BoundField DataField="Cantidad" HeaderText="Cantidad" />
                <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" />
            </Columns>
        </asp:GridView>

        <!-- Totales -->
        <div class="factura-totales">
            <div class="row">
                <div class="col-md-6 offset-md-6">
                    <p><strong>Subtotal: </strong><asp:Label ID="lblSubtotal" runat="server" Text="$0.00"></asp:Label></p>
                    <p><strong>IVA (19%): </strong><asp:Label ID="lblIVA" runat="server" Text="$0.00"></asp:Label></p>
                    <p><strong>TOTAL: </strong><asp:Label ID="lblTotal" runat="server" Text="$0.00" style="font-size: 1.2em; font-weight: bold;"></asp:Label></p>
                </div>
            </div>
        </div>

        <!-- Mensaje de agradecimiento -->
        <div class="text-center mt-4">
            <p><strong>¡Gracias por su compra!</strong></p>
            <p>Para reclamos o devoluciones, contacte a nuestro servicio al cliente</p>
        </div>

        <!-- Botones de acción -->
        <div class="text-center mt-3">
            <asp:Button ID="btnImprimir" runat="server" Text="Imprimir Factura" 
                CssClass="btn btn-primary btn-imprimir" OnClientClick="window.print();" />
            <asp:Button ID="btnVolver" runat="server" Text="Volver a la Tienda" 
                CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
        </div>
    </div>
</asp:Content>