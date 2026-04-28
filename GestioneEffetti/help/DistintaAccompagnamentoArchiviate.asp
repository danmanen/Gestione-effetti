<%
'§:  id:30 § cat:HELP § help:0 § ver:1.0 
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
<h2>Distinta di Accompagnamento Archiviata</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare le Distinte di Accompagnamento Archiviate.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una tabella contenente il dettaglio degli effetti contenuti nella stessa
distinta di accompagnamento; nella prima colonna e' presente un campo
anno/numero della distinta di accompagnamento (campo collegamento che consentono di esplodere il
dettaglio), di seguito e' riportata la data di creazione, l'addetto che l'ha
prodotta, quella di invio, la data di ricevimento, l'addetto che l'ha ricevuta,
il numero di effetti presenti in distinta ed il loro valore.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533" height="19">
  
  <TR>
    <TD width="103" height="1"><strong>Ritorna</strong></TD>
    <TD width="414" height="1">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>




