<%
'§:  id:162 § cat:PAGE § help:1 § ver:1.0 
%>
<%
Response.Expires = "-1"

'§: id:562 § help:0 § cat:EXEC § ver:1.1
'************************************************************************
'  Ritorna all'ultima pagina salvata nello stack di navigazione (tabella
'  "back" su SQL Server)
'
'  La sintassi e' la seguente (i parametri possono essere o GET o POST, 
'  ma mai entrambi)
'
'  RE__[var] : [var] viene passata come parametro alla pagina a cui si 
'              ritorna
'  Id_User : L'id dell'utente collegato. Richiesto.
'************************************************************************
%>
<!--#INCLUDE VIRTUAL="/lib/lib_DB.asp" -->
<!--#INCLUDE VIRTUAL="/lib/lib_Utils.asp" -->
<%
sReturn = ""
For Each Key In Request.QueryString 
	Select Case Left(Key,4)
	Case "RE__" 
		sReturn = sReturn & "&" & Mid(Key,5) & "=" & Request.QueryString(Key)
	End Select
Next
For Each Key In Request.Form 
	Select Case Left(Key,4)
	Case "RE__"
		sReturn = sReturn & "&" & Mid(Key,5) & "=" & Request.Form(Key)
	End Select
Next

Id_User = Request.QueryString("Id_User")
If Id_User = "" Then Id_User = Request.Form("Id_User")

DBopen_sistemi
sSQL = "SELECT urlBack FROM Back WHERE Depth = " & _
	   "(SELECT MAX(Depth) FROM Back WHERE Id_User = " & Id_User & ") " & _
	   "AND Id_User = " & Id_User
Set rsBack = DBc_s.Execute(sSQL)
If rsBack.EOF Then
	response.Redirect("/gateway.asp?act=HOME&id_user=" & id_user)
	'Response.Write("<HTML><BODY>")
	'Response.Write("<H3>Errore nel sistema di navigazione</H3>Per favore inviare il testo di questa pagina al supporto tecnico assieme ad ogni possibile informazione sull'operazione che si sospetta abbia causato l'errore.<br><br><br>")
	'Response.Write("<PRE>")
	'Response.Write("--------------------------------------------" & Chr(10))
	'Response.Write("Query String:" & Chr(10))
	'Response.Write("--------------------------------------------" & Chr(10))
	'For Each k In Request.QueryString
	'	Response.Write(k & " = " & Request.QueryString(k) & Chr(10) )
	'Next
	'Response.Write("--------------------------------------------" & Chr(10))
	'Response.Write("Form:" & Chr(10))
	'Response.Write("--------------------------------------------" & Chr(10))
	'For Each k In Request.Form
	'	Response.Write(k & " = " & Request.Form(k) & Chr(10) )
	'Next
	'Response.Write("--------------------------------------------" & Chr(10))
	'For Each k In Request.ServerVariables
	'	Response.Write(k & " = " & Request.ServerVariables(k) & Chr(10) )
	'Next
	
	'Response.Write("</PRE></BODY></HTML>")
	'Response.End
End If

sBack = rsBack("urlBack")

sSQL = "DELETE FROM Back WHERE Id_User = " & Id_User & " " & _
       "AND Depth = (SELECT MAX(Depth) FROM Back WHERE Id_User = " & Id_User & ")"
DBc_s.Execute(sSQL)
DBclose_sistemi

sBack = sBack & sReturn

Response.Redirect(sBack)
%>