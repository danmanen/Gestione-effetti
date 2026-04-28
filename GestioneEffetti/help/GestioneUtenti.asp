<%
'§:  id:31 § cat:HELP § help:0 § ver:1.0 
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
<h2>Gestione utenti</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare, inserire e modificare gli utenti.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina e' presentata divisa in due parti:</p>
<ul>
  <li>la parte sinistra della pagina consente l'inserimento dei parametri di
    ricerca o di richiedere l'esplosione di una struttura</li>
  <li>la parte destra e' utilizzata per:</li>
</ul>
<blockquote>
  <ul>
    <li>mostrare i risultati della ricerca</li>
    <li>presentare la maschera necessaria all'inserimento, alla modifica o
      all'eliminazione di un utente</li>
  </ul>
</blockquote>
<h4>Descrizione dei campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="636">
  
  <tr>
    <TD width="175"><b>Ricerca per cognome</b>  </TD>
    <TD width="445">Permette di&nbsp;ricercare un utente inserendo il suo
      cognome o una sua parte&nbsp;</TD>
  </tr>
  <tr>
    <TD width="175"><b>Strutture</b>  </TD>
    <TD width="445">Permette di presentare tutti gli utenti registrati in una
      determinata struttura</TD>
  </tr>
  <tr>
    <TD width="175">&nbsp;  </TD>
    <TD width="445">&nbsp;</TD>
  </tr>
</TABLE>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <tr>
    <TD width="175"><b><font color="#FF0000">Nuovo utente</font></b>  </TD>
    <TD width="445">Permette di inserire il numero di giorni che determina il
      limite per considerare bruciante un effetto, il conteggio dei giorni è
      effettuato sulla data scadenza</TD>
  </tr>
  <tr>
    <TD width="175"><b><font color="#FF0000">Cerca</font></b>  </TD>
    <TD width="445">Permette di definire dopo quanti giorni dall'incasso un
      effetto sarà accreditato</TD>
  </tr>
  <tr>
    <TD width="175"><b><font color="#FF0000">Modifica questo utente</font></b>  </TD>
    <TD width="445">Permette di&nbsp;</TD>
  </tr>
  <tr>
    <TD width="175"><b><font color="#FF0000">Elimina questo utente</font></b>  </TD>
    <TD width="445">Permette di inserire il numero di giorni che determina il
      limite per considerare bruciante un effetto, il conteggio dei giorni è
      effettuato sulla data scadenza</TD>
  </tr>
  <tr>
    <TD width="175"><b>Ritorna</b>  </TD>
    <TD width="445">Permette di definire dopo quanti giorni dall'incasso un
      effetto sarà accreditato</TD>
  </tr>
</TABLE>
<p><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></p>
</body>
</html>




