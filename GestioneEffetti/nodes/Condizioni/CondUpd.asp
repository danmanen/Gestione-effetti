<%
'§:  id:65 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVECONDEFFETTI    06  01  20011010
'*********************************************************************
' Id_User | Org | IdUra | Message |
'*********************************************************************
' CONDIZIONI |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<body>

<h2>Gestione Condizioni</h2>
<!--#include virtual="/components/alert.asp"-->
<%
If Message = 1 Then InsertAlert "Condizioni modificate correttamente.","O"

APPCopen
%>
<form action="CondUpd_xt.asp?Id_User=<%=Id_User%>" method="POST" class="autoform">
<input type="hidden" name="cggLimiteBrucFidi" value="<%=Int(cggLimiteBrucFidi)%>">

<table class="riepilogo">
	</thead>
		<tr class="ttl">
			<th colspan="6">Fiditalia</th>
		</tr>
	</thead>
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<%
	APPCsend "S","GIVECONDEFFETTI", "001"
	APPCrecv "cggLimiteBrucFidi","cggValutaFidi","cggArchivioFidi"
	%>
	<tr>
		<td>Giorni Limite Brucianti</td><td><input class="in" type="text" val="num" req="1" name="niente" label="Giorni Limite Effetti Brucianti Fiditalia" size="3" maxlength="3" value="<%=Int(cggLimiteBrucFidi)%>" disabled></td>
		<td>Giorni Valuta</td><td><input class="in" type="text" val="num" req="1" name="cggValutaFidi" label="Giorni Limite Valuta Fiditalia" size="3" maxlength="3" value="<%=Int(cggValutaFidi)%>"></td>
		<td>Giorni Limite Archivio</td><td><input class="in" type="text" val="num" req="1" name="cggArchivioFidi" label="Giorni Limite Valuta Fiditalia" size="3" maxlength="3" value="<%=Int(cggArchivioFidi)%>"></td>
	</tr>
</table>  
<br>
<br>
<table class="riepilogo" width="50%">
	<tr>
		<td class="buttonbox aC"><input type="submit" value="Conferma"></td>
	</tr>
</table>
</form>
<%
APPCclose
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




