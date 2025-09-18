<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="TestSignals.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous" />
</head>
<body>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>    
    <form id="form1" runat="server" class="container">
        <div style="margin-top:10px">
            <input id="pid" />
            <input id="Add" type="button" class="btn btn-primary" value="Add Product" />
        </div>
        <div>
            <table id="table" class="table table-hover">
                <thead>
                    <tr>
                        <th>編號</th>
                        <th>產品</th>
                        <th>照片</th>
                    </tr>
                </thead>
                <tbody id="tbody">

                </tbody>
            </table>
        </div>
    <script type="module">
        import { signal, computed, effect } from 'https://cdn.jsdelivr.net/npm/alien-signals@2.0.7/+esm'
        //let Products = [];
        const Products = signal([]);

        

        const AddProduct = (pid) => {
            fetch(`https://fakestoreapi.com/products/${pid}`)
                .then(response => response.json())
                .then(data => {
                    Products([data, ...Products()])
                    //Products = [data, ...Products]
                    //RenderTable();
                });
        }



        const RenderTable = () => {
            
            document.getElementById("tbody").replaceChildren();            
            Products().forEach(p => { 
                let tr = document.createElement("tr");
                tr.innerHTML = `<td>${p.id}</td><td>${p.title}</td><td><img src='${p.image}' style='width:150px;'/></td>`;
                document.getElementById("tbody").appendChild(tr);
            })
            console.log("render!");
        }

        effect(() => RenderTable());

        document.getElementById("Add").addEventListener("click", () => {
            let pid = document.getElementById("pid").value;
            AddProduct(pid);            
        });


    </script>
        <asp:Button ID="Button1" runat="server" SkinID="BtnPrimary" Text="Button" />
        <asp:Button ID="Button2" runat="server" SkinID="BtnWarning" Text="Button" />
        <asp:Button ID="Button3" runat="server" Text="Button" />
    </form>
    </body>
</html>
