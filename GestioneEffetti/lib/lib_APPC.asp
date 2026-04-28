<%
'§:  id:54 § cat:LIB § help:0 § ver:1.0 
%>
<%
'/---------------------------------------------------------------
'/Oggetti coivolti nella gestione APPC e costanti APPC
'/---------------------------------------------------------------
Dim ctlAPPC
Dim APPCLoop
Set APPCLoop = Nothing

const APPC_OK                         = 0
const APPC_DATA_COMPLETE              = 2
const APPC_DATA_COMPLETE_CONFIRM_SEND = 770
const APPC_CONFIRM_SEND               = 768	

'/---------------------------------------------------------------
'/Questa funzione Legge dal dabase i parametri di configurazione APPC
'/e crea l'oggetto APPC vero e proprio.
'/Inoltre si occupa di cancellare il file di log in caso quello 
'/presente sia troppo vecchio.
'/---------------------------------------------------------------

Sub APPCOpen
  Dim sDay
	sDay = WeekDay(Date(),vbMonday)
	Select Case sDay
		Case 1 : sDay = "Lun"
		Case 2 : sDay = "Mar"
		Case 3 : sDay = "Mer"
		Case 4 : sDay = "Gio"
		Case 5 : sDay = "Ven"
		Case 6 : sDay = "Sab"
		Case 7 : sDay = "Dom"
	End Select           

	' mantiene lo stato corrente della connessione al DB.
	'
	Dim bDBwasopen
	bDBwasopen = True
	If IsEmpty(DBc) Then
		bDBwasopen = False
		DBopen
	End If
	
	Dim sTPName,sLocalLU,sPartnerLU,sModeName,sUserID,sPassword,sLogLevel,iBufLen,iTimeOut	
	Dim sSQL,rsAPPCcfg
	
	sSQL = "SELECT * FROM [Appc]"
	Set rsAPPCcfg = DBc.Execute(sSQL)                             
	
	sTPName				= UCase(Trim(rsAPPCcfg("TPName")))
	sLocalLU			= UCase(Trim(rsAPPCcfg("LocalLUAlias")))
	sPartnerLU		= UCase(Trim(rsAPPCcfg("PartnerLU")))
	sModeName			= UCase(Trim(rsAPPCcfg("ModeName")))
	sUserID				= UCase(Trim(rsAPPCcfg("UserID")))
	sPassword			= UCase(Trim(rsAPPCcfg("Passwd")))
	sLogLevel			= UCase(Trim(rsAPPCcfg("LogLevel")))
	iBufLen				= Int(rsAPPCcfg("BufLen"))
	iTimeOut			= Int(rsAPPCcfg("TimeOut"))
	
	Dim sLogName
	sLogName = UCase(Trim(rsAPPCcfg("LogName"))) & "_" & sDay & ".log"
	rsAPPCcfg.Close
	
	If Not bDBwasopen Then DBclose  

	'----------------------------------------------------------------------------------
	' Gestione del File di Log:
	'	se il file di log esiste e la data di ultima modifica e' antecedente ad oggi 
	'	(presumibilmente log della scorsa settimana), viene cancellato prima di 
	'	essere usato dalla DLL
	'----------------------------------------------------------------------------------
	Dim fso
	Set fso = CreateObject("Scripting.FileSystemObject")
	
	If (fso.FileExists(sLogName)) Then
		Dim logfile	
		Set logfile = fso.GetFile(sLogName)
		If (logfile.DateLastModified < Date() ) Then fso.DeleteFile(sLogName)
		Set logfile = Nothing
	
	End if
	
	Set fso = Nothing
	'----------------------------------------------------------------------------------

	Set ctlAPPC = Server.CreateObject("Appc.AppcConn")     'Global

	ctlAPPC.LocalTPName		= "APPN"
	ctlAPPC.RemoteTPName	= sTPName
	ctlAPPC.LocalLUAlias	= sLocalLU
	ctlAPPC.RemoteLUAlias	= sPartnerLU
	ctlAPPC.ModeName			= sModeName
	ctlAPPC.UserId				= sUserID
	ctlAPPC.Passwd				= sPassword
	
	ctlAPPC.LogLevel			= sLogLevel
	ctlAPPC.LogName				= sLogName
	ctlAPPC.BufLen				= iBufLen
	ctlAPPC.Timeout				= iTimeOut
	ctlAPPC.Convert				= 1

	ctlAPPC.TPStarted()
	ctlAPPC.Allocate()
End Sub

'/--------------------------------------------------------------
'/UTILITY: Ritorna il primo parametro a sinistra di una stringa 
'/di ritorno APPC e __consuma_la_stringa__
'/--------------------------------------------------------------
Function CutReceived(ByRef appcstr)
	Dim iPosiz
	iPosiz = InStr (appcstr, sSeparatore)
	CutReceived = Left (appcstr, iPosiz-1)
	appcstr = Right  (appcstr, Len (appcstr) - iPosiz)
