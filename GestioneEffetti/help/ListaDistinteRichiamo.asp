<%
'§:  id:21 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista distinte di richiamo&nbsp;</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulle distinte richiamate.
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;l'elenco delle distinte richiamate al momento
esistenti, e' composta da una tabella dove nella prima colonna e' presente un campo dove
inserire il segno di spunta per selezionare la singola distinta, di seguito:
anno/numero (campo collegamento che consente di esplodere il dettaglio della singola distinta)
che indica il numero progressivo di distinta nell'arco dell'anno, data ed addetto di
preparazione della distinta, data invio, numero di effetti e valore, banca e
stato della distinta.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><b>Nuova</b>  </TD>
    <TD width="447">Permette di accedere alla maschera di creazione di una nuova distinta</TD></TR>
  <TR>
    <TD width="175"><b>Crea distinta</b></TD>
    <TD width="447">Permette di inserire una nuova distinta</TD></TR>
  <TR>
    <TD width="175"><b>Annulla</b></TD>
    <TD width="447">Permette di annullare il processo di inserimento di una
      nuova distinta</TD></TR>
  <TR>
    <TD width="175"><b>Completa</b></TD>
    <TD width="447">Permette di porre a &quot;presentata&quot; una distinta,
      questa funzione chiude il processo di richiamo</TD></TR>
  <TR>
    <TD width="175"><b>Elimina</b></TD>
    <TD width="447">Permette di eliminare una distinta</TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<h4>Descrizione dei campi</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>Ufficio di destinazione</strong>  </TD>
    <TD width="447">Permette di selezionare l'Ufficio destinatario della distinta
      richiamata</TD></TR>
  
  <TR>
    <TD width="175"><b>Banca di presentazione</b>  </TD>
    <TD width="447">Permette di selezionare, tramite menu a tendina, la banca di
      presentazione</TD></TR>
  
</TABLE>
</body>
</html>




