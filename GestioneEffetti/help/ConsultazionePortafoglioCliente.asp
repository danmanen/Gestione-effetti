<%
'§:  id:1 § cat:HELP § help:0 § ver:1.0 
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
<h2>Consultazione portafoglio cliente</h2>
<h4>Obiettivo:</h4>
La pagina permette di effettuare una ricerca sul portafoglio del cliente.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>&nbsp;La pagina e' suddivisa i tre differenti parti:</p>
<ul>
  <li>Ricerca per contratto, dove e' possibile effettuare la ricerca per:
    <ul>
      <li>Cliente</li>
      <li>Trassato</li>
      <li>Pratica</li>
    </ul>
  </li>
  <li>Ricerca per Distinta, indicando anno e numero</li>
  <li>Gestione delle Statistiche:
    <ul>
      <li>Saldo Sogefactor</li>
      <li>Saldo Fiditalia</li>
      <li>Saldi attuali</li>
      <li>Effetti presentati</li>
      <li>Effetti archiviati</li>
      <li>Effetti restituiti</li>
    </ul>
  </li>
</ul>
<p>La pagina è dinamica, in base alla scelta effettuata si presenterà una
differente maschera in cui inserire degli ulteriori parametri o dove sarà
possibile visualizzare i report.</p>
<p><b>Nella ricerca per contratto:</b> </p>
<ul>
  <li><b>se selezionato Cliente o Trassato:</b> la pagina presenta due campi: il
primo è la stringa di ricerca di cui si vuole effettuare la ricerca, il secondo
consente di inserire un parametro su come effettuare la ricerca: inizio, parte
centrale e fine.</li>
  <li><b>se selezionata pratica: </b>la pagina presenta il campo Id. contratto<b>
    </b>che deve essere compilato per la ricerca.</li>
</ul>
<p><b>Nella ricerca per distinta:</b> </p>
<p>Occorre inserire l'anno e il numero della distinta di interesse, le distinte
richiedibili sono solo quelle di proprietà dell'ente richiedente (un Servizio
può richiedere unicamente distinte da lui prodotte) di qualsiasi tipologia.</p>
<h4>Statistiche</h4>
<p>Sono riportati:</p>
<ul>
  <li><b>Il saldo Sogefactor, </b>è riportato l'ultimo saldo calcolato con la
    relativa data di elaborazione.</li>
  <li><b>Il saldo Fiditalia,</b> è riportato l'ultimo saldo calcolato
    con la relativa data di elaborazione.</li>
  <li><b>Altri report, </b>sono disponibili le richieste dei seguenti report:
    <ul>
      <li>Effetti presentati</li>
      <li>Effetti archiviati</li>
      <li>Effetti restituiti</li>
    </ul>
  </li>
</ul>
<h4>Descrizione dei campi:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533" height="339">
  
  <TR>
    <TD width="517" colspan="2" height="19"><b><u>Ricerca contratto</u></b></TD>
  </TR>
  
  <TR>
    <TD width="517" colspan="2" height="19"><b>Ricerca per cliente/trassato</b></TD>
  </TR>
  
  <TR>
    <TD width="168" height="38"><font color="red"><strong>Stringa di ricerca</strong></font></TD>
    <TD width="349" height="38">Permette di inserire l'identificativo del parametro
      utilizzato per effettuare la ricerca.</TD></TR>
  <TR>
    <TD width="168" height="57"><font color="red"><strong>La stringa rappresenta ... ... del
      nome trassato</strong></font></TD>
    <TD width="349" height="57">Permette di inserire la caratteristica del parametro
      inserito: inizio, centro o fine della parola inserita come stringa di
      ricerca</TD></TR>
  <TR>
    <TD width="517" height="19" colspan="2"><b>Ricerca per pratica</b></TD>
  </TR>
  <TR>
    <TD width="168" height="19"><font color="#FF0000"><b>Codice</b></font><b><font color="#FF0000"> 
    Contratto</font></b></TD>
    <TD width="349" height="19">Permette di inserire l'Id. contratto</TD></TR>
  <TR>
    <TD width="517" colspan="2" height="19"><b><u>Dati Distinta</u></b></TD>
  </TR>
  <TR>
    <TD width="168" height="38"><b><font color="#FF0000">Anno</font></b></TD>
    <TD width="349" height="38">Permette di inserire l'anno di cui si vuole effettuare la
      ricerca</TD></TR>
  <TR>
    <TD width="168" height="57"><b><font color="#FF0000">Numero</font></b></TD>
    <TD width="349" height="57">Permette di inserire il numero di distinta per la quale
      effettuare la richiesta, la numerazione delle distinte è univoca&nbsp;indipendentemente 
    dalla tipologia della distinta</TD></TR>
</TABLE>
<h4><STRONG>I campi contrassegnati in 
<FONT color=red>rosso </FONT>     sono campi OBBLIGATORI</STRONG></h4>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><strong>Per cliente</strong>  </TD>
    <TD>Permette di avviare la ricerca per cliente</TD></TR>
  <TR>
    <TD><strong>Per trassato</strong>  </TD>
    <TD>Permette di avviare la ricerca per trassato</TD></TR>
  <TR>
    <TD><b>Per pratica</b></TD>
    <TD>Permette di avviare la ricerca per pratica</TD></TR>
  <TR>
    <TD><b>Inizia ricerca</b></TD>
    <TD>Permette di dare il via alla ricerca</TD></TR>
  <TR>
    <TD><b>Inizia ricerca (Dati Distinta)</b></TD>
    <TD>Permette di dare il via alla ricerca (per i dati distinta)</TD></TR>
  <TR>
    <TD><b>Richiedi (saldi attuali)</b></TD>
    <TD>Permette di accedere al risultato del report richiesto</TD></TR>
  <TR>
    <TD><b>Richiedi (effetti presentati)</b></TD>
    <TD>Permette di accedere al risultato del report richiesto</TD></TR>
  <TR>
    <TD><b>Richiedi (effetti archiviati)</b></TD>
    <TD>Permette di accedere al risultato del report richiesto</TD></TR>
  <TR>
    <TD><b>Richiedi (effetti restituiti)</b></TD>
    <TD>Permette di accedere al risultato del report richiesto</TD></TR>
  <tr>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD>
  </tr>
</TABLE>
</body>
</html>