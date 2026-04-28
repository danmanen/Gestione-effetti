<%
'§: id:157 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% DBopen %>
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<script src="/lib/lib_script_common.js" DEFER ></script>

<body onload="document.body.topMargin = '0px'">

[<a href='javascript:top.setMode("help")'>Help</a>]&nbsp;
[<a href='javascript:top.setMode("conf")'>Conflitti</a>]&nbsp;
[<a href='javascript:top.setMode("bad")'>Non valide</a>]&nbsp;
[<a href='javascript:top.setMode("free")'>Ricerca Id Liberi</a>]
[<a href='/xt/xt_nodeExit.asp?id_user=<%=id_user%>' target="_top">Ritorna</a>] 
[<a href='javascript:top.setMode("update")'>Aggiorna liste</a>]
<% DBclose %>

</body>
</html>