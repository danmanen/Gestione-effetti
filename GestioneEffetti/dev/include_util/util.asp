<%
'§:  id:189 § cat:CODE § help:0 § ver:1.1 
%>
<%
' *************************************************************************************
' Data una stringa iniziale (variabile globale sReceivedStr) viene estratto il primo parametro e quindi 
' eliminato dalla stringa stessa
' *************************************************************************************

Function CutReceived()

iPosiz = InStr (sReceivedStr, sSeparatore)

CutReceived = Left (sReceivedStr, iPosiz-1)

sReceivedStr = Right  (sReceivedStr, Len (sReceivedStr) - iPosiz)

End Function


' *************************************************************************************
'	Gestione Codice di errore
' *************************************************************************************
Function Gestione_errore(sErr)

	Select Case sErr
		Case "0000"
			' Nothing: tutto Ok
		Case "-013"
			'Response.Redirect ("http://ntrecup:81/errore.asp?ErrC=-013")
			Response.Write("ErrC=-013")
			Gestione_errore = 9999
		Case "-014"
			'Response.Redirect ("http://ntrecup:81/errore.asp?ErrC=-014")
			Response.Write("ErrC=-014")		
			Gestione_errore = 9999	
		Case "-015"
		'Response.Redirect ("http://ntrecup:81/errore.asp?ErrC=-015")
		Response.Write("ErrC=-015")
		Gestione_errore = 9999
		Case " 100"
			' End of RecorSet
			Gestione_errore = 9999
		Case " 200"
			' No Record in RecorSet
			Gestione_errore = 9999
	End Select

End Function

' *************************************************************************************
'	Converte la stringa ricevuta in una data
' *************************************************************************************
Function SistemaData(sData)
	
	if sData <>"00000000" and len(trim(Sdata)) > 0 Then
		stmp = Right(sData, 2) & "/" &  Mid(sData, 5, 2) & "/" & Mid(sData, 3, 2)
		SistemaData = stmp
	End If

End Function 

' *************************************************************************************
'	Converte la stringa ricevuta (xxxxxxx) in una percentuale visualizzabile (xxx,xxxx)
'   togliendo gli zeri in testa e in coda
' *************************************************************************************
Function SistemaPercentuale(sPerc)
	
	If sPerc = "" Then 
		SistemaPercentuale = "0"
	Else
		sNum = Left(sPerc,3) :	sDec = Right(sPerc,4)
		sNum = Int(sNum)
		sDec = StrReverse(Int(strReverse(sDec)))
		If sDec = "0" Then 
			SistemaPercentuale = sNum
		Else 
			SistemaPercentuale = sNum & "," & sDec
		End If
	End If	
End Function 

' *************************************************************************************
'	Gestione Importo, aggiunge la virgola per EUR, elimina i decimali per LIT e inserisce "." ogni 3 caratteri
' *************************************************************************************
Function SistemaCont(sCont, sDivisa)

	If Len(Trim(sCont)) > 0 Then 
	sDecimali = right ( sCont, 2)
	If sCont <> 0 Then sCifra = left ( sCont, len(sCont) -2)
	If sCifra = "" Then sCifra="0"
	
		if ( sDivisa = "EUR" ) Then
			SistemaCont= formatnumber(int(sCifra), 0) & "," & sDecimali
		Else
			SistemaCont=formatnumber(int(sCifra), 0)
		End If
	else
		Sistemacont=0 
	end if 
	
End Function 

' ************************************** OutDiv ***************************************
'	Restituisce il codice HTLM per visualizzare l'immagine della divisa corrispondente.
' *************************************************************************************
Function OutDiv(Divisa)
	OutDiv = "<img src=""/images/" & Divisa & ".gif"" width=""7"" height=""11"" border=""0"">"
End Function

' *************************************************************************************
'	Visualizzazione Importo (FORM) aggiunge la virgola per EUR, elimina i decimali per LIT
' *************************************************************************************
Function ViewImporto(sCont, sDivisa)
	sDecimali = Right( sCont, 2)
	sCifra = Left( sCont, Len(sCont) -2) 
	
	If ( sDivisa = "EUR" ) Then
		ViewImporto = int(sCifra) & "," & sDecimali
	Else
		ViewImporto = int(sCifra)
	End If

