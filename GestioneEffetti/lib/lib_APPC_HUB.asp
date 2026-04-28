<%
'§:  id:54 § cat:LIB § help:0 § ver:1.0 
%>
<%
'/---------------------------------------------------------------
'/Oggetti coivolti nella gestione APPC e costanti APPC
'/---------------------------------------------------------------
Dim ctlAPPC_HUB
Dim APPCLoop_HUB
Set APPCLoop_HUB = Nothing
dim iTotRighe_HUB 'numero di righe restituite per le chiamate Multiriga (AppcSend "M",...)

'/---------------------------------------------------------------
'/Questa funzione Legge dal dabase i parametri di configurazione APPC
'/e crea l'oggetto APPC vero e proprio.
'/Inoltre si occupa di cancellare il file di log in caso quello 
'/presente sia troppo vecchio.
'/---------------------------------------------------------------

Sub APPCopen_HUB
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
 
 sSQL = "SELECT * FROM [AppcHUB]"
 Set rsAPPCcfg = DBc.Execute(sSQL) 
 
 sTPName    = UCase(Trim(rsAPPCcfg("TPName")))
 sLocalLU   = UCase(Trim(rsAPPCcfg("LocalLUAlias")))
 sPartnerLU  = UCase(Trim(rsAPPCcfg("PartnerLU")))
 sModeName   = UCase(Trim(rsAPPCcfg("ModeName")))
 sUserID    = UCase(Trim(rsAPPCcfg("UserID")))
 sPassword   = UCase(Trim(rsAPPCcfg("Passwd")))
 sLogLevel   = UCase(Trim(rsAPPCcfg("LogLevel")))
 iBufLen    = Int(rsAPPCcfg("BufLen"))
 iTimeOut   = Int(rsAPPCcfg("TimeOut"))
 
 Dim sLogName
 sLogName = UCase(Trim(rsAPPCcfg("LogName"))) & "_" & sDay & ".log"
 rsAPPCcfg.Close
 
 If Not bDBwasopen Then DBclose  

 '----------------------------------------------------------------------------------
 ' Gestione del File di Log:
 ' se il file di log esiste e la data di ultima modifica e' antecedente ad oggi 
 ' (presumibilmente log della scorsa settimana), viene cancellato prima di 
 ' essere usato dalla DLL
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

 Set ctlAPPC_HUB = Server.CreateObject("Appc.AppcConn")     'Global

 ctlAPPC_HUB.LocalTPName  = "APPN"
 ctlAPPC_HUB.RemoteTPName = sTPName
 ctlAPPC_HUB.LocalLUAlias = sLocalLU
 ctlAPPC_HUB.RemoteLUAlias = sPartnerLU
 ctlAPPC_HUB.ModeName   = sModeName
 ctlAPPC_HUB.UserId    = sUserID
 ctlAPPC_HUB.Passwd    = sPassword
 
 ctlAPPC_HUB.LogLevel   = sLogLevel
 ctlAPPC_HUB.LogName    = sLogName
 ctlAPPC_HUB.BufLen    = iBufLen
 ctlAPPC_HUB.Timeout    = iTimeOut
 ctlAPPC_HUB.Convert    = 1

 ctlAPPC_HUB.TPStarted()
 ctlAPPC_HUB.Allocate()
End Sub

'/--------------------------------------------------------------
'/UTILITY: Ritorna il primo parametro a sinistra di una stringa 
'/di ritorno APPC e __consuma_la_stringa__
'/--------------------------------------------------------------
Function CutReceived_HUB(ByRef appcstr)
 Dim iPosiz
 iPosiz = InStr (appcstr, sSeparatore)
 CutReceived_HUB = Left (appcstr, iPosiz-1) 
 appcstr = Right  (appcstr, Len (appcstr) - iPosiz)
End Function


Sub APPCCommand_HUB(sStringToSend,cmdType)
 Dim bFatalError,sReceivedStr,err,numrows
 bFatalError = False
 
 ctlAPPC_HUB.SendData(sStringToSend)

 If ctlAPPC_HUB.PrimaryRC <> 0 Or ctlAPPC_HUB.SecondaryRC <> 0 Then
   bFatalError = True
 Else
   If cmdType = "M" Then 

    sReceivedStr = ctlAPPC_HUB.ReceiveAndWait
  
    If ctlAPPC_HUB.PrimaryRC <> 0 Or ctlAPPC_HUB.SecondaryRC <> 0 Then
     bFatalError = True
    Else 
     err = CutReceived_HUB(sReceivedStr)
     numrows = CutReceived_HUB(sReceivedStr)
     
     Set APPCLoop_HUB = newAPPCLoop_HUB()     'Global
     APPCLoop_HUB.ReturnCode = err
     APPCLoop_HUB.Rows = Int(numrows)
	 iTotRighe_HUB = Int(numrows)
     If APPCLoop_HUB.Rows = 0 Then
      APPCLoop_HUB.atEnd = True 
      GetAll_HUB Array(),Array()          'Se il multiriga non restituisce nulla bisogna chiamare 
	  								  'una GetAll "vuota" per resettare lo stato APPC in modo 
									  'corretto e permettere nuove chiamate
     Else 
      APPCLoop_HUB.atEnd = False 
     End If
    End If
   End If
 End If
 
 If bFatalError Then
     Dim Rc1,Rc2,Id_user,sTarget,sUrl,pageIsXT

   '/ Errore fatale APPC - chiude il canale e ridirige l'utente 
   '/ alla pagina di errore 
   Rc1 = ctlAPPC_HUB.PrimaryRC  
   Rc2 = ctlAPPC_HUB.SecondaryRC
  
   APPCclose_HUB
  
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

