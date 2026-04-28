<%
'§:  id:58 § cat:LIB § help:0 § ver:1.7
%>
<%
' *************************************************************************************
'	Fa il padding con "0" di una stringa fino al numero di caratteri richiesto
' *************************************************************************************
Function StrPad(sStr,nLen) 
	If Len(sStr) >= nLen Then
		StrPad = sStr
	Else
		StrPad = String(nLen - Len(sStr), "0") & sStr
	End If
End Function

' *************************************************************************************
'	Ritorna la data di oggi in formato GG/MM/AAAA
' *************************************************************************************
Function DateNow() 
	DateNow = StrPad(Day(Date),2) & "/" & StrPad(Month(Date),2) & "/" & Year(Date)
End Function

' *************************************************************************************
'	Ritorna nu numero convertito in long, altrimenti ritorna 0
' *************************************************************************************
Function CLngZero(s)
	on error resume next
	CLngZero = clng(s)
	if err <> 0 then CLngZero = 0
	on error goto 0
End Function

' *************************************************************************************
'	Converte la stringa ricevuta (AS400) in una stringa di data (GG/MM/AAAA)
' *************************************************************************************
Function SistemaData(sData)
	If sData <> "00000000" And Len(trim(Sdata)) > 0 Then
		stmp = Left(sData, 4) + "/" + Mid(sData, 5, 2) + "/" + Right(sData, 2)
		'SistemaData = Day(stmp) & " " &  MonthName(Month(stmp), abbreviate)  & " " & Year(stmp)
		'SistemaData = Day(stmp) &  "/" & Month(stmp)  & "/" & Year(stmp)
		SistemaData = FormatDateTime(stmp,0)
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
		if len(Trim(sCont)) < 2 then sCont = "0" & sCont
		sDecimali = Right( sCont, 2)

		If sCont <> 0 Then sCifra = Left( sCont, Len(sCont) -2)
		If sCifra = "" Then sCifra="0"
	
		If ( sDivisa = "EUR" ) Then
			SistemaCont= FormatNumber(Int(sCifra), 0) & "," & sDecimali
		Else
			SistemaCont= FormatNumber(Int(sCifra), 0)
		End If
	Else
		Sistemacont=0 
	End If 
End Function 

' *************************************************************************************
'	Sistema Migliaia, aggiunge "." ogni 3 caratteri
' *************************************************************************************
Function SistemaMigliaia(sNum)
	If Len(Trim(sNum)) > 0 Then 
		If sNum = "" Then sNum="0"
		SistemaMigliaia= FormatNumber(Int(sNum), 0)
	Else
		SistemaMigliaia=0 
	End If 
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

' ************************************** OutDiv ***************************************
'	Restituisce il codice HTLM per visualizzare l'immagine della divisa corrispondente.
' *************************************************************************************
Function OutDiv(Divisa)
	OutDiv = "<img src=""/images/" & Divisa & ".gif"" width=""7"" height=""11"" border=""0"">"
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

query = "SELECT " + record + " FROM " + tabella
Set Recordset = Connection.Execute(query)
flag=0
Do While (Not Recordset.eof) 			
	flag=1
	Recordset.Movenext
Loop
If flag = 0 Then 
	CreaID = 1
Else
	query = "SELECT MAX(" + record + ") FROM " + tabella
	Set Recordset = Connection.Execute(query)
	CreaID = Recordset(0) + 1
End If		

Recordset.Close
End Function 

' ------------------------------------ ReadAddetto ------------------------------------
' Dato lo user Id interno, estrae dal db locale il codice addetto
' NOTA : Il DB deve essere gia' aperto.
' -------------------------------------------------------------------------------------
Function ReadAddetto(idUser)
    
    'Security Update by MAX il 5/11/2008
    if (cstr(trim(idUser)) = cstr(trim(session("SecureUserID")))) then 
		sSQL = "SELECT [IdAddetto] FROM [Utenti] WHERE [IdUtente] = " & idUser
		Set rsAddetto = DBc_s.Execute(sSQL)
		ReadAddetto = rsAddetto("IdAddetto")
		rsAddetto.Close()
	else
        response.write "ERRORE DI SISTEMA: ID UTENTE non valido!"
        response.End
    end if
	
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
		Data = Left(Data,5) & "/" & Left(year(now()),2)		
	End If
End If
DataAS400 = right(Data, 4) + mid(Data, 4, 2) + left(Data, 2)

End Function

' ------------------------------------- AddAppc ---------------------------------------
'													            ATTENZIONE !
' FIX: Prima di riutilizzare la AddAPPC scrivere un replacement piu' sensato per 
'      "toglipuntini".
' UPG: Inoltre possibilmente incorporare la AddAPPC da qualche parte nelle chiamate di 
'      lib_APPC.asp
' -------------------------------------------------------------------------------------
' Aggiorna la tabella utente con l'ultima chiamata APPC fatta dall'utente
' NOTA: il DB deve essere gia' aperto.
' -------------------------------------------------------------------------------------
Function AddAppc(idUser, Appc)

	tieni = toglipuntini(time)

	Query = "UPDATE sessione SET appc = '" & Appc & "', " & "Oraconn = '" & tieni & "' WHERE Id_user = " & idUser
	DBc.Execute(Query)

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


