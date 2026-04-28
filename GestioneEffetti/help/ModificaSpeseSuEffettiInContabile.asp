<%
'§:  id:10 § cat:HELP § help:0 § ver:1.0 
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
<h2>Modifica spese su effetti in una contabile</h2>
<h4>Obiettivo:</h4>
La pagina permette di modificare le spese già 
registrate nel sistema.<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una tabella dove nella prima colonna è riportato l'Id. 
contratto (che è un campo collegamento che consente di visualizzare il dettaglio 
del contratto), quindi il trassato e l'importo 
dell'effetto. In aggiunta a queste informazioni sono riportati i campi dove indicare le relative spese 
presenti nella contabile della banca: Insoluto, Protesto, Richiamo e 
Commissioni. Infine è presente un campo combo dove deve essere selezionata la 
causale: Insoluto, Protestato, Richiamato o Decurtato.</p>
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
    <TD width="175"><b>Insoluto</b></TD>
    <TD width="447">Permette di modificare le spese di insoluto</TD>
  </tr>
  
  <TR>
    <TD width="175"><b>Protestato</b></TD>
    <TD width="447">Permette di modificare le spese di protesto</TD></TR>
  
  <TR>
    <TD width="175"><b>Richiamato</b></TD>
    <TD width="447">Permette di modificare le spese di richiamo</TD></TR>
  
  <tr>
    <TD width="175"><b>Commissioni</b></TD>
    <TD width="447">Permette di modificare le commissioni addebitate dalla banca</TD>
  </tr>
  <tr>
    <TD width="175"><b>Causale</b></TD>
    <TD width="447">Permette di modificare la causale</TD>
  </tr>
  
  </TABLE>
</body>
</html>