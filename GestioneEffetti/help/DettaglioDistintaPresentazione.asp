<%
'§:  id:8 § cat:HELP § help:0 § ver:1.0 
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
<h2>Dettaglio distinta di presentazione</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare ed operare sulla distinta di presentazione.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta una testata dove sono riportati i dati di sintesi della
distinta, di seguito è presente una tabella contenente il dettaglio degli
effetti contenuti nella stessa distinta di accompagnamento; nella prima colonna
è presente un campo per inserire il segno di spunta e selezionare la singola
distinta<font size="1"><sup>(Vedi Nota)</sup></font>, il campo dove inserire il 
segno di spunta è presente solamente se l'effetto non è stato ancora 
accreditato; nella seconda colonna sono presenti gli Identificativi contratto ed effetto
(campi collegamento
che consentono di esplodere i rispettivi dettagli), di seguito e'
riportato il trassato, l'importo dell'effetto, l'Ugc di validazione, la data di
caricamento, quella di scadenza, lo stato dell'effetto e quello dell'incasso.</p>
<p>Le funzionalità della pagina sono variabili in funzione dello stato
dell'effetto, se risulta &quot;presentato&quot; non e' più possibile effettuare la
sua esclusione dalla distinta.</p>
<h4>Descrizione dei pulsanti:</h4>
<table border="1" cellPadding="1" cellSpacing="1" width="533">
  <tr>
    <td width="125"><b>Escludi</b></td>
    <td width="392">Permette di escludere un effetto
          selezionato dalla distinta rimettendolo tra quelli disponibili ad
          essere inseriti in una nuova</td>
  </tr>
  <tr>
    <td width="125"><b>Modifica</b></td>
    <td width="392">Permette di accedere alla finestra di modifica dei dati
      della banca di presentazione (cfr. Dati Banca di seguito)</td>
  </tr>
  <tr>
    <td width="125"><b>Visualizza&nbsp; </b></td>
    <td width="392">Permette di accedere alla lista degli effetti disponibili
      non inseriti ancora in alcuna distinta</td>
  </tr>
  <tr>
    <td width="125"><strong>Ritorna</strong></td>
    <td width="392">Permette di tornare alla pagina precedente</td>
  </tr>
  <tr>
    <td width="517" colspan="2">
      <p align="center"><b>Dati Banca</b></td>
  </tr>
  <tr>
    <td width="125"><b>Ricerca ABI/CAB</b></td>
    <td width="392">Permette di accedere alla funzione di ricerca dell'ABI-CAB</td>
  </tr>
  <tr>
    <td width="125"><b>Conferma&nbsp;</b></td>
    <td width="392">Permette di confermare la modifica ai dati della banca di
      appoggio</td>
  </tr>
  <tr>
    <td width="125"><b>Annulla</b></td>
    <td width="392">Permette di annullare il processo di modifica ai dati della
      banca</td>
  </tr>
</table>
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