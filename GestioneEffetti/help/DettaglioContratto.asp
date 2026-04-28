<%
'§:  id:34 § cat:HELP § help:0 § ver:1.0 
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
<h2>Dettaglio contratto</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare il dettaglio di un contratto ed operare sulle 
sue cambializzazioni caricate.&nbsp; <br>
&nbsp;<p><b>Descrizione della pagina</b></p>
<p>La pagina presenta una testata dove sono riportati i dati sintetici del 
contratto, di seguito è riportata una tabella dove sono riportati tutti gli 
effetti presenti sotto quel contratto. Nella prima colonna della tabella è 
presente una casella dove inserire il segno di spunta per selezionare il singolo 
effetto, nella seconda colonna è presente il codice contratto comprensivo del 
codice effetto dove quest'ultimo è un campo collegamento che consente di entrare 
a livello di dettaglio. Nella terza colonna è riportato l'importo, poi la 
scadenza effetto che è un campo collegamento che consente di accedere alla 
funzione di modifica della stessa data, di seguito il trassato che è un campo 
collegamento che consente di accedere alla funzione di modifica dello stesso 
trassato, gli stati dell'effetto e l'indicazione se l'effetto è nelle code di 
reso e/o di richiamo.<br>
&nbsp;</p>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638" height="485">
  
  <TR>
    <TD width="175" height="135"><strong>Storna</strong>  </TD>
    <TD width="447" height="135">Permette di avviare il processo di storno; se l'effetto 
    è
      in stato &quot;in presentazione&quot; o &quot;presentato&quot; (con data scadenza &gt; 
    del giorno di storno) viene inserito automaticamente anche nella
      coda di richiamo. Nel caso l'Ugc voglia farsi
      restituire anche la materialità, indipendentemente dalla sua
      presentazione o meno, dovrà avviare il processo di restituzione (cfr.
      Rendi). <b>Lo storno di un effetto sgancia in automatico (verso Formula) il 
    movimento di storno dell'importo dell'effetto</b>.</TD></TR>
  <TR>
    <TD width="175" height="40"><b>Annulla storno</b>  </TD>
    <TD width="447" height="40">Permette di annullare il processo di storno ripristinando lo
      stato dell'incasso dell'effetto a quello precedente lo storno</TD></TR>
  <TR>
    <TD width="175" height="78"><strong>Rendi</strong>  </TD>
    <TD width="447" height="78">Permette di avviare il processo di storno con restituzione. 
    <b>Lo 
    storno di un effetto sgancia in automatico (verso Formula) il movimento di 
    storno dell'importo dell'effetto.</b> Questa funzione prevede, oltre allo storno dell'effetto, anche la restituzione della
      materialità</TD></TR>
  <TR>
    <TD width="175" height="40">Imposta gli effetti selezionati come<b> Caricati/Archiviati</b></TD>
    <TD width="447" height="40">Permette di ripristinare lo stato a Caricato, se
      l'operazione e' effettuata dall'Ugc, allo stato Archiviato se l'operazione
      e' effettuata da INC</TD></TR>
  <TR>
    <TD width="175" height="60"><strong>Storna tutto</strong></TD>
    <TD width="447" height="60">Permette di avviare lo storno di tutto il portafoglio del
      cliente. <b>Lo storno di un effetto sgancia in automatico (verso Formula) il 
    movimento di storno dell'importo dell'effetto.</b></TD></TR>
  <TR>
    <TD width="175" height="40"><b>Cambia titolarità contratto</b></TD>
    <TD width="447" height="40">Permette di avviare il processo di cambio di titolarità del
      contratto da una Ugc ad un'altra</TD></TR>
  <TR>
    <TD width="175" height="40"><b>Modifica</b></TD>
    <TD width="447" height="40">Permette di accedere alla modifica della Banca di appoggio del cliente
      (cfr. Dati banca)</TD></TR>
  <TR>
    <TD width="175" height="21"><strong>Ritorna</strong></TD>
    <TD width="447" height="21">Permette di tornare alla pagina precedente</TD></TR></TABLE>
<p><b><u>Dati banca:</u></b></p>
<p><b>Descrizione campi:</b></p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638">
  
  <TR>
    <TD width="175"><strong>ABI/CAB</strong></TD>
    <TD width="447">Permette di inserire i nuovi ABI/CAB della banca</TD></TR></TABLE>
<p><b>Descrizione Pulsanti:</b></p>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="638" height="88">
  
  <TR>
    <TD width="175" height="40"><b>Ricerca ABI/CAB</b></TD>
    <TD width="447" height="40">Permette di accedere alla funzione di ricerca
      dell'ABI/CAB&nbsp;</TD></TR>
  <TR>
    <TD width="175" height="9"><strong>Conferma</strong></TD>
    <TD width="447" height="9">Permette di tornare confermare la variazione
      dell'ABI/CAB della banca</TD></TR>
  <TR>
    <TD width="175" height="21"><b>Annulla</b></TD>
    <TD width="447" height="21">Permette di annullare i nuovi dati ABI/CAB
      inseriti</TD></TR></TABLE>
<p>&nbsp;</p>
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