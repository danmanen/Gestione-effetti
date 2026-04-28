<%
'§: id:161 § help:1 § cat:PAGE § ver:1.0
'************************************************************************
' Questa pagina viene utilizzata per entrare in un nodo di navigazione.
' Molti dei parametri in ingresso al nodo di provenienza sono del
' tutto inutili nel nodo di destinazione. E' possibile salvare questi
' dati nel database (tabella BACK) e recuperarli automaticamente ritornando nel nodo 
' di partenza (vedi /xt/xt_nodeExit.asp). 
' Inoltre e' possibile anche specificare dei dati che verranno portati 
' avanti nel nuovo nodo.
' La sintassi e' la seguente (i parametri possono essere o GET o POST, 
' ma mai entrambi)
'
' ST__[var]=[val] : [var]=[val] viene salvato nella tabella BACK e non portato nel nuovo nodo.
' FW__[var]=[val] : [var]=[val] viene portato nel nuovo nodo ma non salvato nella tabella BACK.
' SF__[var]=[val] : [var]=[val] viene salvata nella tabella BACK e portata nel nuovo nodo.
' DB__[field]=[val] : Nel campo [field] della tabella USERDATA viene inserito [val] (come la funzione UdSave).
' 
' TO__[node_name] : [node_name] indica il nome logico del nodo in cui entrare (tabella NODES).
' RE__[url]      : [url] specifica la pagina in cui ci si trova e a cui si deve tornare
'                   uscendo dal nodo. Utile quando ci si trova in una pagina a
'                   cui si e' arrivati tramite un redirect per cui non e' possibile 
'                   determinare la pagina referente in modo corretto.
' FR__[code]     : [code] e' un parametro aggiuntivo dal contenuto libero che, se presente, 
'                  viene memorizzato nello stack di navigazione (tabella BACK, field CODEFROM).
'                  Puo' essere utile per capire da dove si arriva in caso nel nodo si debbano 
'                  fare delle scelte basate sulla provenienza dell'utente.
' ID__[id_user]  : Id_User per l'autenticazione.
'
' Id_User non deve essere incluso in nessuno dei campi tranne che ID__
' Le mappature nome logico-URL per i nodi sono contenute nella table "NODES"
'
' NOSAVE          :  Specificando l'opzione NOSAVE=1 il sistema inviera' l'utente al nodo indicato 
'                    ma non salvera' le informazioni di ritorno nella tabella BACK. Questa opzione e' necessaria
'                    per utilizzare il sistema di navigazione veloce dalla toolbar del sistema effetti.
'************************************************************************
%>
<!--#INCLUDE VIRTUAL="/lib/lib_Globals.asp" -->
<!--#INCLUDE VIRTUAL="/lib/lib_DB.asp" -->
<!--#INCLUDE VIRTUAL="/lib/lib_Utils.asp" -->
<%

sStore = ""
sForward = ""
sTarget = ""
Id_User = ""
codeFrom = ""
pageFrom = ""

For Each Key In Request.QueryString 
	Select Case Left(Key,4)
	Case "ST__" 
		sStore = sStore & "&" & Mid(Key,5) & "=" & Request.QueryString(Key)
	Case "FW__" 
		sForward = sForward & "&" & Mid(Key,5) & "=" & Request.QueryString(Key)
	Case "SF__" 
		sForward = sForward & "&" & Mid(Key,5) & "=" & Request.QueryString(Key)
		sStore   = sStore   & "&" & Mid(Key,5) & "=" & Request.QueryString(Key)
	Case "DB__"
		UDSave Mid(Key,5), Request.QueryString(Key)
	Case "TO__"
		sTarget = Request.QueryString(Key)
	Case "ID__"
		Id_User = Request.QueryString(Key)
	Case "FR__"
		codeFrom = Request.QueryString(Key)
	Case "RE__"
		pageFrom = Request.QueryString(Key)
	End Select
Next

For Each Key In Request.Form 
	Select Case Left(Key,4)
	Case "ST__"
		sStore = sStore & "&" & Mid(Key,5) & "=" & Request.Form(Key)
	Case "FW__"
		sForward = sForward & "&" & Mid(Key,5) & "=" & Request.Form(Key)
	Case "SF__"
		sStore   = sStore   & "&" & Mid(Key,5) & "=" & Request.Form(Key)
		sForward = sForward & "&" & Mid(Key,5) & "=" & Request.Form(Key)
	Case "DB__"
		UDSave Mid(Key,5), Request.Form(Key)
	Case "TO__"
		sTarget = Request.Form(Key)
	Case "ID__"
		Id_User = Request.Form(Key)
	Case "FR__"
		codeFrom = Request.Form(Key)
	Case "RE__"
		pageFrom = Request.Form(Key)
	End Select
Next
NoSave = False
If Request.QueryString("NOSAVE") = 1 Or Request.Form("NOSAVE") = 1 Then NoSave = True 


DBopen_sistemi
DBopen

rsSys = DBc_s.Execute("SELECT [root] FROM [Sistemi] WHERE [IdSistema] = " & IdSistemaAttuale)
sysroot = rsSys("root")

sSQL = "SELECT url FROM Nodes WHERE code = '" & sTarget & "'"

rsNode = DBc.Execute(sSQL)
sTarget = rsNode("url")

If Len(pageFrom) = 0 Then
	aUrlQuery = Split(Request.ServerVariables("HTTP_REFERER"),"?")
	If UBound(aUrlQuery) = -1 Then 
		sFrom = "/login.asp"
	Else		
		sFrom = aUrlQuery(0)
'		aPath = Split(aUrlQuery(0),"/")
'		sFrom = ""
'		For i = 3 To UBound(aPath) 
'			sFrom = sFrom & "/" & aPath(i)
'		Next
	End If
Else sFrom = pageFrom
End If

sForward = Mid(sysroot,1,InStrRev(sysroot,"/")-1) & sTarget & "?Id_User=" & Id_User & sForward

If Not NoSave Then
	sStore = sFrom & "?Id_User=" & Id_User & sStore
	
	sSQL = "SELECT MAX(Depth) FROM Back WHERE Id_User = " & Id_User
	Set rsDepth = DBc_s.Execute(sSQL)
	
	sDepth = rsDepth(0).value
	If IsNull(sDepth) Then sDepth = 0 End If
	
	sSQL = "INSERT INTO Back (Depth, Id_User, urlBack"
	If codeFrom = "" Then : sSQL = sSQL & ") " : Else : sSQL = sSQL & ", codeFrom) " : End If
	sSQL = sSQL & "VALUES (" & sDepth+1 & ", " & Id_User & ", '" & Replace(sStore,"'","''") & "'"
	If codeFrom = "" Then : sSQL = sSQL & ")" : Else : sSQL = sSQL & ",'" & codeFrom & "')"
	
	DBc_s.Execute(sSQL)
End If

DBclose
DBclose_sistemi

Response.Redirect(sForward)
'Response.Write(sForward)
%>
