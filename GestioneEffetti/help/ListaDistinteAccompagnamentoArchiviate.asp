<%
'§:  id:43 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista distinte di accompagnamento&nbsp;archiviate</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare le distinte di accompagnamento archiviate
presso INC.
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta la lista delle distinte di accompagnamento al momento
archiviate presso INC, i dati riportati sono in una tabella dove la prima colonna 
è un campo
collegamento tramite il quale è possibile visualizzare il dettaglio della
distinta, di seguito: Predisposizione (addetto e data), data invio, ricezione
(data e addetto), allegati trasmessi (numero effetti e loro valore). Nella lista 
sono presenti unicamente le distinte archiviate da un numero di giorni inferiore 
nelle condizioni standard</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>