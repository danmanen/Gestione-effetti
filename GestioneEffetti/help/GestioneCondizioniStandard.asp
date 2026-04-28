<%
'§:  id:32 § cat:HELP § help:0 § ver:1.0 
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
<h2>Gestione condizioni standard</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare e modificare le condizioni contabili
impostate per Fiditalia e Sogefactor.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta le condizioni impostate al momento.</p>
<h4>Descrizione dei campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="636">
  
  <TR>
    <TD width="175"><b><u>Fiditalia</u></b>  </TD>
    <TD width="445">&nbsp;</TD></TR>
  
  <TR>
    <TD width="175"><b><font color="#FF0000">Giorni limite brucianti</font></b>  </TD>
    <TD width="445">Permette di inserire il numero di giorni che determina il
      limite per considerare bruciante un effetto, il conteggio dei giorni è
      effettuato sulla data scadenza</TD></TR>
  
  <TR>
    <TD width="175"><b><font color="#FF0000">Giorni valuta</font></b>  </TD>
    <TD width="445">Permette di definire dopo quanti giorni dall'incasso un
      effetto sarà accreditato</TD></TR>
  
  <TR>
    <TD width="175"><b><font color="#FF0000">Giorni limite archivio</font></b>  </TD>
    <TD width="445">Permette di&nbsp;stabilire per quanti giorni le distinte, di
      tutte le tipologie, una volta chiuse, completate, ecc.,&nbsp; restano visibili nel sistema</TD></TR>
  
  </TABLE>
<h4><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></h4>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><b>Conferma</b>  </TD>
    <TD width="447">Permette di confermare l'inserimento/variazione dei
      parametri
    </TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR>
</TABLE>
</body>
</html>