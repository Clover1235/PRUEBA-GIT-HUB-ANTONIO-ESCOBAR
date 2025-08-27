<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="PruebaTecnicaGuatemalaDigital.Index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Prueba Tecnica</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h2>Prueba Tecnica Guatemala Digital</h2>
            <div class="row">
                <div class="col-md-4">
                    <div class="card p-3">
                        <h5 class="card-title">Lista de Categorias</h5>
                        <asp:ListBox ID="lstCategorias" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="lstCategorias_SelectedIndexChanged"></asp:ListBox>
                    </div>
                </div>

                <div class="col-md-8">
                    <div class="card p-3">
                        <h5 class="card-title">Lista de Productos</h5>
                        <div class="table-responsive">
                            <asp:GridView ID="gridProductos" runat="server" CssClass="table table-striped table-bordered"></asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