End Function

'/--------------------------------------------------------------
'/UTILITY: Ritorna l'id_user sia che si trovi in GET che in POST
'/--------------------------------------------------------------
Function GetUser()
		If Request.QueryString("Id_User") = "" Then
			GetUser = Request.Form("Id_User")
		Else
			GetUser = Request.QueryString("Id_User")
		End If
End Function


Sub APPCCommand(sStringToSend,cmdType)
	Dim bFatalError,sReceivedStr,err,numrows
	bFatalError = False
	
	ctlAPPC.SendData(sStringToSend)

	If ctlAPPC.PrimaryRC <> 0 Or ctlAPPC.SecondaryRC <> 0 Then
			bFatalError = True
	Else
			If cmdType = "M" Then 

				sReceivedStr = ctlAPPC.ReceiveAndWait
				If ctlAPPC.PrimaryRC <> 0 Or ctlAPPC.SecondaryRC <> 0 Then
					bFatalError = True
				Else 
					err = CutReceived(sReceivedStr)
					numrows = CutReceived(sReceivedStr)
					
					Set APPCLoop = newAPPCLoop()            'Global
          APPCLoop.ReturnCode = err
					APPCLoop.Rows = Int(numrows)
					If APPCLoop.Rows = 0 Then
						APPCLoop.atEnd = True 
						GetAll Array(),Array()      'Se il multiriga non restituisce nulla bisogna chiamare una GetAll "vuota" per resettare lo stato APPC in modo corretto e permettere nuove chiamate
					Else                          
						APPCLoop.atEnd = False 
					End If
				End If
			End If
	End If
	
	If bFatalError Then
	    Dim Rc1,Rc2,Id_user,sTarget,sUrl,pageIsXT

			'/	Errore fatale APPC - chiude il canale e ridirige l'utente 
			'/	alla pagina di errore 
			Rc1 = ctlAPPC.PrimaryRC               
			Rc2 = ctlAPPC.SecondaryRC
		
			APPCclose
		
			Id_user = GetUser
					
			sTarget = "/ErrorPage.asp?Id_User=" & Id_User
			sTarget = sTarget & "&Rc1=" & Rc1 & "&Rc2=" & Rc2
			
			sURL = Request.ServerVariables("URL")
			sTarget = sTarget & "&URL=" & sURL
			
			pageIsXT = InStr(1,sURL,"_xt",1)
			If pageIsXT <> 0 Then
				Response.Redirect(sTarget)
			Else
				Response.Write("<scr"&"ipt language=javascript>window.top.location.href=""" & sTarget & """;</scr"&"ipt>")
			End if 
	End If
End Sub

Public Function GetAll (ByRef values , ByVal names )
	Dim fatal_error,sReceivedStr,retcode,str,name
	Dim Rc1,Rc2

	fatal_error = FALSE
	sReceivedStr = ctlAPPC.ReceiveAndWait

	'//verifica errori fatali APPC
	If ctlAPPC.PrimaryRC = APPC_OK and ctlAPPC.SecondaryRC = APPC_OK Then
		
		'//Nessun errore fatale APPC - gestione stati APPC
		Select Case ctlAPPC.WhatReceived
		Case APPC_DATA_COMPLETE

			'//Risultati chiamanta APPC pronti - ricezione risultati e codici di ritorno.
			values.RemoveAll
	
			'//Verifica return code delle funzioni AS (primo valore della stringa di ritorno APPC)
			retcode = Int(CutReceived(sReceivedStr))
  
			If retcode = 0 Then
				values.Add "ReturnCode", retcode  
				If Not APPCLoop Is Nothing Then APPCloop.ReturnCode = retcode
				'//Return code OK, spezza il resto della stringa di ritorno APPC fino                                    
				'//a riempire tutto l'array dei valori richiesti (il resto della stringa se non consumato viene scartato)
				For Each name In names              
					str = CutReceived(sReceivedStr)    
					values.Add name, str
				Next
	
				If Not APPCLoop Is Nothing Then 
					APPCLoop.CurrentRow = APPCLoop.CurrentRow+1
					If APPCLoop.CurrentRow >= APPCLoop.Rows Then 
							APPCLoop.atEnd = True
					End If
				End If
			
				GetAll = TRUE
			
			'//Return code in errore - controlla il tipo di errore nella funzione AS
			Else If retcode > 0 Then              
					values.Add "ReturnCode", retcode  
					If Not APPCLoop Is Nothing Then APPCloop.ReturnCode = retcode
					
					If retcode = 50 Then : values.Add "Mex50", CutReceived(sReceivedStr) : End If    '//errore nella funzione AS non fatale - ritorna il return code 
					If retcode = 90 Then : values.Add "Last" , CutReceived(sReceivedStr) : End If    '//e informazioni specifiche sull'errore
					GetAll = TRUE
				Else
					fatal_error = "APP"              '//errore fatale nella funzione AS (vedi gestione piu' sotto)
				End If
			End If
		Case APPC_DATA_COMPLETE_CONFIRM_SEND   '//Gestione altri stati APPC
				GetAll = FALSE
		Case APPC_CONFIRM_SEND                 '//Gestione altri stati APPC
				GetAll = FALSE
		End Select

	Else  		                     '//Errore fatale APPC, chiude il canale di comunicazione (vedi gestione piu' sotto)

		Rc1 = ctlAPPC.PrimaryRC
		Rc2 = ctlAPPC.SecondaryRC
		
		APPCClose

	  fatal_error = "COM"
		GetAll = FALSE
	End If
	
	'//Gestione errori fatali (APPC e nelle funzioni AS) - Ridirige l'utente alla pagina di errore
	'//e visualizza informazioni sull'errore
	Dim Id_User,sTarget,sUrl,pageIsXT
	If fatal_error <> FALSE Then
		Id_User = GetUser()
		
		sTarget = "/ErrorPage.asp?Id_User=" & Id_User
		If fatal_error = "COM" Then 
			sTarget = sTarget & "&Rc1=" & Rc1 & "&Rc2=" & Rc2
		End If
		If fatal_error = "APP" Then
			sTarget = sTarget & "&RetCode=" & retcode
		End If
		
		sURL = Request.ServerVariables("URL")
		sTarget = sTarget & "&URL=" & sURL
		
		pageIsXT = InStr(1,sURL,"_xt",1)
		If pageIsXT <> 0 Then
			Response.Redirect(sTarget)
		Else
			Response.Write("<scr"&"ipt language=javascript>window.top.location.href=""" & sTarget & """;</scr"&"ipt>")
		End if 
	End If
End Function

%>
<SCRIPT language="JScript" runat="Server">
	//------------------------------------------------------
	// Questa funzione si occupa di comporre la stringa APPC 
	// aggiungendo i separatori fra i parametri.
	//------------------------------------------------------
	//  Tipo di chiamata [S|M],  Nome funzione AS, parametro 1...parametro N 
	//------------------------------------------------------
	function APPCsend(Ftype,Fname) {
		var s = Fname;
		for (var ci=2;ci<APPCsend.arguments.length;ci++) s+= sSeparatore + APPCsend.arguments[ci];
		s += sSeparatore;
		
		APPCCommand(s,Ftype);
	}

	//------------------------------------------------------------------
	// Questa funzione serve solo per maggiore comodita' nella scrittura
	// del codice delle pagine. 
	// [1] Chiama la GetAll costruendo il dictionary (nomi delle variabili 
	//     di ritorno) dai parametri di input (numero variabile di parametri).
	// [2] Inserisce nel namespace globale le variabili di ritorno.
	//
	// [3] Se un parametro di ingresso (nome) ha valore null, viene sostituito di default con il nome
	//     "___DISCARD___", che significa che non si desidera ottenere il valore in quella posizione della 
	//     stringa APPC. Siccome non si possono avere parametri di ingresso con lo stesso nome, viene aggiunto
	//     "n" in fondo al nome, dove "n" è il numero del parametro (x non avere un altro counter).
	//
	//------------------------------------------------------------------
	// nome var ritorno 1 ...  nome var ritorno N
	//------------------------------------------------------------------
	function APPCrecv() {

		var names = new ActiveXObject("Scripting.Dictionary");
		var values = new ActiveXObject("Scripting.Dictionary")
		
		for (var i=0;i<APPCrecv.arguments.length;i++)  {
			if (APPCrecv.arguments[i]==null) APPCrecv.arguments[i] = "__DISCARD__" + i;  	// --------[3]---------
			names.Add(APPCrecv.arguments[i],1); 
		}


		// --------[1]---------
		GetAll(values, names);
		
		var e = new Enumerator(values);
		for (;!e.atEnd();e.moveNext()) 
			eval(e.item() + "=\"" + values(e.item()) + "\"");  			// --------[2]---------

		if (APPCLoop+"" != "null") { if (APPCLoop.atEnd) GetAll(values,names); }
		else GetAll(values,names);
		
		delete names;
		delete values;
	}

	// TD: --------------- DA COMMENTARE ----------------//

	function objAPPCLoop() { 
		this.Rows = 0;
		this.CurrentRow = 0;
		this.ReturnCode = 0;
		this.atEnd = false;
	}
	function newAPPCLoop() {	return new objAPPCLoop; }

</SCRIPT>
<%

'/---------------------------------------------------------------
'/Chiude la sessione APPC e distrugge tutti gli oggetti coinvolti
'/---------------------------------------------------------------
Sub APPCClose

	ctlAPPC.DeAllocate()
	ctlAPPC.TPEnded()
	
	Set resAPPC = Nothing 
	Set ctlAPPC = Nothing 
	Set APPCLoop = Nothing

End Sub

%>