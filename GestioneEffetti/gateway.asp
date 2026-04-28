<%
'§:  id:165 § cat:PAGE § help:1 § ver:1.0 
%>
<!--#INCLUDE VIRTUAL="/lib/lib_utils.asp"-->
<!--#INCLUDE VIRTUAL="/lib/lib_DB.asp"-->
<% 
ImportGetPostVars

Select Case act 
Case "HOME" 
  DBopen_sistemi 
  Set rs = DBc_s.Execute("SELECT [Root] FROM [Sistemi] WHERE [IdSistema] = 3")
	root = rs("root")
  DBclose_sistemi
  
	'WIndows Auth Response.Redirect(root & "login.asp")
 	Response.Redirect(root & "login/home.asp?Id_User=" & Id_User )
Case "TO"
  DBopen_sistemi
	
	If sid <> SistemaAttuale Then
		Set rs = DBc_s.Execute("SELECT [Root] FROM [Sistemi] WHERE [IdSistema] = 3")
		urlback = rs("root") & "login/home.asp?Id_User=" & Id_User

		DBc_s.Execute("DELETE FROM [Back] WHERE [Id_User] = " & Id_User )
		DBc_s.Execute("INSERT INTO [Back] ([Depth], [Id_User], [urlBack]) VALUES (0," & Id_User & ",'" & urlback & "')")
	Else
		DBc_s.Execute("DELETE FROM [Back] WHERE [Id_User] = " & Id_User & " AND [Depth] > 1 ")
	End If

	Set funcs = DBc_s.Execute("SELECT * FROM [Funzioni],[Sistemi] " &_
														"WHERE [Funzioni].[IdFunzione] = " & fid & " AND " & _
														"[Funzioni].[Sistema] = [Sistemi].[IdSistema]")

	Set auths = DBc_s.Execute("SELECT [Id_1],[Id_2] FROM [Permessi] WHERE " & _
	                          "[IdUtente] = " & id_user & " AND [IdSistema] = " & sid & " AND [IdRuolo] = " & rid )
	
	LinkChar = "?" 
	
	If InStr(funcs("Link"),"?") <> 0 Then LinkChar = "&"
	Id1str = ""
	If Not IsNull(auths("Id_1")) And auths("Id_1") <> "" Then Id1str = "&" & funcs("Map_Id_1") & "=" & auths("Id_1")
	Id2str = ""
	If Not IsNull(auths("Id_2")) And auths("Id_1") <> "" Then Id2str = "&" & funcs("Map_Id_2") & "=" & auths("Id_2")
	
	If Not IsNull(funcs("Map_Id_User")) Then 
		Userstr = funcs("Map_Id_User") & "=" & Id_User
	Else 
		Userstr = "Id_User=" & Id_User
	End If
  link = funcs("link")
  
	Set rsroot = DBc_s.Execute("SELECT [root] FROM Sistemi WHERE IdSistema = " & funcs("Sistema"))
  root = rsroot("root")
		
	DBclose_sistemi                                                    
	sFR = "" : If FR__ <> "" Then sFR = "&FR__=" & FR__
	Response.Redirect(root & link & LinkChar &	UserStr & Id1str & Id2str & "&NOSAVE=1" & sFR)
End Select
%>