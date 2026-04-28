<%
'§:  id:27 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista effetti inseribili nella distinta di richiamo</h2>
<h4>Obiettivo:</h4>
La pagina permette di selezionare gli effetti da inserire in una distinta.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta la lista degli effetti disponibili per essere inseriti in
una distinta; nella prima colonna e' presente un campo che consente
l'inserimento del segno di spunta per selezionare il singolo effetto, nella
seconda e' riportato l'Id effetto (campo collegamento che consente di esplodere il dettaglio
del singolo effetto) e di seguito il richiedente, l'importo, la scadenza
dell'effetto, il riferimento della distinta di presentazione e la data di
presentazione.&nbsp;</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="131"><b>Inserisci effetti selezionati</b>  </TD>
    <TD width="386">Permette di inserire gli effetti selezionati nella distinta
      di accompagnamento in preparazione</TD></TR>
  <TR>
    <TD width="131"><strong>Ritorna</strong></TD>
    <TD width="386">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>




