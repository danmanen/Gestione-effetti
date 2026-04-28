<%
'§:  id:40 § cat:HELP § help:0 § ver:1.0 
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
<h2>Report effetti presentati</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare il Report (in Euro) degli effetti presentati
dai differenti utenti (Ura, Servizio Incassi, ESI).&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una serie di tabelle, una per ogni Utente abilitato
alla presentazione degli effetti. I dati sono presentati raggruppati per:</p>
<ul>
  <li>Mese
  </li>
  <li>Importo (valore effetti)
  </li>
  <li>Numero effetti
  </li>
  <li>Totale importo (somma di tutti i mesi) per utente
  </li>
  <li>Totale numero effetti (somma di tutti i mesi) per utente
  </li>
  <li>Totale importo generale
  </li>
  <li>Totale numero generale
  </li>
</ul>
<p><b>Descrizione dei pulsanti:</b></p>
<table border="1" cellPadding="1" cellSpacing="1" width="75%">
  <tr>
    <td><strong>Ritorna</strong></td>
    <td>Permette di tornare alla pagina precedente</td>
  </tr>
</table>
</body>
</html>




