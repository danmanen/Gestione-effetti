<%
'§:  id:37 § cat:HELP § help:0 § ver:1.0 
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
<h2>Inserimento cambializzazione</h2>
<h4>Obiettivo:</h4>
La pagina permette di inserire&nbsp;una cambializzazione&nbsp;che consiste in 4
o più gruppi di cambiali. In caso di più gruppi è possibile copiare i
parametri del firmatario e della banca di appoggio.
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una testata dove devono essere inseriti la data e
l'importo della cambializzazione, di seguito sono da inserire i dati del
firmatario, quelli della banca di appoggio e, infine, delle rate.</p>
<h4>Descrizione dei campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="605">
  
  <TR>
    <TD width="589" colspan="2"><b>Dati cambializzazione</b></TD>
  </TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Data cambializzazione</font></b></TD>
    <TD width="419">Permette di inserire la data</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Importo cambializzazione</font></b></TD>
    <TD width="419">Permette di inserire l'importo della cambializzazione
      completa (somma di tutti i gruppi)</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Divisa</font></b></TD>
    <TD width="419">Permette di selezionare la divisa</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Totale importo rate inserite</font></b></TD>
    <TD width="419">Permette di calcolare l'importo totale inserito, <b>deve
      corrispondere a quanto inserito nel campo importo cambializzazione</b></TD></TR>
  
  <TR>
    <TD width="589" colspan="2"><b>Firmatario</b></TD>
  </TR>
  
  <TR>
    <TD width="170"><strong><font color="#FF0000">Nome</font></strong></TD>
    <TD width="419">Permette di inserire il nominativo del firmatario della
      cambializzazione</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Via</font></b></TD>
    <TD width="419">Permette di inserire l'indirizzo</TD></TR>
  
  <TR>
    <TD width="170"><b>Località</b></TD>
    <TD width="419">Permette di inserire la località</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Comune</font></b></TD>
    <TD width="419">Permette di inserire il comune</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">CAP</font></b></TD>
    <TD width="419">Permette di inserire il CAP</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Provincia</font></b></TD>
    <TD width="419">Permette di inserire la provincia</TD></TR>
  
  <TR>
    <TD width="589" colspan="2"><b>Banca di appoggio</b></TD>
  </TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">ABI</font></b></TD>
    <TD width="419">Permette di inserire l'ABI della banca di appoggio</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">CAB</font></b></TD>
    <TD width="419">Permette di inserire il CAB della banca di appoggio</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Banca</font></b></TD>
    <TD width="419">Permette di visualizzare la banca corrispondente l'ABI - CAB
      inseriti (visualizzazione effettuata dal sistema)</TD></TR>
  
  <TR>
    <TD width="589" colspan="2"><b>Rate</b></TD>
  </TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">N. cambiali</font></b></TD>
    <TD width="419">Permette di inserire il numero delle cambiali costituenti la
      cambializzazione</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Frequenza</font></b></TD>
    <TD width="419">Permette di inserire la frequenza con cui sono state emesse
      le cambiali (1=mensile, 2=bimestrale, ecc.)</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Importo rata</font></b></TD>
    <TD width="419">Permette di inserire l'importo della singola rata</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Data inizio</font></b></TD>
    <TD width="419">Permette di inserire la data di scadenza della prima
      cambiale</TD></TR>
  
  <TR>
    <TD width="170"><b>Data fine</b></TD>
    <TD width="419">Permette di visualizzare la data di scadenza dell'ultima
      cambiale (calcolo effettuato dal sistema)</TD></TR>
  
  <TR>
    <TD width="589" colspan="2"><b>di tipo:</b></TD>
  </TR>
  
  <TR>
    <TD width="170"><b>Data fissa</b></TD>
    <TD width="419">Permette di valorizzare, tramite selezione della check box,
      delle date particolari (es. 15/04, 21/05, 08/06, ecc.)</TD></TR>
  
  <TR>
    <TD width="170"><b>Fine mese</b></TD>
    <TD width="419">Permette di valorizzare, tramite selezione della check box,
      delle date corrispondenti ad un fine mese (es. 30/04, 31/05, ecc.)</TD></TR>
  
  <TR>
    <TD width="170"><b>30 del mese</b></TD>
    <TD width="419">Permette di valorizzare, tramite selezione della check box,
      delle date corrispondenti al 30 del mese</TD></TR></TABLE>
<h4><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></h4>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><b>Divisa</b></TD>
    <TD>Permette di selezionare, tramite menu a tendina, la divisa della
      cambializzazione</TD></TR>
  
  <TR>
    <TD><b>Copia (Firmatario)</b></TD>
    <TD>Permette di copiare i dati del firmatario riportato al Gruppo 1</TD></TR>
  
  <TR>
    <TD><b>Svuota (Firmatario)</b></TD>
    <TD>Permette di svuotare i dati presenti come firmatario</TD></TR>
  
  <TR>
    <TD><b>Ricerca ABI/CAB</b></TD>
    <TD>Permette di accedere alla funzione di ricerca dell'ABI-CAB</TD></TR>
  
  <TR>
    <TD><b>Copia (Banca)</b></TD>
    <TD>Permette di copiare i dati della banca riportati nel Gruppo 1</TD></TR>
  
  <TR>
    <TD><b>Svuota(Banca)</b></TD>
    <TD>Permette di svuotare i dati della banca inseriti</TD></TR>
  
  <TR>
    <TD><b>Svuota (Rate)</b></TD>
    <TD>Permette di svuotare i dati presenti e relativi alle rate</TD></TR>
  
  <TR>
    <TD><b>Inserisci</b></TD>
    <TD>Permette di registrare la cambializzazione</TD></TR>
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>