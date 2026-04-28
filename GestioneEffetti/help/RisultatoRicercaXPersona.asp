<%
'§:  id:2 § cat:HELP § help:0 § ver:1.0 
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
<h2>Risultato ricerca per persona</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare una ricerca per Cliente o per Trassato.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta il risultato della ricerca riportando il/i nominativo del
trassato, quello/i dei clienti che soddisfano i parametri inseriti ed il numero contratto. Il campo Id.
Contratto e' un
collegamento che consente di visualizzarne il dettaglio e di accedere alla
gestione dei singoli effetti (stornare, rendere, cambio titolarità del
contratto).</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>