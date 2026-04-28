<%
'§:  id:35 § cat:HELP § help:0 § ver:1.0 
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
<h2>Inserisci nuova banca</h2>
<h4>Obiettivo:</h4>
La pagina permette di inserire una nuova banca di presentazione effetti.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta i campi da inserire: ABI-CAB, spese di presentazione,
divisa, organizzazione, numero conto, codice conto Coge, giorni valuta 
presentazione, attivazione (flag) come banca di presentazione e Note.</p>
<p><b>Descrizione dei campi:</b></p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638" height="149">
  
  <TR>
    <TD width="187" height="19"><b><font color="#FF0000"> ABI-CAB</font></b>  </TD>
    <TD width="435" height="19">Permette di inserire l'ABI-CAB di una
      banca
    </TD></TR>
  
  <TR>
    <TD width="187" height="18"><b>Spese di presentazione</b></TD>
    <TD width="435" height="18">Permette di inserire le commissioni
    </TD></TR>
  
  <TR>
    <TD width="187" height="19"><b>Divisa</b>  </TD>
    <TD width="435" height="19">Permette di indicare, tramite menu a tendina, la
      divisa
    </TD></TR>
  
  <TR>
    <TD width="187" height="19"><b><font color="#FF0000">Organizzazione</font></b>  </TD>
    <TD width="435" height="19">Permette di indicare l'organizzazione
    </TD></TR>
  
  <TR>
    <TD width="187" height="19"><b><font color="#FF0000">Conto presentazione</font></b>  </TD>
    <TD width="435" height="19">Permette di indicare il conto corrente di
      presentazione&nbsp;
    </TD></TR>
  
  <TR>
    <TD width="187" height="19"><b>Codice conto Coge</b></TD>
    <TD width="435" height="19">Permette di indicare il conto Coge</TD></TR>
  
  <TR>
    <TD width="187" height="19"><b>Giorni valuta presentazione</b></TD>
    <TD width="435" height="19">Permette di indicare quanti sono i giorni di 
    valuta</TD></TR>
  
  <TR>
    <TD width="187" height="19"><b>Flag banca di presentazione</b></TD>
    <TD width="435" height="19">Permette di indicare se la banca è attiva per la 
    presentazione degli effetti</TD></TR>
  
  <tr>
    <TD width="187" height="19"><b>Note</b>  </TD>
    <TD width="435" height="19">Permette di inserire delle note libere
    </TD>
  </tr>
  
</TABLE>
<h4><strong>I campi contrassegnati in <font color="red">rosso </font>sono campi
OBBLIGATORI</strong></h4>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><b>Ricerca ABI-CAB</b>  </TD>
    <TD width="447">Permette di accedere alla funzione di ricerca ABI-CAB di una
      banca
    </TD></TR>
  
  <TR>
    <TD width="175"><b>Conferma</b>  </TD>
    <TD width="447">Permette di confermare l'inserimento effettuato
    </TD></TR>
  
  <TR>
    <TD width="175"><strong>Ritorna</strong></TD>
    <TD width="447">Permette di tornare alla pagina precedente</TD></TR>
</TABLE>
</body>
</html>