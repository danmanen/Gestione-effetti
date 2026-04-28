<%
'§:  id:23 § cat:HELP § help:0 § ver:1.0 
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
<h2>Modifica effetto a garanzia</h2>
<h4>Obiettivo:</h4>
La pagina permette di modificare un effetto a garanzia.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina e' suddivisa in due sezioni:</p>
<ul>
  <li>Dati effetto; dove sono presenti i dati identificativi dell'effetto</li>
  <li>Dati trassato; dove sono presenti i dati relativi al trassato</li>
</ul>
<p>Una volta effettuata la variazione, le modifiche vengono accettate dalla
conferma.&nbsp;</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <tr>
    <TD width="131"><b>Ricerca ABI/CAB</b></TD>
    <TD width="386">Permette di effettuare una ricerca per trovare l'Abi/Cab</TD>
  </tr>
  
  <tr>
    <TD width="131"><b>Conferma</b></TD>
    <TD width="386">Permette di registrare un effetto a garanzia</TD>
  </tr>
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
    <TD width="131"><b>Data scadenza</b>  </TD>
    <TD width="386">Data scadenza dell'effetto</TD></TR>
  
  <TR>
    <TD width="131"><b>Importo</b>  </TD>
    <TD width="386">Importo effetto</TD></TR>
  
  <TR>
    <TD width="131"><b>Divisa</b>  </TD>
    <TD width="386">Divisa Lire/Euro</TD></TR>
  
  <TR>
    <TD width="131"><b>ABI</b>  </TD>
    <TD width="386">Abi della Banca</TD></TR>
  
  <TR>
    <TD width="131"><b>CAB</b>  </TD>
    <TD width="386">Cab della Banca</TD></TR>
  
  <TR>
    <TD width="131">&nbsp;  </TD>
    <TD width="386">&nbsp;</TD></TR>
  
  <TR>
    <TD width="131"><b><u>Dati trassato</u></b>  </TD>
    <TD width="386">&nbsp;</TD></TR>
  
  <TR>
    <TD width="131"><b>Nome</b>  </TD>
    <TD width="386">Nominativo del trassato</TD></TR>
  
  <TR>
    <TD width="131"><b>Via</b>  </TD>
    <TD width="386">Indirizzo del trassato</TD></TR>
  
  <TR>
    <TD width="131"><b>CAP</b>  </TD>
    <TD width="386">Codice d'avviamento postale</TD></TR>
  
  <TR>
    <TD width="131"><b>Localita'</b>  </TD>
    <TD width="386">Localita' del domicilio</TD></TR>
  
  <TR>
    <TD width="131"><b>Comune </b>  </TD>
    <TD width="386">Comune del domicilio</TD></TR>
  
  <TR>
    <TD width="131"><b>Provincia</b>  </TD>
    <TD width="386">Sigla della provincia</TD></TR>
  
</TABLE>
</body>
</html>