' ------------------------------------ Decodifica -------------------------------------
' Decodifica dei codici AS400 utilizzando le tabelle di decodifica dec* su SQL server
' TipoCodifica e' il nome della tabella di decodifica da utilizzare senza il 
' prefisso "dec"
' NOTA: il DB deve essere gia' aperto.
' -------------------------------------------------------------------------------------
' --------------------------------------------------------
' Ottimizzazione per evitare eccessive letture da SQL Server (bug!):
' Alla prima chiamata a questa funzione viene creata una cache del risultato della
' query SQL in un oggetto Dictionary. Questo oggetto viene poi salvato in 
' un Dictionary globale (DECODE_TABLES) sotto una chiave con il nome di
' TipoCodifica, in modo che se ci sono piu' chiamate a Decodifica nella stessa 
' pagina ma su diverse codifiche non sovrappongano le rispettive cache. 
' L'oggetto globale DECODE_TABLES viene creato in global_var.asp
' --------------------------------------------------------
Function Decodifica(Codice,TipoCodifica)
	If TypeName(DECODE_TABLES) <> "Dictionary" Then
		Set DECODE_TABLES = Server.CreateObject("Scripting.Dictionary")  
  End If
  If Not DECODE_TABLES.Exists(TipoCodifica) Then 
		DECODE_TABLES.Add TipoCodifica, Server.CreateObject("Scripting.Dictionary")
		Dim sSQL
		sSQL = "SELECT [codice],[decodifica] FROM [dec" & TipoCodifica & "]"
		Set Recordset = DBc.Execute(sSQL)
		Do While Not Recordset.EOF 
			DECODE_TABLES(TipoCodifica).Add Recordset("codice").Value, Recordset("decodifica").Value
			Recordset.MoveNext
		Loop    
		Recordset.Close()
	End If

 	Decodifica = DECODE_TABLES(TipoCodifica)(Codice)
End Function

Function DecodificaNSR(Codice,TipoCodifica)
    If TypeName(DECODE_TABLES) <> "Dictionary" Then
		Set DECODE_TABLES = Server.CreateObject("Scripting.Dictionary")  
  End If
  If Not DECODE_TABLES.Exists(TipoCodifica) Then 
		DECODE_TABLES.Add TipoCodifica, Server.CreateObject("Scripting.Dictionary")
		Dim sSQL
		sSQL = "SELECT [codice],[descrizione] FROM [" & TipoCodifica & "]"
		Set Recordset = NSR_DBc.Execute(sSQL)
		Do While Not Recordset.EOF 
			DECODE_TABLES(TipoCodifica).Add Recordset("codice").Value, Recordset("descrizione").Value
			Recordset.MoveNext
		Loop    
		Recordset.Close()
	End If

 	DecodificaNSR = DECODE_TABLES(TipoCodifica)(Codice)
End Function
'---------------------------------- OLD VERSION --------------------------------------
'Function Decodifica(Codice,TipoCodifica)
'	sSQL = "SELECT [decodifica] FROM [dec" & TipoCodifica & "] WHERE [codice] = '" & Codice & "'"
'	
'	Set rsDec = DBc.Execute(sSQL)
'	If Not rsDec.EOF Then
'		Decodifica = rsDec("decodifica")
'	End If
'	rsDec.Close
'	
'End Function
'--------------------------------------------------------------------------------------

' --------------------------------------- DBG -----------------------------------------
' Stampa la variabile in input con un minimo di formattazione e un commento (name)
' UPG: Considerare la possibilita' di utilizzare per il debug una soluzione tipo 
'      tracelog.txt e traceview.htm 
' -------------------------------------------------------------------------------------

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

' -------------------------- ImportGetPostVars ------------------------------
' crea per ogni variabile nelle collection Form (POST) e QueryString (GET)
' una variabile con lo stesso nome e valore nel namespace globale.
'
' inoltre sostituisce i <CR><LF> (0x13,0x10) nelle variabili con una stringa 
' contenente ".." .
' Questo perche' l'AS400 considera <CR><LF> come un codice
' controllo o qualcosa del genere e tende a crashare brutalmente.
' ---------------------------------------------------------------------------

