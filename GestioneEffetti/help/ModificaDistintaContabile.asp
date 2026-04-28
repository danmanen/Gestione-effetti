<%
'§:  id:15 § cat:HELP § help:0 § ver:1.0 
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
<h2>Modifica distinta contabile</h2>
<h4>Obiettivo:</h4>
La pagina permette di modificare i dati  contabili (totali) della distinta.<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;il dettaglio di una distinta contabile.</p>
<p>E' possibile effettuare le necessarie modifiche ai dati e confermare
l'operazione.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>Conferma</strong>  </TD>
    <TD width="447">Permette di confermare le modifiche effettuate</TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<p><b>Descrizione dei campi</b></p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <tr>
    <TD width="175"><b>Banca e conto</b>  </TD>
    <TD width="447">Permette di indicare, tramite menu a tendina, la banca ed il conto corrente</TD>
  </tr>
  
  <TR>
    <TD width="175"><b>Data valuta</b>  </TD>
    <TD width="447">Permette di indicare la data&nbsp;</TD></TR>
  
  <TR>
    <TD width="175"><b>Totale Allegati</b>  </TD>
    <TD width="447">Permette di indicare la somma degli importi degli effetti
      allegati alla contabile</TD></TR>
  
  <tr>
    <TD width="175"><b>Numero allegati</b>  </TD>
    <TD width="447">Permette di indicare il numero allegati</TD>
  </tr>
  <tr>
    <TD width="175"><b>Spese postali</b>  </TD>
    <TD width="447">Permette di indicare le spese postali</TD>
  </tr>
  
  <TR>
    <TD width="175"><b>Spese bancarie</b>  </TD>
    <TD width="447">Permette di indicare il totale delle spese bancarie</TD></TR>
  
  <TR>
    <TD width="175"><b>Spese protesto</b>  </TD>
    <TD width="447">Permette di indicare le spese di protesto</TD></TR>
  
  <TR>
    <TD width="175"><b>Commissioni</b>  </TD>
    <TD width="447">Permette di indicare le spese di commissione</TD></TR>
</TABLE>
</body>
</html>