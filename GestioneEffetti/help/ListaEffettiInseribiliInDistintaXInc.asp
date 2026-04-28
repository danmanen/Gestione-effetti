<%
'§:  id:19 § cat:HELP § help:0 § ver:1.0 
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
<h2>Lista effetti inseribili in distinta per INC</h2>
<h4>Obiettivo:</h4>
La pagina permette di selezionare le scadenze degli effetti inseribili in un
distinta, selezionata la data/e tutti i valori con quella scadenza vengono
inseriti nella distinta di presentazione..&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta la lista delle scadenze degli effetti in gestione presso
il Servizio INC.</p>
<p>La pagina è composta da una tabella dove nella prima colonna è presente un
campo dove inserire il segno di spunta per selezionare la scadenza, di seguito
è riportata la data scadenza, il numero effetti e il totale del valore degli
effetti.&nbsp;</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533">
  
  <TR>
    <TD width="131"><b>Inserisci scadenze selezionate</b>  </TD>
    <TD width="386">Permette di inserire in distinta tutti gli effetti di una
      determinata scadenza</TD></TR>
  <TR>
    <TD width="131"><strong>Ritorna</strong></TD>
    <TD width="386">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<p><b><u>Nota</u></b></p>
<p>La testata di questa prima colonna e' rappresentata da un'icona, se con il
puntatore del mouse si passa su di essa vengono evidenziate le opzioni di
selezione disponibili per operare su quella colonna:</p>
<ul>
  <li>Seleziona tutto, permette di selezionare automaticamente tutti gli effetti
    presenti senza dover effettuare una selezione riga per riga.</li>
  <li>Svuota selezione, permette di togliere in modo automatico la selezionare a
    tutti gli effetti precedentemente marcati.</li>
  <li>Inverti selezione, permette di invertire la selezione, tutte le righe con
    il selettore attivo vengono svuotate mentre tutte le righe vuote vengono
    selezionate, questa funzione può essere utile quando solamente pochi
    effetti non sono da selezionare per cui si selezionano questi ultimi e
    quindi si seleziona la funzione inverti selezione.</li>
</ul>
</body>
</html>