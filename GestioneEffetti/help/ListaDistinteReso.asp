<%
'§:  id:13 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista distinte di reso&nbsp;</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulle distinte di reso.&nbsp;E'
possibile creare una nuova distinta, completarla o eliminarla.
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;l'elenco delle distinte di reso al momento
esistenti, è composta da una tabella dove nella prima colonna è presente un campo dove
inserire il segno di spunta per selezionare la singola distinta, di seguito:
anno/numero (campo collegamento che consente di esplodere il dettaglio della singola distinta)
che indica il numero progressivo di distinta nell'arco dell'anno, data ed addetto di
preparazione della distinta, data invio, numero di effetti e valore, stato della
distinta e destinatario.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>Elimina</strong>  </TD>
    <TD width="447">Permette di eliminare una distinta, sono eliminabili solo le
      distinte in stato &quot;In Preparazione&quot;</TD></TR>
  
  <TR>
    <TD width="175"><b>Nuova</b>  </TD>
    <TD width="447">Permette di iniziare il processo di creazione di una nuova distinta</TD></TR>
  <TR>
    <TD width="175"><b>Riprendi in carico</b></TD>
    <TD width="447">Permette di riprendere in carico una distinta rifiutata
      dall'Ugc</TD></TR>
  <TR>
    <TD width="175"><b>Completa</b></TD>
    <TD width="447">Permette di porre la distinta nello stato di completata e di
      inviarla all'ufficio destinatario</TD></TR>
  <TR>
    <TD width="175"><b>Crea distinta</b></TD>
    <TD width="447">Permette di inserire una nuova distinta</TD></TR>
  <TR>
    <TD width="175"><b>Annulla</b></TD>
    <TD width="447">Permette di annullare il processo di inserimento di una
      nuova distinta</TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<h4>Descrizione dei campi</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>Ufficio di destinazione</strong>  </TD>
    <TD width="447">Permette di selezionare (tramite menu a tendina) l'Ufficio destinatario della distinta</TD></TR>
  
</TABLE>
</body>
</html>