End Function 

' *************************************************************************************
'	Conversione Importo (FORM) in un formato per l'AS400 (senza virgole e con le cifre decimali per LIT)
' *************************************************************************************
Function ImportoAS400(sCont, sDivisa)
	if ( sDivisa = "EUR" ) Then
		virgola = instr ( sCont, ",")
		if virgola <> 0 then 
			importoAS400= left(sCont, virgola -1) & right(sCont, len(sCont) - virgola)
		if ( (len(sCont) - virgola) = len(sCont) )	Then ImportoAS400= ImportoAS400 & "00"
		if ( (len(sCont) - virgola) = 1 )			Then ImportoAS400= ImportoAS400 & "0"
		else
		ImportoAS400 = sCont & "00"
		end if 
	Else
		ImportoAS400 = sCont & "00"
	End If

End Function 

' *************************************************************************************
'	Conversione Percentuale (FORM xxx,xxxx) in un formato per l'AS400 (xxxxxxx)
' *************************************************************************************
Function PercentualeAS400(sPerc)
	If Len(sPerc) > 8 Then sPerc = Left(sPerc,8)
	If Len(sPerc) <= 8 Then 
		If InStr(1,sPerc,",") Then
			sParts = Split(sPerc,",") : sNum = sParts(0) : sDec = sParts(1)
		Else 
			sNum = Left(sPerc,3) : sDec = "0000" 
		End If
		
		If Len(sNum) > 3 Then 
			sNum = Left(sNum,3)
		Else 
			If Len(sNum) < 3 Then
				sNum = String(3-Len(sNum),"0") & sNum
			End If
		End If
		
		If Len(sDec) > 4 Then
			sDec = Left(sDec,4)
		Else
			If Len(sDec) < 4 Then
				sDec = sDec & String(4-Len(sDec),"0")
			End If
		End If
	End If
	
	PercentualeAS400 = sNum & sDec
End Function 



' *************************************************************************************
' Genera id univoco in una tabella
' *************************************************************************************
Function CreaID(tabella, record)
	sSQL = "SELECT MAX([" & record & "]) AS [maxid] FROM [" & tabella & "]"
	If LCase(tabella) = "statolavori" Then
		sSQL = sSQL & " WHERE [data] LIKE '" & Year(Date()) & "%'"			'//gli id_lavoro devono essere creati tenendo anche conto che ogni anno devono rincominciare da 1.
	End If
	Set rsMax = Connection.Execute(sSQL)

	If rsMax("maxid")&"" = "" Then
		CreaID = 1
	Else
		CreaID = rsMax("maxid") + 1
	End If

	rsMax.Close
	
'	Query = "SELECT [" + record + "] FROM [" + tabella + "]"
'	Set Recordset = Connection.Execute(query)
'	flag=0
'	Do While (Not Recordset.eof) 			
'		flag=1
'		Recordset.Movenext
'	Loop
'	If flag = 0 Then 
'		CreaID = 1
'	Else
'		query = "SELECT MAX(" + record + ") FROM " + tabella
'		Set Recordset = Connection.Execute(query)
'		CreaID = Recordset(0) + 1
'	End If		
'	
'	Recordset.Close

End Function 
' *************************************************************************************
' Legge il Cookie e valida l'utente associato
' *************************************************************************************
Function ReadCook()

If Request.QueryString("Id_User") <> "" Then : Id_user = Request.QueryString("Id_user") : End If
If Request.Form("Id_User") <> "" Then : Id_User = Request.Form("Id_User") : End If



If Len(Id_User) = 0 Then 
	ReadCook = "no"
Else 
	id_sessione = Request.Cookies("Fiditalia")("Access")
	If Len(Id_sessione) = 0 Then
		ReadCook = "no"
	Else 
		conta = 0
		If id_user <> 7 and id_user <> 32 and id_user <> 25 and id_user <> 16 Then
			If Id_user <> "" Then
			%> <!--#INCLUDE VIRTUAL="/include_util/open_db.asp" --> <%

				QuerySes = "SELECT Cookie FROM sessione WHERE Id_user = " & Id_user & _
					" AND Cookie = '" & id_sessione & "'"
				Set RecordsetSes = Connection.Execute(QuerySes)

				Do while (Not RecordsetSes.eof)
					conta = 1	
					RecordsetSes.MoveNext
				Loop
			End if

			If conta = 1 Then
				ReadCook = "yes" 
			Else
				ReadCook = "no" 
			End If

			Connection.Close

		Else
			ReadCook = "yes" 
		End if
	End If
