<%
'§:  id:18 § cat:HELP § help:0 § ver:1.0 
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
<h2>Ricerca distinta di presentazione per riferimento bancario</h2>
<h4>Obiettivo:</h4>
La pagina permette di ricercare una distinta di presentazione inserendo il 
riferimento attribuito dalla banca alla stessa distinta di presentazione. Il 
risultato atteso è la visualizzazione della distinta di presentazione legata a 
quel riferimento.<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una maschera dove inserire il riferimento della distinta.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><b>Cerca</b></TD>
    <TD>Permette di dare il via al processo di ricerca</TD></TR>
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR></TABLE>
<h4>Descrizione dei campi</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><b>Riferimento</b></TD>
    <TD>Permette di inserire il codice di riferimento della distinta</TD></TR>
  
  </TABLE>
<p>&nbsp;</p>
</body>
</html>