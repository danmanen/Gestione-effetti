<%
'§:  id:5 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista distinte di presentazione</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulle distinte di presentazione.&nbsp;E'
possibile creare una nuova distinta, presentarla in banca o eliminarla.
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;l'elenco delle distinte di presentazione al momento
esistenti.</p>
<p>La pagina e' rappresentata da una tabella dove la prima colonna e' un campo dove
inserire il segno di spunta per selezionare la singola distinta, di seguito:
anno/numero (campo collegamento che consente di operare sulla singola distinta)
numero progressivo di distinta nell'arco dell'anno, data ed addetto di
preparazione della distinta, numero di effetti, valore e stato della distinta.</p>
<p>Al completamento di una distinta viene visualizzata una maschera dove 
inserire i dati per personalizzare la distinta.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638" height="273">
  
  <TR>
    <TD width="175" height="40"><strong>Elimina</strong>  </TD>
    <TD width="447" height="40">Permette di eliminare una distinta, sono eliminabili solo le
      distinte in stato &quot;In Preparazione&quot;</TD></TR>
  
  <TR>
    <TD width="175" height="21"><b>Presenta</b>  </TD>
    <TD width="447" height="21">Permette di accedere alla maschera di presentazione</TD></TR>
  
  <TR>
    <TD width="175" height="40"><b>Completa</b>  </TD>
    <TD width="447" height="40">Permette di dare il via al completamento della presentazione della
      distinta, e' possibile completare solamente le distinte nello stato
      &quot;In Presentazione&quot;. <b>La conferma della presentazione della 
    distinta sgancia i movimenti contabili verso la Contabilità<br>
    </b>Per completare una distinta occorre completare la maschera di 
    personalizzazione della distinta stessa</TD></TR>
  
  <TR>
    <TD width="175" height="40"><b>Completa</b> <b>Distinta</b></TD>
    <TD width="447" height="40">Permette di completare una distinta con la 
    personalizzazione</TD></TR>
  
  <TR>
    <TD width="175" height="21"><b>Nuova</b>  </TD>
    <TD width="447" height="21">Permette di dare il via al processo di inserimento di una nuova distinta</TD></TR>
  <TR>
    <TD width="175" height="19"><strong>Ritorna</strong></TD>
    <TD width="447" height="19">Permette di tornare alla pagina precedente</TD></TR>
  <TR>
    <TD width="175" height="21"><b>Crea distinta</b></TD>
    <TD width="447" height="21">Permette di creare una nuova distinta  </TD></TR>
  <TR>
    <TD width="175" height="21"><b>Annulla</b></TD>
    <TD width="447" height="21">Permette di annullare il processo di inserimento di una
      distinta</TD></TR>
  <TR>
    <TD width="175" height="59"><b>Presenta Distinta</b></TD>
    <TD width="447" height="59">Permette di presentare in banca una distinta di 
    Presentazione con i relativi effetti, la distinta viene posta nello stato
      &quot;Presentata&quot;.</TD></TR></TABLE>
<h4>Descrizione dei campi</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="637">
  
  <TR>
    <TD width="621" colspan="2">
    <p align="center"><b>Creazione di una nuova distinta</b></TD>
    </TR>
  
  <TR>
    <TD width="175"><strong>Divisa</strong>  </TD>
    <TD width="446">Permette di selezionale la divisa, al momento è disponibile 
    unicamente Euro</TD></TR>
  
  <tr>
    <TD width="175"><strong>Organizzazione</strong>  </TD>
    <TD width="446">Permette di selezionale il tipo
      Organizzazione, al momento è disponibile unicamente Fiditalia</TD>
  </tr>
  
  <tr>
    <TD width="175"><b>Banca di presentazione</b>  </TD>
    <TD width="446">Permette di selezionare, tramite menu a tendina, la banca di
      presentazione</TD>
  </tr>
  
</TABLE>
<p>&nbsp;</p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="637">
  
  <TR>
    <TD width="621" colspan="2">
    <p align="center"><b>Completa la distinta</b></TD>
    </TR>
  
  <TR>
    <TD width="175"><strong>Data Ricezione</strong></TD>
    <TD width="446">Permette di </TD></TR>
  
  <tr>
    <TD width="175"><b>Riferimento bancario</b></TD>
    <TD width="446">Permette di </TD>
  </tr>
  
  <tr>
    <TD width="175"><b>Spese di presentazione</b></TD>
    <TD width="446">Permette di </TD>
  </tr>
  
  <tr>
    <TD width="621" colspan="2">
    <p align="center"><b>Creazione di una nuova distinta</b></TD>
    </tr>
  <tr>
    <TD width="175"><strong>Divisa</strong>  </TD>
    <TD width="446">Permette di selezionale la divisa, al momento è disponibile 
    unicamente Euro</TD>
  </tr>
  <tr>
    <TD width="175"><strong>Organizzazione</strong>  </TD>
    <TD width="446">Permette di selezionale il tipo
      Organizzazione, al momento è disponibile unicamente Fiditalia</TD>
  </tr>
  <tr>
    <TD width="175"><b>Banca di presentazione</b>  </TD>
    <TD width="446">Permette di selezionare, tramite menu a tendina, la banca di
      presentazione</TD>
  </tr>
  
</TABLE>
</body>
</html>