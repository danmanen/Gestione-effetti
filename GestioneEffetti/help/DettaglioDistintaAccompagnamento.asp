<%
'§:  id:7 § cat:HELP § help:0 § ver:1.0 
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
<h2>Dettaglio distinta di accompagnamento</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulla distinta di accompagnamento.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina è dinamica, in base allo stato della distinta si rendono
disponibili alcune funzioni. Se la distinta è nello stato &quot;In
preparazione&quot; è possibile selezionare gli effetti per inserirli nella
distinta, viceversa, è possibile solamente visualizzare il contenuto della
distinta ed esplodere il dettaglio dei singoli effetti.</p>
<p>La pagina presenta una testata dove sono riportati i dati di sintesi della distinta, di
seguito è presente una tabella contenente il dettaglio degli effetti contenuti nella stessa
distinta di accompagnamento; nella prima colonna è presente un campo per
inserire il segno di spunta (se &quot;In
preparazione&quot;) e selezionare la singola distinta<font size="1"><sup>(Vedi
Nota)</sup></font>, nella seconda sono presenti gli Identificativi del
contratto e dell'effetto (campi collegamento che consentono di esplodere i
rispettivi dettagli), di seguito è riportato il trassato, l'importo
dell'effetto, l'Ura di validazione, la data di caricamento, quella di scadenza,
gli stati dell'effetto e dell'incasso.</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="533" height="90">
  
  <TR>
    <TD width="103" height="19"><b>Escludi</b>  </TD>
    <TD width="414" height="19">Permette di escludere un effetto dalla distinta</TD></TR>
  <TR>
    <TD width="103" height="38"><b>Includi&nbsp; </b>  </TD>
    <TD width="414" height="38">Permette di accedere alla lista degli effetti disponibili non inseriti
      ancora in alcuna distinta</TD></TR>
  <TR>
    <TD width="103" height="15"><strong>Ritorna</strong></TD>
    <TD width="414" height="15">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<p><b><u>Nota</u></b></p>
<p>La testata di questa prima colonna è rappresentata da un'icona, se con il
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