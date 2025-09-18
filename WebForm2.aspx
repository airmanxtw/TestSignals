<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="TestSignals.WebForm2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <style>
        .c1{
            color:red;
            font-weight:900;
            border:solid 3px green
        }
    </style>
    <script type="module">
        import { HelloWorld } from './javascript/helloworld.js';
       
    </script>
    <form id="form1" runat="server">
        <div>
            <hello-world id="h1" class="c1" title="stust" count="3">
                <hr slot="s2" />
                <p slot="s1">this is p
                    <span >this is span</span>
                </p>
            </hello-world>
            <hello-world id="h2" title="stust2" count="0"></hello-world>
            <hello-world title="stust3" count="5"></hello-world>
            <hello-world title="stust4" count="6"></hello-world>
            <hello-world title="stust5" count="7"></hello-world>
            <hello-world title="stust6" count="8"></hello-world>

        </div>
        <script>
            document.getElementById("h1").addEventListener("addEvent", (e) => {
                document.getElementById("h2").count = e.detail;
            });
        </script>
    </form>
</body>
</html>
