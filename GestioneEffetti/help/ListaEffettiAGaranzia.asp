<%
'§:  id:18 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista effetti a garanzia</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sugli effetti a garanzia.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una tabella contenente la lista degli effetti a garanzia al momento presenti.</p>
<p>La tabella riporta nella prima colonna un campo per inserire il segno di
spunta per selezionare il singolo effetto, nella seconda gli identificativi
contratto ed effetto (campi collegamento che consentono di accedere ai
rispettivi dettagli), il cliente, il trassato,
l'importo, la scadenza e la banca.&nbsp;</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="131"><b>Modifica</b>  </TD>
    <TD width="386">Permette di accedere alla funzione di modifica effetti a garanzia&nbsp;</TD></TR>
  
  <TR>
    <TD width="131"><b>Nuovo</b>  </TD>
    <TD width="386">Permette di accedere alla funzione di inserimento di un nuovo effetto a garanzia</TD></TR>
  <TR>
    <TD width="131"><strong>Ritorna</strong></TD>
    <TD width="386">Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>




