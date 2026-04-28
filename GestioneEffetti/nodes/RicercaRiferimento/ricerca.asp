<%
'§:  id:2000 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVESALDOPREC       S  08  01  20011213
' EXISTDATISALDO      S  08  01  20011213
' INSDATISALDO        S  08  01  20011213
'*********************************************************************
' Id_User | Org | IdUra | searchResult | DISTsearchResult |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Db.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<body>
<h2>Ricerca Distinta di Presentazione per Riferimento Bancario</h2>
<!--#include virtual="/components/alert.asp"-->
<%Select Case CInt(Failed)
Case "1": InsertAlert "Attenzione !<br>Non e' stata trovata alcuna distinta di presentazione con riferimento bancario "& Riferimento,"E"
End Select
%>

<br><form name="FrmRic" class="autoform" action="distintaTrovata.asp" method="post">
<input type="hidden" name="Id_User" value="<%=Id_User%>">
<input type="hidden" name="Org" value="<%=Org%>">
<input type="hidden" name="IdUra" value="<%=IdUra%>">
<table class="riepilogo"><col class="t"><col>
	<tr>		<td>Riferimento: </td>		<td><input type="text" class="in" val="pos" req="1" name="Riferimento" size="13" maxlength="13" label="Riferimento"></td>
	</tr>
	<tr>
		<td class="buttonbox" colspan="2" align="center">
			<input type="submit" value="Cerca">
		</td>
	</tr>	
</table></form><!--#include virtual="/components/toolbox.asp"-->
</body>
</html>




