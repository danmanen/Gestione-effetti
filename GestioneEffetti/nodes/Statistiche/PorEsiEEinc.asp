<%
'§:  id:10026 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
'*********************************************************************
%>
<% Response.Expires = -1 %><!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %><html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css"><link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
</head>
<center>
<h2>PORTAFOGLIO ED ESITI E/E</h2>
<!--#include virtual="/components/alert.asp"--><br>
</center>

<%APPCopen%>
<form class="autoform" name="date" action="RisultatoPorEsiEEinc.asp">
<input type="hidden" name="Id_User" value="<%=Id_User%>">
<input type="hidden" name="IdEE" value="TUTTI">

<table class="riepilogo">
	<col class="t"><col><col class="t"><col>
	<tr class="ttl">
		<th colspan="2">Portafoglio ed Esiti E/E</th>
	</tr>
	<tr>
		<td align="left">Importo minimo: </td>
		<td><input type="text" class="in" val="cur" size="20" maxlength="20" name="ImportoMin" label="Importo Minimo" divi="EUR"></td>
	</tr>
	<tr>	
		<td align="left">Importo massimo: </td>
		<td><input type="text" class="in" val="cur" size="20" maxlength="20" name="ImportoMax" label="Importo Massimo" divi="EUR"></td>
	</tr>
	<tr>	
		<td colspan="2" align="center" class="buttonbox"><input type="submit" value="Avanti"></td>
	</tr>	
</table>
</form><%APPCclose%>

<% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"--></body>
</html>