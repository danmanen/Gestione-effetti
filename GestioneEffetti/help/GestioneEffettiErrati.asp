<%
'§:  id:20 § cat:HELP § help:0 § ver:1.0 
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
<h2>Gestione effetti errati</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare e di gestire gli effetti ritornati errati.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una tabella contenente gli effetti ritornati errati,
e' possibile rendere questi effetti nuovamente validi per un nuovo inserimento
in distinta o stornarli definitivamente.&nbsp;</p>
<p>Nella prima colonna e' presente un campo per inserire il segno
di spunta e selezionare il singolo effetto, nella seconda e' riportato l'Identificativo
effetto che e' un campo collegamento e consente l'esplosione di dettaglio dello
stesso effetto, poi e' riportato il cliente, il trassato, l'importo, l'Ura di
validazione, la
scadenza dell'effetto e lo stato dell'incasso.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>Stornato</strong>  </TD>
    <TD width="447">Permette di escludere definitivamente l'effetto</TD></TR>
  
  <TR>
    <TD width="175"><b>Archiviato</b>  </TD>
    <TD width="447">Permette di rendere nuovamente disponibile l'effetto per
      l'inserimento in distinta di presentazione</TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>