End if
End Function

' *************************************************************************************
' Dato lo user Id interno, estrae dal db locale il codice addetto
' *************************************************************************************
Function ReadAddetto(idUser)
%>
<!--#INCLUDE FILE="open_db.asp"-->
<%

Query = "SELECT Id_addetto FROM Utente WHERE Id_user = " & idUser
Set Recordset = Connection.Execute(Query)
ReadAddetto = Recordset("Id_addetto")

End Function


' *************************************************************************************
' Dato lo user Id interno, estrae dal db locale il Nome/cognome dell'addetto
' *************************************************************************************
Function ReadNomeAdto(adto)
%>
<!--#INCLUDE FILE="open_db.asp"-->
<%

Query = "SELECT Nome, Cognome FROM Utente WHERE id_addetto = '" & adto & "'"
Set Recordset = Connection.Execute(Query)
If Not Recordset.EOF Then 
	ReadNomeAdto = Recordset("Nome") + " " + Recordset("Cognome")
Else 
	ReadNomeAdto = ""
End If

End Function

' *************************************************************************************
' Converte una data (GG/MM/AAAA) nel formato che si aspetta AS400
' Nel caso la data sia GG/MM viene aggiunto l'anno in corso
' *************************************************************************************
Function DataAS400(Data)

If Len(Data) = 5 Then
	Data = Data & "/" & year(now())
Else
	If Len(Data) = 8 Then
			Data = left(Data, 5) & "/" & year(now())
	End If
End If

DataAS400 = right(Data, 4) + mid(Data, 4, 2) + left(Data, 2)

End Function

' *************************************************************************************
' Toglie i puntini dall'ora
' 
' *************************************************************************************
function toglipuntini (ora) 

Dim stringa 
Dim tieni  
Dim i 
stringa=""
i = 1
Do while not i = len(ora)-1
	Tieni= Mid (ora,i,len(ora)-1)
	If  tieni <>":" then 
	Stringa = stringa + Tieni
	end if
	i = i +1
Loop

toglipuntini= int(mid(stringa,1,8))
'toglipuntini= 0
end function

' *************************************************************************************
' METTE i puntini dall'ora
' 
' *************************************************************************************
Function MettiPuntini(Numero)
Dim stringa 
Dim tieni  
Dim i 

if  LEN(NUMERO) < 6   then 
	aggiungi = "0" & numero
	numero = aggiungi
end if

	A = Mid (numero,1,2)
	B = A & ":"
	C = Mid(Numero,3,2)
	D = C & ":"
	E= Mid(Numero,5,6)

STRINGA= b & D & e
Mettipuntini =(STRINGA)
end function

' *************************************************************************************
' Aggiorna la tabella utente con l'ultima chiamata APPC fatta dall'utente
' *************************************************************************************
Function AddAppc(idUser, Appc)
%>
<!--#INCLUDE FILE="open_db.asp"-->
<%
    tieni = toglipuntini(time)

Query = "UPDATE sessione SET appc = '" & Appc & "', " & _
	"Oraconn = '" & tieni & "' WHERE Id_user = " & idUser
Set Recordset = Connection.Execute(Query)

End Function

' *************************************************************************************
'Converto la data 
' *************************************************************************************
Function Convertidata(Data)
Mese= Month(Data)
Giorno=Day(Data)
Anno=Year(Data)

If len(Mese) = 1 then Mese= "0" & Mese
If len(Giorno) = 1 then Giorno= "0" & giorno

Convertidata = giorno  & "/" & mese & "/" & anno
End Function

' *************************************************************************************
'Converto data Login
' *************************************************************************************
Function ConvertidataLogin(Data)

Mese= Month(Data)
Giorno=Day(Data)
Anno=Year(Data)

