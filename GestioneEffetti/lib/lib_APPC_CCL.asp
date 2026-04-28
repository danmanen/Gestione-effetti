<%
'§:  id:54 § cat:LIB § help:0 § ver:1.0 
%>
<%
'/---------------------------------------------------------------
'/Oggetti coivolti nella gestione APPC e costanti APPC
'/---------------------------------------------------------------
Dim ctlAPPC_CCL
Dim APPCLoop_CCL
Set APPCLoop_CCL = Nothing
dim iTotRighe_CCL 'numero di righe restituite per le chiamate Multiriga (AppcSend "M",...)

'/---------------------------------------------------------------
'/Questa funzione Legge dal dabase i parametri di configurazione APPC
'/e crea l'oggetto APPC vero e proprio.
'/Inoltre si occupa di cancellare il file di log in caso quello 
'/presente sia troppo vecchio.
'/---------------------------------------------------------------

Sub APPCOpen_CCL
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
 
 sSQL = "SELECT * FROM [AppcCCL]"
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

 Set ctlAPPC_CCL = Server.CreateObject("Appc.AppcConn")     'Global

 ctlAPPC_CCL.LocalTPName  = "APPN"
 ctlAPPC_CCL.RemoteTPName = sTPName
 ctlAPPC_CCL.LocalLUAlias = sLocalLU
 ctlAPPC_CCL.RemoteLUAlias = sPartnerLU
 ctlAPPC_CCL.ModeName   = sModeName
 ctlAPPC_CCL.UserId    = sUserID
 ctlAPPC_CCL.Passwd    = sPassword
 
 ctlAPPC_CCL.LogLevel   = sLogLevel
 ctlAPPC_CCL.LogName    = sLogName
 ctlAPPC_CCL.BufLen    = iBufLen
 ctlAPPC_CCL.Timeout    = iTimeOut
 ctlAPPC_CCL.Convert    = 1

 ctlAPPC_CCL.TPStarted()
 ctlAPPC_CCL.Allocate()
End Sub

'/--------------------------------------------------------------
'/UTILITY: Ritorna il primo parametro a sinistra di una stringa 
'/di ritorno APPC e __consuma_la_stringa__
'/--------------------------------------------------------------
Function CutReceived_CCL(ByRef appcstr)
 Dim iPosiz
 iPosiz = InStr (appcstr, sSeparatore)
 CutReceived_CCL = Left (appcstr, iPosiz-1) 
 appcstr = Right  (appcstr, Len (appcstr) - iPosiz)
End Function


Sub APPCCommand_CCL(sStringToSend,cmdType)
 Dim bFatalError,sReceivedStr,err,numrows
 bFatalError = False
 
 ctlAPPC_CCL.SendData(sStringToSend)

 If ctlAPPC_CCL.PrimaryRC <> 0 Or ctlAPPC_CCL.SecondaryRC <> 0 Then
   bFatalError = True
 Else
   If cmdType = "M" Then 

    sReceivedStr = ctlAPPC_CCL.ReceiveAndWait
  
    If ctlAPPC_CCL.PrimaryRC <> 0 Or ctlAPPC_CCL.SecondaryRC <> 0 Then
     bFatalError = True
    Else 
     err = CutReceived_CCL(sReceivedStr)
     numrows = CutReceived_CCL(sReceivedStr)
     
     Set APPCLoop_CCL = newAPPCLoop_CCL()     'Global
     APPCLoop_CCL.ReturnCode = err
     APPCLoop_CCL.Rows = Int(numrows)
	 iTotRighe_CCL = Int(numrows)
     If APPCLoop_CCL.Rows = 0 Then
      APPCLoop_CCL.atEnd = True 
      GetAll_CCL Array(),Array()          'Se il multiriga non restituisce nulla bisogna chiamare 
	  								  'una GetAll "vuota" per resettare lo stato APPC in modo 
									  'corretto e permettere nuove chiamate
     Else 
      APPCLoop_CCL.atEnd = False 
     End If
    End If
   End If
 End If
 
 If bFatalError Then
     Dim Rc1,Rc2,Id_user,sTarget,sUrl,pageIsXT

   '/ Errore fatale APPC - chiude il canale e ridirige l'utente 
   '/ alla pagina di errore 
   Rc1 = ctlAPPC_CCL.PrimaryRC  
   Rc2 = ctlAPPC_CCL.SecondaryRC
  
   APPCclose_CCL
  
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

