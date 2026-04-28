<%
'§:  id:44 § cat:HELP § help:0 § ver:1.0 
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
<h2>Dettaglio distinta contabile</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare su di una distinta contabile.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una testata dove sono riportati i dati sintetici della 
contabile, di seguito è riportata una tabella dove sono riportati gli effetti 
riferiti agli addebiti della contabile.<br>
Nella prima colonna è presente un campo dove inserire il segno di spunta per 
selezionare il singolo effetto (questo campo è presente solamente se la 
contabile è in stato &quot;In preparazione&quot;, di seguito il codice effetto che e' un campo collegamento
che consente di visualizzare il dettaglio del singolo effetto,  il trassato,  l'importo dell'effetto, 
l'UGC di validazione, le date di emissione e scadenza dell'effetto, gli stati 
dell'effetto e dell'incasso ed, infine, la causale: insoluto - protesto - richiamo - 
decurtato.<br>
</p>
<h4>Descrizione dei pulsanti (i pulsanti, escluso Ritorna, sono presenti 
solamente se la contabile è in fase di preparazione):</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="535">
  
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="344">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<p><u><b>Dati contabile</b></u></p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="103"><b>Modifica</b></TD>
    <TD width="414">Permette di accedere alla funzione di modifica dei dati 
    contabili</TD></TR>
  </TABLE>
<p><u><b>Effetti nella contabile</b></u></p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="103"><b>Escludi</b></TD>
    <TD width="414">Permette di escludere un effetto dalla contabile</TD></TR>
  
  <TR>
    <TD width="103"><b>Modifica</b></TD>
    <TD width="414">Permette di accedere alla funzione di modifica dei dati 
    relativi al singolo effetto</TD></TR>
  <TR>
    <TD width="103"><strong>Ricerca</strong></TD>
    <TD width="414">Permette di accedere alla funzione di ricerca effetti da 
    includere nella contabile</TD></TR></TABLE>
</body>
</html>