<%
'§:  id:192 § cat:HELP § help:0 § ver:1.0 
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
		BODY { text-align:left; list-style-type:disc }
		TABLE { border:1px solid black; border-collapse:collapse; margin-bottom: 4px; }
		TD { border:1px solid gray; padding: 2px; margin: 0px;}
	</style>
</head>
<body bgcolor="#FFFFE1">
<h2>Quadrature</h2>
<h4>Obiettivo:</h4>
La pagina permette di aggiornare le quadrature tra la contabilità (Formula) e il 
sistema GE (gestionale).<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;quattro tabelle, una per ogni conto contabile da quadrare, 
dove nella testata è riportato il codice del conto (0410 - 0414 - 0501 - 1212).<br>
Nella prima colonna è riportato il mese di riferimento per il quale è stata 
richiesta la quadratura, nella seconda sono riportati i movimenti gestionali 
(Dare, Avere e Totale), poi i movimenti automatici (Dare, Avere e Totale) ed, 
infine, quelli manuali (Dare, Avere e Totale), nell'ultima colonna è riportato 
il saldo del conto.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR>
  
  <TR>
    <TD><strong>Aggiorna quadrature</strong></TD>
    <TD>Permette di avviare le quadrature contabili</TD></TR></TABLE>
</body>
</html>