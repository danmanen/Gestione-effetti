<%
'§:  id:41 § cat:HELP § help:0 § ver:1.0 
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
<h2>Report saldo</h2>
<h4>Obiettivo:</h4>
La pagina permette di visualizzare i Report (in Euro) dei saldi di Sogefactor e
Fiditalia.&nbsp;
<h4>Descrizione della pagina:</h4>
<p>La pagina presenta&nbsp;due differenti tabelle:</p>
<ul>
  <li>Report Sogefactor, sono riportati i dati relativi al consuntivo di
    Sogefactor:
    <ul>
      <li>Importi caricati, e' riportato il valore degli effetti presenti a
        portafoglio</li>
      <li>Numero caricati, e' riportato il numero degli effetti presenti a
        portafoglio</li>
      <li>Importo presentati, e' riportato il valore degli effetti presentati in
        banca</li>
      <li>Numero presentati, e' riportato il numero degli effetti presentati in
        banca</li>
      <li>Importo resi, e' riportato il valore degli effetti resi alle Ura</li>
      <li>Numero resi, e' riportato il numero degli effetti resi alle Ura</li>
      <li>Importo stornati, e' riportato il valore degli effetti stornati</li>
      <li>Numero stornati, e' riportato il numero degli effetti stornati</li>
      <li>Importo movimentazioni, e' riportato l'importo delle movimentazioni
        (Caricato a portafoglio-Scaricato (Presentato+stornato))</li>
      <li>Saldo, e' riportato il saldo Sogefactor</li>
    </ul>
  </li>
  <li>Report Fiditalia, sono riportati i dati relativi al consuntivo Fiditalia
    <ul>
      <li>Importi caricati, e' riportato il valore degli effetti presenti a
        portafoglio</li>
      <li>Numero caricati, e' riportato il numero degli effetti presenti a
        portafoglio</li>
      <li>Importo presentati, e' riportato il valore degli effetti presentati in
        banca</li>
      <li>Numero presentati, e' riportato il numero degli effetti presentati in
        banca</li>
      <li>Importo resi, e' riportato il valore degli effetti resi ad ESI</li>
      <li>Numero resi, e' riportato il numero degli effetti resi ad ESI</li>
      <li>Importo stornati, e' riportato il valore degli effetti stornati</li>
      <li>Numero stornati, e' riportato il numero degli effetti stornati</li>
      <li>Importo movimentazioni, e' riportato l'importo delle movimentazioni
        (Caricato a portafoglio-Scaricato (Presentato+stornato))</li>
      <li>Saldo, e' riportato il saldo Fiditalia</li>
    </ul>
  </li>
</ul>
<p><b>I dati presentati riportano il saldo al momento della richiesta mentre le
altre voci sono la differenza tra la situazione di questo momento e quella
dell'ultima richiesta effettuata.</b></p>
<p><b>Descrizione dei pulsanti:</b></p>
<table border="1" cellPadding="1" cellSpacing="1" width="75%">
  <tr>
    <td><strong>Ritorna</strong></td>
    <td>Permette di tornare alla pagina precedente</td>
  </tr>
</table>
</body>
</html>