Public Function GetAll_CCL (ByRef values , ByVal names )
 Dim fatal_error,sReceivedStr,retcode,str,name
 Dim Rc1,Rc2

 fatal_error = FALSE
 sReceivedStr = ctlAPPC_CCL.ReceiveAndWait

 '//verifica errori fatali APPC
 If ctlAPPC_CCL.PrimaryRC = APPC_OK and ctlAPPC_CCL.SecondaryRC = APPC_OK Then
  
  '//Nessun errore fatale APPC - gestione stati APPC
  Select Case ctlAPPC_CCL.WhatReceived
  Case APPC_DATA_COMPLETE

   '//Risultati chiamata APPC pronti - ricezione risultati e codici di ritorno.
   values.RemoveAll
 
   '//Verifica return code delle funzioni AS (primo valore della stringa di ritorno APPC)
   on error resume next
   'gestione speciale per return code non numerico dell'hub ccl
   retcode = int(CutReceived_CCL(sReceivedStr))
   if err <> 0 then retcode = 16
   on error goto 0
   
   If retcode = 0 Then
    values.Add "ReturnCode", retcode  
    If Not APPCLoop_CCL Is Nothing Then APPCLoop_CCL.ReturnCode = retcode
    '//Return code OK, spezza il resto della stringa di ritorno APPC fino                                    
    '//a riempire tutto l'array dei valori richiesti (il resto della stringa se non consumato viene scartato)
    For Each name In names   
     str = CutReceived_CCL(sReceivedStr)    
     values.Add name, str
    Next
 
    If Not APPCLoop_CCL Is Nothing Then 
     APPCLoop_CCL.CurrentRow = APPCLoop_CCL.CurrentRow+1
     If APPCLoop_CCL.CurrentRow >= APPCLoop_CCL.Rows Then 
       APPCLoop_CCL.atEnd = True
     End If
    End If
   
    GetAll_CCL = TRUE
   
   '//Return code in errore - controlla il tipo di errore nella funzione AS
   Else If retcode > 0 Then              
     values.Add "ReturnCode", retcode  
     If Not APPCLoop_CCL Is Nothing Then APPCLoop_CCL.ReturnCode = retcode
     
     If retcode = 50 Then : values.Add "Mex50", CutReceived_CCL(sReceivedStr) : End If      '//errore nella funzione AS non fatale - ritorna il return code 
     If retcode = 90 Then : values.Add "Last" , CutReceived_CCL(sReceivedStr) : End If      '//e informazioni specifiche sull'errore
     If retcode = 16 Then : values.Add "ErroreCCL" , CutReceived_CCL(sReceivedStr) : End If '//ERRORE specifico per CCL
    
     GetAll_CCL = TRUE
    Else
     fatal_error = "APP"              '//errore fatale nella funzione AS (vedi gestione piu' sotto)
    End If
   End If
  Case APPC_DATA_COMPLETE_CONFIRM_SEND   '//Gestione altri stati APPC
    GetAll_CCL = FALSE
  Case APPC_CONFIRM_SEND                 '//Gestione altri stati APPC
    GetAll_CCL = FALSE
  End Select

 Else                         '//Errore fatale APPC, chiude il canale di comunicazione (vedi gestione piu' sotto)

  Rc1 = ctlAPPC_CCL.PrimaryRC
  Rc2 = ctlAPPC_CCL.SecondaryRC
  
  APPCClose_CCL

  fatal_error = "COM"
  GetAll_CCL = FALSE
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
 function APPCsend_CCL(Ftype,Fname) {
  var s = Fname;
  for (var ci=2;ci<APPCsend_CCL.arguments.length;ci++) s+= sSeparatore + APPCsend_CCL.arguments[ci];
  s += sSeparatore;
  
  APPCCommand_CCL(s,Ftype);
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
 function APPCrecv_CCL() {
  
  var names = new ActiveXObject("Scripting.Dictionary");
  var values = new ActiveXObject("Scripting.Dictionary")
  
  for (var i=0;i<APPCrecv_CCL.arguments.length;i++)  {
   if (APPCrecv_CCL.arguments[i]==null) APPCrecv_CCL.arguments[i] = "__DISCARD__" + i;   // --------[3]---------
   names.Add(APPCrecv_CCL.arguments[i],1); 
  }


  // --------[1]---------
  GetAll_CCL(values, names);
  
  var e = new Enumerator(values);
  for (;!e.atEnd();e.moveNext()) 
   eval(e.item() + "=\"" + values(e.item()) + "\"");     // --------[2]---------

  if (APPCLoop_CCL+"" != "null") { if (APPCLoop_CCL.atEnd) GetAll_CCL(values,names); }
  else GetAll_CCL(values,names);
  
  delete names;
  delete values;
 }

 // TD: --------------- DA COMMENTARE ----------------//

 function objAPPCLoop_CCL() { 
  this.Rows = 0;
  this.CurrentRow = 0;
  this.ReturnCode = 0;
  this.atEnd = false;
 }
 function newAPPCLoop_CCL() { return new objAPPCLoop_CCL; }

</script>

<%

'/---------------------------------------------------------------
'/Chiude la sessione APPC e distrugge tutti gli oggetti coinvolti
'/---------------------------------------------------------------
Sub APPCClose_CCL
 ctlAPPC_CCL.DeAllocate()
 ctlAPPC_CCL.TPEnded()
 
 Set resAPPC_CCL = Nothing 
 Set ctlAPPC_CCL = Nothing 
 Set APPCLoop_CCL = Nothing
End Sub
%>
