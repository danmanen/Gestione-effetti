<%
'§:  id:130 § cat:HELP § help:0 § ver:1.0 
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
<h2>Inserimento effetto a vista</h2>
<h4>Obiettivo:</h4>
La pagina permette di inserire&nbsp;un effetto a vista.<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una maschera per l'inserimento dell'effetto. La 
pagina è suddivisa in tre parti:</p>
<ul>
  <li>dati dell'effetto</li>
  <li>dati del firmatario</li>
  <li>banca di appoggio</li>
</ul>
<h4>Descrizione dei campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="605">
  
  <TR>
    <TD width="589" colspan="2"><b>Dati cambializzazione</b></TD>
  </TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Data </font></b></TD>
    <TD width="419">Permette di inserire la data</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Importo cambiale</font></b></TD>
    <TD width="419">Permette di inserire l'importo della cambiale</TD></TR>
  
  <TR>
    <TD width="170"><b><font color="#FF0000">Divisa</font></b></TD>
    <TD width="419">Permette di selezionare la divisa</TD></TR>
  
  <TR>
    <TD width="589" colspan="2"><b>Firmatario</b></TD>
  </TR>
  
  <TR>
    <TD width="170"><strong><font color="#FF0000">Nome</font></strong></TD>
    <TD width="419">Permette di inserire il nominativo del firmatario  </TD></TR>
  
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
  
  <tr>
    <TD width="170"><b><font color="#FF0000">Banca</font></b></TD>
    <TD width="419">Permette di visualizzare la banca corrispondente l'ABI - CAB
      inseriti (visualizzazione effettuata dal sistema)</TD>
  </tr>
  
  </TABLE>
<h4><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></h4>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><b>Ricerca ABI/CAB</b></TD>
    <TD>Permette di accedere alla funzione di ricerca dell'ABI-CAB</TD></TR>
  
  <TR>
    <TD><b>Inserisci</b></TD>
    <TD>Permette di registrare la cambiale</TD></TR>
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR></TABLE>
</body>
</html>