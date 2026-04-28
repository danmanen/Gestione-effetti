<%
'§:  id:14 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista distinte contabili</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulle distinte di contabili.&nbsp;E'
possibile creare una nuova distinta, completarla, modificarla o eliminarla.
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;l'elenco delle distinte di reso al momento
esistenti, è composta da una tabella dove nella prima colonna è presente un campo dove
inserire il segno di spunta per selezionare la singola distinta, di seguito:
anno/numero (campo collegamento che consente di esplodere il dettaglio della singola distinta)
che indica il numero progressivo di distinta nell'arco dell'anno, data ed addetto di
preparazione della distinta, numero di effetti e valore, stato della
distinta, spese bancarie/postali e totali di protesto e di commissioni.</p>
<p>Per inserire una nuova distinta, dopo aver selezionato il pulsante Nuova, viene aperta una finestra 
dove devono essere inserirti tutti i dati relativi alla
distinta (cfr. <u><b>Descrizione dei campi</b></u> di seguito).</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>Elimina</strong>  </TD>
    <TD width="447">Permette di eliminare una distinta, sono eliminabili solo le
      distinte in stato &quot;In Preparazione&quot;</TD></TR>
  
  <TR>
    <TD width="175"><b>Crea</b>  </TD>
    <TD width="447">Permette di iniziare il processo di creazione di una nuova distinta</TD></TR>
  <TR>
    <TD width="175"><b>Completa</b></TD>
    <TD width="447">Permette di porre la distinta nello stato di &quot;Archiviata&quot;;
      questa funzione chiude il processo di determinati effetti ed attiva una
      serie di controlli ed aggiornamenti:  gestionali, contabili
      sulla scheda cliente, controlli sul numero di protesti, aggiornamento
      stati, ecc. Il completamento della distinta sgancia i movimenti contabili 
    verso la contabilità</TD></TR>
  <TR>
    <TD width="175"><b>Modifica</b></TD>
    <TD width="447">Permette di accedere alla funzione di modifica</TD></TR>
  <TR>
    <TD width="175"><b>Crea contabile</b></TD>
    <TD width="447">Permette di inserire una nuova distinta</TD></TR>
  <TR>
    <TD width="175"><b>Annulla</b></TD>
    <TD width="447">Permette di annullare il processo di inserimento di una
      nuova distinta</TD></TR>
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<h4>Descrizione dei campi</h4>
<p><b><u>I campi saranno visualizzati solamente se viene selezionato il tasto
crea</u></b></p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638" height="225">
  
  <tr>
    <TD width="175" height="19"><b><font color="#FF0000">Banca e conto</font></b>  </TD>
    <TD width="447" height="19">Permette di indicare, tramite menu a tendina, la Banca ed il
      conto corrente</TD>
  </tr>
  
  <TR>
    <TD width="175" height="19"><strong><font color="#FF0000">Divisa</font></strong>  </TD>
    <TD width="447" height="19">Permette di scegliere la divisa tra Lire ed Euro</TD></TR>
  
  <TR>
    <TD width="175" height="19"><b><font color="#FF0000">Totale allegati</font></b>  </TD>
    <TD width="447" height="19">Permette di indicare il valore dei soli effetti 
    caricati nella contabile</TD></TR>
  
  <tr>
    <TD width="175" height="19"><b><font color="#FF0000">Numero allegati</font></b>  </TD>
    <TD width="447" height="19">Permette di indicare il numero di cambiali 
    allegate nella contabile</TD>
  </tr>
  <tr>
    <TD width="175" height="19"><b><font color="#FF0000">Spese postali</font></b>  </TD>
    <TD width="447" height="19">Permette di indicare il totale spese postali 
    (somma di tutte le spese postali di tutta la distinta)</TD>
  </tr>
  <tr>
    <TD width="175" height="19"><b><font color="#FF0000">Spese bancarie</font></b>  </TD>
    <TD width="447" height="19">Permette di indicare il totale spese bancarie 
    (somma di tutte le spese bancarie di tutta la distinta)</TD>
  </tr>
  <tr>
    <TD width="175" height="19"><b><font color="#FF0000">Spese protesto</font></b>  </TD>
    <TD width="447" height="19">Permette di indicare il totale le spese di protesto 
    (somma di tutte le spese di protesto di tutta la distinta)</TD>
  </tr>
  <tr>
    <TD width="175" height="19"><b><font color="#FF0000">Commissioni</font></b>  </TD>
    <TD width="447" height="19">Permette di indicare il totale commissioni 
    (somma di tutte le commissioni della distinta)</TD>
  </tr>
  
  <TR>
    <TD width="175" height="19"><b><font color="#FF0000">Data valuta</font></b>  </TD>
    <TD width="447" height="19">Permette di inserire la data valuta della 
    distinta</TD></TR>
  
</TABLE>
<p><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></p>
</body>
</html>