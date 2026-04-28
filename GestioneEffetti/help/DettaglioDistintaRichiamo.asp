<%
'§:  id:26 § cat:HELP § help:0 § ver:1.0 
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
<h2>Dettaglio distinta di richiamo</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulla distinta di presentazione.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una testata dove sono riportati i dati di sintesi della
distinta, di seguito e' presente una tabella contenente il dettaglio degli
effetti contenuti nella stessa distinta di richiamo; nella prima colonna
e' presente un campo per inserire il segno di spunta e selezionare la singola
distinta, nella seconda sono presenti gli Identificativi contratto ed effetto
(campi collegamento
che consentono di esplodere i rispettivi dettagli), di seguito e'
riportato il trassato, l'importo dell'effetto, l'Ugc di validazione, la data di
caricamento e quella di scadenza.</p>
<h4>Descrizione dei pulsanti:</h4>
<table border="1" cellPadding="1" cellSpacing="1" width="533">
  <tr>
    <td width="113"><b>Escludi</b></td>
    <td width="404">Permette di escludere un effetto dalla distinta</td>
  </tr>
  <tr>
    <td width="113"><b>Includi&nbsp; </b></td>
    <td width="404">Permette di accedere alla lista degli effetti disponibili
      non inseriti ancora in alcuna distinta</td>
  </tr>
  <tr>
    <td width="113"><strong>Ritorna</strong></td>
    <td width="404">Permette di tornare alla pagina precedente</td>
  </tr>
</table>
</body>
</html>