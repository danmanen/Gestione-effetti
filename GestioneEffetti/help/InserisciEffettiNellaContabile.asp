<%
'§:  id:31 § cat:HELP § help:0 § ver:1.0 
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
<h2>Inserisci effetto nella contabile</h2>
<h4>Obiettivo:</h4>
La pagina permette di inserire la causale dell'effetto e le spese addebitate 
riportati nella contabile.<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una testata dove è riportato il numero identificativo 
della contabile e di seguito è presente una maschera dove si possono inserire le spese relative 
all'effetto selezionato, nell'ultima casella della maschera è presente un campo combo dove si 
deve selezionare la causale dell'effetto riportato nella contabile.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="131"><b>Conferma</b></TD>
    <TD width="386">Permette di registrare l'esito e le spese</TD></TR>
  <tr>
    <TD width="131"><strong>Ritorna</strong></TD>
    <TD width="386">Permette di tornare alla pagina precedente</TD>
  </tr>
</TABLE>
<h4>Descrizione campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="97"><b>Insoluto</b></TD>
    <TD width="420">Va inserito il valore addebitato per un effetto insoluto</TD></TR>
  
  <TR>
    <TD width="97"><b>Protestato</b></TD>
    <TD width="420">Va inserito il valore addebitato per un effetto protestato</TD></TR>
  
  <TR>
    <TD width="97"><b>Richiamo</b></TD>
    <TD width="420">Va inserito il valore addebitato per un effetto richiamato</TD></TR>
  
  <TR>
    <TD width="97"><b>Commissione</b></TD>
    <TD width="420">Vanno inserite le commissioni addebitate dalla banca</TD></TR>
  
  <TR>
    <TD width="97"><b>Causale</b></TD>
    <TD width="420">Va inserita la causale di addebito: Insoluto, Richiamato, 
    Protestato, Decurtato</TD></TR>
  
  </TABLE>
<p>&nbsp;</p>
</body>
</html>