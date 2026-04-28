<%
'§:  id:17 § cat:HELP § help:0 § ver:1.0 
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
<h2>Ricerca effetti per distinta contabile</h2>
<h4>Obiettivo:</h4>
La pagina permette di ricercare un effetto in due modalità differenti:
<ul>
  <li>per effetto: scadenza ed importo
all'interno di una distinta contabile, lo scopo e' quello di ritrovare nel
sistema effetti delle cambiali tornate insolute o richiamate sulla base dei 
  parametri inseriti.</li>
  <li>per numero progressivo, trattasi di una ricerca fatta sul numero 
  identificativo dell'effetto della vecchia gestione in Access.</li>
</ul>
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta due differenti finestre dove devono essere inseriti i parametri di
ricerca, nella prima:</p>
<ul>
  <li>Data scadenza</li>
  <li>Importo</li>
  <li>Contratto</li>
</ul>
<p>nella seconda:&nbsp;</p>
<ul>
  <li>Progressivo</li>
</ul>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><b>Ricerca effetti</b></TD>
    <TD>Permette di dare il via al processo di ricerca</TD></TR>
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR></TABLE>
<h4>Descrizione dei campi</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><b><font color="#FF0000">Data scadenza</font></b></TD>
    <TD>Permette di impostare la data di scadenza dell'effetto da ricercare</TD></TR>
  
  <TR>
    <TD><strong><font color="#FF0000">Importo</font></strong></TD>
    <TD>Permette di impostare il valore dell'importo dell'effetto da ricercare</TD></TR>
  
  <TR>
    <TD><b>Divisa</b></TD>
    <TD>Permette di indicare la divisa tra Lire/Euro</TD></TR>
  
  <TR>
    <TD><b>Contratto</b></TD>
    <TD>Permette di effettuare la ricerca per singolo effetto, la ricerca per
      contratto deve comunque prevedere l'inserimento dei due parametri
      obbligatori</TD></TR>
  
  <TR>
    <TD><b><font color="#FF0000">Progressivo</font></b></TD>
    <TD>Permette di inserire il numero identificativo dell'effetto della vecchia
      gestione di Access per poterlo lavorare con la nuova procedura di Gestione
      Effetti</TD></TR></TABLE>
<p><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></p>
</body>
</html>