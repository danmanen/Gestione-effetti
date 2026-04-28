<%
'§:  id:3 § cat:HELP § help:0 § ver:1.0 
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
<h2>Risultato ricerca per singolo contratto</h2>
<h4>Obiettivo:</h4>
La pagina  visualizza il risultato della ricerca per Contratto.&nbsp;
<p><b>Descrizione della pagina</b></p>
<p>La pagina presenta il risultato della ricerca che soddisfano i parametri 
inseriti, è riportato il nominativo del
trassato, il numero contratto (campo collegamento che consente di entrare nel 
dettaglio delle cambializzazioni caricate sullo stesso contratto) e il nome del 
cliente. Cliccando sul campo contratto si accede alla
gestione dei singoli effetti (storno, restituzione, cambio titolarità del
contratto, modifica della banca di appoggio, impostazione degli effetti ad 
&quot;Archiviati&quot;, inoltre è possibile accedere alle modifiche delle scadenze effetti 
e dati trassato).</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>