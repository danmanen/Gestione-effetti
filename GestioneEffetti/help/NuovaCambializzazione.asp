<%
'§:  id:36 § cat:HELP § help:0 § ver:1.0 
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
<h2>Nuova cambializzazione</h2>
<h4>Obiettivo:</h4>
La pagina permette di ricercare un contratto per il quale si vuole inserire un nuova cambializzazione.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una maschera dove è possibile inserire il contratto 
per il quale si vuole inserire la cambializzazione e di accedere alla pagina di
caricamento effetti.</p>
<h4>Descrizione dei campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="605">
  
  <TR>
    <TD width="143"><b><font color="#FF0000">Contratto</font></b></TD>
    <TD width="446">Permette di inserire il contratto</TD></TR>
  
  <TR>
    <TD width="143"><b>Tipo</b></TD>
    <TD width="446">Permette di inserire, tramite menu a tendina, il tipo di 
    cambializzazione. A scadenza, se esiste una data di scadenza, a vista se non 
    c'e' una data ed è indicato a vista. In questo caso l'inserimento sarà di 
    un singolo effetto.</TD></TR></TABLE>
<h4><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></h4>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><b>Inserisci</b></TD>
    <TD>Permette di dare il via all'inserimento di una testata di
      cambializzazione e di accedere alla maschera di inserimento dei dati di
      dettaglio</TD></TR>
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>