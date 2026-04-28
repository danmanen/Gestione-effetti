<%
'§:  id:11 § cat:HELP § help:0 § ver:1.0 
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
<h2>&nbsp;&nbsp;&nbsp; Lista distinte di accompagnamento ricevute</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulle distinte di accompagnamento
ricevute.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;l'elenco delle distinte di accompagnamento ricevute al momento
esistenti, e' composta da una tabella dove la prima colonna e' un campo dove
inserire il segno di spunta per selezionare la singola distinta, di seguito:
anno/numero (campo collegamento che consente di operare sulla singola distinta)
che indica il numero progressivo di distinta nell'arco dell'anno, data ed addetto di
preparazione della distinta, data invio, numero di effetti e valore e stato della distinta.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><b>Archivia</b>  </TD>
    <TD width="447">Permette di accettare la distinta ricevuta, l'accettazione
      della distinta pone il suo stato ad &quot;Archiviata&quot;.</TD></TR>
  
  <TR>
    <TD width="175"><b>Respingi</b>  </TD>
    <TD width="447">Permette di restituire la distinta al mittente.</TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>




