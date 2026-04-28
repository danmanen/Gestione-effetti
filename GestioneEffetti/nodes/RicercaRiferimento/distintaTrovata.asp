<%
'§:  id:2001 § cat:EXEC § help:0 § ver:1.8 
'*********************************************************************
'*********************************************************************
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars

APPCopen

APPCsend "S","GIVEDISTINTARIFBANCA", Riferimento
APPCrecv "AnnoCheck","NumeroCheck"

if (int(AnnoCheck) = 0 and int(NumeroCheck) = 0) then
	sResult = "&Failed=1"
	APPCclose
	Response.Redirect("Ricerca.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & sResult & "&Riferimento=" & Riferimento)
end if
	
APPCclose

Response.Redirect("/nodes/xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=DIST_PRES_DETT&SF__Org=" & Org & "&SF__IdUra=" & IdUra & "&FW__IdDist=" & AnnoCheck & "|" & NumeroCheck)
'Response.Write("/nodes/xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=DIST_PRES_DETT&SF__Org=" & Org & "&SF__IdUra=" & IdUra & "&FW__IdDist=" & AnnoCheck & "|" & NumeroCheck)
Response.End


%>