Public Function GetAll_HUB (ByRef values , ByVal names )
 Dim fatal_error,sReceivedStr,retcode,str,name
 Dim Rc1,Rc2

 fatal_error = FALSE
 sReceivedStr = ctlAPPC_HUB.ReceiveAndWait

 '//verifica errori fatali APPC
 If ctlAPPC_HUB.PrimaryRC = APPC_OK and ctlAPPC_HUB.SecondaryRC = APPC_OK Then
  
  '//Nessun errore fatale APPC - gestione stati APPC
  Select Case ctlAPPC_HUB.WhatReceived
  Case APPC_DATA_COMPLETE

   '//Risultati chiamata APPC pronti - ricezione risultati e codici di ritorno.
   values.RemoveAll
 
   '//Verifica return code delle funzioni AS (primo valore della stringa di ritorno APPC)
   retcode = int(CutReceived_HUB(sReceivedStr))
   
   
   If retcode = 0 Then
    values.Add "ReturnCode", retcode  
    If Not APPCLoop_HUB Is Nothing Then APPCLoop_HUB.ReturnCode = retcode
    '//Return code OK, spezza il resto della stringa di ritorno APPC fino                                    
    '//a riempire tutto l'array dei valori richiesti (il resto della stringa se non consumato viene scartato)
    For Each name In names   
     str = CutReceived_HUB(sReceivedStr)    
     values.Add name, str
    Next
 
    If Not APPCLoop_HUB Is Nothing Then 
     APPCLoop_HUB.CurrentRow = APPCLoop_HUB.CurrentRow+1
     If APPCLoop_HUB.CurrentRow >= APPCLoop_HUB.Rows Then 
       APPCLoop_HUB.atEnd = True
     End If
    End If
   
    GetAll_HUB = TRUE
   
   '//Return code in errore - controlla il tipo di errore nella funzione AS
   Else If retcode > 0 Then              
     values.Add "ReturnCode", retcode  
     If Not APPCLoop_HUB Is Nothing Then APPCLoop_HUB.ReturnCode = retcode
     
     If retcode = 50 Then : values.Add "Mex50", CutReceived_HUB(sReceivedStr) : End If      '//errore nella funzione AS non fatale - ritorna il return code 
     If retcode = 90 Then : values.Add "Last" , CutReceived_HUB(sReceivedStr) : End If      '//e informazioni specifiche sull'errore
    
     GetAll_HUB = TRUE
    Else
     fatal_error = "APP"              '//errore fatale nella funzione AS (vedi gestione piu' sotto)
    End If
   End If
  Case APPC_DATA_COMPLETE_CONFIRM_SEND   '//Gestione altri stati APPC
    GetAll_HUB = FALSE
  Case APPC_CONFIRM_SEND                 '//Gestione altri stati APPC
    GetAll_HUB = FALSE
  End Select

 Else                         '//Errore fatale APPC, chiude il canale di comunicazione (vedi gestione piu' sotto)

  Rc1 = ctlAPPC_HUB.PrimaryRC
  Rc2 = ctlAPPC_HUB.SecondaryRC
  
  APPCClose_HUB

  fatal_error = "COM"
  GetAll_HUB = FALSE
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

<script language="JScript" runat="Server">
 //------------------------------------------------------
 // Questa funzione si occupa di comporre la stringa APPC 
 // aggiungendo i separatori fra i parametri.
 //------------------------------------------------------
 //  Tipo di chiamata [S|M],  Nome funzione AS, parametro 1...parametro N 
 //------------------------------------------------------
 function APPCsend_HUB(Ftype,Fname) {
  var s = Fname;
  for (var ci=2;ci<APPCsend_HUB.arguments.length;ci++) s+= sSeparatore + APPCsend_HUB.arguments[ci];
  s += sSeparatore;
  
  APPCCommand_HUB(s,Ftype);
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
 function APPCrecv_HUB() {
  
  var names = new ActiveXObject("Scripting.Dictionary");
  var values = new ActiveXObject("Scripting.Dictionary")
  
  for (var i=0;i<APPCrecv_HUB.arguments.length;i++)  {
   if (APPCrecv_HUB.arguments[i]==null) APPCrecv_HUB.arguments[i] = "__DISCARD__" + i;   // --------[3]---------
   names.Add(APPCrecv_HUB.arguments[i],1); 
  }


  // --------[1]---------
  GetAll_HUB(values, names);
  
  var e = new Enumerator(values);
  for (;!e.atEnd();e.moveNext()) 
   eval(e.item() + "=\"" + values(e.item()) + "\"");     // --------[2]---------

  if (APPCLoop_HUB+"" != "null") { if (APPCLoop_HUB.atEnd) GetAll_HUB(values,names); }
  else GetAll_HUB(values,names);
  
  delete names;
  delete values;
 }

 // TD: --------------- DA COMMENTARE ----------------//

 function objAPPCLoop_HUB() { 
  this.Rows = 0;
  this.CurrentRow = 0;
  this.ReturnCode = 0;
  this.atEnd = false;
 }
 function newAPPCLoop_HUB() { return new objAPPCLoop_HUB; }

</script>

<%

'/---------------------------------------------------------------
'/Chiude la sessione APPC e distrugge tutti gli oggetti coinvolti
'/---------------------------------------------------------------
Sub APPCclose_HUB
 ctlAPPC_HUB.DeAllocate()
 ctlAPPC_HUB.TPEnded()
 
 Set resAPPC_HUB = Nothing 
 Set ctlAPPC_HUB = Nothing 
 Set APPCLoop_HUB = Nothing
End Sub
%>
