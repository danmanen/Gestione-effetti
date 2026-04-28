<%
'§:  id:187 § cat:HELP § help:0 § ver:1.0 
'*********************************************************************
%>
<% 'ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
	<title>Help Sistema Effetti</title>
	<link rel="stylesheet" type="text/css" href="/effetti_style.css">
	<style>
		BODY { text-align:left; list-style-type:lower-alpha }
		TABLE { border:1px solid black; border-collapse:collapse; margin-bottom: 4px; }
		TD { border:1px solid gray; padding: 2px; margin: 0px;}
	</style>
</head>
<body bgcolor="#FFFFE1">
<h2>Statistiche Direzione Recupero</h2>
<h4>Obiettivo:</h4>
<p style="text-align: justify">La pagina permette di richiedere le statistiche disponibili per gli utenti della 
Direzione Recupero.</p>
<h4 style="text-align: justify">Descrizione della pagina:</h4>
<p style="text-align: justify">La pagina presenta&nbsp;una tabella dove sono riportate le statistiche 
disponibili.</p>
<ol>
  <li>
  <p style="text-align: justify"><b>Effetti ricevuti dalle UGC</b>, con questa statistica vengono presentati gli 
  effetti ricevuti dall'Ugc (resi per richiamo,storni o insoluti), i dati sono presentati per 
  mese di presentazione e totalizzati per anno (anno in corso + anno precedente), 
  è possibile avere anche un dettaglio per singola UGC.</li>
  <li>
  <p style="text-align: justify"><b>Effetti caricati a portafoglio</b>, questa 
  statistica presenta la situazione del carico del portafoglio. <br>
  Il carico avviene con due differenti modalità: <br>
  - carico nel sistema GE di una cambializzazione (da parte dell'UGC)<br>
  - validazione nel NSR di una cambializzazione (da parte dell'UGC)<br>
  i dati sono presentati per mese 
  (più un totale generale), la data fa riferimento a quella di cario nel 
  sistema/validazione valori nel NSR. <span style="font-size: 12.0pt; font-family: Times New Roman">Sono 
  presentati l’anno in corso e quello precedente, </span>è possibile avere anche 
  un dettaglio per singola UGC<span style="font-size: 12.0pt; font-family: Times New Roman">.</span></li>
  <li>
  <p style="text-align: justify"><b>Effetti presentati rapportati al portafoglio</b><span style="font-family: Times New Roman">, </span>
  <span style="font-size: 12.0pt; font-family: Times New Roman">con questa 
  statistica vengono presente le situazioni delle presentazioni già effettuate 
  (effetti presentati) e del portafoglio in gestione visto spalmato su tutte le 
  scadenze a venire (effetti archiviati), i dati sono 
  presentati per data presentazione. I 
  dati sono riportati mensilmente con totale d'anno e totale generale.</span></li>
  <li>
  <p style="text-align: justify"><span style="font-family: Times New Roman"><b>Effetti 
  presentati</b>,
  </span>con questa statistica vengono presentati tutti gli effetti  . La data  utilizzata per il raggruppamento è 
  quella di presentazione.&nbsp;
  <span style="font-size: 12.0pt; font-family: Times New Roman">I dati sono 
  riportati mensilmente con totale generale, v</span>engono riportati l’anno in 
  corso e quello precedente.</li>
  <li>
  <p style="text-align: justify"><b>Effetti richiamati e decurtati</b>, con 
  questa statistica viene presentata la situazione del portafoglio dei decurtati 
  e richiamati, suddivisa tra le due tipologie di esiti.<br>
  - <u>richiamati</u>, effetti presentati che sono stati richiamati da Fiditalia
  <b>dopo la contabilizzazione della banca</b>.<br>
  - <u>decurtati</u>, effetti presentati che sono stati richiamati da Fiditalia
  <b>prima che la banca effettuasse la loro contabilizzazione</b>.<br>
  la data di raggruppamento è quella della registrazione contabile. I dati sono 
  presentati a livello mensile ed è compresa la spaccatura per UGC di 
  riferimento.<span style="font-size: 12.0pt; font-family: Times New Roman"> 
  Sono presentati l’anno in corso e quello precedente.</span></li>
  <li>
  <p style="text-align: justify"><span style="font-family: Times New Roman"><b>
  Effetti resi</b>, </span>
  con q<span style="font-size: 12.0pt; font-family: Times New Roman">uesta 
  statistica viene presenta la situazione dei resi del portafoglio, i dati 
  vengono presentati per presa in carico dell’UGC (stato effetto “Reso”). I dati 
  sono presentati per mensile ed è compresa la spaccatura per UGC di 
  riferimento, sono riportati i dati dell’anno in corso e di quello precedente.</span></li>
  <li>
  <p style="text-align: justify"><b>Effetti accreditati</b>, con questa 
  statistica vengono presentati gli effetti accreditati a scheda cliente. La 
  data considerata è quella dell’accredito sul cliente (passaggio a CMP del 
  movimento). Vengono riportati l’anno in corso e quello precedente,
  <span style="font-size: 12.0pt; font-family: Times New Roman">il 
  raggruppamento è mensile ed è compresa la spaccatura per UGC di riferimento</span>.</li>
  <li>
  <p style="text-align: justify"><b>Effetti insoluti e protestati</b>, con questa 
  statistica viene riportato il totale insoluti e protestati presenti nel 
  portafoglio. La data di raggruppamento è quella di registrazione della 
  contabile.<span style="font-size: 12.0pt; font-family: Times New Roman"> 
  Vengono riportati l’anno in corso e quello precedente, il raggruppamento è 
  mensile con totale di anno e generale ed è compresa la spaccatura per UGC di 
  riferimento.</span></li>
  <li>
  <p style="text-align: justify"><b>Effetti stornati, </b>con questa statistica 
  viene presentata la situazione storni del portafoglio, i dati vengono 
  presentati con una doppia visione:<br>
  -&nbsp;&nbsp; <u>per data di registrazione dello 
  storno nel sistema</u>, in questo caso l’azione che deve essere considerata è il 
  giorno in cui viene prodotto lo<br>
&nbsp;&nbsp;&nbsp; storno, l’effetto assume lo stato “Stornato”. Il 
  raggruppamento è mensile ed è compresa la spaccatura per UGC di riferimento.<span style="font-size: 12.0pt; font-family: Times New Roman"><br>
  -&nbsp;&nbsp; <u>per scadenza dell’effetto</u>, sono visualizzati tutti gli effetti 
  stornati spalmati sulle loro date di scadenza del portafoglio, il 
  raggruppamento è<br>
&nbsp;&nbsp;&nbsp; mensile.</span></p>
  </li>
  <li>
  <p style="text-align: justify"><span style="font-family: Times New Roman"><b>
  Rapporto insoluti su presentazioni</b>, q</span>uesta statistica riporta le 
  presentazioni, gli insoluti, gli effetti accreditati ed il rapporto esistente 
  tra le stesse presentazioni ed i differenti esiti (insoluto, accredito). La 
  data considerata è la presentazione dell’effetto, la spaccatura è mensile con 
  totale di anno e generale.<span style="font-size: 12.0pt; font-family: Times New Roman"> 
  Vengono riportati l’anno in corso e quello precedente, è compresa la 
  spaccatura per UGC di riferimento</span></li>
  <li>
  <p style="text-align: justify"><b>Portafoglio ed esiti E/E</b>, per richiedere 
  questa statistica si deve selezionare l'UGC di riferimento e l'E/E di cui si 
  vogliono verificare gli esiti, per questo secondo parametro è possibile non 
  richiedere la specifica e visualizzare il risultato di tutti gli enti per 
  l'UGC selezionata<span style="font-size: 12.0pt; font-family: Times New Roman">. 
  Per positività di un effetto si intende l’accreditamento del cliente (CMP), 
  per negatività di un effetto si intende lo storno o lo stato incasso di 
  Protestato, Insoluto, Richiamato. La somma delle colonne dei differenti mesi o 
  del totale generale potrebbe non raggiungere il 100% a causa del ritardo di 
  qualche esito del sbf. Questa precisazione è tanto più vera quanto più ci si 
  avvicina al presente (la maggior parte degli esiti viene registrata/aggiorna 
  il sistema non prima di 60 giorni) pertanto <b>i dati iniziano ad essere 
  significativi dopo 90 giorni circa</b>.<br>
  </span>La statistica può essere richiesta per un singolo Ente o per tutti, in 
  aggiunta a questa selezione è possibile richiedere l’estrazione per soglie 
  d’importo cambiali, sono previste 2 soglie:<p style="text-align: justify">a.&nbsp;&nbsp;&nbsp; 
  Valore minimo (DA)<br>
  b.&nbsp;&nbsp;&nbsp; Valore massimo (A)<p class="MsoNormal" style="text-align:justify">
  &nbsp;<span style="font-size: 12.0pt; font-family: Times New Roman">Il periodo 
  fornito è tutto il portafoglio di riferimento più l’anno in corso e quello 
  passato, la suddivisione è per mese.</span></li>
</ol>
<h4 style="text-align: justify">Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD>
    <p align="justify"><strong>Ritorna</strong></TD>
    <TD>
    <p align="justify">Permette di tornare alla pagina precedente</TD></TR>
  
  <TR>
    <TD>
    <p align="justify"><strong>Mostra</strong></TD>
    <TD>
    <p align="justify">Permette di avviare la statistica richiesta</TD></TR></TABLE>
</body>
</html>