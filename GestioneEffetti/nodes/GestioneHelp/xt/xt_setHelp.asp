<%
'§: id:150 § help:1 § cat:PAGE § ver:1.0
'**************************************************************************
'**************************************************************************
'  | Data |
'**************************************************************************
%>
<!--#INCLUDE VIRTUAL="/include_util/ParseInputVars.asp"-->

<% DBopen %>
<% ImportGetPostVars %>
<%
aData = Split(Data,"#")

For Each Pair In aData
	If Not InStr(1,Pair,"=") = 0 Then
		aKeyVal = Split(Pair,"=")
		pg = aKeyVal(0) : hl = aKeyVal(1)
	
		Set Recordset = DBc.Execute("EXEC SetHelp " & pg & "," & hl)
	End If
Next


'Select Case Act
'Case "Edit"
'	If Site <> "" Then
'		Query = "UPDATE Help SET SitePage = '" & Site & "', HelpPage = '" & Help & "' WHERE SitePage = '" & OldSite & "'"
'		Set Recordset = DBc.Execute(Query)
'	End If
'Case "Add"
'	If Site <> "" Then
'		Query = "INSERT INTO Help (SitePage, HelpPage) VALUES ('" & Site & "', '" & Help & "')"
'		Set Recordset = DBc.Execute(Query)
'	End If
'Case "Del"
'	Query = "DELETE FROM Help WHERE SitePage = '" & OldSite & "'"
'	Set Recordset = DBc.Execute(Query)
'End Select

%>
<% DBclose %>
<%
Call Response.Redirect("../tree.asp?id_user=" & id_user)
%>
