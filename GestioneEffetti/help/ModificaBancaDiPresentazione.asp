<%
'§:  id:49 § cat:HELP § help:0 § ver:1.0 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
	<title>Help Sistema Effetti</title>
	<link rel="stylesheet" type="text/css" href="/effetti_style.css">
	<style>
		BODY { text-align:left; }
		TABLE { border:1px solid black; border-collapse:collapse; margin-bottom: 4px; }
		TD { border:1px solid gray; padding: 2px; margin: 0px;}
	</style>
</head>
<body bgcolor="#FFFFE1">
<h2>Modifica banca</h2>
<h4>Obiettivo:</h4>
La pagina permette di modificare i dati della banca.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta tutti i dati della banca, quelli per i quali è possibile 
apportare delle modifiche sono: spese di 
presentazione,
divisa, organizzazione, numero conto, codice conto Coge, giorni valuta 
presentazione, giorni di valuta accredito, attivazione (flag) come banca di presentazione e campo Note.&nbsp;</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><b>Conferma</b>  </TD>
    <TD width="447">Permette di confermare le modifiche apportate
    </TD></TR>
  
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR>
</TABLE>
</body>
</html>