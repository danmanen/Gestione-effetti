<%
'§: id:164 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<h2>Aggiorna Liste</h2>
<div align="left">
<%
DBopen
rsUp = DBc.Execute("SELECT [IsUpdating] FROM [SiteConfig]")
If rsUp("IsUpdating") = 1 Then
	%>
	L'aggiornamento delle liste e' in corso in background.<br>
	L'operazione potrebbe richiedere qualche minuto per essere completata.
	<%
Else
	%>
	<form name=frmAss action="xt/xt_update.asp?Id_user=<%=Id_User%>" method="POST">
		La procedura di aggiornamento liste procedera' in background e potrebbe richiedere qualche minuto 
		per essere completata.<br>
		Durante lo svolgimento di questa operazione non sara' possibile utilizzare il sistema di help ne'
		modificare le associazioni.<br><br>
		<div align="center">
			<input type="submit" value="Avvia Aggiornamento Liste">
		</div>
	</form>
	<%
End If
%>
</div>
</body>
</html>