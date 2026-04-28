<%
'§:  id:38 § cat:HELP § help:0 § ver:1.0 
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
<h2>Report effetti in archivio</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare i Report (in Euro) degli effetti archiviati,
errati o restituiti, in carico al Servizio Incassi.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una tabella con i dati suddivisi per utente di
provenienza (Ura, ESI o dello stesso INC). I dati sono presentati raggruppati
per anno di scadenza effetto e con i seguenti dettagli:</p>
<ul>
  <li>Effetti archiviati:
    <ul>
      <li>Da incassare</li>
      <li>Stornati</li>
    </ul>
  </li>
  <li>Errati
    <ul>
      <li>Da incassare</li>
      <li>Stornati</li>
    </ul>
  </li>
  <li>Effetti restituiti
    <ul>
      <li>Insoluti</li>
      <li>Protestati</li>
      <li>Richiamati</li>
    </ul>
  </li>
</ul>
<p>Di ogni voce di dettaglio i valori sono totalizzati per valore e quantità e
per totale generale.</p>
</body>
</html>