ConvertidataLogin =  mese & "/" & giorno & "/" & anno

End Function

' *************************************************************************************
' Imposta NumeroTelefono
' *************************************************************************************
Function NumTel(Telefono)
Telefono = Int(Telefono)
NumTel = "0" & telefono

End Function


' *************************************************************************************
' Decodifica dei codici 
' *************************************************************************************
Function Decodifica(Codice,Tabella)
StrSql = "Select * from " & tabella &" where codice = '" & Codice &"'"

Set Recordset = Connection.Execute(StrSql)
If not recordset.eof then 
	Decodifica=Recordset("Descrizione")
end if 
End Function

' *************************************************************************************
'                                    --- GetAll ---                                    
' Recupera i risultati dell'ultima chiamata APPC e resetta la comnunicazione rendendo  
' possibile una nuova chiamata.                                                        
'                                                                                      
' Return vaue: FALSE se non ci sono piu' risultati o se viene trovato un errore di tipo
'              non fatale. TRUE se la chiamata ha ancora risultati (righe) da fornire. 
' ByRef values:	Reference ad un oggetto Scripting.Dictionary in cui vengono ritornati i
'               risultati dell'ultima chiamata APPC.                                   
' ByVal names: Array di stringhe. Numero dei parametri da recuperare e chiavi con cui  
'              registrare i parametri in values.                                       
'                                                                                      
' Se la funzione ritorna TRUE in values sono contenuti tante coppie key->value dove key
' e' l'elemento n di names e value il valore del parametro n dell'ultima riga di       
' risultati dell'ultima chiamata APPC.                                                 
'
' Inoltre se vengono riscontrati errori non fatali, ovvero errori con return code      
' positivo viene aggiunto in values due ulteriori elementi: 
' key = "ReturnCode", value = codice dell'errore non fatale 
' key = "Mex50", value = messaggio restituito se il codice d'errore e' 50.                                                               
'
' In caso di errore fatale invece la funzione ridirige l'utente (sia da pagine _xt che 
' da _inc) verso una pagina di errore dove viene tracciato l'errore e da cui poi si puo
' raggiungere l'home page.                                                             
'
' E' necessario che l'utente sia loggato, ovvero deve esistere o la variabile Id_User o
' la key "Id_User" nella Query String o nei dati POST.                                 
' *************************************************************************************

Public Function GetAll (ByRef values , ByVal names )
	
	fatal_error = FALSE
	
	sReceivedStr = ctlAPPC.ReceiveAndWait
	if ctlAPPC.PrimaryRC = APPC_OK and ctlAPPC.SecondaryRC = APPC_OK then
		select case ctlAPPC.WhatReceived
				case APPC_DATA_COMPLETE
						values.RemoveAll
						retcode = Int(CutReceived())
						If retcode = 0 Then
							For Each name In names
								str = CutReceived()
								values.Add name, str
							Next
							GetAll = TRUE
						Else If retcode > 0 Then
								values.Add "ReturnCode", retcode
								If retcode = 50 Then : values.Add "Mex50", CutReceived() : End If
								If retcode = 90 Then : values.Add "Last" , CutReceived() : End If
								GetAll = TRUE
							Else
								fatal_error = "APP"
							End If
						End If
				case APPC_DATA_COMPLETE_CONFIRM_SEND
						GetAll = FALSE
				case APPC_CONFIRM_SEND
						GetAll = FALSE
		End select
	Else
		Rc1 = ctlAPPC.PrimaryRC
		Rc2 = ctlAPPC.SecondaryRC
%>
		<!--#INCLUDE VIRTUAL="/include/appc_end.asp"-->
<%
	    fatal_error = "COM"
		GetAll = FALSE
	End If
	
	If fatal_error <> FALSE Then
		If Id_User = "" Then
			If Request.QueryString("Id_User") = "" Then
				Id_User = Request.Form("Id_User")
			Else
				Id_User = Request.QueryString("Id_User")
			End If
		End If
		
		sTarget = "/ErrorPage.asp?Id_User=" & Id_User
		If fatal_error = "COM" Then 
			sTarget = sTarget & "&Rc1=" & Rc1 & "&Rc2=" & Rc2
		End If
		If fatal_error = "APP" Then
			sTarget = sTarget & "&RetCode=" & retcode
		End If
		
		sURL = Request.ServerVariables("URL")
		sTarget = sTarget & "&URL=" & sURL
		
		pageIsXT = InStr(1,sURL,"xt_",1)
		If pageIsXT <> 0 Then
			Response.Redirect(sTarget)
		Else
%>			
			<script language=javascript>window.top.location.href="<%=sTarget%>";</script>
<%
		End if 
	End If
	
End Function
%> 

<%
' *************************************************************************************
'                                        --- RW ---                                    
' abbreviazione di Response.Write,  scrive nell'HTML.                                    
' *************************************************************************************

Function RW( message ) 
	Response.Write(message)
End Function
%>

<%' ------------------------------------- S: FUNZIONI DI DEBUG -----------------------------
Sub CLR__ 
	filename = Server.MapPath("\tmp\tracelog.txt")
	Set fs = CreateObject("Scripting.FileSystemObject")
	fs.CreateTextFile filename, True
	Set fs = Nothing
End Sub

Function LOG__ (text)
	filename = Server.MapPath("\tmp\tracelog.txt")
	Set fs = CreateObject("Scripting.FileSystemObject")
	Set txt = fs.OpenTextFile(filename, 8, True)
	txt.Write("<br>[" & text & "]")
	txt.Close
	Set txt = Nothing
	Set fs = Nothing
End Function

' *************************************************************************************
'                                        --- DBG ---                                    
' Stampa la variabile -variable- nella pagina con un minimo di formattazione.
' *************************************************************************************

Function DBG( Variable, Name ) 
	If IsArray(Variable) Then
		RW("<DL>")
		RW("<DT>" & Name & "</DT>")
		i = 0
		For Each Element In Variable 
			RW("<DD>")
			DBG Element, i
			RW("</DD>")
			i = i + 1
		Next
		RW("</DL>")		
	Else 
		RW("[" & Name & "]---[" & Variable & "]<BR>")
	End If
End Function
' ------------------------------------- E: FUNZIONI DI DEBUG -----------------------------
%>
<% 
' *************************************************************************************
' Invia una email 
'	sFrom:			mittente
'	sTo:				destinatario
'	Subject:			soggetto dell'email
'	Body:				testo contenuto nel body dell'email
'	PathAttach:	path assoluto del file da allegare all'email
' *************************************************************************************
Function SendEmail( sFrom, sTo, Subject, Body, PathAttach ) 

set objEMail  = Server.CreateObject("CDONTS.NewMail") 

objEMail.From =	sFrom
objEMail.To =		sTo
objEMail.Cc =		sFrom
objEMail.Subject = Subject
objEMail.Body = Body
If Not PathAttach = "" Then objEMail.AttachFile(PathAttach)

objEMail.Send

set objEMail = nothing

End Function
%>

<%
' *************************************************************************************
'                                        --- CalcImportiContr ---                                    
' Input:
' Dovuto, Interessi di Mora e divisa di questi. Spese Recupero e sua divisa.
' Return Values: 
' Obiettivo, Capitale, e Spese di Recupero formattate per essere visualizzate.                                      
' *************************************************************************************

Function CalcImportiContr (Dovuto, InteressiDiMora, Divisa, _
						   SpeseRecupero, DivisaSpeseRecupero, ByRef Importi ) 

	Capitale = SistemaCont((Int(Dovuto) + Int(InteressiDiMora)), Divisa)
	SpeseRecupero = SistemaCont(SpeseRecupero, DivisaSpeseRecupero)
	If Divisa = "LIT" Then Capitale1 = Capitale / 1936.27 : Else Capitale1 = Capitale : End If
	If DivisaSpeseRecupero = "LIT" Then : SpeseRecupero1 = SpeseRecupero / 1936.27 : Else SpeseRecupero1 = SpeseRecupero :End If

	ObiettivoLit = SistemaCont(Int((Capitale1+SpeseRecupero1) * 1936.27) & "00" ,"LIT") & "&nbsp;" & OutDiv("LIT")
	Obiettivo = FormatNumber((Capitale1 + SpeseRecupero1),2) & "&nbsp;" & OutDiv("EUR")
	
	If Divisa = "EUR" Then : nDec = 2 : Else nDec = 0 : End If
	Capitale = FormatNumber(Capitale,nDec) & "&nbsp;" & OutDiv(Divisa)		
	If DivisaSpeseRecupero = "EUR" Then : nDec = 2 : Else nDec = 0 : End If
	SpeseRecupero = FormatNumber(SpeseRecupero,nDec) & "&nbsp;" & OutDiv(DivisaSpeseRecupero)

	Importi.Add "Obiettivo", Obiettivo
	Importi.Add "ObiettivoLit", ObiettivoLit
	
	Importi.Add "Capitale", Capitale
	Importi.Add "SpeseRecupero", SpeseRecupero
End Function
%>

<%
'****************************************************************************
'					***** UDLoad **** UDSave *****
'  Salva o Carica un dato nella tabella UserData per l'utente attuale.
'  Id_User deve essere definito. 
'  Field : Nome variabile da salvare (string)
'  Data  : Valore della variabile (le stringhe devono essere quotate con "'")
'  
'                           **** UDClear ****
'  Cancella tutta l'area dati dell'utente attuale.
'****************************************************************************

Sub UDSave (Field, Data)
	sSQL = "UPDATE UserData SET " & Field & " = " & Data & _
	       " WHERE Id_User = " & Id_User 
	Connection.Execute(sSQL)
End Sub

Function UDLoad (Field)
	sSQL = "SELECT " & Field & " FROM UserData " & _
	       "WHERE Id_User = " & Id_User 
	Set rsLoad = Connection.Execute(sSQL)
	UDLoad = rsLoad(Field)
End Function

'****************************************************************************
'				***** UDClear **** 
'  Svuota la tabella UserData per l'utente attuale.
'****************************************************************************

Sub UDClear 
	sSQL = "DELETE FROM UserData WHERE Id_User = " & Id_User & _
	       " ; " & _
		   "INSERT INTO UserData (Id_User) VALUES (" & Id_User & ")"
	Connection.Execute(sSQL)
End Sub

Function getFrom
	sSQL = "SELECT codeFrom FROM Back " & _
	       "WHERE Id_User = " & Id_User & " " & _
	       "AND depth = (SELECT MAX(depth) FROM Back " & _ 
	       "WHERE Id_User = " & Id_User & " )"
    Set rsFrom = Connection.Execute(sSQL)
    getFrom = rsFrom("codeFrom")	       
End Function

'****************************************************************************
'				***** rcDateAdd **** 
'  Somma una numero di giorni ad una data (formato gg/mm/yyyy per data in 
'  ingresso e uscita).
'  Utilizza la funzione "dateadd" di VB con le opportune conversioni di 
'  formato.
'****************************************************************************

Function rcDateAdd(Data,Giorni)
	d = Split(Data,"/") 
	newd = d(0)  & "/" & d(1) & "/" & right(d(2),2)
	newd = dateadd("d",Giorni,newd)
	d = Split(newd,"/")
	newd = d(0)  & "/" & d(1) & "/" & d(2)
	rcDateAdd = newd
End Function

'****************************************************************************
'				***** CalcolaBollo **** 
'  Calcola il bollo minimo che deve essere presente sulla cambiale (12 per mille dell'importo).
'  Tolleranza: fino alle 50 LIT (0,05 EUR) si arrotonda per difetto
'              oltre  le 50 LIT (0,05 EUR) si arrotonda per eccesso

'****************************************************************************

Function CalcolaBollo(Importo,Divisa)

	' Viene convertito dal formato AS400 al formato numero
	Impo = ViewImporto(Importo,Divisa)

	' Calcolo del bollo
	Bollo = int(Impo * 12 / 1000)

	' Arrotondamenti
	if right(Bollo,2) > 50 Then 
		Bollo = (left(Bollo, Len(Bollo)-2) +1 ) &  "00"
	else 
		Bollo = left(Bollo, Len(Bollo)-2) & "00"
	end if

	CalcolaBollo = Bollo & "00"
End Function
%>