<%
'§:  id:23 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista effetti inseribili nella distinta di presentazione</h2>
<h4>Obiettivo:</h4>
La pagina permette di selezionare gli effetti da inserire in una distinta di 
presentazione, <b>sono inseribili solamente effetti di una sola scadenza</b>.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta la lista degli effetti disponibili per essere inseriti in
una distinta di presentazione; nella prima colonna e' presente un campo che consente
l'inserimento del segno di spunta per selezionare la scadenza, nella
seconda è riportata la scadenza quindi il numero effetti con quella scadenza ed 
il relativo valore.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="131"><b>Inserisci scadenza selezionata</b>  </TD>
    <TD width="386">Permette di inserire la scadenza selezionata nella distinta
      di presentazione in preparazione</TD></TR>
  <TR>
    <TD width="131"><strong>Ritorna</strong></TD>
    <TD width="386">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>