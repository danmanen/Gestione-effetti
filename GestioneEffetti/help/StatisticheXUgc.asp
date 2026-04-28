<%
'§:  id:182 § cat:HELP § help:0 § ver:1.0 
'*********************************************************************
%>

<% 'ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
	<title>Help Sistema Effetti</title>
	<link rel="stylesheet" type="text/css" href="/effetti_style.css">
	<style>
		BODY { text-align:left; list-style-type:disc }
		TABLE { border:1px solid black; border-collapse:collapse; margin-bottom: 4px; }
		TD { border:1px solid gray; padding: 2px; margin: 0px;}
	</style>
</head>
<body bgcolor="#FFFFE1">
<h2>Statistiche UGC</h2>
<h4>Obiettivo:</h4>
La pagina permette di richiedere le statistiche disponibili per gli utenti UGC,
<b>ogni UGC vede le statistiche riferite agli effetti di cui è titolare</b>.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;una tabella dove sono riportate le statistiche 
disponibili.</p>
<p>Per le UGC sono disponibili le seguenti statistiche:</p>
<ol>
  <li><b>Effetti presentati</b>, con questa statistica vengono presentati gli 
  effetti presentati in banca di competenza dell'Ugc, i dati sono presentati per 
  mese di presentazione e totalizzati per anno (anno in corso + anno precedente)</li>
  <li><b>Effetti richiamati e decurtati (con questa definizione si identificano 
  gli effetti richiamati ma non ancora contabilizzati dalla banca)</b>, questa 
  statistica presenta la situazione del portafoglio dei decurtati e richiamati, 
  è suddivisa tra le due tipologie di esiti. I dati sono presentati per mese 
  (più un totale generale), la data fa riferimento a quella di registrazione 
  contabile. <span style="font-size: 12.0pt; font-family: Times New Roman">Sono 
  presentati l’anno in corso e quello precedente.</span></li>
  <li><span style="font-family: Times New Roman"><b>Effetti resi</b>, </span>
  <span style="font-size: 12.0pt; font-family: Times New Roman">con questa 
  statistica viene presenta la situazione resi del portafoglio, i dati vengono 
  presentati per presa in carico dell’UGC, allo stato dell'effetto “Reso”. I 
  dati sono riportati mensilmente con totale generale, sono presentati l’anno in 
  corso e quello precedente</span></li>
  <li><span style="font-family: Times New Roman"><b>Effetti accreditati</b>,
  </span>con questa statistica vengono presentati tutti gli effetti accreditati 
  a scheda cliente. La data che è stata utilizzata per il raggruppamento è 
  quella dell’accredito sul cliente (passaggio a CMP del movimento).
  <span style="font-size: 12.0pt; font-family: Times New Roman">I dati sono 
  riportati mensilmente con totale generale, v</span>engono riportati l’anno in 
  corso e quello precedente.</li>
  <li><b>Effetti insoluti e protestati</b>, con questa statistica viene 
  presentato il totale insoluti e protestati presente nel portafoglio. Sono 
  riportati 3 differenti risultati: totale insoluti, totale protesti e totale 
  insoluti + protesti. La data considerata è quella di
  <span style="font-size: 12.0pt">registrazione contabile. </span>
  <span style="font-size: 12.0pt; font-family: Times New Roman">Vengono 
  riportati l’anno in corso e quello precedente, il raggruppamento è mensile con 
  totale generale.</span></li>
  <li><span style="font-family: Times New Roman"><b>Effetti stornati</b>, </span>
  con questa statistica viene presentata
  <span style="font-size: 12.0pt; font-family: Times New Roman">la situazione 
  storni del portafoglio. I dati vengono presentati per registrazione storno nel 
  sistema, in questo caso l’azione da considerare è il giorno in cui viene 
  prodotto lo storno nel sistema, l’effetto assume lo stato “Stornato”. Sono 
  presentati con spaccatura mensile e con totale generale.</span></li>
  <li><b>Rapporto insoluti su presentazioni</b>, con questa statistica vengono 
  forniti gli esiti degli effetti presentati, sono forniti i totali di: 
  presentati, insoluti/protestati, richiamati e accreditati (quantità e 
  percentuale). I dati sono raffrontati per mese di presentazione e sono 
  riportati l'anno in corso e l'anno precedente.</li>
  <li><b>Portafoglio ed esiti E/E</b>, con questa statistica vengono riportati i 
  dati per Ente esterno recuperatore. Per Positività di un effetto si intende 
  l’accreditamento del cliente (CMP), per Negatività di un effetto si intende lo 
  storno o lo stato incasso di Protestato, Insoluto, Richiamato. I dati forniti 
  sono, oltre alla quantità ed al valore, le performance in percentuale sulla 
  positività/negatività delle cambiali recuperate, per le negative fornisce 
  anche il dettaglio di quanti protesti ci sono stati.&nbsp;La statistica può essere 
  richiesta per un singolo Ente o per tutti, in aggiunta a questa selezione è 
  possibile richiedere l’estrazione per soglie d’importo cambiali, sono previste 
  2 soglie:<br>
&nbsp;<ul>
    <li>Valore minimo (DA..)</li>
    <li>Valore massimo (..A)</li>
  </ul>
  <p class="MsoNormal" style="text-align:justify">
  <span style="font-size: 12.0pt; font-family: Times New Roman">Vengono forniti 
  i dati dell’anno in corso e di quello passato, la suddivisione è per mese.</span></li>
</ol>
<h4>Descrizione dei pulsanti:</h4>
<TABLE border=1 cellPadding=1 cellSpacing=1 width="75%">
  
  <TR>
    <TD><strong>Ritorna</strong></TD>
    <TD>Permette di tornare alla pagina precedente</TD></TR>
  
  <TR>
    <TD><strong>Mostra</strong></TD>
    <TD>Permette di avviare la statistica richiesta</TD></TR></TABLE>
</body>
</html>