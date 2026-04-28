<%
'§:  id:29 § cat:HELP § help:0 § ver:1.0 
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
<h2>Dettaglio Distinta di Accompagnamento Archiviata</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare le Distinte di Accompagnamento Archiviate.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una testata dove sono riportati i dati di sintesi della
distinta, di seguito e' presente una tabella contenente il dettaglio degli effetti contenuti nella stessa
distinta di accompagnamento; nella prima colonna e' presente un campo
contratto/effetto (campi collegamento che consentono di esplodere i rispettivi
dettagli), di seguito è riportato il trassato, l'importo dell'effetto, l'Ugc di
validazione, la data di caricamento e quella di scadenza, gli stati dell'effetto
e dell'incasso.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533" height="19">
  
  <TR>
    <TD width="103" height="1"><strong>Ritorna</strong></TD>
    <TD width="414" height="1">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>