Sub ImportGetPostVars
	NL = "" & Chr(13) & "" & Chr(10)
	cNL = ".."
	For Each Key In Request.QueryString
		Execute " " & Key & "=""" & Replace (Request.QueryString(Key),NL,cNL) & """" 
		'response.Write Key & " = " & Replace (Request.QueryString(Key),NL,cNL) & "<br />"
	Next
	For Each Key In Request.Form
		Execute " " & Key & "=""" & Replace (Request.Form(Key),NL,cNL) & """" 
		'response.Write Key & " = " & Replace (Request.Form(Key),NL,cNL) & "<br />"
	Next
End Sub

' -------------------------------- ImportPackedVars ------------------------------------
' Packed: una stringa con una lista di parametri "implosa" (es. "par1$par2$par3", 
'         dove "$" e' un separatore qualsiasi
' UnPackedNames: array di nomi delle variabili globali che dovranno essere create
' Sep: separatore che divide le variabili nella lista implosa. di default e' "|" (pipe)               
'
' "Esplode" una lista di parametri implosi, creando per ognuno di essi una variabile
' nel namespace globale. vengono creati un numero di variabili pari al numero dei
' parametri implosi o al numero dei nomi in UnPackedNames, qualsiasi sia il minore.
' --------------------------------------------------------------------------------------

Function ImportPackedVars(Packed,UnPackedNames,Sep)
	Dim tmpSplit,i,numvars
	tmpSplit = Split(Packed,Sep)
	
	If UBound(UnPackedNames) < UBound(tmpSplit) Then : numvars = UBound(UnPackedNames) _
	Else : numvars = UBound(tmpSplit) : End If
	
	For i=0 To numvars
		Execute " " & UnPackedNames(i) & "=""" & tmpSplit(i) & """" 
	Next
	ImportPackedVars = True
End Function

' -------------------------------- PackIdInfo[Nodes]-------------------------------------
' Ritorna i dati dell'utente (normalmente definiti come variabili globali Id_User, Org 
' e IdUra) in un frammento di query string, adatto per normale navigazione per 
' navigazione a nodi.
' --------------------------------------------------------------------------------------

Function PackIdInfo
	PackIdInfo = "Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra
End Function     
Function PackIdInfoNodes
	PackIdInfoNodes = "ID__=" & Id_User & "&SF__Org=" & Org & "&SF__IdUra=" & IdUra
End Function     

' -------------------------------- ValidateUser ------------------------------------------
' Controlla che questa sessione dell'utente abbia ricevuto un cookie di autenticazione
' valido per l'accesso al sistema.
' --------------------------------------------------------------------------------------

Function ValidateUser()
	
	' Le prossime due righe sono da commentare in fase di ritrasferimento su server
	ValidateUser = True
	Exit function

	Dim Id_User
	If Request.QueryString("Id_User") <> "" Then : Id_user = Request.QueryString("Id_user") : End If
	If Request.Form("Id_User") <> "" Then : Id_User = Request.Form("Id_User") : End If

	If Len(Id_User) = 0 Then 
		ValidateUser = False
	Else 
		Id_Sessione = Request.Cookies("Fiditalia")("Access")
		If Len(Id_sessione) = 0 Then
			ValidateUser = False
		Else 
			conta = 0
			If Id_user <> "" Then
				DBopen_Sistemi

				QuerySes = "SELECT [Cookie] FROM [Sessioni] WHERE [Id_User] = " & Id_user & _
								 	 " AND [Cookie] = '" & Id_Sessione & "'"
				Set RecordsetSes = DBc_s.Execute(QuerySes)
				
				Do while (Not RecordsetSes.EOF)
					conta = 1	
					RecordsetSes.MoveNext
				Loop
			End if

			If conta = 1 Then
				ValidateUser = True
			Else
				ValidateUser = False
			End If

			DBclose_sistemi			
		End If
	End if
End Function

Sub RedirectLogin
	Dim root, rRedir
	DBopen_Sistemi

	QuerySes = "SELECT [Root] FROM [Sistemi] WHERE [IdSistema] = " & 3    '3 = Id Sistema Gestione Utenti e Login ("Sistemi")
	Set rRedir = DBc_s.Execute(QuerySes)
	root = rRedir("root")
	DBclose_sistemi			

	Response.Redirect(root)
End Sub

Function getUfficio(Org, IdUra)
	If Org = 1 Then 
		If IdUra = 1 Then : getUfficio = "INC" : Else : getUfficio = "ESI" : End If
	Else 
		getUfficio = "URA"	
	End If
End Function

Function GetNomeBanca(ABI,CAB,TestoSeNonPresente)
	APPCsend "S","EXISTABICAB", ABI,CAB
	APPCrecv "tmp___ExistABICAB" 
	If Not tmp___ExistABICAB = 1 Then  
		APPCsend "S","GIVESPORTELLOBCA", ABI,CAB
		APPCrecv "tmp___Banca",null,null,"tmp___Sportello"
		GetNomeBanca = tmp___Banca & ", " & tmp___Sportello
	Else 
		GetNomeBanca = TestoSeNonPresente
	End If 
End Function

Function GetNomeUfficio(Org,IdUra,TestoSeNonPresente)
	APPCsend "S","EXISTUFFICIO", Org,IdUra
	APPCrecv "tmp___ExistUfficio" 
	If Not ReturnCode = 1 Then  
		APPCsend "S","GIVEDATIUFFICIO", Org,IdUra
		APPCrecv "tmp___NomeUfficio"
		GetNomeUfficio = tmp___NomeUfficio
	Else 
		GetNomeUfficio = TestoSeNonPresente
	End If 
End Function

Function GetTipoTrassato(lettera)
    select case lettera
        case "A"
            GetTipoTrassato = "cliente"
        case "B"
            GetTipoTrassato = "garante"
        case "C"
            GetTipoTrassato = "coobbligato"
        case else 
            GetTipoTrassato = "n.d."
    end select
End function

%>