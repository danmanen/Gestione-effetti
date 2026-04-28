<%
'§:  id:186 § cat:CODE § help:0 § ver:1.1 
%>
<%
'<!-- #include file="inifile.inc" -->


' Lettura del file di configurazione: parametri per la connessione ODBC
'call IniFileLoad("physical=c:\inetpub\wwwroot\recupero_test\config\Recupero.ini")

'Dsn	= IniFileValue("Odbc|DSN")
'Uid	= IniFileValue("Odbc|UID")
'Pwd = IniFileValue("Odbc|PWD")

set Connection = Server.CreateObject("ADODB.Connection")

' database di utilizzo: 
'			DBRecupero_Utenti	[83]
'			DBRecupero				[81]
'			recupero                  [Produzione]
Connection.Open "Provider=MSDASQL;DSN=recupero_test;UID=sa;PWD="
'Connection.Open "Provider=MSDASQL;DSN=" & Dsn & ";UID=" & Uid & ";PWD=" & Pwd
%>
