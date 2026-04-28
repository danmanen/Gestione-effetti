<%
'§:  id:39 § cat:HELP § help:0 § ver:1.0 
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
<h2>Report effetti restituiti</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare i Report (in Euro) degli effetti restituiti
dalla banca.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una tabella con i dati suddivisi per utente di
provenienza (Ura, ESI). I dati sono presentati raggruppati
per anno di scadenza effetto e con i seguenti dettagli:</p>
<ul>
  <li>Effetti accreditati
  </li>
  <li>Insoluti
  </li>
  <li>Resi
  </li>
  <li>Stornati
  </li>
  <li>Richiamati
  </li>
</ul>
<p>Di ogni voce di dettaglio i valori sono totalizzati per valore e quantità e
per totale generale.</p>
<p><b>Descrizione dei pulsanti:</b></p>
<table border="1" cellPadding="1" cellSpacing="1" width="75%">
  <tr>
    <td><strong>Ritorna</strong></td>
    <td>Permette di tornare alla pagina precedente</td>
  </tr>
</table>
<p>&nbsp;</p>
</body>
</html>




