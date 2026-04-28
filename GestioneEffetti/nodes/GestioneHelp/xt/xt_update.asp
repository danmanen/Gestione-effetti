<%
'§: id:163 § help:0 § cat:EXEC § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<%
DBopen 
rsUp = DBc.Execute("SELECT [IsUpdating] FROM [SiteConfig]")
Response.Write("<pre>[" & rsUp("IsUpdating") & "]</pre>")
If rsUp("IsUpdating") = 0 Then

	Set oShell = CreateObject("WScript.Shell")
	cmd = "cscript //T:0 """ & Server.MapPath("/") & "\update_help.js"""
	Response.Write("<pre>[" & cmd & "]</pre>")
	oShell.Run cmd,1,False

End If
DBclose

Response.Redirect("../update.asp?id_user=" & Id_User)
%>                         