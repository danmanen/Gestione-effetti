<%
'§:  id:56 § cat:LIB § help:0 § ver:1.7 
%>
<%
'Security Update by MAX il 5/11/2008
if session("SecureUserID") = "" then
    'response.write "(" & session("SecureUserID") & ") sono qui<br>"
    session("SecureUserID") = request.QueryString("Id_User")
    'response.write "(" & session("SecureUserID") & ") sono qui:FINE" : response.end
end if

sReceivedStr = ""
sSeparatore  = "$"
GiorniPraticheRestituire    = 10
GiorniResponsabileSPRELHome = 2

gGiorniLimiteBrucianti = "30"      ' Tempo necessario a partiore dalla data di riferimento dopo il quale
                                   ' gli effetti contenuti in una distinta diventano "brucianti"

GiorniPerPassword=60               ' Durata password espressa in giorni

' -------------------------------
' Affidamento : Importi limite
' -------------------------------
AffImporto1 = "150,00"
AffImporto2 = "1000,00"
AffImporto3 = "5000,00"
AffImporto4 = "9999999999999,00"

' ---------------------------------------------
' Parametri posta elettronica
' ---------------------------------------------
sEmailFrom	 = "recupero.crediti@fiditalia.it"
sEmailTo		 = "bernasconi@fiditalia.it"
sEmailPath	 = "c:\temp\affidamento\"

' ----------------------------------------------------------------
' Numero massimo di tentativi dopo i quali si smette di 
' ritentare l'invio di linee sbagliate in caso di return code 90
' su multirighe in send (es. PREPARESIMULAZIONE)
' ----------------------------------------------------------------
Global90Timeout = 5

' ----------------------------------------------------------------
' In caso di divisione di una lista in pagine o in tabelle questo 
' parametro indica il numero di righe per pagina o per tabella.
' ----------------------------------------------------------------
PageSize = 30

' ----------------------------------------------------------------
' Timeout lungo per pagine molto pensanti	
' ----------------------------------------------------------------
gLongTimeout = 5000

' ----------------------------------------------------------------
' Id Sistema di questo sistema.
' ----------------------------------------------------------------
IdSistemaAttuale = 2  'Sistema Effetti

'****************************************************************
' Cache per le tabelle di decodifica.
' (vedi /lib/lib_utils.asp#Decodifica()). Ottimizzazione per 
' alleggerire il carico su SQL Server (bugfix)
'****************************************************************

DECODE_TABLES = Null


' ----------------------------------------------------------------
' Numero massimo di effetti inseribili in una distinta di accompagnamento
' ----------------------------------------------------------------
iMaxEffDistAcc = 200

'------------------------
' URL GIO con contratto
'------------------------
GIOurl = "http://phc.fiditalia.it/gio/index.aspx?codicecontratto="
%>
