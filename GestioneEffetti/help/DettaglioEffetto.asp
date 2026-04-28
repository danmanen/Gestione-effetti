<%
'§:  id:10 § cat:HELP § help:0 § ver:1.0 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<html>
<head>
	<title>Help Sistema Effetti</title>
	<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<body bgcolor="#FFFFE1">
<h2>Dettaglio effetto</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare il dettaglio di un effetto e i dati sintetici
del relativo trassato.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;e' divisa in due sezioni:</p>
<ul>
  <li>dati generici effetto, sono riportati i dati identificativi dell'effetto:
    <ul>
      <li>Tipo, e' indicato la tipologia (a scadenza, a garanzia)</li>
      <li>Stato, indica lo stato in cui si trova l'effetto in quel momento</li>
      <li>Stato incasso, indica lo stato in cui si trova l'incasso in quel
        momento</li>
      <li>Data caricamento e scadenza</li>
      <li>Bruciante, indica se l'effetto e' bruciante (scadenza &lt; 30 gg.)</li>
      <li>Destinatario</li>
      <li>Banca appoggio</li>
      <li>Importo effetto, indica l'importo del singolo effetto</li>
      <li>Importo allegati, indica l'importo totale di tutti gli effetti
        caricati su un determinato contratto</li>
      <li>Importo bollo</li>
      <li>Spese</li>
    </ul>
  </li>
  <li>dati trassato: sono riportati i dati sintetici del trassato
    <ul>
      <li>Nominativo</li>
      <li>Indirizzo</li>
    </ul>
  </li>
</ul>
</body>
</html>




