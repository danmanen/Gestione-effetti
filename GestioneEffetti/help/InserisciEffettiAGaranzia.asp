<%
'§:  id:22 § cat:HELP § help:0 § ver:1.0 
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
<h2>Inserisci effetto a garanzia</h2>
<h4>Obiettivo:</h4>
La pagina permette di inserire un nuovo effetto a garanzia.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina e' suddivisa in due sezioni:</p>
<ul>
  <li>Dati effetto; vanno inseriti dati identificativi dell'effetto</li>
  <li>Dati trassato; vanno inseriti i dati relativi al trassato</li>
</ul>
<p>Una volta inseriti tutti i dati, vengono registrati confermando l'operazione.&nbsp;</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="131"><b>Ricerca ABI/CAB</b></TD>
    <TD width="386">Permette di accedere alla funzione di ricerca dell'ABI/CAB
      di una determinata Banca</TD></TR>
  
  <TR>
    <TD width="131"><b>Conferma</b></TD>
    <TD width="386">Permette di registrare un effetto a garanzia</TD></TR>
  <tr>
    <TD width="131"><strong>Ritorna</strong></TD>
    <TD width="386">Permette di tornare alla pagina precedente</TD>
  </tr>
</TABLE>
<h4>Descrizione campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="131"><b><u>Dati effetto</u></b>  </TD>
    <TD width="386">&nbsp;</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Organizzazione</font></b>  </TD>
    <TD width="386">Tipo organizzazione del contratto</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Tipo prodotto</font></b>  </TD>
    <TD width="386">Tipo prodotto del contratto</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Contratto</font></b>  </TD>
    <TD width="386">Contratto completo (16 crt.)</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Tipo</font></b>  </TD>
    <TD width="386">Permette di indicare, tramite menu a tendina, se trattasi di
      effetto a vista o a scadenza</TD></TR>
  
  <tr>
    <TD width="131"><b><font color="#FF0000">Data</font></b>  </TD>
    <TD width="386">Permette di inserire la data di registrazione dell'effetto</TD>
  </tr>
  <tr>
    <TD width="131"><b><font color="#FF0000">Importo</font></b>  </TD>
    <TD width="386">Importo effetto</TD>
  </tr>
  <tr>
    <TD width="131"><b><font color="#FF0000">Divisa</font></b>  </TD>
    <TD width="386">Divisa Lire/Euro</TD>
  </tr>
  
  <TR>
    <TD width="131"><b><u>Dati firmatario</u></b>  </TD>
    <TD width="386">&nbsp;</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Nome</font></b>  </TD>
    <TD width="386">Nominativo del trassato</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Via</font></b>  </TD>
    <TD width="386">Indirizzo del trassato</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">CAP</font></b>  </TD>
    <TD width="386">Codice d'avviamento postale</TD></TR>
  
  <TR>
    <TD width="131"><b>Localita'</b>  </TD>
    <TD width="386">Localita' del domicilio</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Comune</font> </b>  </TD>
    <TD width="386">Comune del domicilio</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">Provincia</font></b>  </TD>
    <TD width="386">Sigla della provincia</TD></TR>
  
  <TR>
    <TD width="517" colspan="2"><b><u>Banca di appoggio</u></b>  </TD>
  </TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">ABI</font></b>  </TD>
    <TD width="386">ABI della banca</TD></TR>
  
  <TR>
    <TD width="131"><b><font color="#FF0000">CAB</font></b>  </TD>
    <TD width="386">CAB della banca</TD></TR>
  
  <TR>
    <TD width="131"><b>Banca</b>  </TD>
    <TD width="386">Il sistema rilascia la banca corrispondente l'ABI-CAB</TD></TR>
  
</TABLE>
<p><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></p>
</body>
</html>




