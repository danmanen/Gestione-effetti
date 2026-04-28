<%
'§:  id:33 § cat:HELP § help:0 § ver:1.0 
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
<h2>Gestione banche di presentazione</h2>
<h4>Obiettivo:</h4>
La pagina permette di inserire o modificare  le banche per la
presentazione degli effetti per Fiditalia.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una tabella dove nella prima colonna c'e' un campo dove
inserire il segno di spunta per selezionare la banca, di seguito:
l'organizzazione, l'ABI-CAB, l'indicazione della disponibilità a presentare, le 
spese di presentazione, il numero di conto, il nominativo
dell'istituto e l'indirizzo dello sportello.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><b>Modifica</b>  </TD>
    <TD width="447">Permette di accedere alla funzione di modifica
    </TD></TR>
  
  <TR>
    <TD width="175"><b>Inserisci</b>  </TD>
    <TD width="447">Permette di accedere alla funzione di inserimento
    </TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR>
</TABLE>
</body>
</html>