<%
'§:  id:4 § cat:HELP § help:0 § ver:1.0 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<%
Location = Request.QueryString("Location")

If Not Location = "" Then 
	aUrl = Split(Location,"?") : Url = aUrl(0)
	aUrl = Split(Url,"/") 
	If UBound(aUrl) = 0 Then
		Url = "/" 
	Else
		Url = Mid(Url,InStr(1,Url,"/"),Len(Url))
	End If
		
'	DBG Url,"From:"
		
	sSql = "EXEC GetHelpForPage '"& Url &"'"

'	DBG sSQL,""

	DBopen
	Set rsHelp = DBc.Execute(sSQL)
	If rsHelp.State = 1 Then
		IF Not rsHelp.EOF Then
			HelpPage = rsHelp("HelpPage")
		End If
	Else 
		HelpPage = "/NoHelp.asp"
	End If
	DBclose
Else 
	HelpPage = "about:blank"
End If

'DBG HelpPage,"To:"

Response.Redirect(HelpPage & "?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra)
%>
